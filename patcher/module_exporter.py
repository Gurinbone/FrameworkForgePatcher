#!/usr/bin/env python3
"""KernelSU / APatch / Magisk Root Module Exporter (Kam-compatible).

Packages only the artifacts actually generated/selected in `source_dir`
into a flashable systemless module ZIP (`system/` + `system/system_ext/`, plus
optional `teesim/` and `bin/` runtime stacks for `teesim` / `boot-props`)
designed for Magisk Magic Mount, APatch OverlayFS, and KernelSU metamodules.
"""

from __future__ import annotations

import argparse
import shutil
import zipfile
from pathlib import Path

DEFAULT_MODULE_ID = "frameworkforge_patcher"
DEFAULT_MODULE_NAME = "FrameworkForge HyperOS Patcher"
DEFAULT_MODULE_VERSION = "v2.1.0"
DEFAULT_MODULE_VERSION_CODE = "210"
DEFAULT_MODULE_AUTHOR = "jefino9488"


def _unix_zinfo(arcname: str, executable: bool = False) -> zipfile.ZipInfo:
    zi = zipfile.ZipInfo(arcname)
    mode = 0o100755 if executable else 0o100644
    zi.external_attr = (mode & 0xFFFF) << 16
    zi.compress_type = zipfile.ZIP_DEFLATED
    return zi


def _build_module_prop(
    module_id: str,
    name: str,
    version: str,
    version_code: str,
    author: str,
    description: str,
) -> str:
    return (
        f"id={module_id}\n"
        f"name={name}\n"
        f"version={version}\n"
        f"versionCode={version_code}\n"
        f"author={author}\n"
        f"description={description}\n"
    )


def _build_kam_toml(
    module_id: str,
    name: str,
    version: str,
    version_code: str,
    author: str,
    description: str,
) -> str:
    return (
        "[kam.module]\n"
        f'id = "{module_id}"\n'
        f'name = "{name}"\n'
        f'version = "{version}"\n'
        f'versionCode = {version_code}\n'
        f'author = "{author}"\n'
        f'description = "{description}"\n\n'
        "[kam.build]\n"
        'targets = ["magisk", "kernelsu", "apatch"]\n'
        "webui = false\n"
    )


