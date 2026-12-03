#!/usr/bin/env python3
"""Conditional Direct-Partition Installer & TWRP/OrangeFox Flashable ZIP Exporter.

Generates `apply_rom_patches.sh` and `rollback_rom_patches.sh` tailored strictly to
the artifacts and features actually built in a given run:
- Pure-JAR Rootless builds touch ONLY the selected JARs/APKs/lib + OAT cleanup
  (zero daemons, zero init.rc, zero SELinux CIL).
- Native Attestation / Global BootProps stack (`--native`, alias `--legacy`, `--with-teesim`, `--with-boot-props`)
  conditionally includes its `/system_ext` files, per-feature SELinux fragments,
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
export PATH="/sbin:/system/bin:/system/xbin:/vendor/bin:/bin:/usr/bin:${PATH:-}"

log() {
    if [ -n "${FF_OUTFD:-}" ] && [ -e "/proc/self/fd/$FF_OUTFD" ]; then
        printf "ui_print %s\nui_print\n" "$1" >> "/proc/self/fd/$FF_OUTFD" 2>/dev/null || echo "$1"
    else
        echo "$1"
    fi
}

has_chcon() {
    command -v chcon >/dev/null 2>&1 && return 0
    command -v toybox >/dev/null 2>&1 && toybox chcon --help >/dev/null 2>&1 && return 0
    return 1
}

run_chcon() {
    if command -v chcon >/dev/null 2>&1; then
        chcon "$@"
    elif command -v toybox >/dev/null 2>&1; then
        toybox chcon "$@"
    else
        return 127
    fi
}

run_blockdev_setrw() {
    local dev="$1"
    if command -v blockdev >/dev/null 2>&1; then
        blockdev --setrw "$dev" 2>/dev/null && return 0
    fi
    if command -v toybox >/dev/null 2>&1; then
        toybox blockdev --setrw "$dev" 2>/dev/null && return 0
    fi
    if command -v busybox >/dev/null 2>&1; then
        busybox blockdev --setrw "$dev" 2>/dev/null && return 0
    fi
    return 1
}

sha256_stdin() {
    local out=""
    if command -v sha256sum >/dev/null 2>&1; then
        out="$(sha256sum 2>/dev/null || true)"
    elif command -v toybox >/dev/null 2>&1; then
        out="$(toybox sha256sum 2>/dev/null || true)"
    elif command -v busybox >/dev/null 2>&1; then
        out="$(busybox sha256sum 2>/dev/null || true)"
    fi
    set -- $out
    printf '%s' "${1:-}"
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

find_part_block() {
    local part="$1"
    local slot="${2:-$(detect_slot)}"
    local fstab_dev=""
    local cand=""
    if [ -r /etc/recovery.fstab ]; then
        fstab_dev="$(grep -v '^[[:space:]]*#' /etc/recovery.fstab 2>/dev/null | grep "[[:blank:]]/${part}[[:blank:]]" | tail -n1 | tr -s '[:blank:]' ' ' | cut -d' ' -f1 || true)"
        if [ -z "$fstab_dev" ] && [ "$part" = "system" ]; then
            fstab_dev="$(grep -v '^[[:space:]]*#' /etc/recovery.fstab 2>/dev/null | grep "[[:blank:]]/system_root[[:blank:]]" | tail -n1 | tr -s '[:blank:]' ' ' | cut -d' ' -f1 || true)"
        fi
        if [ -z "$fstab_dev" ] && [ "$part" = "system" ]; then
            fstab_dev="$(grep -v '^[[:space:]]*#' /etc/recovery.fstab 2>/dev/null | grep "[[:blank:]]/[[:blank:]]" | tail -n1 | tr -s '[:blank:]' ' ' | cut -d' ' -f1 || true)"
        fi
    fi

    for cand in \
        "/dev/block/mapper/${part}${slot}" \
        "/dev/block/mapper/${part}" \
        "/dev/block/bootdevice/by-name/${part}${slot}" \
        "/dev/block/bootdevice/by-name/${part}" \
        "/dev/block/by-name/${part}${slot}" \
        "/dev/block/by-name/${part}"; do
        if [ -b "$cand" ]; then
            printf '%s' "$cand"
            return 0
        fi
    done

    if [ -n "$fstab_dev" ]; then
        for cand in \
            "/dev/block/mapper/${fstab_dev}${slot}" \
            "/dev/block/mapper/${fstab_dev}" \
            "${fstab_dev}${slot}" \
            "${fstab_dev}"; do
            if [ -b "$cand" ]; then
                printf '%s' "$cand"
                return 0
            fi
        done
    fi
    return 1
}

detect_sys_dst() {
    if [ -n "$1" ]; then
        printf '%s' "$1"
        return
    fi
    for d in /system_root/system /mnt/system/system /system/system /system /mnt/system; do
        if [ -d "$d/framework" ]; then
            printf '%s' "$d"
            return
        fi
    done
    mount /system_root 2>/dev/null || mount /mnt/system 2>/dev/null || mount /system 2>/dev/null || true
    for d in /system_root/system /mnt/system/system /system/system /system /mnt/system; do
        if [ -d "$d/framework" ]; then
            printf '%s' "$d"
            return
        fi
    done
    # Direct dynamic/legacy block mount fallback (needed on modern TWRP/OFox like onyx)
    local blk=""
    blk="$(find_part_block "system" "$(detect_slot)" || true)"
    if [ -n "$blk" ]; then
        run_blockdev_setrw "$blk" || true
        mkdir -p /mnt/system 2>/dev/null || true
        mount -o rw "$blk" /mnt/system 2>/dev/null || mount -o ro "$blk" /mnt/system 2>/dev/null || true
        for d in /mnt/system/system /mnt/system; do
            if [ -d "$d/framework" ]; then
                printf '%s' "$d"
                return
            fi
        done
    fi
    printf '%s' "/system"
}

detect_sext_dst() {
    if [ -n "$1" ]; then
        printf '%s' "$1"
        return
    fi
    for d in /system_ext /mnt/system_ext /system_root/system/system_ext /mnt/system/system/system_ext /system_root/system_ext /mnt/system/system_ext /system/system_ext; do
        if [ -d "$d/etc" ] || [ -d "$d/framework" ]; then
            printf '%s' "$d"
            return
        fi
    done
    mount /system_ext 2>/dev/null || true
    for d in /system_ext /mnt/system_ext; do
        if [ -d "$d/etc" ] || [ -d "$d/framework" ]; then
            printf '%s' "$d"
            return
        fi
    done
    # Direct dynamic/legacy block mount fallback (skip if system_ext is symlinked inside system)
    if [ ! -L /mnt/system/system_ext ] && [ ! -L /system_root/system_ext ]; then
        local blk=""
        blk="$(find_part_block "system_ext" "$(detect_slot)" || true)"
        if [ -n "$blk" ]; then
            run_blockdev_setrw "$blk" || true
            mkdir -p /system_ext 2>/dev/null || true
            mount -o rw "$blk" /system_ext 2>/dev/null || mount -o ro "$blk" /system_ext 2>/dev/null || true
            if [ -d /system_ext/etc ] || [ -d /system_ext/framework ]; then
                printf '%s' "/system_ext"
                return
            fi
        fi
    fi
    for d in /system_ext /mnt/system_ext /system_root/system/system_ext /mnt/system/system/system_ext /system_root/system_ext /mnt/system/system_ext /system/system_ext; do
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
    if [ "$part" = "system" ]; then
        case "$dir" in
            /system_root/system) mnt="/system_root" ;;
            /mnt/system/system)  mnt="/mnt/system" ;;
            /system/system)      mnt="/system" ;;
        esac
    fi
    # Stage 0: Fast path (already RW or offline directory)
    if touch "$dir/.ff_rw_probe" 2>/dev/null; then
        rm -f "$dir/.ff_rw_probe"
        return 0
    fi

    # Stage 1: Standard blockdev --setrw + rw,remount (classic TWRP / ingres)
    local slot blk
    slot="$(detect_slot)"
    blk="$(find_part_block "$part" "$slot" || true)"
    if [ -n "$blk" ]; then
        run_blockdev_setrw "$blk" || true
    fi
    for dev in "/dev/block/mapper/${part}${slot}" "/dev/block/mapper/${part}" "/dev/block/by-name/${part}${slot}" "/dev/block/by-name/${part}"; do
        if [ -e "$dev" ]; then
            run_blockdev_setrw "$dev" || true
        fi
    done
    mount -o rw,remount "$mnt" 2>/dev/null || mount -o rw,remount "$dir" 2>/dev/null || true
    if touch "$dir/.ff_rw_probe" 2>/dev/null; then
        rm -f "$dir/.ff_rw_probe"
        return 0
    fi

    # Stage 2: GKI 6.x / modern Dynamic A/B reopen (umount -> blockdev --setrw -> fresh mount -o rw)
    if [ "${IS_DEVICE_TARGET:-1}" = "1" ] && [ -n "$blk" ]; then
        log "[*] Remount RW rejected on $mnt; re-mounting $blk (umount -> setrw -> mount -o rw)..."
        umount "$mnt" 2>/dev/null || umount -l "$mnt" 2>/dev/null || true
        run_blockdev_setrw "$blk" || true
        mkdir -p "$mnt" 2>/dev/null || true
        if mount -o rw "$blk" "$mnt" 2>/dev/null; then
            if touch "$dir/.ff_rw_probe" 2>/dev/null; then
                rm -f "$dir/.ff_rw_probe"
                log "[+] Re-mounted $part ($blk) RW at $mnt"
                return 0
            fi
        fi
        # Restore RO mount cleanly if partition is truly EROFS / shared_blocks
        mount -o ro "$blk" "$mnt" 2>/dev/null || true
    fi

    log "[ERR] Partition $dir is Read-Only (likely EROFS or shared_blocks)."
    log "[ERR] Use FrameworkForge_*_module.zip (KernelSU/APatch/Magisk) or ROM kitchen instead."
    exit 1
}

detect_vend_dst() {
    for d in /vendor /mnt/vendor /system_root/vendor /mnt/system/vendor; do
        if [ -d "$d/etc/selinux" ]; then
            printf '%s' "$d"
            return
        fi
    done
    mount -o ro /vendor 2>/dev/null || mount /vendor 2>/dev/null || true
    for d in /vendor /mnt/vendor /system_root/vendor /mnt/system/vendor; do
        if [ -d "$d/etc/selinux" ]; then
            printf '%s' "$d"
            return
        fi
    done
    local blk=""
    blk="$(find_part_block "vendor" "$(detect_slot)" || true)"
    if [ -n "$blk" ]; then
        mkdir -p /vendor 2>/dev/null || true
        mount -o ro "$blk" /vendor 2>/dev/null || true
        [ -d /vendor/etc/selinux ] && { printf '%s' "/vendor"; return; }
    fi
    printf '%s' "/vendor"
}

detect_prod_dst() {
    for d in /product /mnt/product /system_root/product /mnt/system/product /system/product; do
        if [ -d "$d/etc/selinux" ]; then
            printf '%s' "$d"
            return
        fi
    done
    mount -o ro /product 2>/dev/null || mount /product 2>/dev/null || true
    for d in /product /mnt/product /system_root/product /mnt/system/product /system/product; do
        if [ -d "$d/etc/selinux" ]; then
            printf '%s' "$d"
            return
        fi
    done
    local blk=""
    blk="$(find_part_block "product" "$(detect_slot)" || true)"
    if [ -n "$blk" ]; then
        mkdir -p /product 2>/dev/null || true
        mount -o ro "$blk" /product 2>/dev/null || true
        [ -d /product/etc/selinux ] && { printf '%s' "/product"; return; }
    fi
    printf '%s' "/product"
}

detect_sepol_ver() {
    local sext_dir="$1"
    local vend_dir="$2"
    local v=""
    if [ -r "$vend_dir/etc/selinux/plat_sepolicy_vers.txt" ]; then
        v="$(tr -d ' \r\n' < "$vend_dir/etc/selinux/plat_sepolicy_vers.txt" 2>/dev/null || true)"
    fi
    if [ -z "$v" ] && [ -d "$sext_dir/etc/selinux/mapping" ]; then
        for mf in "$sext_dir"/etc/selinux/mapping/*.cil; do
            [ -f "$mf" ] || continue
            case "$mf" in
                *.compat.cil) continue ;;
            esac
            local base="${mf##*/}"
            v="${base%.cil}"
        done
    fi
    printf '%s' "${v:-31.0}"
}

file_kb() {
    if [ -f "$1" ]; then
        local b
        b="$(wc -c < "$1" 2>/dev/null || echo 0)"
        b="$(echo "$b" | tr -dc '0-9')"
        [ -z "$b" ] && b=0
        echo $(( (b + 1023) / 1024 ))
    else
        echo 0
    fi
}

avail_kb() {
    if command -v df >/dev/null 2>&1; then
        local line av
        line="$(df -Pk "$1" 2>/dev/null | tail -n1 || true)"
        [ -z "$line" ] && line="$(df -k "$1" 2>/dev/null | tail -n1 || true)"
        set -- $line
        if [ $# -ge 6 ]; then
            av="$4"
        elif [ $# -eq 5 ]; then
            av="$3"
        else
            av=""
        fi
        case "$av" in
            ''|*[!0-9]*) echo -1 ;;
            *) echo "$av" ;;
        esac
    else
        echo -1
    fi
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

    # Pre-flight free-space delta check (applies to BOTH rootless in-framework & --native!)
    space_lines: list[str] = ['if [ "$IS_DEVICE_TARGET" = "1" ]; then']
    if needs_sys:
        space_lines.append('    SYS_DELTA_KB=4096')
        for name in core_selected:
            part, rel, _, _, _, _, _ = CORE_ARTIFACT_MAP[name]
            if part == "system":
                space_lines.append(
                    f'    _sk="$(file_kb "$SRC/{name}")"; _dk="$(file_kb "$SYS_DST/{rel}")"; [ "$_sk" -gt "$_dk" ] && SYS_DELTA_KB=$((SYS_DELTA_KB + _sk - _dk))'
                )
        space_lines.extend([
            '    SYS_AVAIL_KB="$(avail_kb "$SYS_DST")"',
            '    if [ "$SYS_AVAIL_KB" -ge 0 ] && [ "$SYS_AVAIL_KB" -lt "$SYS_DELTA_KB" ]; then',
            '        log "[ERR] Insufficient free space on $SYS_DST (need ${SYS_DELTA_KB} KB, avail ${SYS_AVAIL_KB} KB)."',
            '        log "[ERR] Aborting BEFORE modifying any ROM file."',
            '        exit 1',
            '    fi',
        ])
    if needs_sext:
        space_lines.append('    SEXT_DELTA_KB=4096')
        for name in core_selected:
            part, rel, _, _, _, _, _ = CORE_ARTIFACT_MAP[name]
            if part == "system_ext":
                space_lines.append(
                    f'    _sk="$(file_kb "$SRC/{name}")"; _dk="$(file_kb "$SEXT_DST/{rel}")"; [ "$_sk" -gt "$_dk" ] && SEXT_DELTA_KB=$((SEXT_DELTA_KB + _sk - _dk))'
                )
        if has_legacy:
            for rel, _, _, _, _, is_dir in list(TEESIM_FS_ENTRIES if enable_teesim else ()) + list(BOOTPROPS_FS_ENTRIES if enable_boot_props else ()):
                if not is_dir:
                    space_lines.append(
                        f'    _sk="$(file_kb "$SEXT_SRC/{rel}")"; _dk="$(file_kb "$SEXT_DST/{rel}")"; [ "$_sk" -gt "$_dk" ] && SEXT_DELTA_KB=$((SEXT_DELTA_KB + _sk - _dk))'
                    )
        space_lines.extend([
            '    SEXT_AVAIL_KB="$(avail_kb "$SEXT_DST")"',
            '    if [ "$SEXT_AVAIL_KB" -ge 0 ] && [ "$SEXT_AVAIL_KB" -lt "$SEXT_DELTA_KB" ]; then',
            '        log "[ERR] Insufficient free space on $SEXT_DST (need ${SEXT_DELTA_KB} KB, avail ${SEXT_AVAIL_KB} KB)."',
            '        log "[ERR] Aborting BEFORE modifying any ROM file."',
            '        exit 1',
            '    fi',
        ])
    space_lines.append('fi')
    space_check_block = "\n".join(space_lines)

    # Pre-flight custom *_exec chcon probe + secilc verification (ONLY for --native: teesim / boot-props!)
    native_preflight_block = ""
    if has_legacy:
        probe_ctxs: list[str] = []
        if enable_teesim:
            probe_ctxs.append("u:object_r:teesim_exec:s0")
        if enable_boot_props:
            probe_ctxs.append("u:object_r:bootprops_spoof_exec:s0")
        probe_ctx_str = " ".join(probe_ctxs)

        if has_merged_selinux:
            prepare_test_cil = '    cp -f "$SEXT_SRC/etc/selinux/system_ext_sepolicy.cil" "$TEST_CIL"'
        else:
            frag_prep: list[str] = [
                '    if [ -f "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil" ]; then',
                '        cp -f "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil" "$TEST_CIL"',
            ]
            if enable_teesim:
                frag_prep.append(
                    f'        if [ -f "$SEXT_SRC/etc/selinux/teesim_sepolicy.cil.fragment" ]; then grep -qF "{SELINUX_MARKER_TEESIM}" "$TEST_CIL" || {{ printf "\\n" >> "$TEST_CIL"; cat "$SEXT_SRC/etc/selinux/teesim_sepolicy.cil.fragment" >> "$TEST_CIL"; }}; fi'
                )
            if enable_boot_props:
                frag_prep.append(
                    f'        if [ -f "$SEXT_SRC/etc/selinux/bootprops_sepolicy.cil.fragment" ]; then grep -qF "{SELINUX_MARKER_BOOTPROPS}" "$TEST_CIL" || {{ printf "\\n" >> "$TEST_CIL"; cat "$SEXT_SRC/etc/selinux/bootprops_sepolicy.cil.fragment" >> "$TEST_CIL"; }}; fi'
                )
            frag_prep.append('    fi')
            prepare_test_cil = "\n".join(frag_prep)

        native_preflight_block = f"""
