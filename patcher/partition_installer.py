#!/usr/bin/env python3
"""Conditional Direct-Partition Installer & TWRP/OrangeFox Flashable ZIP Exporter.

Generates `apply_rom_patches.sh` and `rollback_rom_patches.sh` tailored strictly to
the artifacts and features actually built in a given run:
- Pure-JAR Rootless v2.0 builds touch ONLY the selected JARs/APKs/lib + OAT cleanup
  (zero daemons, zero init.rc, zero SELinux CIL).
- Optional Legacy / Global stacks (`--legacy`, `--with-teesim`, `--with-boot-props`)
  conditionally include their `/system_ext` files, per-feature SELinux fragments,
  dynamic `plat_sepolicy_vers.txt` pre-flight `secilc`, and SHA-256 recomputation.

Also packages `FrameworkForge_<mode>_twrp.zip` for 1-tap TWRP/OrangeFox flashing
with automatic A/B slot detection, RW safety probe, and persistent backup + rollback.
"""

from __future__ import annotations

import os
import re
import shutil
import zipfile
from pathlib import Path

from .teesim_patcher import (
    BOOTPROPS_FS_ENTRIES,
    SELINUX_MARKER_BOOTPROPS,
    SELINUX_MARKER_TEESIM,
    TEESIM_FS_ENTRIES,
)

# Pure-JAR / APK partition mappings:
# artifact_name -> (partition_key, rel_under_partition, uid, gid, mode, secontext, stale_oat_globs)
CORE_ARTIFACT_MAP: dict[str, tuple[str, str, int, int, str, str, tuple[str, ...]]] = {
    "framework.jar": (
        "system",
        "framework/framework.jar",
        0,
        0,
        "0644",
        "u:object_r:system_file:s0",
        (),
    ),
    "services.jar": (
        "system",
        "framework/services.jar",
        0,
        0,
        "0644",
        "u:object_r:system_file:s0",
        (
            "framework/oat/arm64/services.odex",
            "framework/oat/arm64/services.odex.fsv_meta",
            "framework/oat/arm64/services.vdex",
            "framework/oat/arm64/services.vdex.fsv_meta",
            "framework/oat/arm64/services.art",
            "framework/oat/arm64/services.art.fsv_meta",
        ),
    ),
    "libnativespoof.so": (
        "system",
        "lib64/libnativespoof.so",
        0,
        0,
        "0644",
        "u:object_r:system_lib_file:s0",
        (),
    ),
    "miui-services.jar": (
        "system_ext",
        "framework/miui-services.jar",
        0,
        0,
        "0644",
        "u:object_r:system_file:s0",
        (
            "framework/oat/arm64/miui-services.odex",
            "framework/oat/arm64/miui-services.odex.fsv_meta",
            "framework/oat/arm64/miui-services.vdex",
            "framework/oat/arm64/miui-services.vdex.fsv_meta",
            "framework/oat/arm64/miui-services.art",
            "framework/oat/arm64/miui-services.art.fsv_meta",
        ),
    ),
    "Settings.apk": (
        "system_ext",
        "priv-app/Settings/Settings.apk",
        0,
        0,
        "0644",
        "u:object_r:system_file:s0",
        (
            "priv-app/Settings/oat/arm64/Settings.odex",
            "priv-app/Settings/oat/arm64/Settings.vdex",
        ),
    ),
    "PowerKeeper.apk": (
        "system_ext",
        "app/PowerKeeper/PowerKeeper.apk",
        0,
        0,
        "0644",
        "u:object_r:system_file:s0",
        (
            "app/PowerKeeper/oat/arm64/PowerKeeper.odex",
            "app/PowerKeeper/oat/arm64/PowerKeeper.vdex",
        ),
    ),
}

# Artifacts that are newly added (not replaced stock files) and should be deleted on rollback
NEW_CORE_ARTIFACTS = {"libnativespoof.so"}


def _unix_zinfo(arcname: str, executable: bool = False, compress_type: int = zipfile.ZIP_DEFLATED) -> zipfile.ZipInfo:
    zi = zipfile.ZipInfo(arcname)
    mode = 0o100755 if executable else 0o100644
    zi.external_attr = (mode & 0xFFFF) << 16
    zi.compress_type = compress_type
    return zi


def _write_file_stream(zf: zipfile.ZipFile, src_path: Path, arcname: str, executable: bool = False):
    zi = _unix_zinfo(arcname, executable=executable, compress_type=zipfile.ZIP_DEFLATED)
    with src_path.open("rb") as src_f, zf.open(zi, "w") as dst_f:
        shutil.copyfileobj(src_f, dst_f, length=1024 * 1024)


def _partition_needs(
    built_artifacts: set[str],
    enable_teesim: bool,
    enable_boot_props: bool,
) -> tuple[bool, bool, list[str]]:
    core_selected = [name for name in CORE_ARTIFACT_MAP if name in built_artifacts]
    needs_sys = any(CORE_ARTIFACT_MAP[n][0] == "system" for n in core_selected)
    needs_sext = (
        any(CORE_ARTIFACT_MAP[n][0] == "system_ext" for n in core_selected)
        or enable_teesim
        or enable_boot_props
    )
    return needs_sys, needs_sext, core_selected