def _build_customize_sh(
    label: str,
    has_pk: bool,
    has_settings: bool,
    has_lib: bool,
    has_keybox_vault: bool,
    has_teesim: bool,
    has_boot_props: bool,
) -> str:
    replace_dirs = []
    if has_pk:
        replace_dirs.append("/system/system_ext/app/PowerKeeper")
    if has_settings:
        replace_dirs.append("/system/system_ext/priv-app/Settings")
    replace_block = ""
    if replace_dirs:
        joined = "\n".join(replace_dirs)
        replace_block = f'REPLACE="\n{joined}\n"\n'

    extra_perms = []
    if has_lib:
        extra_perms.append('set_perm "$MODPATH/system/lib64/libnativespoof.so" 0 0 0644')
    if has_teesim:
        extra_perms.extend([
            'set_perm_recursive "$MODPATH/teesim" 0 0 0755 0644',
            'set_perm "$MODPATH/teesim/supervisor" 0 0 0755',
            'set_perm "$MODPATH/teesim/teesim_sync" 0 0 0755',
            'set_perm "$MODPATH/teesim/daemon" 0 0 0755',
            'set_perm "$MODPATH/teesim/inject" 0 0 0755',
            'set_perm "$MODPATH/system/system_ext/lib64/libcertgen.so" 0 0 0644',
        ])
    if has_boot_props:
        extra_perms.extend([
            'set_perm_recursive "$MODPATH/bin" 0 0 0755 0755',
        ])
    extra_perms_str = "\n".join(extra_perms)

    teesim_init_block = ""
    if has_teesim:
        teesim_init_block = """
ui_print "- Preparing /data/system/teesim (native Settings keybox integration)..."
mkdir -p /data/system/teesim/logs /data/system/teesim/persistent_keys 2>/dev/null
chmod 0755 /data/system/teesim /data/system/teesim/logs 2>/dev/null
chmod 0700 /data/system/teesim/persistent_keys 2>/dev/null
if [ ! -s /data/system/keybox.xml ] && [ -s /data/adb/tricky_store/keybox.xml ]; then
  cp -f /data/adb/tricky_store/keybox.xml /data/system/keybox.xml 2>/dev/null
  chown 1000:1000 /data/system/keybox.xml 2>/dev/null
  chmod 0640 /data/system/keybox.xml 2>/dev/null
  rm -f /data/local/tmp/keybox.xml 2>/dev/null
  ui_print "- Migrated existing keybox to /data/system/keybox.xml (Settings menu)."
fi
if [ -d /data/adb/modules/tricky_store ] && [ "$(basename "$MODPATH")" != "tricky_store" ]; then
  touch /data/adb/modules/tricky_store/disable 2>/dev/null
  ui_print "! Disabled conflicting tricky_store module to avoid double keystore2 injection."
fi
"""
    elif has_keybox_vault:
        teesim_init_block = """
if [ ! -s /data/system/keybox.xml ] && [ -s /data/adb/tricky_store/keybox.xml ]; then
  cp -f /data/adb/tricky_store/keybox.xml /data/system/keybox.xml 2>/dev/null
  chown 1000:1000 /data/system/keybox.xml 2>/dev/null
  chmod 0600 /data/system/keybox.xml 2>/dev/null
  rm -f /data/local/tmp/keybox.xml 2>/dev/null
  ui_print "- Migrated existing keybox to /data/system/keybox.xml (In-SystemServer KeyboxVault)."
elif [ -s /data/system/keybox.xml ]; then
  chown 1000:1000 /data/system/keybox.xml 2>/dev/null
  chmod 0600 /data/system/keybox.xml 2>/dev/null
  rm -f /data/local/tmp/keybox.xml 2>/dev/null
fi
if [ -d /data/adb/modules/tricky_store ] && [ "$(basename "$MODPATH")" != "tricky_store" ]; then
  touch /data/adb/modules/tricky_store/disable 2>/dev/null
  ui_print "! Disabled conflicting tricky_store module (handled natively by KeyboxVault)."
fi
"""

    return f"""#!/system/bin/sh
SKIPUNZIP=0

{replace_block}ui_print "============================================="
ui_print " FrameworkForge HyperOS Patcher"
ui_print " Scope: {label} | API: $API | Arch: $ARCH"
ui_print "============================================="

if [ "$ARCH" != "arm64" ] && [ "$IS64BIT" != "true" ]; then
  ui_print "! Warning: arm64 device recommended (detected $ARCH)"
fi

if [ "$KSU" = "true" ]; then
  ui_print "- Root manager: KernelSU ($KSU_VER)"
  ui_print "- Note: Ensure meta-overlayfs / metamodule is active for system mounts."
elif [ "$APATCH" = "true" ]; then
  ui_print "- Root manager: APatch ($APATCH_VER)"
else
  ui_print "- Root manager: Magisk ($MAGISK_VER)"
fi

shadow_stale_oat() {{
  for rel in "$@"; do
    if [ -f "$rel" ]; then
      ui_print "- Shadowing stale oat: $rel"
      target="$MODPATH$rel"
      mkdir -p "$(dirname "$target")"
      : > "$target"
    elif [ -f "/system$rel" ]; then
      ui_print "- Shadowing stale oat: /system$rel"
      target="$MODPATH/system$rel"
      mkdir -p "$(dirname "$target")"
      : > "$target"
    fi
  done
}}

if [ -f "$MODPATH/system/system_ext/framework/miui-services.jar" ]; then
  shadow_stale_oat \\
    "/system_ext/framework/oat/arm64/miui-services.odex" \\
    "/system_ext/framework/oat/arm64/miui-services.vdex" \\
    "/system_ext/framework/oat/arm64/miui-services.art"
fi

if [ -f "$MODPATH/system/framework/services.jar" ]; then
  shadow_stale_oat \\
    "/system/framework/oat/arm64/services.odex" \\
    "/system/framework/oat/arm64/services.vdex" \\
    "/system/framework/oat/arm64/services.art"
fi

ui_print "- Clearing package & dalvik caches for overlaid components..."
rm -rf /data/system/package_cache/* 2>/dev/null
rm -rf /data/dalvik-cache/arm64/*framework* /data/dalvik-cache/arm64/*services* \\
       /data/dalvik-cache/arm64/*PowerKeeper* /data/dalvik-cache/arm64/*Settings* 2>/dev/null
{teesim_init_block}
ui_print "- Setting SELinux-safe permissions..."
[ -d "$MODPATH/system" ] && set_perm_recursive "$MODPATH/system" 0 0 0755 0644
{extra_perms_str}
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/action.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755

ui_print "- Done! Reboot to apply, then configure toggles in System Settings."
"""