VEND_DST=""
PROD_DST=""
SEPOL_VER="31.0"
if [ "$IS_DEVICE_TARGET" = "1" ]; then
    VEND_DST="$(detect_vend_dst)"
    PROD_DST="$(detect_prod_dst)"
    SEPOL_VER="$(detect_sepol_ver "$SEXT_DST" "$VEND_DST")"
    log "[*] Detected SEPolicy ver : $SEPOL_VER"

    # 1. Zero-touch pre-flight chcon *_exec probe (Option A strict safety — before modifying any ROM file!)
    if ! has_chcon; then
        if [ "${{FF_ALLOW_CHCON_FALLBACK:-0}}" != "1" ]; then
            log "[ERR] 'chcon' binary not found in this recovery environment."
            log "[ERR] Cannot label custom *_exec binaries safely; aborting BEFORE modifying ROM."
            log "[i] Use FrameworkForge_*_native_module.zip (KSU/APatch/Magisk) or ROM Kitchen repack."
            exit 1
        fi
        log "[!] 'chcon' missing (FF_ALLOW_CHCON_FALLBACK=1 override active)."
    else
        PROBE_FILE="$SEXT_DST/.ff_chcon_probe"
        : > "$PROBE_FILE"
        for _ctx in {probe_ctx_str}; do
            if run_chcon "$_ctx" "$PROBE_FILE" 2>/dev/null; then
                log "[+] Pre-flight chcon probe OK: $_ctx"
            else
                rm -f "$PROBE_FILE" 2>/dev/null || true
                if [ "${{FF_ALLOW_CHCON_FALLBACK:-0}}" = "1" ]; then
                    log "[!] Pre-flight chcon $_ctx rejected by recovery; continuing via system_file fallback (FF_ALLOW_CHCON_FALLBACK=1)."
                else
                    log "[ERR] Recovery kernel rejected chcon $_ctx (no mac_admin support)."
                    log "[ERR] Aborting BEFORE modifying any ROM file (Option A strict guard)."
                    log "[i] Use FrameworkForge_*_native_module.zip (KSU/APatch/Magisk) or ROM Kitchen repack."
                    log "[i] (Override: FF_ALLOW_CHCON_FALLBACK=1 to test system_file fallback.)"
                    exit 1
                fi
            fi
        done
        rm -f "$PROBE_FILE" 2>/dev/null || true
    fi

    # 2. Zero-touch pre-flight secilc policy verification on temporary merged CIL (anti-bootloop!)
    TEST_CIL="/tmp/ff_test_sepolicy.cil"
    rm -f "$TEST_CIL"
{prepare_test_cil}
    if [ -s "$TEST_CIL" ]; then
        SECILC_MODE=""
        SYS_PRE="${{SYS_DST:-$(detect_sys_dst "")}}"
        if [ -x /system/bin/secilc ]; then
            _src=0; /system/bin/secilc -h >/dev/null 2>&1 || _src=$?
            [ "$_src" -ne 126 ] && [ "$_src" -ne 127 ] && SECILC_MODE="direct_sys"
        fi
        if [ -z "$SECILC_MODE" ] && [ -x "$SYS_PRE/bin/secilc" ]; then
            _src=0; "$SYS_PRE/bin/secilc" -h >/dev/null 2>&1 || _src=$?
            if [ "$_src" -ne 126 ] && [ "$_src" -ne 127 ]; then
                SECILC_MODE="direct_dst"
            elif [ -x "$SYS_PRE/bin/linker64" ] && [ -d "$SYS_PRE/lib64" ]; then
                _src=0; "$SYS_PRE/bin/linker64" --library-path "$SYS_PRE/lib64" "$SYS_PRE/bin/secilc" -h >/dev/null 2>&1 || _src=$?
                [ "$_src" -ne 126 ] && [ "$_src" -ne 127 ] && SECILC_MODE="linker64"
            fi
        fi

        if [ -n "$SECILC_MODE" ] \\
           && [ -f "$SYS_PRE/etc/selinux/plat_sepolicy.cil" ] \\
           && [ -f "$SYS_PRE/etc/selinux/mapping/${{SEPOL_VER}}.cil" ] \\
           && [ -f "$SEXT_DST/etc/selinux/mapping/${{SEPOL_VER}}.cil" ] \\
           && [ -f "$VEND_DST/etc/selinux/vendor_sepolicy.cil" ] \\
           && [ -f "$VEND_DST/etc/selinux/plat_pub_versioned.cil" ]; then
            log "[*] Verifying merged SELinux CIL with secilc (mode=$SECILC_MODE, vers=$SEPOL_VER)..."
            set -- -m -M true -G -N -c 30 \\
                "$SYS_PRE/etc/selinux/plat_sepolicy.cil" \\
                "$SYS_PRE/etc/selinux/mapping/${{SEPOL_VER}}.cil"
            [ -f "$SYS_PRE/etc/selinux/mapping/${{SEPOL_VER}}.compat.cil" ] && set -- "$@" "$SYS_PRE/etc/selinux/mapping/${{SEPOL_VER}}.compat.cil"
            set -- "$@" "$TEST_CIL" "$SEXT_DST/etc/selinux/mapping/${{SEPOL_VER}}.cil"
            [ -f "$SEXT_DST/etc/selinux/mapping/${{SEPOL_VER}}.compat.cil" ] && set -- "$@" "$SEXT_DST/etc/selinux/mapping/${{SEPOL_VER}}.compat.cil"
            if [ -f "$PROD_DST/etc/selinux/product_sepolicy.cil" ] && [ -f "$PROD_DST/etc/selinux/mapping/${{SEPOL_VER}}.cil" ]; then
                set -- "$@" "$PROD_DST/etc/selinux/product_sepolicy.cil" "$PROD_DST/etc/selinux/mapping/${{SEPOL_VER}}.cil"
            fi
            set -- "$@" "$VEND_DST/etc/selinux/vendor_sepolicy.cil" "$VEND_DST/etc/selinux/plat_pub_versioned.cil" -o /dev/null -f /dev/null

            _cil_rc=0
            if [ "$SECILC_MODE" = "direct_sys" ]; then
                /system/bin/secilc "$@" || _cil_rc=$?
            elif [ "$SECILC_MODE" = "direct_dst" ]; then
                "$SYS_PRE/bin/secilc" "$@" || _cil_rc=$?
            else
                "$SYS_PRE/bin/linker64" --library-path "$SYS_PRE/lib64" "$SYS_PRE/bin/secilc" "$@" || _cil_rc=$?
            fi
            rm -f "$TEST_CIL" 2>/dev/null || true
            if [ "$_cil_rc" -ne 0 ]; then
                log "[ERR] secilc policy verification FAILED (rc=$_cil_rc)!"
                log "[ERR] Aborting BEFORE modifying any ROM file (anti-bootloop protection)."
                exit 1
            fi
            log "[+] Pre-flight secilc verification OK"
        else
            rm -f "$TEST_CIL" 2>/dev/null || true
            log "[i] Skipping live secilc check (host secilc or partition CIL files unavailable in recovery)."
        fi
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
        chcon_lines.append(f'run_chcon {secontext} "{dst_var}/{rel}" 2>/dev/null || true')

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
                    f'if run_chcon {secontext} "$SEXT_DST/{rel}" 2>/dev/null; then log "    -> chcon OK: {rel} ({secontext})"; '
                    f'elif [ "${{FF_ALLOW_CHCON_FALLBACK:-0}}" = "1" ]; then log "    [!] chcon fallback -> system_file: {rel}"; run_chcon u:object_r:system_file:s0 "$SEXT_DST/{rel}" 2>/dev/null || true; '
                    f'else log "[ERR] chcon {secontext} failed on {rel} — triggering auto-rollback!"; exit 1; fi'
                )
            else:
                chcon_lines.append(f'run_chcon {secontext} "$SEXT_DST/{rel}" 2>/dev/null || true')

        if enable_teesim:
            # Symlink /system_ext/etc/teesim/libTEESimulator.so -> /system_ext/lib64/libTEESimulator.so
            # so keystore2's Bionic linker permits dlopen() from /system_ext/lib64
            copy_lines.append('rm -f "$SEXT_DST/etc/teesim/libTEESimulator.so" && ln -sf /system_ext/lib64/libTEESimulator.so "$SEXT_DST/etc/teesim/libTEESimulator.so"')
            chcon_lines.append('run_chcon -h u:object_r:system_file:s0 "$SEXT_DST/etc/teesim/libTEESimulator.so" 2>/dev/null || true')
            chcon_lines.append('run_chcon u:object_r:system_lib_file:s0 "$SEXT_DST/lib64/libTEESimulator.so" 2>/dev/null || true')

        if has_merged_selinux:
            for rel, ctx in [
                ("etc/selinux/system_ext_file_contexts", "u:object_r:file_contexts_file:s0"),
                ("etc/selinux/system_ext_sepolicy.cil", "u:object_r:sepolicy_file:s0"),
                ("etc/selinux/system_ext_sepolicy_and_mapping.sha256", "u:object_r:sepolicy_file:s0"),
            ]:
                copy_lines.append(f'[ -f "$SEXT_SRC/{rel}" ] && cp -f "$SEXT_SRC/{rel}" "$SEXT_DST/{rel}"')
                perm_lines.append(f'[ -f "$SEXT_DST/{rel}" ] && chown 0:0 "$SEXT_DST/{rel}" && chmod 0644 "$SEXT_DST/{rel}"')
                chcon_lines.append(f'[ -f "$SEXT_DST/{rel}" ] && run_chcon {ctx} "$SEXT_DST/{rel}" 2>/dev/null || true')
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
            if enable_teesim:
                copy_lines.extend([
                    'if [ -f "$SEXT_DST/etc/selinux/system_ext_file_contexts" ]; then',
                    '    grep -qF "lib64/libTEESimulator" "$SEXT_DST/etc/selinux/system_ext_file_contexts" || printf "\\n/(system_ext|system/system_ext)/lib64/libTEESimulator\\\\.so               u:object_r:system_lib_file:s0\\n" >> "$SEXT_DST/etc/selinux/system_ext_file_contexts"',
                    'fi',
                ])
            # Recompute system_ext_sepolicy_and_mapping.sha256 using detected SEPOL_VER (no awk dependency)
            copy_lines.append(r"""if [ -f "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil" ] && [ -d "$SEXT_DST/etc/selinux/mapping" ]; then
    SEPOL_VER="${SEPOL_VER:-$(detect_sepol_ver "$SEXT_DST" "${VEND_DST:-/vendor}")}"
    _new_sha="$({
        cat "$SEXT_DST/etc/selinux/system_ext_sepolicy.cil"
        [ -f "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.cil" ] && cat "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.cil"
        [ -f "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.compat.cil" ] && cat "$SEXT_DST/etc/selinux/mapping/${SEPOL_VER}.compat.cil"
    } | sha256_stdin)"
    if [ -n "$_new_sha" ]; then
        printf '%s\n' "$_new_sha" > "$SEXT_DST/etc/selinux/system_ext_sepolicy_and_mapping.sha256"
        log "    -> updated system_ext_sepolicy_and_mapping.sha256 (vers=$SEPOL_VER)"
    fi
fi""")
            for rel, ctx in [
                ("etc/selinux/system_ext_file_contexts", "u:object_r:file_contexts_file:s0"),
                ("etc/selinux/system_ext_sepolicy.cil", "u:object_r:sepolicy_file:s0"),
                ("etc/selinux/system_ext_sepolicy_and_mapping.sha256", "u:object_r:sepolicy_file:s0"),
            ]:
                perm_lines.append(f'[ -f "$SEXT_DST/{rel}" ] && chown 0:0 "$SEXT_DST/{rel}" && chmod 0644 "$SEXT_DST/{rel}"')
                chcon_lines.append(f'[ -f "$SEXT_DST/{rel}" ] && run_chcon {ctx} "$SEXT_DST/{rel}" 2>/dev/null || true')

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
            run_chcon u:object_r:system_data_file:s0 /data/system/keybox.xml 2>/dev/null || true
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
            run_chcon u:object_r:system_data_file:s0 /data/system/keybox.xml 2>/dev/null || true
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

    native_cleanup_lines = (
        '    [ -n "${SEXT_DST:-}" ] && rm -f "$SEXT_DST/.ff_chcon_probe" 2>/dev/null || true\n'
        '    rm -f /tmp/ff_test_sepolicy.cil 2>/dev/null || true\n'
        if has_legacy
        else ""
    )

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
ROLLBACK_SCRIPT="${{FF_ROLLBACK_SCRIPT:-$SCRIPT_DIR/rollback_rom_patches.sh}}"
{arg_parse_block}