def _common_shell_helpers() -> str:
    return r"""
log() {
    if [ -n "${FF_OUTFD:-}" ] && [ -e "/proc/self/fd/$FF_OUTFD" ]; then
        printf "ui_print %s\nui_print\n" "$1" >> "/proc/self/fd/$FF_OUTFD" 2>/dev/null || echo "$1"
    else
        echo "$1"
    fi
}

detect_slot() {
    local s=""
    if command -v getprop >/dev/null 2>&1; then
        s="$(getprop ro.boot.slot_suffix 2>/dev/null || true)"
    fi
    if [ -z "$s" ] && [ -r /proc/cmdline ]; then
        s="$(sed -n 's/.*androidboot\.slot_suffix=\([^ ]*\).*/\1/p' /proc/cmdline 2>/dev/null || true)"
    fi
    printf '%s' "$s"
}

detect_sys_dst() {
    if [ -n "$1" ]; then
        printf '%s' "$1"
        return
    fi
    for d in /system_root/system /system/system /system; do
        if [ -d "$d/framework" ]; then
            printf '%s' "$d"
            return
        fi
    done
    mount /system_root 2>/dev/null || mount /system 2>/dev/null || true
    for d in /system_root/system /system/system /system; do
        if [ -d "$d/framework" ]; then
            printf '%s' "$d"
            return
        fi
    done
    printf '%s' "/system"
}

detect_sext_dst() {
    if [ -n "$1" ]; then
        printf '%s' "$1"
        return
    fi
    for d in /system_ext /system_root/system_ext /system/system_ext; do
        if [ -d "$d/etc" ] || [ -d "$d/framework" ]; then
            printf '%s' "$d"
            return
        fi
    done
    mount /system_ext 2>/dev/null || true
    for d in /system_ext /system_root/system_ext /system/system_ext; do
        if [ -d "$d/etc" ] || [ -d "$d/framework" ]; then
            printf '%s' "$d"
            return
        fi
    done
    printf '%s' "/system_ext"
}

ensure_rw() {
    local dir="$1"
    local part="$2"
    local mnt="$dir"
    if [ "$part" = "system" ] && [ "$dir" = "/system_root/system" ]; then
        mnt="/system_root"
    fi
    if touch "$dir/.ff_rw_probe" 2>/dev/null; then
        rm -f "$dir/.ff_rw_probe"
        return 0
    fi
    local slot
    slot="$(detect_slot)"
    for dev in "/dev/block/mapper/${part}${slot}" "/dev/block/mapper/${part}" "/dev/block/by-name/${part}${slot}" "/dev/block/by-name/${part}"; do
        if [ -e "$dev" ]; then
            blockdev --setrw "$dev" 2>/dev/null || true
        fi
    done
    mount -o rw,remount "$mnt" 2>/dev/null || mount -o rw,remount "$dir" 2>/dev/null || true
    if touch "$dir/.ff_rw_probe" 2>/dev/null; then
        rm -f "$dir/.ff_rw_probe"
        return 0
    fi
    log "[ERR] Partition $dir is Read-Only (likely EROFS or shared_blocks)."
    log "[ERR] Use FrameworkForge_*_module.zip (KernelSU/APatch/Magisk) or ROM kitchen instead."
    exit 1
}

backup_file() {
    local dst_root="$1"
    local bk_sub="$2"
    local rel="$3"
    if [ -f "$dst_root/$rel" ] && [ ! -f "$BK/$bk_sub/$rel" ]; then
        mkdir -p "$(dirname "$BK/$bk_sub/$rel")"
        cp -a "$dst_root/$rel" "$BK/$bk_sub/$rel" 2>/dev/null || cp -f "$dst_root/$rel" "$BK/$bk_sub/$rel"
        log "    -> backed up $bk_sub/$rel"
    fi
}
"""