def _build_update_binary() -> str:
    return """#!/sbin/sh
OUTFD="$2"
ZIPFILE="$3"
TMPDIR="/dev/tmp/module_install"
rm -rf "$TMPDIR"
mkdir -p "$TMPDIR"
unzip -o "$ZIPFILE" "customize.sh" -d "$TMPDIR" >/dev/null 2>&1
if [ -f "$TMPDIR/customize.sh" ]; then
  ui_print() { echo "ui_print $1" >> "/proc/self/fd/$OUTFD"; echo "ui_print" >> "/proc/self/fd/$OUTFD"; }
  ui_print "- Flash via Magisk, KernelSU, or APatch Manager app."
fi
exit 0
"""


def _build_post_fs_data_sh(has_boot_props: bool) -> str:
    bp_block = ""
    if has_boot_props:
        bp_block = """
# Apply early Bootloader / Verified Boot properties before zygote & GMS start
if [ -x "$MODDIR/bin/bootprops_spoof.sh" ]; then
  sh "$MODDIR/bin/bootprops_spoof.sh" early 2>/dev/null || true
fi
"""
    return f"""#!/system/bin/sh
MODDIR=${{0%/*}}
MARKER="$MODDIR/.cache_cleaned"
PROP_VER="$(grep '^versionCode=' "$MODDIR/module.prop" 2>/dev/null | cut -d= -f2)"
LAST_VER="$(cat "$MARKER" 2>/dev/null)"

if [ "$PROP_VER" != "$LAST_VER" ]; then
  rm -rf /data/system/package_cache/* 2>/dev/null
  echo "$PROP_VER" > "$MARKER"
fi
{bp_block}"""