IS_DEVICE_TARGET="1"
if [ -n "$ARG_SYS" ] || [ -n "$ARG_SEXT" ]; then
    case "${{ARG_SYS:-$ARG_SEXT}}" in
        /system*|/system_root*|/mnt/system*) IS_DEVICE_TARGET="1" ;;
        *) IS_DEVICE_TARGET="0" ;;
    esac
fi
[ "${{FF_OFFLINE:-0}}" = "1" ] && IS_DEVICE_TARGET="0"
{_common_shell_helpers()}
PATCH_STARTED="0"
PATCH_DONE="0"
on_exit_cleanup() {{
    _exit_rc=$?
{native_cleanup_lines}    if [ "$_exit_rc" -ne 0 ] && [ "$PATCH_STARTED" = "1" ] && [ "$PATCH_DONE" != "1" ]; then
        log "[!] Error detected during installation (exit=$_exit_rc) — triggering AUTOMATIC ROLLBACK..."
        if [ -f "$ROLLBACK_SCRIPT" ]; then
            FF_BACKUP_DIR="$BK" FF_OUTFD="${{FF_OUTFD:-}}" FF_OFFLINE="${{FF_OFFLINE:-0}}" \\
                sh "$ROLLBACK_SCRIPT" "$ARG_SYS" "$ARG_SEXT" || log "[ERR] Auto-rollback reported errors!"
        else
            log "[ERR] Rollback script not found at: $ROLLBACK_SCRIPT"
        fi
    fi
    return $_exit_rc
}}
trap 'on_exit_cleanup' EXIT