def build_apply_rom_patches_script(
    built_artifacts: set[str],
    label: str,
    enable_keybox_vault: bool = False,
    enable_teesim: bool = False,
    enable_boot_props: bool = False,
    has_merged_selinux: bool = False,
) -> str:
    needs_sys, needs_sext, core_selected = _partition_needs(built_artifacts, enable_teesim, enable_boot_props)
    has_legacy = enable_teesim or enable_boot_props

    # 1. Partition resolution & RW pre-flight (checked BEFORE modifying any file!)
    preflight_lines: list[str] = []
    if needs_sys:
        preflight_lines.extend([
            'SYS_DST="$(detect_sys_dst "$ARG_SYS")"',
            '[ -d "$SYS_DST/framework" ] || { log "[ERR] Target system partition not found: $SYS_DST/framework"; exit 1; }',
            'log "[*] System target     : $SYS_DST"',
        ])
    if needs_sext:
        preflight_lines.extend([
            'SEXT_DST="$(detect_sext_dst "$ARG_SEXT")"',
            '[ -d "$SEXT_DST/etc" ] || [ -d "$SEXT_DST/framework" ] || { log "[ERR] Target system_ext partition not found: $SEXT_DST"; exit 1; }',
            'log "[*] System_ext target : $SEXT_DST"',
        ])

    # Pre-flight secilc (ONLY when legacy SELinux is merged!)
    secilc_block = ""
    if has_legacy and has_merged_selinux:
        secilc_block = r"""
if [ -x /system/bin/secilc ] && [ -f /system/etc/selinux/plat_sepolicy.cil ] && [ -f /vendor/etc/selinux/vendor_sepolicy.cil ]; then
    SEPOL_VER="31.0"
    if [ -r /vendor/etc/selinux/plat_sepolicy_vers.txt ]; then
        V_READ="$(tr -d ' \r\n' < /vendor/etc/selinux/plat_sepolicy_vers.txt 2>/dev/null || true)"
        [ -n "$V_READ" ] && SEPOL_VER="$V_READ"
    fi
    if [ -f "/system/etc/selinux/mapping/${SEPOL_VER}.cil" ] && [ -f "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.cil" ]; then
        log "[*] Verifying merged SELinux CIL with secilc (vers=$SEPOL_VER)..."
        /system/bin/secilc -m -M true -G -N -c 30 \
          /system/etc/selinux/plat_sepolicy.cil \
          "/system/etc/selinux/mapping/${SEPOL_VER}.cil" \
          "/system/etc/selinux/mapping/${SEPOL_VER}.compat.cil" \
          "$SEXT_SRC/etc/selinux/system_ext_sepolicy.cil" \
          "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.cil" \
          "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.compat.cil" \
          /product/etc/selinux/product_sepolicy.cil \
          "/product/etc/selinux/mapping/${SEPOL_VER}.cil" \
          /vendor/etc/selinux/vendor_sepolicy.cil \
          /vendor/etc/selinux/plat_pub_versioned.cil \
          -o /dev/null -f /dev/null
        log "    -> secilc OK"
    fi
fi
"""

    # Verify required source payloads exist before mounting RW
    src_checks: list[str] = []
    for name in core_selected:
        src_checks.append(f'[ -f "$SRC/{name}" ] || {{ log "[ERR] Missing built artifact: $SRC/{name}"; exit 1; }}')
    if has_legacy:
        src_checks.append('[ -d "$SEXT_SRC" ] || { log "[ERR] Missing staged legacy overlay: $SEXT_SRC"; exit 1; }')

    rw_checks: list[str] = []
    if needs_sys:
        rw_checks.append('ensure_rw "$SYS_DST" "system"')
    if needs_sext:
        rw_checks.append('ensure_rw "$SEXT_DST" "system_ext"')

    # 2. Backup + Copy + Perms + Chcon + OAT cleanup lines
    backup_lines: list[str] = []
    copy_lines: list[str] = []
    perm_lines: list[str] = []
    chcon_lines: list[str] = []
    oat_clean_lines: list[str] = []

    for name in core_selected:
        part, rel, uid, gid, mode, secontext, stale_oats = CORE_ARTIFACT_MAP[name]
        dst_var = "$SYS_DST" if part == "system" else "$SEXT_DST"
        if name not in NEW_CORE_ARTIFACTS:
            backup_lines.append(f'backup_file "{dst_var}" "{part}" "{rel}"')
        for oat_rel in stale_oats:
            backup_lines.append(f'backup_file "{dst_var}" "{part}" "{oat_rel}"')
            oat_clean_lines.append(f'rm -f "{dst_var}/{oat_rel}"')
        copy_lines.append(f'mkdir -p "$(dirname "{dst_var}/{rel}")" && cp -f "$SRC/{name}" "{dst_var}/{rel}"')
        perm_lines.append(f'chown {uid}:{gid} "{dst_var}/{rel}" && chmod {mode} "{dst_var}/{rel}"')
        chcon_lines.append(f'chcon {secontext} "{dst_var}/{rel}" 2>/dev/null || true')

    if "Settings.apk" in core_selected:
        oat_clean_lines.append('rm -rf "$SEXT_DST/priv-app/Settings/oat"')
    if "PowerKeeper.apk" in core_selected:
        oat_clean_lines.append('rm -rf "$SEXT_DST/app/PowerKeeper/oat"')

    # Legacy optional overlays (`teesim` / `boot-props`)
    if has_legacy:
        if enable_boot_props:
            backup_lines.append('backup_file "$SEXT_DST" "system_ext" "etc/init/init.secureboot.rc"')
        for sel_rel in (
            "etc/selinux/system_ext_file_contexts",
            "etc/selinux/system_ext_sepolicy.cil",
            "etc/selinux/system_ext_sepolicy_and_mapping.sha256",
        ):
            backup_lines.append(f'backup_file "$SEXT_DST" "system_ext" "{sel_rel}"')

        legacy_entries = list(TEESIM_FS_ENTRIES if enable_teesim else ()) + list(BOOTPROPS_FS_ENTRIES if enable_boot_props else ())
        for rel, uid, gid, mode, secontext, is_dir in legacy_entries:
            if is_dir:
                copy_lines.append(f'mkdir -p "$SEXT_DST/{rel}"')
            else:
                copy_lines.append(f'mkdir -p "$(dirname "$SEXT_DST/{rel}")" && cp -f "$SEXT_SRC/{rel}" "$SEXT_DST/{rel}"')
            perm_lines.append(f'chown {uid}:{gid} "$SEXT_DST/{rel}" && chmod {mode} "$SEXT_DST/{rel}"')
            if secontext in ("u:object_r:teesim_exec:s0", "u:object_r:bootprops_spoof_exec:s0"):
                chcon_lines.append(
                    f'chcon {secontext} "$SEXT_DST/{rel}" 2>/dev/null || chcon u:object_r:system_file:s0 "$SEXT_DST/{rel}" 2>/dev/null || true'
                )
            else:
                chcon_lines.append(f'chcon {secontext} "$SEXT_DST/{rel}" 2>/dev/null || true')

        if has_merged_selinux:
            for rel, ctx in [
                ("etc/selinux/system_ext_file_contexts", "u:object_r:file_contexts_file:s0"),
                ("etc/selinux/system_ext_sepolicy.cil", "u:object_r:sepolicy_file:s0"),
                ("etc/selinux/system_ext_sepolicy_and_mapping.sha256", "u:object_r:sepolicy_file:s0"),
            ]:
                copy_lines.append(f'[ -f "$SEXT_SRC/{rel}" ] && cp -f "$SEXT_SRC/{rel}" "$SEXT_DST/{rel}"')
                perm_lines.append(f'[ -f "$SEXT_DST/{rel}" ] && chown 0:0 "$SEXT_DST/{rel}" && chmod 0644 "$SEXT_DST/{rel}"')
                chcon_lines.append(f'[ -f "$SEXT_DST/{rel}" ] && chcon {ctx} "$SEXT_DST/{rel}" 2>/dev/null || true')
        else:
            # Independent per-feature fragment merges (fixes marker shadowing when adding features later)
            frag_specs: list[tuple[str, str]] = []
            if enable_teesim:
                frag_specs.append(("teesim", SELINUX_MARKER_TEESIM))
            if enable_boot_props:
                frag_specs.append(("bootprops", SELINUX_MARKER_BOOTPROPS))
            for fkey, marker in frag_specs:
                copy_lines.extend([
                    f'if [ -f "$SEXT_SRC/etc/selinux/{fkey}_file_contexts.fragment" ] && [ -f "$SEXT_DST/etc/selinux/system_ext_file_contexts" ]; then',
                    f'    grep -qF "{marker}" "$SEXT_DST/etc/selinux/system_ext_file_contexts" || {{ printf "\\n" >> "$SEXT_DST/etc/selinux/system_ext_file_contexts"; cat "$SEXT_SRC/etc/selinux/{fkey}_file_contexts.fragment" >> "$SEXT_DST/etc/selinux/system_ext_file_contexts"; }}',
                    'fi',
                    f'if [ -f "$SEXT_SRC/etc/selinux/{fkey}_sepolicy.cil.fragment" ] && [ -f "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil" ]; then',
                    f'    grep -qF "{marker}" "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil" || {{ printf "\\n" >> "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil"; cat "$SEXT_SRC/etc/selinux/{fkey}_sepolicy.cil.fragment" >> "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil"; }}',
                    'fi',
                ])
            # Recompute system_ext_sepolicy_and_mapping.sha256 if sha256sum is available
            copy_lines.append(r"""if command -v sha256sum >/dev/null 2>&1 && [ -f "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil" ] && [ -d "$SEXT_DST/etc/selinux/mapping" ]; then
    SEPOL_VER="31.0"
    if [ -r /vendor/etc/selinux/plat_sepolicy_vers.txt ]; then
        V_READ="$(tr -d ' \r\n' < /vendor/etc/selinux/plat_sepolicy_vers.txt 2>/dev/null || true)"
        [ -n "$V_READ" ] && SEPOL_VER="$V_READ"
    fi
    {
        cat "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil"
        [ -f "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.cil" ] && cat "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.cil"
        [ -f "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.compat.cil" ] && cat "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.compat.cil"
    } | sha256sum | awk '{print $1}' > "$SEXT_DST/etc/selinux/system_ext_sepolicy_and_mapping.sha256"
fi""")
            for rel, ctx in [
                ("etc/selinux/system_ext_file_contexts", "u:object_r:file_contexts_file:s0"),
                ("etc/selinux/system_ext_sepolicy.cil", "u:object_r:sepolicy_file:s0"),
                ("etc/selinux/system_ext_sepolicy_and_mapping.sha256", "u:object_r:sepolicy_file:s0"),
            ]:
                perm_lines.append(f'[ -f "$SEXT_DST/{rel}" ] && chown 0:0 "$SEXT_DST/{rel}" && chmod 0644 "$SEXT_DST/{rel}"')
                chcon_lines.append(f'[ -f "$SEXT_DST/{rel}" ] && chcon {ctx} "$SEXT_DST/{rel}" 2>/dev/null || true')

    # 3. Runtime /data setup block (ONLY executed on live device / TWRP, skipped for offline kitchen dirs!)
    data_lines: list[str] = []
    if core_selected:
        cache_targets = []
        if "framework.jar" in core_selected:
            cache_targets.append("/data/dalvik-cache/arm64/*framework*")
        if "services.jar" in core_selected or "miui-services.jar" in core_selected:
            cache_targets.append("/data/dalvik-cache/arm64/*services*")
        if "Settings.apk" in core_selected:
            cache_targets.append("/data/dalvik-cache/arm64/*Settings*")
        if "PowerKeeper.apk" in core_selected:
            cache_targets.append("/data/dalvik-cache/arm64/*PowerKeeper*")
        if "Settings.apk" in core_selected or "PowerKeeper.apk" in core_selected:
            data_lines.append('    rm -rf /data/system/package_cache/* 2>/dev/null || true')
        if cache_targets:
            data_lines.append(f'    rm -rf {" ".join(cache_targets)} 2>/dev/null || true')

    if enable_teesim:
        data_lines.append(r"""    if [ -d /data/system ]; then
        mkdir -p /data/system/teesim/logs /data/system/teesim/persistent_keys
        chown 0:0 /data/system/teesim /data/system/teesim/logs /data/system/teesim/persistent_keys
        chmod 0755 /data/system/teesim /data/system/teesim/logs
        chmod 0700 /data/system/teesim/persistent_keys

        if [ ! -s /data/system/keybox.xml ] && [ -s /data/adb/tricky_store/keybox.xml ]; then
            cp -f /data/adb/tricky_store/keybox.xml /data/system/keybox.xml
            chown 1000:1000 /data/system/keybox.xml
            chmod 0640 /data/system/keybox.xml
            chcon u:object_r:system_data_file:s0 /data/system/keybox.xml 2>/dev/null || true
            rm -f /data/local/tmp/keybox.xml
            cp -f /data/system/keybox.xml /data/system/teesim/keybox.xml
            chown 0:0 /data/system/teesim/keybox.xml
            chmod 0600 /data/system/teesim/keybox.xml
            log "    -> migrated keybox to /data/system/keybox.xml & /data/system/teesim/keybox.xml"
        fi

        if [ ! -s /data/system/teesim/target.txt ] && [ -f "$SEXT_SRC/etc/teesim/default_target.txt" ]; then
            cp -f "$SEXT_SRC/etc/teesim/default_target.txt" /data/system/teesim/target.txt && chmod 0644 /data/system/teesim/target.txt
        fi
        if [ ! -s /data/system/teesim/security_patch.txt ] && [ -f "$SEXT_SRC/etc/teesim/default_security_patch.txt" ]; then
            cp -f "$SEXT_SRC/etc/teesim/default_security_patch.txt" /data/system/teesim/security_patch.txt && chmod 0644 /data/system/teesim/security_patch.txt
        fi

        for binf in boot_hash.bin boot_key.bin hbk; do
            if [ ! -f "/data/system/teesim/$binf" ] && [ -f "/data/adb/tricky_store/$binf" ]; then
                cp -f "/data/adb/tricky_store/$binf" "/data/system/teesim/$binf"
                chmod 0600 "/data/system/teesim/$binf"
            fi
        done
        if [ -d /data/adb/tricky_store/persistent_keys ]; then
            cp -af /data/adb/tricky_store/persistent_keys/. /data/system/teesim/persistent_keys/ 2>/dev/null || true
        fi
    fi
    if [ -d /data/adb/modules/tricky_store ]; then
        touch /data/adb/modules/tricky_store/disable 2>/dev/null || true
        log "    -> disabled conflicting /data/adb/modules/tricky_store"
    fi""")
    elif enable_keybox_vault:
        data_lines.append(r"""    if [ -d /data/system ]; then
        if [ ! -s /data/system/keybox.xml ] && [ -s /data/adb/tricky_store/keybox.xml ]; then
            cp -f /data/adb/tricky_store/keybox.xml /data/system/keybox.xml
            chown 1000:1000 /data/system/keybox.xml
            chmod 0600 /data/system/keybox.xml
            chcon u:object_r:system_data_file:s0 /data/system/keybox.xml 2>/dev/null || true
            rm -f /data/local/tmp/keybox.xml
            log "    -> migrated existing keybox to /data/system/keybox.xml (0600 KeyboxVault)"
        elif [ -s /data/system/keybox.xml ]; then
            chown 1000:1000 /data/system/keybox.xml 2>/dev/null || true
            chmod 0600 /data/system/keybox.xml 2>/dev/null || true
            rm -f /data/local/tmp/keybox.xml 2>/dev/null || true
        fi
    fi
    if [ -d /data/adb/modules/tricky_store ]; then
        touch /data/adb/modules/tricky_store/disable 2>/dev/null || true
        log "    -> disabled conflicting /data/adb/modules/tricky_store (handled by KeyboxVault)"
    fi""")

    data_block = ""
    if data_lines:
        joined_data = "\n".join(data_lines)
        data_block = f"""
if [ "$IS_DEVICE_TARGET" = "1" ]; then
    log "[*] Cleaning caches & applying runtime data setup..."
{joined_data}
fi
"""

    oat_block = ""
    if oat_clean_lines:
        oat_block = "\nlog \"[*] Removing stale OAT/VDEX caches for replaced components...\"\n" + "\n".join(oat_clean_lines) + "\n"

    backup_block = ""
    if backup_lines:
        backup_block = "\nlog \"[*] Backing up original files to $BK ...\"\nmkdir -p \"$BK\"\n" + "\n".join(backup_lines) + "\n"

    arg_parse_block = (
        'ARG_SYS="${1:-}"\nARG_SEXT="${2:-}"'
        if needs_sys
        else 'ARG_SYS=""\nARG_SEXT="${2:-${1:-}}"'
    )
    offline_perm_lines = [re.sub(r'chown\s+\S+\s+"[^"]+"\s*&&\s*', "", ln) for ln in perm_lines]

    return f"""#!/system/bin/sh
# FrameworkForge Direct-Partition Installer [{label}]
# Usage:
#   TWRP / OrangeFox Recovery (recommended): sh apply_rom_patches.sh
#   Custom / ROM kitchen directories:        sh apply_rom_patches.sh <system_dir> <system_ext_dir>
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="${{FF_SRC_DIR:-$SCRIPT_DIR}}"
SEXT_SRC="$SRC/system_ext"
BK="${{FF_BACKUP_DIR:-$SCRIPT_DIR/backup_original}}"
{arg_parse_block}

IS_DEVICE_TARGET="1"
if [ -n "$ARG_SYS" ] || [ -n "$ARG_SEXT" ]; then
    case "${{ARG_SYS:-$ARG_SEXT}}" in
        /system*|/system_root*) IS_DEVICE_TARGET="1" ;;
        *) IS_DEVICE_TARGET="0" ;;
    esac
fi
[ "${{FF_OFFLINE:-0}}" = "1" ] && IS_DEVICE_TARGET="0"
{_common_shell_helpers()}
log "============================================="
log " FrameworkForge Direct-Partition Installer"
log " Features: {label}"
log "============================================="

{chr(10).join(src_checks)}
{chr(10).join(preflight_lines)}
{secilc_block}
log "[*] Checking partition RW access..."
{chr(10).join(rw_checks)}
{backup_block}
log "[*] Installing patched files..."
{chr(10).join(copy_lines)}
{oat_block}
if [ "$IS_DEVICE_TARGET" = "1" ]; then
    log "[*] Applying ownership and permissions..."
{chr(10).join('    ' + ln for ln in perm_lines)}
    if command -v chcon >/dev/null 2>&1; then
        log "[*] Applying SELinux file contexts..."
{chr(10).join('        ' + ln for ln in chcon_lines)}
    fi
else
    log "[*] Applying file permissions (offline target)..."
{chr(10).join('    ' + ln for ln in offline_perm_lines)}
fi
{data_block}
sync 2>/dev/null || true
log "[+] Applied [{label}] successfully. Reboot to activate."
"""