def _build_service_sh(
    has_teesim: bool,
    has_boot_props: bool,
    has_settings: bool = False,
    has_notif: bool = True,
) -> str:
    bp_block = ""
    if has_boot_props:
        bp_block = """
if [ -x "$MODDIR/bin/bootprops_spoof.sh" ]; then
  sh "$MODDIR/bin/bootprops_spoof.sh" late 2>/dev/null || true
fi
"""
    settings_dexopt_block = ""
    if has_settings:
        settings_dexopt_block = """
DEXOPT_MARKER="$MODDIR/.settings_dexopt"
PROP_VER="$(grep '^versionCode=' "$MODDIR/module.prop" 2>/dev/null | cut -d= -f2)"
if [ "$(cat "$DEXOPT_MARKER" 2>/dev/null)" != "$PROP_VER" ]; then
  cmd package compile -m speed-profile com.android.settings >/dev/null 2>&1 || true
  echo "$PROP_VER" > "$DEXOPT_MARKER"
fi
"""
    teesim_block = ""
    if has_teesim:
        teesim_block = """
if [ -x "$MODDIR/teesim/teesim_sync" ]; then
  [ -z "$(getprop persist.sys.spoof.sync_seq)" ] && setprop persist.sys.spoof.sync_seq 0 2>/dev/null || true
  "$MODDIR/teesim/teesim_sync" --once 2>/dev/null || true
  if ! pidof teesim_sync >/dev/null 2>&1; then
    if [ -x "$MODDIR/teesim/supervisor" ]; then
      "$MODDIR/teesim/supervisor" "$MODDIR/teesim/teesim_sync" >/dev/null 2>&1 &
    else
      "$MODDIR/teesim/teesim_sync" >/dev/null 2>&1 &
    fi
  fi
fi

if [ -x "$MODDIR/teesim/supervisor" ] && [ -x "$MODDIR/teesim/daemon" ]; then
  if ! pidof TEESimulator >/dev/null 2>&1; then
    "$MODDIR/teesim/supervisor" "$MODDIR/teesim/daemon" "$MODDIR/teesim" >/dev/null 2>&1 &
  fi
fi
"""
    notif_block = ""
    if has_notif:
        notif_block = """
if [ "$(getprop persist.sys.notiffix.enable)" != "false" ] && [ "$(getprop persist.sys.notiffix.keep_gms)" != "false" ]; then
  dumpsys deviceidle whitelist +"com.google.android.gms" >/dev/null 2>&1
  dumpsys deviceidle whitelist +"com.google.android.gsf" >/dev/null 2>&1
fi
"""
    return f"""#!/system/bin/sh
MODDIR=${{0%/*}}

while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 2
done
{bp_block}{notif_block}{teesim_block}{settings_dexopt_block}"""