log "============================================="
log " FrameworkForge Direct-Partition Installer"
log " Features: {label}"
log "============================================="

{chr(10).join(src_checks)}
{chr(10).join(preflight_lines)}
log "[*] Checking partition RW access..."
{chr(10).join(rw_checks)}
log "[*] Running zero-touch pre-flight checks..."
{space_check_block}
{native_preflight_block}
{backup_block}
PATCH_STARTED="1"
log "[*] Installing patched files..."
{chr(10).join(copy_lines)}
{oat_block}
if [ "$IS_DEVICE_TARGET" = "1" ]; then
    log "[*] Applying ownership and permissions..."
{chr(10).join('    ' + ln for ln in perm_lines)}
    if has_chcon; then
        log "[*] Applying SELinux file contexts..."
{chr(10).join('        ' + ln for ln in chcon_lines)}
    fi
else
    log "[*] Applying file permissions (offline target)..."
{chr(10).join('    ' + ln for ln in offline_perm_lines)}
fi
{data_block}
sync 2>/dev/null || true
PATCH_DONE="1"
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
            'rm -f "$SEXT_DST/lib64/libcertgen.so" "$SEXT_DST/lib64/libTEESimulator.so" "$SEXT_DST/etc/init/init.teesim.rc"',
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
        /system*|/system_root*|/mnt/system*) IS_DEVICE_TARGET="1" ;;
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
            has_chcon && run_chcon "$ctx" "$dst_root/$rel" 2>/dev/null || true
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