def build_rollback_rom_patches_script(
    built_artifacts: set[str],
    label: str,
    enable_keybox_vault: bool = False,
    enable_teesim: bool = False,
    enable_boot_props: bool = False,
) -> str:
    needs_sys, needs_sext, core_selected = _partition_needs(built_artifacts, enable_teesim, enable_boot_props)
    has_legacy = enable_teesim or enable_boot_props

    preflight_lines: list[str] = []
    rw_checks: list[str] = []
    if needs_sys:
        preflight_lines.append('SYS_DST="$(detect_sys_dst "$ARG_SYS")"')
        preflight_lines.append('[ -d "$SYS_DST/framework" ] || { log "[ERR] Target system partition not found: $SYS_DST/framework"; exit 1; }')
        rw_checks.append('ensure_rw "$SYS_DST" "system"')
    if needs_sext:
        preflight_lines.append('SEXT_DST="$(detect_sext_dst "$ARG_SEXT")"')
        preflight_lines.append('[ -d "$SEXT_DST/etc" ] || [ -d "$SEXT_DST/framework" ] || { log "[ERR] Target system_ext partition not found: $SEXT_DST"; exit 1; }')
        rw_checks.append('ensure_rw "$SEXT_DST" "system_ext"')

    rm_lines: list[str] = []
    restore_lines: list[str] = []

    for name in core_selected:
        part, rel, uid, gid, mode, secontext, stale_oats = CORE_ARTIFACT_MAP[name]
        dst_var = "$SYS_DST" if part == "system" else "$SEXT_DST"
        if name in NEW_CORE_ARTIFACTS:
            rm_lines.append(f'rm -f "{dst_var}/{rel}"')
        else:
            restore_lines.append(f'restore_file "{dst_var}" "{part}" "{rel}" {uid} {gid} {mode} "{secontext}"')
        for oat_rel in stale_oats:
            restore_lines.append(f'restore_file "{dst_var}" "{part}" "{oat_rel}" 0 0 0644 "u:object_r:system_file:s0"')

    if enable_teesim:
        rm_lines.extend([
            'rm -rf "$SEXT_DST/etc/teesim"',
            'rm -f "$SEXT_DST/lib64/libcertgen.so" "$SEXT_DST/etc/init/init.teesim.rc"',
        ])
    if enable_boot_props:
        rm_lines.append('rm -f "$SEXT_DST/bin/resetprop" "$SEXT_DST/bin/bootprops_spoof.sh" "$SEXT_DST/etc/init/init.bootprops.rc"')
        restore_lines.append('restore_file "$SEXT_DST" "system_ext" "etc/init/init.secureboot.rc" 0 0 0644 "u:object_r:system_file:s0"')

    if has_legacy:
        restore_lines.extend([
            'restore_file "$SEXT_DST" "system_ext" "etc/selinux/system_ext_file_contexts" 0 0 0644 "u:object_r:file_contexts_file:s0"',
            'restore_file "$SEXT_DST" "system_ext" "etc/selinux/system_ext_sepolicy.cil" 0 0 0644 "u:object_r:sepolicy_file:s0"',
            'restore_file "$SEXT_DST" "system_ext" "etc/selinux/system_ext_sepolicy_and_mapping.sha256" 0 0 0644 "u:object_r:sepolicy_file:s0"',
        ])

    data_cleanup = ""
    cleanup_cmds: list[str] = []
    if core_selected:
        if "Settings.apk" in core_selected or "PowerKeeper.apk" in core_selected:
            cleanup_cmds.append('    rm -rf /data/system/package_cache/* 2>/dev/null || true')
        cleanup_cmds.append('    rm -rf /data/dalvik-cache/arm64/*framework* /data/dalvik-cache/arm64/*services* /data/dalvik-cache/arm64/*Settings* /data/dalvik-cache/arm64/*PowerKeeper* 2>/dev/null || true')
    if enable_teesim or enable_keybox_vault:
        cleanup_cmds.append('    rm -f /data/adb/modules/tricky_store/disable 2>/dev/null || true')
    if cleanup_cmds:
        data_cleanup = f"""
if [ "$IS_DEVICE_TARGET" = "1" ]; then
{chr(10).join(cleanup_cmds)}
fi
"""

    rm_block = ("\nlog \"[*] Removing added files...\"\n" + "\n".join(rm_lines) + "\n") if rm_lines else ""
    restore_block = ("\nlog \"[*] Restoring backed-up original files from $BK ...\"\n" + "\n".join(restore_lines) + "\n") if restore_lines else ""

    arg_parse_block = (
        'ARG_SYS="${1:-}"\nARG_SEXT="${2:-}"'
        if needs_sys
        else 'ARG_SYS=""\nARG_SEXT="${2:-${1:-}}"'
    )

    return f"""#!/system/bin/sh
# FrameworkForge Direct-Partition Rollback [{label}]
# Usage:
#   TWRP / OrangeFox Recovery: sh rollback_rom_patches.sh
#   Custom directories:        sh rollback_rom_patches.sh <system_dir> <system_ext_dir>
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BK="${{FF_BACKUP_DIR:-$SCRIPT_DIR/backup_original}}"
{arg_parse_block}

IS_DEVICE_TARGET="1"
if [ -n "$ARG_SYS" ] || [ -n "$ARG_SEXT" ]; then
    case "${{ARG_SYS:-$ARG_SEXT}}" in
        /system*|/system_root*) IS_DEVICE_TARGET="1" ;;
        *) IS_DEVICE_TARGET="0" ;;
    esac
fi
[ "${{FF_OFFLINE:-0}}" = "1" ] && IS_DEVICE_TARGET="0"
{_common_shell_helpers()}
restore_file() {{
    local dst_root="$1"
    local bk_sub="$2"
    local rel="$3"
    local uid="$4"
    local gid="$5"
    local mode="$6"
    local ctx="$7"
    if [ -f "$BK/$bk_sub/$rel" ]; then
        mkdir -p "$(dirname "$dst_root/$rel")"
        cp -f "$BK/$bk_sub/$rel" "$dst_root/$rel"
        if [ "$IS_DEVICE_TARGET" = "1" ]; then
            chown "$uid:$gid" "$dst_root/$rel" 2>/dev/null || true
            chmod "$mode" "$dst_root/$rel"
            command -v chcon >/dev/null 2>&1 && chcon "$ctx" "$dst_root/$rel" 2>/dev/null || true
        else
            chmod "$mode" "$dst_root/$rel"
        fi
        log "    -> restored $bk_sub/$rel"
    fi
}}

log "============================================="
log " FrameworkForge Direct-Partition Rollback"
log " Features: {label}"
log "============================================="

{chr(10).join(preflight_lines)}
{chr(10).join(rw_checks)}
{rm_block}{restore_block}{data_cleanup}
sync 2>/dev/null || true
log "[+] Rollback complete. Reboot to restore original ROM state."
"""