def _build_action_sh(
    has_pif: bool,
    has_keybox_vault: bool,
    has_flag_secure: bool,
    has_notif: bool,
    has_teesim: bool,
    has_boot_props: bool,
) -> str:
    sections: list[str] = []

    if has_notif:
        sections.append("""
echo ""
echo "[CN Notification Fix]"
for p in persist.sys.notiffix.enable persist.sys.notiffix.keep_gms persist.sys.notiffix.bypass_bg persist.sys.notiffix.swipe_protect; do
  v="$(getprop "$p")"
  echo "  $p = ${v:-true (default)}"
done""")

    if has_pif or has_flag_secure:
        props = []
        if has_pif:
            props.extend([
                "persist.sys.spoof.master",
                "persist.sys.spoof.pif_gms",
                "persist.sys.spoof.pif_vending",
                "persist.sys.spoof.photos",
                "persist.sys.spoof.spoof_sdk",
            ])
        if has_flag_secure:
            props.append("persist.sys.spoof.disable_secure_window")
        prop_list = " ".join(props)
        pif_line = ""
        if has_pif:
            pif_line = """
  _fp="$(getprop persist.sys.spoof.fp)"
  _mod="$(getprop persist.sys.spoof.model)"
  echo "  Active PIF       : $([ -n "$_fp" ] && echo "${_mod:-Custom}" || echo 'None (Stock)')" """
        sections.append(f"""
echo ""
echo "[Native Spoof]"
for p in {prop_list}; do
  v="$(getprop "$p")"
  echo "  $p = ${{v:-true (default)}}"
done{pif_line}""")

    if has_teesim:
        sections.append("""
MODDIR=${0%/*}
[ -x "$MODDIR/teesim/teesim_sync" ] && "$MODDIR/teesim/teesim_sync" --once 2>/dev/null || true
echo ""
echo "[Hardware Key Attestation — TEESimulator-RS]"
echo "  TEESimulator PID : $(pidof TEESimulator 2>/dev/null || echo 'not running')"
echo "  teesim_sync PID  : $(pidof teesim_sync 2>/dev/null || echo 'not running')"
echo "  Settings keybox  : $([ -s /data/system/keybox.xml ] && echo 'present (/data/system/keybox.xml)' || echo 'not imported')"
echo "  Active keybox    : $([ -s /data/system/teesim/keybox.xml ] && echo 'synced (/data/system/teesim/keybox.xml)' || echo 'none / paused')"
echo "  Auto-fetch KB    : $(getprop persist.sys.spoof.auto_keybox | sed 's/^$/true (default)/')"
echo "  Keybox meta      : name=$(getprop persist.sys.spoof.keybox_name | sed 's/^$/unset/') src=$(getprop persist.sys.spoof.keybox_source | sed 's/^$/unset/') status=$(getprop persist.sys.spoof.keybox_status | sed 's/^$/unchecked/')"
[ -x "$MODDIR/teesim/teesim_sync" ] && "$MODDIR/teesim/teesim_sync" --check-keybox 2>/dev/null | sed 's/^/  CRL check        : /' || true
echo "  Auto-target apps : $(getprop persist.sys.spoof.tee_all_apps | sed 's/^$/true (default)/')"
echo "  Active targets   : $(wc -l < /data/system/teesim/target.txt 2>/dev/null || echo 0) packages"
echo "  Security patch   : $(tr '\\n' ' ' < /data/system/teesim/security_patch.txt 2>/dev/null || echo 'none')" """)
    elif has_keybox_vault:
        sections.append("""
echo ""
echo "[Hardware Key Attestation — In-SystemServer KeyboxVault (Rootless / 0 Daemons)]"
echo "  Keybox file      : $([ -s /data/system/keybox.xml ] && echo 'present (0600 system:system)' || echo 'not set')"
echo "  Auto-fetch KB    : $(getprop persist.sys.spoof.auto_keybox | sed 's/^$/true (default)/')"
echo "  Keybox meta      : name=$(getprop persist.sys.spoof.keybox_name | sed 's/^$/unset/') src=$(getprop persist.sys.spoof.keybox_source | sed 's/^$/unset/') status=$(getprop persist.sys.spoof.keybox_status | sed 's/^$/unchecked/')"
echo "  Auto-target apps : $(getprop persist.sys.spoof.tee_all_apps | sed 's/^$/true (default)/')" """)

    if has_boot_props:
        sections.append("""
echo ""
echo "[Bootloader / Verified Boot Props]"
for p in ro.boot.verifiedbootstate ro.boot.vbmeta.device_state ro.boot.flash.locked ro.secureboot.lockstate ro.boot.veritymode; do
  echo "  $p = $(getprop "$p")"
done""")

    if has_notif:
        sections.append("""
if [ "$(getprop persist.sys.notiffix.enable)" != "false" ] && [ "$(getprop persist.sys.notiffix.keep_gms)" != "false" ]; then
  GMS_UID="$(cmd package list packages -U com.google.android.gms 2>/dev/null | sed -n 's/.*uid://p' | head -n1)"
  if [ -n "$GMS_UID" ]; then
    dumpsys deviceidle whitelist +"com.google.android.gms" >/dev/null 2>&1
    dumpsys greezer thaw "$GMS_UID" >/dev/null 2>&1
    echo ""
    echo "[Action] Thawed com.google.android.gms (uid $GMS_UID) and refreshed Doze exemption."
  fi
fi""")

    body = "\n".join(sections)
    return f"""#!/system/bin/sh
echo "============================================"
echo " FrameworkForge HyperOS Patcher"
echo "============================================"
echo "ROM Region: $(getprop ro.miui.build.region) | ModDevice: $(getprop ro.product.mod_device)"
{body}
"""


def _build_uninstall_sh(has_teesim: bool, has_keybox_vault: bool) -> str:
    lines: list[str] = []
    if has_teesim:
        lines.append("""for proc in TEESimulator supervisor teesim_sync; do
  for pid in $(pidof "$proc" 2>/dev/null); do
    kill -9 "$pid" 2>/dev/null
  done
done""")
    lines.append("rm -rf /data/system/package_cache/* 2>/dev/null")
    lines.append(
        "rm -rf /data/dalvik-cache/arm64/*framework* /data/dalvik-cache/arm64/*services* "
        "/data/dalvik-cache/arm64/*PowerKeeper* /data/dalvik-cache/arm64/*Settings* 2>/dev/null"
    )
    if has_teesim or has_keybox_vault:
        lines.append("rm -f /data/adb/modules/tricky_store/disable 2>/dev/null")
    return "#!/system/bin/sh\n" + "\n".join(lines) + "\n"