export PATH="/sbin:/system/bin:/system/xbin:/vendor/bin:/bin:/usr/bin:${{PATH:-}}"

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

cleanup_tmp() {{
    rm -rf "$TMPDIR" 2>/dev/null || true
    if [ -n "$OUTFD" ] && [ -e "/proc/self/fd/$OUTFD" ] && [ "${{FF_KEEP_MOUNTS:-0}}" != "1" ]; then
        sync 2>/dev/null || true
        for _mp in /mnt/system /system_root /system_ext /mnt/system_ext /vendor /product; do
            umount "$_mp" 2>/dev/null || umount -l "$_mp" 2>/dev/null || true
        done
    fi
}}
trap 'cleanup_tmp' EXIT

find_getevent_mode() {{
    local cand=""
    for cand in "$(command -v getevent 2>/dev/null || true)" /sbin/getevent /system/bin/getevent /system_root/system/bin/getevent /vendor/bin/getevent; do
        if [ -n "$cand" ] && [ -x "$cand" ]; then
            printf '%s' "$cand"
            return 0
        fi
    done
    if command -v toolbox >/dev/null 2>&1; then
        printf '%s' "TOOLBOX"
        return 0
    fi
    return 1
}}

choose_action_volkey() {{
    local timeout_sec="${{1:-15}}"
    local choice_file="$TMPDIR/.volkey_choice"
    local kc_out=""
    local ge_mode=""
    rm -f "$choice_file"
    if [ -n "${{FF_TWRP_ACTION:-}}" ]; then
        case "$FF_TWRP_ACTION" in
            1|install|INSTALL)   printf '%s' "INSTALL"; return 0 ;;
            2|rollback|ROLLBACK) printf '%s' "ROLLBACK"; return 0 ;;
        esac
    fi

    # Priority 1: Bundled static ARM64 ff_keycheck (zero dependency on getevent / libc.so)
    if [ -x "$TMPDIR/ff_keycheck" ]; then
        if [ -n "${{FF_KEYCHECK_EVENT:-}}" ]; then
            kc_out="$("$TMPDIR/ff_keycheck" "$timeout_sec" "$FF_KEYCHECK_EVENT" 2>/dev/null || true)"
        else
            kc_out="$("$TMPDIR/ff_keycheck" "$timeout_sec" 2>/dev/null || true)"
        fi
        case "$kc_out" in
            INSTALL|ROLLBACK|TIMEOUT)
                printf '%s' "$kc_out"
                return 0
                ;;
        esac
    fi

    # Priority 2: Fallback to recovery getevent / toolbox getevent (e.g. non-ARM64 recovery)
    ge_mode="$(find_getevent_mode || true)"
    if [ -z "$ge_mode" ]; then
        printf '%s' "NO_INPUT"
        return 0
    fi
    (
        empty_hits=0
        while [ ! -f "$choice_file" ]; do
            if [ "$ge_mode" = "TOOLBOX" ]; then
                ev="$(toolbox getevent -lqc 1 2>/dev/null || true)"
            else
                ev="$("$ge_mode" -lqc 1 2>/dev/null || true)"
            fi
            if [ -z "$ev" ]; then
                empty_hits=$((empty_hits + 1))
                [ "$empty_hits" -ge 5 ] && break
                sleep 1
                continue
            fi
            empty_hits=0
            case "$ev" in
                *KEY_VOLUMEUP*DOWN*|*" 0073 00000001"*)
                    echo "INSTALL" > "$choice_file"
                    break
                    ;;
                *KEY_VOLUMEDOWN*DOWN*|*" 0072 00000001"*)
                    echo "ROLLBACK" > "$choice_file"
                    break
                    ;;
            esac
        done
    ) &
    local rpid=$!
    local elapsed=0
    while [ "$elapsed" -lt "$timeout_sec" ]; do
        [ -s "$choice_file" ] && break
        sleep 1
        elapsed=$((elapsed + 1))
    done
    if [ ! -s "$choice_file" ]; then
        kill "$rpid" 2>/dev/null || true
        for p in /proc/[0-9]*/cmdline; do
            case "$(tr '\\0' ' ' < "$p" 2>/dev/null || true)" in
                *getevent*-lqc*1*)
                    gp="${{p#/proc/}}"; gp="${{gp%/cmdline}}"
                    kill "$gp" 2>/dev/null || true
                    ;;
            esac
        done
    fi
    wait "$rpid" 2>/dev/null || true
    if [ -s "$choice_file" ]; then
        cat "$choice_file"
    else
        printf '%s' "TIMEOUT"
    fi
    rm -f "$choice_file" 2>/dev/null || true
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
[ -f "$TMPDIR/ff_keycheck" ] && chmod 0755 "$TMPDIR/ff_keycheck" 2>/dev/null || true