def generate_partition_scripts(
    out_dir: Path,
    built_artifacts: set[str],
    label: str,
    enable_keybox_vault: bool = False,
    enable_teesim: bool = False,
    enable_boot_props: bool = False,
    has_merged_selinux: bool = False,
) -> tuple[Path, Path]:
    out_dir.mkdir(parents=True, exist_ok=True)
    apply_sh = out_dir / "apply_rom_patches.sh"
    rollback_sh = out_dir / "rollback_rom_patches.sh"

    apply_sh.write_text(
        build_apply_rom_patches_script(
            built_artifacts=built_artifacts,
            label=label,
            enable_keybox_vault=enable_keybox_vault,
            enable_teesim=enable_teesim,
            enable_boot_props=enable_boot_props,
            has_merged_selinux=has_merged_selinux,
        ),
        encoding="utf-8",
    )
    os.chmod(apply_sh, 0o755)

    rollback_sh.write_text(
        build_rollback_rom_patches_script(
            built_artifacts=built_artifacts,
            label=label,
            enable_keybox_vault=enable_keybox_vault,
            enable_teesim=enable_teesim,
            enable_boot_props=enable_boot_props,
        ),
        encoding="utf-8",
    )
    os.chmod(rollback_sh, 0o755)
    return apply_sh, rollback_sh