MODULE_TEESIM_DAEMON_SH = """#!/system/bin/sh
MOD_TEESIM="${1:-$(cd "$(dirname "$0")" && pwd)}"
cd "$MOD_TEESIM" || exit 1
[ -x "$MOD_TEESIM/teesim_sync" ] && "$MOD_TEESIM/teesim_sync" --once 2>/dev/null || true
export LD_LIBRARY_PATH="/system_ext/lib64:/system/lib64"
exec /system/bin/app_process \\
    -Djava.class.path="$MOD_TEESIM/tee_classes.dex" \\
    "$MOD_TEESIM" \\
    --nice-name=TEESimulator \\
    org.matrix.TEESimulator.App
"""


SEPOLICY_RULE_TEESIM = """allow keystore {adb_data_file system_data_file system_lib_file} file *
allow crash_dump keystore process *
"""


CANDIDATE_MAPPINGS = (
    ("framework.jar", "system/framework/framework.jar"),
    ("services.jar", "system/framework/services.jar"),
    ("libnativespoof.so", "system/lib64/libnativespoof.so"),
    ("miui-services.jar", "system/system_ext/framework/miui-services.jar"),
    ("PowerKeeper.apk", "system/system_ext/app/PowerKeeper/PowerKeeper.apk"),
    ("Settings.apk", "system/system_ext/priv-app/Settings/Settings.apk"),
)


def _patch_module_bootprops_script(raw_script: str) -> str:
    """Adapt bootprops_spoof.sh for module ZIP so it finds resetprop in PATH or $MODDIR/bin."""
    return raw_script.replace(
        'RP="/system_ext/bin/resetprop"',
        'MOD_BIN="$(cd "$(dirname "$0")" && pwd)"\nRP="$(command -v resetprop 2>/dev/null || true)"\n[ -x "$RP" ] || RP="$MOD_BIN/resetprop"',
        1,
    )


