#!/usr/bin/env python3
"""KernelSU / APatch / Magisk Root Module Exporter (Kam-compatible).

Packages patched framework/APK payloads from `--output-dir` (or repo `out/`)
into a flashable systemless module ZIP (`system/` + `system/system_ext/`)
designed for Magisk Magic Mount, APatch OverlayFS, and KernelSU metamodules
(e.g., meta-overlayfs / Hybrid Mount). Users toggle all features natively inside
the patched Settings.apk without any external WebUI.
"""

from __future__ import annotations

import argparse
import zipfile
from pathlib import Path

DEFAULT_MODULE_ID = "hyperos_spoof_notiffix"
DEFAULT_MODULE_NAME = "HyperOS CN Notification Fix & Native Spoof"
DEFAULT_MODULE_VERSION = "v1.0.0"
DEFAULT_MODULE_VERSION_CODE = "100"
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


def _build_customize_sh(mode: str, has_pk: bool, has_settings: bool, has_lib: bool) -> str:
    replace_dirs = []
    if has_pk:
        replace_dirs.append("/system/system_ext/app/PowerKeeper")
    if has_settings:
        replace_dirs.append("/system/system_ext/priv-app/Settings")
    replace_block = ""
    if replace_dirs:
        joined = "\n".join(replace_dirs)
        replace_block = f'REPLACE="\n{joined}\n"\n'

    return f"""#!/system/bin/sh
SKIPUNZIP=0

{replace_block}ui_print "============================================="
ui_print " HyperOS CN Notification Fix & Native Spoof"
ui_print " Mode: {mode} | API: $API | Arch: $ARCH"
ui_print "============================================="

if [ "$ARCH" != "arm64" ] && [ "$IS64BIT" != "true" ]; then
  ui_print "! Warning: arm64 device recommended (detected $ARCH)"
fi

if [ "$KSU" = "true" ]; then
  ui_print "- Root manager: KernelSU ($KSU_VER)"
  ui_print "- Note: Ensure meta-overlayfs / metamodule is installed for system mounts."
elif [ "$APATCH" = "true" ]; then
  ui_print "- Root manager: APatch ($APATCH_VER)"
else
  ui_print "- Root manager: Magisk ($MAGISK_VER)"
fi

# Shadow matching stale precompiled oat files on ROM so ART loads patched DEX cleanly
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
  shadow_stale_oat \
    "/system_ext/framework/oat/arm64/miui-services.odex" \
    "/system_ext/framework/oat/arm64/miui-services.vdex" \
    "/system_ext/framework/oat/arm64/miui-services.art"
fi

if [ -f "$MODPATH/system/framework/services.jar" ]; then
  shadow_stale_oat \
    "/system/framework/oat/arm64/services.odex" \
    "/system/framework/oat/arm64/services.vdex" \
    "/system/framework/oat/arm64/services.art"
fi

ui_print "- Clearing package & dalvik caches for overlaid components..."
rm -rf /data/system/package_cache/* 2>/dev/null
rm -rf /data/dalvik-cache/arm64/*framework* /data/dalvik-cache/arm64/*services* \
       /data/dalvik-cache/arm64/*PowerKeeper* /data/dalvik-cache/arm64/*Settings* 2>/dev/null

ui_print "- Setting SELinux-safe permissions..."
set_perm_recursive "$MODPATH/system" 0 0 0755 0644
{"set_perm \"$MODPATH/system/lib64/libnativespoof.so\" 0 0 0644" if has_lib else ""}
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


POST_FS_DATA_SH = """#!/system/bin/sh
MODDIR=${0%/*}
MARKER="$MODDIR/.cache_cleaned"
PROP_VER="$(grep '^versionCode=' "$MODDIR/module.prop" 2>/dev/null | cut -d= -f2)"
LAST_VER="$(cat "$MARKER" 2>/dev/null)"

if [ "$PROP_VER" != "$LAST_VER" ]; then
  rm -rf /data/system/package_cache/* 2>/dev/null
  echo "$PROP_VER" > "$MARKER"
fi
"""


SERVICE_SH = """#!/system/bin/sh
while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 2
done

if [ "$(getprop persist.sys.notiffix.enable)" != "false" ] && [ "$(getprop persist.sys.notiffix.keep_gms)" != "false" ]; then
  dumpsys deviceidle whitelist +"com.google.android.gms" >/dev/null 2>&1
  dumpsys deviceidle whitelist +"com.google.android.gsf" >/dev/null 2>&1
fi
"""


ACTION_SH = """#!/system/bin/sh
echo "============================================"
echo " HyperOS CN Notification Fix & Native Spoof"
echo "============================================"
echo "ROM Region: $(getprop ro.miui.build.region) | ModDevice: $(getprop ro.product.mod_device)"
echo ""
echo "[CN Notification Fix]"
for p in persist.sys.notiffix.enable persist.sys.notiffix.keep_gms persist.sys.notiffix.bypass_bg persist.sys.notiffix.swipe_protect; do
  v="$(getprop "$p")"
  echo "  $p = ${v:-true (default)}"
done
echo ""
echo "[Native Spoof]"
for p in persist.sys.spoof.master persist.sys.spoof.pif_gms persist.sys.spoof.pif_vending persist.sys.spoof.photos persist.sys.spoof.disable_secure_window; do
  v="$(getprop "$p")"
  echo "  $p = ${v:-true (default)}"
done

if [ "$(getprop persist.sys.notiffix.enable)" != "false" ] && [ "$(getprop persist.sys.notiffix.keep_gms)" != "false" ]; then
  GMS_UID="$(cmd package list packages -U com.google.android.gms 2>/dev/null | sed -n 's/.*uid://p' | head -n1)"
  if [ -n "$GMS_UID" ]; then
    dumpsys deviceidle whitelist +"com.google.android.gms" >/dev/null 2>&1
    dumpsys greezer thaw "$GMS_UID" >/dev/null 2>&1
    echo ""
    echo "[Action] Thawed com.google.android.gms (uid $GMS_UID) and refreshed Doze exemption."
  fi
fi
"""


UNINSTALL_SH = """#!/system/bin/sh
rm -rf /data/system/package_cache/* 2>/dev/null
"""


def export_root_module(
    source_dir: Path,
    output_zip: Path,
    mode: str = "both",
    module_id: str = DEFAULT_MODULE_ID,
    module_name: str = DEFAULT_MODULE_NAME,
    version: str = DEFAULT_MODULE_VERSION,
    version_code: str = DEFAULT_MODULE_VERSION_CODE,
    author: str = DEFAULT_MODULE_AUTHOR,
    lib_fallback_dir: Path | None = None,
) -> Path:
    """Package patched artifacts from `source_dir` into a KernelSU/APatch/Magisk module ZIP."""
    include_spoof = mode in ("both", "spoof")
    include_notif = mode in ("both", "notif")

    file_mappings: list[tuple[Path, str]] = []

    if include_spoof:
        for name, arc in [
            ("framework.jar", "system/framework/framework.jar"),
            ("services.jar", "system/framework/services.jar"),
        ]:
            fp = source_dir / name
            if not fp.is_file():
                raise FileNotFoundError(f"Missing spoof artifact in {source_dir}: {name}")
            file_mappings.append((fp, arc))

        lib_fp = source_dir / "libnativespoof.so"
        if not lib_fp.is_file() and lib_fallback_dir is not None:
            lib_fp = lib_fallback_dir / "libnativespoof.so"
        if not lib_fp.is_file():
            raise FileNotFoundError(f"Missing libnativespoof.so in {source_dir} or fallback")
        file_mappings.append((lib_fp, "system/lib64/libnativespoof.so"))

    if include_notif:
        for name, arc in [
            ("miui-services.jar", "system/system_ext/framework/miui-services.jar"),
            ("PowerKeeper.apk", "system/system_ext/app/PowerKeeper/PowerKeeper.apk"),
        ]:
            fp = source_dir / name
            if not fp.is_file():
                raise FileNotFoundError(f"Missing notification-fix artifact in {source_dir}: {name}")
            file_mappings.append((fp, arc))

    settings_fp = source_dir / "Settings.apk"
    if settings_fp.is_file():
        file_mappings.append((settings_fp, "system/system_ext/priv-app/Settings/Settings.apk"))

    description = {
        "both": "Native PIF / FLAG_SECURE spoofing + toggleable CN HyperOS push notification fix (configure in System Settings).",
        "spoof": "Native PIF / FLAG_SECURE spoofing hooks with Settings UI (systemless module).",
        "notif": "Toggleable CN HyperOS push notification fix without switching ROM UI to Global (configure in System Settings).",
    }[mode]

    has_pk = any(arc.endswith("PowerKeeper.apk") for _, arc in file_mappings)
    has_settings = any(arc.endswith("Settings.apk") for _, arc in file_mappings)
    has_lib = any(arc.endswith("libnativespoof.so") for _, arc in file_mappings)

    output_zip.parent.mkdir(parents=True, exist_ok=True)
    if output_zip.exists():
        output_zip.unlink()

    text_entries: list[tuple[str, str, bool]] = [
        ("module.prop", _build_module_prop(module_id, module_name, version, version_code, author, description), False),
        ("kam.toml", _build_kam_toml(module_id, module_name, version, version_code, author, description), False),
        ("META-INF/com/google/android/updater-script", "#MAGISK\n", False),
        ("META-INF/com/google/android/update-binary", _build_update_binary(), True),
        ("customize.sh", _build_customize_sh(mode, has_pk, has_settings, has_lib), True),
        ("post-fs-data.sh", POST_FS_DATA_SH, True),
        ("service.sh", SERVICE_SH, True),
        ("action.sh", ACTION_SH, True),
        ("uninstall.sh", UNINSTALL_SH, True),
    ]

    with zipfile.ZipFile(output_zip, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for arcname, content, is_exec in text_entries:
            zf.writestr(_unix_zinfo(arcname, executable=is_exec), content.encode("utf-8"))

        for src_path, arcname in file_mappings:
            zf.write(src_path, arcname=arcname, compress_type=zipfile.ZIP_DEFLATED)

    return output_zip


def main():
    parser = argparse.ArgumentParser(description="Package patched HyperOS files as KernelSU/APatch/Magisk module")
    parser.add_argument("--src", type=Path, required=True, help="Directory containing patched jars/APKs")
    parser.add_argument("--out", type=Path, required=True, help="Output module ZIP file path")
    parser.add_argument("--mode", choices=["both", "spoof", "notif"], default="both")
    parser.add_argument("--id", default=DEFAULT_MODULE_ID)
    parser.add_argument("--name", default=DEFAULT_MODULE_NAME)
    parser.add_argument("--version", default=DEFAULT_MODULE_VERSION)
    parser.add_argument("--version-code", default=DEFAULT_MODULE_VERSION_CODE)
    parser.add_argument("--author", default=DEFAULT_MODULE_AUTHOR)
    args = parser.parse_args()

    out_zip = export_root_module(
        source_dir=args.src.resolve(),
        output_zip=args.out.resolve(),
        mode=args.mode,
        module_id=args.id,
        module_name=args.name,
        version=args.version,
        version_code=args.version_code,
        author=args.author,
        lib_fallback_dir=Path(__file__).resolve().parent / "out",
    )
    print(f"[+] Exported KernelSU/APatch/Magisk module: {out_zip} ({out_zip.stat().st_size / 1024 / 1024:.2f} MB)")


if __name__ == "__main__":
    main()