def _build_twrp_update_binary(label: str, version: str) -> str:
    return f"""#!/sbin/sh
# FrameworkForge TWRP / OrangeFox Flashable Recovery Installer [{label}] ({version})
set -e

OUTFD="$2"
ZIPFILE="$3"
TMPDIR="/tmp/frameworkforge_twrp"

ui_print() {{
    if [ -n "$OUTFD" ] && [ -e "/proc/self/fd/$OUTFD" ]; then
        printf "ui_print %s\\nui_print\\n" "$1" >> "/proc/self/fd/$OUTFD" 2>/dev/null || echo "$1"
    else
        echo "$1"
    fi
}}

ui_print "============================================="
ui_print " FrameworkForge Recovery Installer ({version})"
ui_print " Features: {label}"
ui_print "============================================="

rm -rf "$TMPDIR"
mkdir -p "$TMPDIR"

ui_print "[*] Extracting payload..."
unzip -oq "$ZIPFILE" -d "$TMPDIR"
chmod 0755 "$TMPDIR/apply_rom_patches.sh" "$TMPDIR/rollback_rom_patches.sh"

# Choose persistent backup directory for easy rollback later
mount /data 2>/dev/null || true
if [ -d /data/media/0 ]; then
    BK_ROOT="/data/media/0/FrameworkForge_backup"
elif [ -d /data/local ]; then
    BK_ROOT="/data/local/FrameworkForge_backup"
else
    BK_ROOT="$TMPDIR/backup_original"
fi
mkdir -p "$BK_ROOT"
cp -f "$TMPDIR/rollback_rom_patches.sh" "$BK_ROOT/rollback_rom_patches.sh" 2>/dev/null || true
chmod 0755 "$BK_ROOT/rollback_rom_patches.sh" 2>/dev/null || true

export FF_OUTFD="$OUTFD"
export FF_SRC_DIR="$TMPDIR/payload"
export FF_BACKUP_DIR="$BK_ROOT/backup_original"

sh "$TMPDIR/apply_rom_patches.sh"

ui_print "[i] Backup & rollback script saved at:"
ui_print "    $BK_ROOT/rollback_rom_patches.sh"
rm -rf "$TMPDIR"
exit 0
"""