def export_root_module(
    source_dir: Path,
    output_zip: Path,
    include_artifacts: set[str] | None = None,
    label: str = "both",
    module_id: str = DEFAULT_MODULE_ID,
    module_name: str = DEFAULT_MODULE_NAME,
    version: str = DEFAULT_MODULE_VERSION,
    version_code: str = DEFAULT_MODULE_VERSION_CODE,
    author: str = DEFAULT_MODULE_AUTHOR,
    lib_fallback_dir: Path | None = None,
    teesim_fallback_dir: Path | None = None,
    enable_pif: bool | None = None,
    enable_keybox_vault: bool | None = None,
    enable_flag_secure: bool | None = None,
    enable_notif_core: bool | None = None,
) -> Path:
    """Package patched artifacts present in `source_dir` into a KernelSU/APatch/Magisk module ZIP."""
    file_mappings: list[tuple[Path, str, bool]] = []

    for fname, arc in CANDIDATE_MAPPINGS:
        if include_artifacts is not None and fname not in include_artifacts:
            continue
        fp = source_dir / fname
        if fname == "libnativespoof.so" and not fp.is_file() and lib_fallback_dir is not None:
            fp = lib_fallback_dir / fname
        if fp.is_file():
            file_mappings.append((fp, arc, False))

    sext_dir = source_dir / "system_ext"
    want_teesim = include_artifacts is None or "teesim" in include_artifacts
    want_boot_props = include_artifacts is None or "boot-props" in include_artifacts

    has_teesim = False
    if want_teesim:
        teesim_candidates = [
            (sext_dir / "etc/teesim/supervisor", teesim_fallback_dir / "prebuilt/supervisor" if teesim_fallback_dir else None, "teesim/supervisor", True),
            (sext_dir / "etc/teesim/teesim_sync", teesim_fallback_dir / "prebuilt/teesim_sync" if teesim_fallback_dir else None, "teesim/teesim_sync", True),
            (sext_dir / "etc/teesim/inject", teesim_fallback_dir / "prebuilt/inject" if teesim_fallback_dir else None, "teesim/inject", True),
            (sext_dir / "etc/teesim/libTEESimulator.so", teesim_fallback_dir / "prebuilt/libTEESimulator.so" if teesim_fallback_dir else None, "teesim/libTEESimulator.so", False),
            (sext_dir / "etc/teesim/tee_classes.dex", teesim_fallback_dir / "prebuilt/tee_classes.dex" if teesim_fallback_dir else None, "teesim/tee_classes.dex", False),
            (sext_dir / "etc/teesim/keybox_fetch.dex", teesim_fallback_dir / "prebuilt/keybox_fetch.dex" if teesim_fallback_dir else None, "teesim/keybox_fetch.dex", False),
            (sext_dir / "lib64/libcertgen.so", teesim_fallback_dir / "prebuilt/libcertgen.so" if teesim_fallback_dir else None, "system/system_ext/lib64/libcertgen.so", False),
            (sext_dir / "etc/teesim/default_target.txt", teesim_fallback_dir / "config/default_target.txt" if teesim_fallback_dir else None, "system/system_ext/etc/teesim/default_target.txt", False),
            (sext_dir / "etc/teesim/default_security_patch.txt", teesim_fallback_dir / "config/default_security_patch.txt" if teesim_fallback_dir else None, "system/system_ext/etc/teesim/default_security_patch.txt", False),
        ]
        found_teesim: list[tuple[Path, str, bool]] = []
        for primary, fallback, arc, is_exec in teesim_candidates:
            src = primary if primary.is_file() else (fallback if (fallback and fallback.is_file()) else None)
            if src is not None:
                found_teesim.append((src, arc, is_exec))
        if len(found_teesim) == len(teesim_candidates):
            file_mappings.extend(found_teesim)
            has_teesim = True

    has_boot_props = False
    bootprops_script_content: str | None = None
    if want_boot_props:
        bp_script_src = sext_dir / "bin/bootprops_spoof.sh"
        if not bp_script_src.is_file() and teesim_fallback_dir is not None:
            bp_script_src = teesim_fallback_dir / "scripts/bootprops_spoof.sh"
        rp_src = sext_dir / "bin/resetprop"
        if not rp_src.is_file() and teesim_fallback_dir is not None:
            rp_src = teesim_fallback_dir / "prebuilt/resetprop"
        if bp_script_src.is_file() and rp_src.is_file():
            bootprops_script_content = _patch_module_bootprops_script(bp_script_src.read_text(encoding="utf-8"))
            file_mappings.append((rp_src, "bin/resetprop", True))
            has_boot_props = True

    if not file_mappings and not bootprops_script_content:
        raise FileNotFoundError(f"No matching patched artifacts found in {source_dir} to package.")

    summary_items = [p.name for p, arc, _ in file_mappings if arc.startswith("system/framework/") or arc.endswith(".apk") or arc.endswith("libnativespoof.so")]
    if has_teesim:
        summary_items.append("TEESimulator-RS")
    if has_boot_props:
        summary_items.append("BootProps")
    included_names = ", ".join(summary_items) if summary_items else label
    description = f"FrameworkForge HyperOS Patcher ({label}): {included_names}. Configure via System Settings."

    has_pk = any(arc.endswith("PowerKeeper.apk") for _, arc, _ in file_mappings)
    has_settings = any(arc.endswith("Settings.apk") for _, arc, _ in file_mappings)
    has_lib = any(arc.endswith("libnativespoof.so") for _, arc, _ in file_mappings)
    has_fw = any(arc.endswith("framework.jar") for _, arc, _ in file_mappings)
    has_srv = any(arc.endswith("services.jar") for _, arc, _ in file_mappings)
    has_miui = any(arc.endswith("miui-services.jar") for _, arc, _ in file_mappings)

    has_pif = enable_pif if enable_pif is not None else (has_fw and has_lib)
    has_keybox_vault = enable_keybox_vault if enable_keybox_vault is not None else (has_srv and not has_teesim)
    has_flag_secure = enable_flag_secure if enable_flag_secure is not None else (has_fw and has_srv and has_miui)
    has_notif = enable_notif_core if enable_notif_core is not None else (has_pk or (has_miui and not has_fw))

    output_zip.parent.mkdir(parents=True, exist_ok=True)
    if output_zip.exists():
        output_zip.unlink()

    text_entries: list[tuple[str, str, bool]] = [
        ("module.prop", _build_module_prop(module_id, module_name, version, version_code, author, description), False),
        ("kam.toml", _build_kam_toml(module_id, module_name, version, version_code, author, description), False),
        ("META-INF/com/google/android/updater-script", "#MAGISK\n", False),
        ("META-INF/com/google/android/update-binary", _build_update_binary(), True),
        ("customize.sh", _build_customize_sh(label, has_pk, has_settings, has_lib, has_keybox_vault, has_teesim, has_boot_props), True),
        ("post-fs-data.sh", _build_post_fs_data_sh(has_boot_props), True),
        ("service.sh", _build_service_sh(has_teesim, has_boot_props, has_settings, has_notif), True),
        ("action.sh", _build_action_sh(has_pif, has_keybox_vault, has_flag_secure, has_notif, has_teesim, has_boot_props), True),
        ("uninstall.sh", _build_uninstall_sh(has_teesim, has_keybox_vault), True),
    ]
    if has_teesim:
        text_entries.append(("teesim/daemon", MODULE_TEESIM_DAEMON_SH, True))
        text_entries.append(("sepolicy.rule", SEPOLICY_RULE_TEESIM, False))
    if has_boot_props and bootprops_script_content is not None:
        text_entries.append(("bin/bootprops_spoof.sh", bootprops_script_content, True))

    with zipfile.ZipFile(output_zip, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=1) as zf:
        for arcname, content, is_exec in text_entries:
            zf.writestr(_unix_zinfo(arcname, executable=is_exec), content.encode("utf-8"))
        for src_path, arcname, is_exec in file_mappings:
            zi = _unix_zinfo(arcname, executable=is_exec)
            with src_path.open("rb") as src_f, zf.open(zi, "w") as dst_f:
                shutil.copyfileobj(src_f, dst_f, length=1024 * 1024)

    return output_zip