# Resolve persistent backup directory (do NOT overwrite existing rollback script yet!)
mount /data 2>/dev/null || true
if [ -d /data/media/0 ]; then
    BK_ROOT="/data/media/0/FrameworkForge_backup"
elif [ -d /data/local ]; then
    BK_ROOT="/data/local/FrameworkForge_backup"
else
    BK_ROOT="$TMPDIR/backup_root"
fi
BK_DIR="$BK_ROOT/backup_original"

if [ -d "$BK_DIR" ] && [ -n "$(ls -A "$BK_DIR" 2>/dev/null || true)" ]; then
    BK_STATUS="FOUND ($BK_DIR)"
else
    BK_STATUS="None (fresh install)"
fi

ui_print "---------------------------------------------"
ui_print " Backup status: $BK_STATUS"
ui_print " Select Action (Press Volume Key within 15s):"
ui_print "   [Vol +]  1. Install / Update patches (default)"
ui_print "   [Vol -]  2. Rollback to original ROM backup"
ui_print "---------------------------------------------"
ui_print "[*] Waiting for volume key (15s)..."

CHOICE="$(choose_action_volkey 15)"

export FF_OUTFD="$OUTFD"
export FF_SRC_DIR="$TMPDIR/payload"
export FF_BACKUP_DIR="$BK_DIR"
export FF_ROLLBACK_SCRIPT="$TMPDIR/rollback_rom_patches.sh"