def export_twrp_zip(
    source_dir: Path,
    output_zip: Path,
    built_artifacts: set[str],
    label: str,
    version: str = "v2.0.0",
    enable_keybox_vault: bool = False,
    enable_teesim: bool = False,
    enable_boot_props: bool = False,
    has_merged_selinux: bool = False,
    lib_fallback_dir: Path | None = None,
) -> Path:
    """Package built artifacts + conditional apply/rollback scripts into a flashable TWRP/OrangeFox ZIP."""
    _, _, core_selected = _partition_needs(built_artifacts, enable_teesim, enable_boot_props)
    has_legacy = enable_teesim or enable_boot_props

    file_mappings: list[tuple[Path, str, bool]] = []
    for name in core_selected:
        src = source_dir / name
        if not src.is_file() and name == "libnativespoof.so" and lib_fallback_dir is not None:
            src = lib_fallback_dir / name
        if not src.is_file():
            raise FileNotFoundError(f"Missing artifact for TWRP ZIP: {source_dir / name}")
        file_mappings.append((src, f"payload/{name}", False))

    if has_legacy:
        sext_dir = source_dir / "system_ext"
        if not sext_dir.is_dir():
            raise FileNotFoundError(f"Missing staged legacy overlay for TWRP ZIP: {sext_dir}")
        for root, _, files in os.walk(sext_dir):
            for fname in sorted(files):
                fpath = Path(root) / fname
                rel = fpath.relative_to(sext_dir).as_posix()
                is_exec = os.access(fpath, os.X_OK)
                file_mappings.append((fpath, f"payload/system_ext/{rel}", is_exec))

    if not file_mappings:
        raise FileNotFoundError(f"No built artifacts found in {source_dir} to package into TWRP ZIP.")

    apply_content = build_apply_rom_patches_script(
        built_artifacts=built_artifacts,
        label=label,
        enable_keybox_vault=enable_keybox_vault,
        enable_teesim=enable_teesim,
        enable_boot_props=enable_boot_props,
        has_merged_selinux=has_merged_selinux,
    )
    rollback_content = build_rollback_rom_patches_script(
        built_artifacts=built_artifacts,
        label=label,
        enable_keybox_vault=enable_keybox_vault,
        enable_teesim=enable_teesim,
        enable_boot_props=enable_boot_props,
    )
    update_bin = _build_twrp_update_binary(label=label, version=version)

    output_zip.parent.mkdir(parents=True, exist_ok=True)
    if output_zip.exists():
        output_zip.unlink()

    with zipfile.ZipFile(output_zip, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=1) as zf:
        zf.writestr(_unix_zinfo("META-INF/com/google/android/updater-script", executable=False), b"# FrameworkForge TWRP/OrangeFox Recovery Installer\n")
        zf.writestr(_unix_zinfo("META-INF/com/google/android/update-binary", executable=True), update_bin.encode("utf-8"))
        zf.writestr(_unix_zinfo("apply_rom_patches.sh", executable=True), apply_content.encode("utf-8"))
        zf.writestr(_unix_zinfo("rollback_rom_patches.sh", executable=True), rollback_content.encode("utf-8"))
        for src_path, arcname, is_exec in file_mappings:
            _write_file_stream(zf, src_path, arcname, executable=is_exec)

    return output_zip