def main():
    parser = argparse.ArgumentParser(description="Package patched files as KernelSU/APatch/Magisk module")
    parser.add_argument("--src", type=Path, required=True, help="Directory containing patched jars/APKs and/or system_ext/")
    parser.add_argument("--out", type=Path, required=True, help="Output module ZIP file path")
    parser.add_argument("--label", default="custom", help="Scope label shown in customize.sh & module.prop")
    parser.add_argument("--id", default=DEFAULT_MODULE_ID)
    parser.add_argument("--name", default=DEFAULT_MODULE_NAME)
    parser.add_argument("--version", default=DEFAULT_MODULE_VERSION)
    parser.add_argument("--version-code", default=DEFAULT_MODULE_VERSION_CODE)
    parser.add_argument("--author", default=DEFAULT_MODULE_AUTHOR)
    args = parser.parse_args()

    repo_root = Path(__file__).resolve().parent.parent
    out_zip = export_root_module(
        source_dir=args.src.resolve(),
        output_zip=args.out.resolve(),
        label=args.label,
        module_id=args.id,
        module_name=args.name,
        version=args.version,
        version_code=args.version_code,
        author=args.author,
        lib_fallback_dir=repo_root / "spoof/prebuilt",
        teesim_fallback_dir=repo_root / "teesim",
    )
    print(f"[+] Exported KernelSU/APatch/Magisk module: {out_zip} ({out_zip.stat().st_size / 1024 / 1024:.2f} MB)")


if __name__ == "__main__":
    main()