if [ "$CHOICE" = "ROLLBACK" ]; then
    ui_print "[*] Selected: 2. Rollback"
    if [ ! -d "$BK_DIR" ] || [ -z "$(ls -A "$BK_DIR" 2>/dev/null || true)" ]; then
        ui_print "[ERR] No original ROM backup found at: $BK_DIR"
        ui_print "[ERR] Cannot rollback without a prior backup."
        exit 1
    fi
    RB_SCRIPT="$BK_ROOT/rollback_rom_patches.sh"
    if [ ! -f "$RB_SCRIPT" ]; then
        RB_SCRIPT="$TMPDIR/rollback_rom_patches.sh"
    fi
    ui_print "[*] Executing rollback script: $RB_SCRIPT"
    sh "$RB_SCRIPT"
    ui_print "[+] Rollback finished cleanly. Reboot to restore stock ROM."
    exit 0
fi

if [ "$CHOICE" = "INSTALL" ]; then
    ui_print "[*] Selected: 1. Install"
elif [ "$CHOICE" = "NO_INPUT" ]; then
    ui_print "[i] Key input unavailable -> proceeding with: 1. Install"
else
    ui_print "[i] Timeout (15s) -> defaulting to: 1. Install"
fi

mkdir -p "$BK_ROOT"
sh "$TMPDIR/apply_rom_patches.sh"

# Save matching rollback script only after installation succeeds
cp -f "$TMPDIR/rollback_rom_patches.sh" "$BK_ROOT/rollback_rom_patches.sh" 2>/dev/null || true
chmod 0755 "$BK_ROOT/rollback_rom_patches.sh" 2>/dev/null || true

ui_print "[i] Backup & rollback script saved at:"
ui_print "    $BK_ROOT/rollback_rom_patches.sh"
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
        ff_keycheck_bin = Path(__file__).resolve().parent / "prebuilt" / "ff_keycheck"
        if ff_keycheck_bin.is_file():
            _write_file_stream(zf, ff_keycheck_bin, "ff_keycheck", executable=True)
        if has_legacy:
            doc_dir = Path(__file__).resolve().parent.parent / "doc"
            for guide_name in ("ROM_INTEGRATION_GUIDE_bahasa.md", "ROM_INTEGRATION_GUIDE_eng.md"):
                guide_path = doc_dir / guide_name
                if guide_path.is_file():
                    _write_file_stream(zf, guide_path, guide_name, executable=False)
        for src_path, arcname, is_exec in file_mappings:
            _write_file_stream(zf, src_path, arcname, executable=is_exec)

    return output_zip
