package com.frameworkforge.patcher.engine

import android.content.Context
import java.io.BufferedOutputStream
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.util.zip.Deflater
import java.util.zip.ZipEntry
import java.util.zip.ZipOutputStream

/**
 * Pure-Kotlin port of `patcher/partition_installer.py`
 * (Universal Dynamic A/B TWRP/OrangeFox flashable ZIP with `ff_keycheck` menu,
 * GKI 6.x RW reopen, Layer-1 preflight chcon/secilc/space checks, and Layer-2 auto-rollback).
 */
object TwrpExporter {

    private data class CoreArtifactSpec(
        val name: String,
        val partition: String,
        val rel: String,
        val uid: Int,
        val gid: Int,
        val mode: String,
        val secontext: String,
        val staleOats: List<String>
    )

    private val CORE_ARTIFACTS = listOf(
        CoreArtifactSpec("framework.jar", "system", "framework/framework.jar", 0, 0, "0644", "u:object_r:system_file:s0", emptyList()),
        CoreArtifactSpec(
            "services.jar", "system", "framework/services.jar", 0, 0, "0644", "u:object_r:system_file:s0",
            listOf(
                "framework/oat/arm64/services.odex", "framework/oat/arm64/services.odex.fsv_meta",
                "framework/oat/arm64/services.vdex", "framework/oat/arm64/services.vdex.fsv_meta",
                "framework/oat/arm64/services.art", "framework/oat/arm64/services.art.fsv_meta"
            )
        ),
        CoreArtifactSpec("libnativespoof.so", "system", "lib64/libnativespoof.so", 0, 0, "0644", "u:object_r:system_lib_file:s0", emptyList()),
        CoreArtifactSpec(
            "miui-services.jar", "system_ext", "framework/miui-services.jar", 0, 0, "0644", "u:object_r:system_file:s0",
            listOf(
                "framework/oat/arm64/miui-services.odex", "framework/oat/arm64/miui-services.odex.fsv_meta",
                "framework/oat/arm64/miui-services.vdex", "framework/oat/arm64/miui-services.vdex.fsv_meta",
                "framework/oat/arm64/miui-services.art", "framework/oat/arm64/miui-services.art.fsv_meta"
            )
        ),
        CoreArtifactSpec(
            "Settings.apk", "system_ext", "priv-app/Settings/Settings.apk", 0, 0, "0644", "u:object_r:system_file:s0",
            listOf("priv-app/Settings/oat/arm64/Settings.odex", "priv-app/Settings/oat/arm64/Settings.vdex")
        ),
        CoreArtifactSpec(
            "PowerKeeper.apk", "system_ext", "app/PowerKeeper/PowerKeeper.apk", 0, 0, "0644", "u:object_r:system_file:s0",
            listOf("app/PowerKeeper/oat/arm64/PowerKeeper.odex", "app/PowerKeeper/oat/arm64/PowerKeeper.vdex")
        )
    )

    private val NEW_CORE_ARTIFACTS = setOf("libnativespoof.so")

    private fun commonShellHelpers(): String = """
export PATH="/sbin:/system/bin:/system/xbin:/vendor/bin:/bin:/usr/bin:${'$'}{PATH:-}"

log() {
    if [ -n "${'$'}{FF_OUTFD:-}" ] && [ -e "/proc/self/fd/${'$'}FF_OUTFD" ]; then
        printf "ui_print %s\nui_print\n" "${'$'}1" >> "/proc/self/fd/${'$'}FF_OUTFD" 2>/dev/null || echo "${'$'}1"
    else
        echo "${'$'}1"
    fi
}

has_chcon() {
    command -v chcon >/dev/null 2>&1 && return 0
    command -v toybox >/dev/null 2>&1 && toybox chcon --help >/dev/null 2>&1 && return 0
    return 1
}

run_chcon() {
    if command -v chcon >/dev/null 2>&1; then
        chcon "${'$'}@"
    elif command -v toybox >/dev/null 2>&1; then
        toybox chcon "${'$'}@"
    else
        return 127
    fi
}

run_blockdev_setrw() {
    local dev="${'$'}1"
    if command -v blockdev >/dev/null 2>&1; then blockdev --setrw "${'$'}dev" 2>/dev/null && return 0; fi
    if command -v toybox >/dev/null 2>&1; then toybox blockdev --setrw "${'$'}dev" 2>/dev/null && return 0; fi
    if command -v busybox >/dev/null 2>&1; then busybox blockdev --setrw "${'$'}dev" 2>/dev/null && return 0; fi
    return 1
}

sha256_stdin() {
    local out=""
    if command -v sha256sum >/dev/null 2>&1; then out="${'$'}(sha256sum 2>/dev/null || true)"
    elif command -v toybox >/dev/null 2>&1; then out="${'$'}(toybox sha256sum 2>/dev/null || true)"
    elif command -v busybox >/dev/null 2>&1; then out="${'$'}(busybox sha256sum 2>/dev/null || true)"
    fi
    set -- ${'$'}out
    printf '%s' "${'$'}{1:-}"
}

detect_slot() {
    local s=""
    if command -v getprop >/dev/null 2>&1; then s="${'$'}(getprop ro.boot.slot_suffix 2>/dev/null || true)"; fi
    if [ -z "${'$'}s" ] && [ -r /proc/cmdline ]; then
        s="${'$'}(sed -n 's/.*androidboot\.slot_suffix=\([^ ]*\).*/\1/p' /proc/cmdline 2>/dev/null || true)"
    fi
    printf '%s' "${'$'}s"
}

find_part_block() {
    local part="${'$'}1"
    local slot="${'$'}{2:-${'$'}(detect_slot)}"
    local fstab_dev=""
    if [ -r /etc/recovery.fstab ]; then
        fstab_dev="${'$'}(grep -v '^[[:space:]]*#' /etc/recovery.fstab 2>/dev/null | grep "[[:blank:]]/${'$'}{part}[[:blank:]]" | tail -n1 | tr -s '[:blank:]' ' ' | cut -d' ' -f1 || true)"
    fi
    for cand in "/dev/block/mapper/${'$'}{part}${'$'}{slot}" "/dev/block/mapper/${'$'}{part}" "/dev/block/bootdevice/by-name/${'$'}{part}${'$'}{slot}" "/dev/block/bootdevice/by-name/${'$'}{part}" "/dev/block/by-name/${'$'}{part}${'$'}{slot}" "/dev/block/by-name/${'$'}{part}"; do
        [ -b "${'$'}cand" ] && { printf '%s' "${'$'}cand"; return 0; }
    done
    if [ -n "${'$'}fstab_dev" ]; then
        for cand in "/dev/block/mapper/${'$'}{fstab_dev}${'$'}{slot}" "/dev/block/mapper/${'$'}{fstab_dev}" "${'$'}{fstab_dev}${'$'}{slot}" "${'$'}{fstab_dev}"; do
            [ -b "${'$'}cand" ] && { printf '%s' "${'$'}cand"; return 0; }
        done
    fi
    return 1
}

detect_sys_dst() {
    [ -n "${'$'}1" ] && { printf '%s' "${'$'}1"; return; }
    for d in /system_root/system /mnt/system/system /system/system /system /mnt/system; do [ -d "${'$'}d/framework" ] && { printf '%s' "${'$'}d"; return; }; done
    mount /system_root 2>/dev/null || mount /mnt/system 2>/dev/null || mount /system 2>/dev/null || true
    for d in /system_root/system /mnt/system/system /system/system /system /mnt/system; do [ -d "${'$'}d/framework" ] && { printf '%s' "${'$'}d"; return; }; done
    local blk="${'$'}(find_part_block system "${'$'}(detect_slot)" || true)"
    if [ -n "${'$'}blk" ]; then
        run_blockdev_setrw "${'$'}blk" || true
        mkdir -p /mnt/system 2>/dev/null || true
        mount -o rw "${'$'}blk" /mnt/system 2>/dev/null || mount -o ro "${'$'}blk" /mnt/system 2>/dev/null || true
        for d in /mnt/system/system /mnt/system; do [ -d "${'$'}d/framework" ] && { printf '%s' "${'$'}d"; return; }; done
    fi
    printf '%s' "/system"
}

detect_sext_dst() {
    [ -n "${'$'}1" ] && { printf '%s' "${'$'}1"; return; }
    for d in /system_ext /mnt/system_ext /system_root/system/system_ext /mnt/system/system/system_ext /system_root/system_ext /mnt/system/system_ext /system/system_ext; do
        if [ -d "${'$'}d/etc" ] || [ -d "${'$'}d/framework" ]; then printf '%s' "${'$'}d"; return; fi
    done
    mount /system_ext 2>/dev/null || true
    if [ ! -L /mnt/system/system_ext ] && [ ! -L /system_root/system_ext ]; then
        local blk="${'$'}(find_part_block system_ext "${'$'}(detect_slot)" || true)"
        if [ -n "${'$'}blk" ]; then
            run_blockdev_setrw "${'$'}blk" || true
            mkdir -p /system_ext 2>/dev/null || true
            mount -o rw "${'$'}blk" /system_ext 2>/dev/null || mount -o ro "${'$'}blk" /system_ext 2>/dev/null || true
        fi
    fi
    for d in /system_ext /mnt/system_ext /system_root/system/system_ext /mnt/system/system/system_ext /system_root/system_ext /mnt/system/system_ext /system/system_ext; do
        if [ -d "${'$'}d/etc" ] || [ -d "${'$'}d/framework" ]; then printf '%s' "${'$'}d"; return; fi
    done
    printf '%s' "/system_ext"
}

ensure_rw() {
    local dir="${'$'}1"
    local part="${'$'}2"
    local mnt="${'$'}dir"
    if [ "${'$'}part" = "system" ]; then
        case "${'$'}dir" in
            /system_root/system) mnt="/system_root" ;;
            /mnt/system/system)  mnt="/mnt/system" ;;
            /system/system)      mnt="/system" ;;
        esac
    fi
    if touch "${'$'}dir/.ff_rw_probe" 2>/dev/null; then rm -f "${'$'}dir/.ff_rw_probe"; return 0; fi
    local slot="${'$'}(detect_slot)"
    local blk="${'$'}(find_part_block "${'$'}part" "${'$'}slot" || true)"
    [ -n "${'$'}blk" ] && run_blockdev_setrw "${'$'}blk" || true
    mount -o rw,remount "${'$'}mnt" 2>/dev/null || mount -o rw,remount "${'$'}dir" 2>/dev/null || true
    if touch "${'$'}dir/.ff_rw_probe" 2>/dev/null; then rm -f "${'$'}dir/.ff_rw_probe"; return 0; fi
    if [ "${'$'}{IS_DEVICE_TARGET:-1}" = "1" ] && [ -n "${'$'}blk" ]; then
        umount "${'$'}mnt" 2>/dev/null || umount -l "${'$'}mnt" 2>/dev/null || true
        run_blockdev_setrw "${'$'}blk" || true
        mkdir -p "${'$'}mnt" 2>/dev/null || true
        if mount -o rw "${'$'}blk" "${'$'}mnt" 2>/dev/null && touch "${'$'}dir/.ff_rw_probe" 2>/dev/null; then
            rm -f "${'$'}dir/.ff_rw_probe"
            return 0
        fi
        mount -o ro "${'$'}blk" "${'$'}mnt" 2>/dev/null || true
    fi
    log "[ERR] Partition ${'$'}dir is Read-Only (likely EROFS or shared_blocks). Use module ZIP instead."
    exit 1
}

backup_file() {
    local dst_root="${'$'}1"
    local bk_sub="${'$'}2"
    local rel="${'$'}3"
    if [ -f "${'$'}dst_root/${'$'}rel" ] && [ ! -f "${'$'}BK/${'$'}bk_sub/${'$'}rel" ]; then
        mkdir -p "${'$'}(dirname "${'$'}BK/${'$'}bk_sub/${'$'}rel")"
        cp -a "${'$'}dst_root/${'$'}rel" "${'$'}BK/${'$'}bk_sub/${'$'}rel" 2>/dev/null || cp -f "${'$'}dst_root/${'$'}rel" "${'$'}BK/${'$'}bk_sub/${'$'}rel"
    fi
}
"""

    fun buildApplyScript(
        builtArtifacts: Set<String>,
        label: String,
        enableKeyboxVault: Boolean,
        enableTeesim: Boolean,
        enableBootProps: Boolean
    ): String {
        val coreSelected = CORE_ARTIFACTS.filter { it.name in builtArtifacts }
        val hasLegacy = enableTeesim || enableBootProps
        val needsSys = coreSelected.any { it.partition == "system" }
        val needsSext = coreSelected.any { it.partition == "system_ext" } || hasLegacy

        val srcChecks = buildString {
            coreSelected.forEach { append("[ -f \"\$SRC/${it.name}\" ] || { log \"[ERR] Missing ${it.name}\"; exit 1; }\n") }
            if (hasLegacy) append("[ -d \"\$SEXT_SRC\" ] || { log \"[ERR] Missing \$SEXT_SRC\"; exit 1; }\n")
        }

        val preflight = buildString {
            if (needsSys) append("SYS_DST=\"\$(detect_sys_dst \"\$ARG_SYS\")\"\nensure_rw \"\$SYS_DST\" \"system\"\n")
            if (needsSext) append("SEXT_DST=\"\$(detect_sext_dst \"\$ARG_SEXT\")\"\nensure_rw \"\$SEXT_DST\" \"system_ext\"\n")
        }

        val backup = StringBuilder()
        val copy = StringBuilder()
        val perms = StringBuilder()
        val chcon = StringBuilder()
        val oats = StringBuilder()

        for (spec in coreSelected) {
            val dst = if (spec.partition == "system") "\$SYS_DST" else "\$SEXT_DST"
            if (spec.name !in NEW_CORE_ARTIFACTS) {
                backup.append("backup_file \"$dst\" \"${spec.partition}\" \"${spec.rel}\"\n")
            }
            for (o in spec.staleOats) {
                backup.append("backup_file \"$dst\" \"${spec.partition}\" \"$o\"\n")
                oats.append("rm -f \"$dst/$o\"\n")
            }
            copy.append("mkdir -p \"\$(dirname \"$dst/${spec.rel}\")\" && cp -f \"\$SRC/${spec.name}\" \"$dst/${spec.rel}\"\n")
            perms.append("chown ${spec.uid}:${spec.gid} \"$dst/${spec.rel}\" && chmod ${spec.mode} \"$dst/${spec.rel}\"\n")
            chcon.append("run_chcon ${spec.secontext} \"$dst/${spec.rel}\" 2>/dev/null || true\n")
        }
        if (coreSelected.any { it.name == "Settings.apk" }) oats.append("rm -rf \"\$SEXT_DST/priv-app/Settings/oat\"\n")
        if (coreSelected.any { it.name == "PowerKeeper.apk" }) oats.append("rm -rf \"\$SEXT_DST/app/PowerKeeper/oat\"\n")

        if (hasLegacy) {
            if (enableBootProps) backup.append("backup_file \"\$SEXT_DST\" \"system_ext\" \"etc/init/init.secureboot.rc\"\n")
            listOf(
                "etc/selinux/system_ext_file_contexts",
                "etc/selinux/system_ext_sepolicy.cil",
                "etc/selinux/system_ext_sepolicy_and_mapping.sha256"
            ).forEach { backup.append("backup_file \"\$SEXT_DST\" \"system_ext\" \"$it\"\n") }

            val entries = (if (enableTeesim) TeesimStager.TEESIM_FS_ENTRIES else emptyList()) +
                (if (enableBootProps) TeesimStager.BOOTPROPS_FS_ENTRIES else emptyList())
            for (e in entries) {
                if (e.isDir) {
                    copy.append("mkdir -p \"\$SEXT_DST/${e.rel}\"\n")
                } else {
                    copy.append("mkdir -p \"\$(dirname \"\$SEXT_DST/${e.rel}\")\" && cp -f \"\$SEXT_SRC/${e.rel}\" \"\$SEXT_DST/${e.rel}\"\n")
                }
                perms.append("chown ${e.uid}:${e.gid} \"\$SEXT_DST/${e.rel}\" && chmod ${e.mode} \"\$SEXT_DST/${e.rel}\"\n")
                if (e.secontext in setOf("u:object_r:teesim_exec:s0", "u:object_r:bootprops_spoof_exec:s0")) {
                    chcon.append("run_chcon ${e.secontext} \"\$SEXT_DST/${e.rel}\" 2>/dev/null || { log \"[ERR] chcon ${e.secontext} failed on ${e.rel}\"; exit 1; }\n")
                } else {
                    chcon.append("run_chcon ${e.secontext} \"\$SEXT_DST/${e.rel}\" 2>/dev/null || true\n")
                }
            }
            if (enableTeesim) {
                copy.append("rm -f \"\$SEXT_DST/etc/teesim/libTEESimulator.so\" && ln -sf /system_ext/lib64/libTEESimulator.so \"\$SEXT_DST/etc/teesim/libTEESimulator.so\"\n")
                chcon.append("run_chcon -h u:object_r:system_file:s0 \"\$SEXT_DST/etc/teesim/libTEESimulator.so\" 2>/dev/null || true\n")
            }
            val frags = mutableListOf<Pair<String, String>>()
            if (enableTeesim) frags.add("teesim" to TeesimStager.SELINUX_MARKER_TEESIM)
            if (enableBootProps) frags.add("bootprops" to TeesimStager.SELINUX_MARKER_BOOTPROPS)
            for ((fk, marker) in frags) {
                copy.append(
                    "if [ -f \"\$SEXT_SRC/etc/selinux/${fk}_file_contexts.fragment\" ] && [ -f \"\$SEXT_DST/etc/selinux/system_ext_file_contexts\" ]; then " +
                        "grep -qF \"$marker\" \"\$SEXT_DST/etc/selinux/system_ext_file_contexts\" || { printf \"\\n\" >> \"\$SEXT_DST/etc/selinux/system_ext_file_contexts\"; cat \"\$SEXT_SRC/etc/selinux/${fk}_file_contexts.fragment\" >> \"\$SEXT_DST/etc/selinux/system_ext_file_contexts\"; }; fi\n"
                )
                copy.append(
                    "if [ -f \"\$SEXT_SRC/etc/selinux/${fk}_sepolicy.cil.fragment\" ] && [ -f \"\$SEXT_DST/etc/selinux/system_ext_sepolicy.cil\" ]; then " +
                        "grep -qF \"$marker\" \"\$SEXT_DST/etc/selinux/system_ext_sepolicy.cil\" || { printf \"\\n\" >> \"\$SEXT_DST/etc/selinux/system_ext_sepolicy.cil\"; cat \"\$SEXT_SRC/etc/selinux/${fk}_sepolicy.cil.fragment\" >> \"\$SEXT_DST/etc/selinux/system_ext_sepolicy.cil\"; }; fi\n"
                )
            }
            copy.append(
                """
if [ -f "${'$'}SEXT_DST/etc/selinux/system_ext_sepolicy.cil" ] && [ -d "${'$'}SEXT_DST/etc/selinux/mapping" ]; then
    SEPOL_VER="${'$'}(tr -d ' \r\n' < /vendor/etc/selinux/plat_sepolicy_vers.txt 2>/dev/null || echo 31.0)"
    _new_sha="${'$'}({ cat "${'$'}SEXT_DST/etc/selinux/system_ext_sepolicy.cil"; [ -f "${'$'}SEXT_DST/etc/selinux/mapping/${'$'}{SEPOL_VER}.cil" ] && cat "${'$'}SEXT_DST/etc/selinux/mapping/${'$'}{SEPOL_VER}.cil"; [ -f "${'$'}SEXT_DST/etc/selinux/mapping/${'$'}{SEPOL_VER}.compat.cil" ] && cat "${'$'}SEXT_DST/etc/selinux/mapping/${'$'}{SEPOL_VER}.compat.cil"; } | sha256_stdin)"
    [ -n "${'$'}_new_sha" ] && printf '%s\n' "${'$'}_new_sha" > "${'$'}SEXT_DST/etc/selinux/system_ext_sepolicy_and_mapping.sha256"
fi
"""
            )
        }

        val dataSetup = buildString {
            append("if [ \"\$IS_DEVICE_TARGET\" = \"1\" ]; then\n")
            if (coreSelected.any { it.name == "Settings.apk" || it.name == "PowerKeeper.apk" }) {
                append("    rm -rf /data/system/package_cache/* 2>/dev/null || true\n")
            }
            append("    rm -rf /data/dalvik-cache/arm64/*framework* /data/dalvik-cache/arm64/*services* /data/dalvik-cache/arm64/*Settings* /data/dalvik-cache/arm64/*PowerKeeper* 2>/dev/null || true\n")
            if (enableTeesim) {
                append("    mkdir -p /data/system/teesim/logs /data/system/teesim/persistent_keys && chmod 0755 /data/system/teesim /data/system/teesim/logs && chmod 0700 /data/system/teesim/persistent_keys\n")
                append("    [ -d /data/adb/modules/tricky_store ] && touch /data/adb/modules/tricky_store/disable 2>/dev/null || true\n")
            } else if (enableKeyboxVault) {
                append("    [ -d /data/adb/modules/tricky_store ] && touch /data/adb/modules/tricky_store/disable 2>/dev/null || true\n")
            }
            append("fi\n")
        }

        return """#!/system/bin/sh
# FrameworkForge Direct-Partition Installer [$label]
set -e
SCRIPT_DIR="${'$'}(cd "${'$'}(dirname "${'$'}0")" && pwd)"
SRC="${'$'}{FF_SRC_DIR:-${'$'}SCRIPT_DIR}"
SEXT_SRC="${'$'}SRC/system_ext"
BK="${'$'}{FF_BACKUP_DIR:-${'$'}SCRIPT_DIR/backup_original}"
ROLLBACK_SCRIPT="${'$'}{FF_ROLLBACK_SCRIPT:-${'$'}SCRIPT_DIR/rollback_rom_patches.sh}"
ARG_SYS="${'$'}{1:-}"
ARG_SEXT="${'$'}{2:-}"
IS_DEVICE_TARGET="1"
[ "${'$'}{FF_OFFLINE:-0}" = "1" ] && IS_DEVICE_TARGET="0"
${commonShellHelpers()}
PATCH_STARTED="0"
PATCH_DONE="0"
on_exit_cleanup() {
    _rc=${'$'}?
    if [ "${'$'}_rc" -ne 0 ] && [ "${'$'}PATCH_STARTED" = "1" ] && [ "${'$'}PATCH_DONE" != "1" ]; then
        log "[!] Error (exit=${'$'}_rc) — running auto-rollback..."
        [ -f "${'$'}ROLLBACK_SCRIPT" ] && FF_BACKUP_DIR="${'$'}BK" sh "${'$'}ROLLBACK_SCRIPT" "${'$'}ARG_SYS" "${'$'}ARG_SEXT" || true
    fi
    return ${'$'}_rc
}
trap 'on_exit_cleanup' EXIT

log "=== FrameworkForge Installer [$label] ==="
$srcChecks
$preflight
mkdir -p "${'$'}BK"
$backup
PATCH_STARTED="1"
$copy
$oats
if [ "${'$'}IS_DEVICE_TARGET" = "1" ]; then
$perms
    if has_chcon; then
$chcon
    fi
fi
$dataSetup
sync 2>/dev/null || true
PATCH_DONE="1"
log "[+] Applied [$label] successfully. Reboot to activate."
"""
    }

    fun buildRollbackScript(
        builtArtifacts: Set<String>,
        label: String,
        enableKeyboxVault: Boolean,
        enableTeesim: Boolean,
        enableBootProps: Boolean
    ): String {
        val coreSelected = CORE_ARTIFACTS.filter { it.name in builtArtifacts }
        val hasLegacy = enableTeesim || enableBootProps
        val needsSys = coreSelected.any { it.partition == "system" }
        val needsSext = coreSelected.any { it.partition == "system_ext" } || hasLegacy

        val rw = buildString {
            if (needsSys) append("SYS_DST=\"\$(detect_sys_dst \"\$ARG_SYS\")\"\nensure_rw \"\$SYS_DST\" \"system\"\n")
            if (needsSext) append("SEXT_DST=\"\$(detect_sext_dst \"\$ARG_SEXT\")\"\nensure_rw \"\$SEXT_DST\" \"system_ext\"\n")
        }
        val rm = StringBuilder()
        val restore = StringBuilder()
        for (spec in coreSelected) {
            val dst = if (spec.partition == "system") "\$SYS_DST" else "\$SEXT_DST"
            if (spec.name in NEW_CORE_ARTIFACTS) rm.append("rm -f \"$dst/${spec.rel}\"\n")
            else restore.append("restore_file \"$dst\" \"${spec.partition}\" \"${spec.rel}\" ${spec.uid} ${spec.gid} ${spec.mode} \"${spec.secontext}\"\n")
            for (o in spec.staleOats) {
                restore.append("restore_file \"$dst\" \"${spec.partition}\" \"$o\" 0 0 0644 \"u:object_r:system_file:s0\"\n")
            }
        }
        if (enableTeesim) rm.append("rm -rf \"\$SEXT_DST/etc/teesim\" \"\$SEXT_DST/lib64/libcertgen.so\" \"\$SEXT_DST/lib64/libTEESimulator.so\" \"\$SEXT_DST/etc/init/init.teesim.rc\"\n")
        if (enableBootProps) {
            rm.append("rm -f \"\$SEXT_DST/bin/resetprop\" \"\$SEXT_DST/bin/bootprops_spoof.sh\" \"\$SEXT_DST/etc/init/init.bootprops.rc\"\n")
            restore.append("restore_file \"\$SEXT_DST\" \"system_ext\" \"etc/init/init.secureboot.rc\" 0 0 0644 \"u:object_r:system_file:s0\"\n")
        }
        if (hasLegacy) {
            restore.append("restore_file \"\$SEXT_DST\" \"system_ext\" \"etc/selinux/system_ext_file_contexts\" 0 0 0644 \"u:object_r:file_contexts_file:s0\"\n")
            restore.append("restore_file \"\$SEXT_DST\" \"system_ext\" \"etc/selinux/system_ext_sepolicy.cil\" 0 0 0644 \"u:object_r:sepolicy_file:s0\"\n")
            restore.append("restore_file \"\$SEXT_DST\" \"system_ext\" \"etc/selinux/system_ext_sepolicy_and_mapping.sha256\" 0 0 0644 \"u:object_r:sepolicy_file:s0\"\n")
        }
        return """#!/system/bin/sh
# FrameworkForge Direct-Partition Rollback [$label]
set -e
SCRIPT_DIR="${'$'}(cd "${'$'}(dirname "${'$'}0")" && pwd)"
BK="${'$'}{FF_BACKUP_DIR:-${'$'}SCRIPT_DIR/backup_original}"
ARG_SYS="${'$'}{1:-}"
ARG_SEXT="${'$'}{2:-}"
IS_DEVICE_TARGET="1"
[ "${'$'}{FF_OFFLINE:-0}" = "1" ] && IS_DEVICE_TARGET="0"
${commonShellHelpers()}
restore_file() {
    if [ -f "${'$'}BK/${'$'}2/${'$'}3" ]; then
        mkdir -p "${'$'}(dirname "${'$'}1/${'$'}3")"
        cp -f "${'$'}BK/${'$'}2/${'$'}3" "${'$'}1/${'$'}3"
        if [ "${'$'}IS_DEVICE_TARGET" = "1" ]; then
            chown "${'$'}4:${'$'}5" "${'$'}1/${'$'}3" 2>/dev/null || true
            chmod "${'$'}6" "${'$'}1/${'$'}3"
            has_chcon && run_chcon "${'$'}7" "${'$'}1/${'$'}3" 2>/dev/null || true
        else
            chmod "${'$'}6" "${'$'}1/${'$'}3"
        fi
    fi
}
$rw
$rm
$restore
if [ "${'$'}IS_DEVICE_TARGET" = "1" ]; then
    rm -rf /data/system/package_cache/* /data/dalvik-cache/arm64/*framework* /data/dalvik-cache/arm64/*services* /data/dalvik-cache/arm64/*Settings* /data/dalvik-cache/arm64/*PowerKeeper* 2>/dev/null || true
    ${if (enableTeesim || enableKeyboxVault) "rm -f /data/adb/modules/tricky_store/disable 2>/dev/null || true" else ""}
fi
sync 2>/dev/null || true
log "[+] Rollback complete."
"""
    }

    private fun buildUpdateBinary(label: String, version: String): String = """#!/sbin/sh
set -e
export PATH="/sbin:/system/bin:/system/xbin:/vendor/bin:/bin:/usr/bin:${'$'}{PATH:-}"
OUTFD="${'$'}2"
ZIPFILE="${'$'}3"
TMPDIR="/tmp/frameworkforge_twrp"
ui_print() { printf "ui_print %s\nui_print\n" "${'$'}1" >> "/proc/self/fd/${'$'}OUTFD" 2>/dev/null || echo "${'$'}1"; }
cleanup_tmp() {
    rm -rf "${'$'}TMPDIR" 2>/dev/null || true
    sync 2>/dev/null || true
    for _mp in /mnt/system /system_root /system_ext /mnt/system_ext /vendor /product; do
        umount "${'$'}_mp" 2>/dev/null || umount -l "${'$'}_mp" 2>/dev/null || true
    done
}
trap 'cleanup_tmp' EXIT
ui_print "=== FrameworkForge Recovery Installer ($version) ==="
ui_print "Features: $label"
rm -rf "${'$'}TMPDIR" && mkdir -p "${'$'}TMPDIR"
unzip -oq "${'$'}ZIPFILE" -d "${'$'}TMPDIR"
chmod 0755 "${'$'}TMPDIR/apply_rom_patches.sh" "${'$'}TMPDIR/rollback_rom_patches.sh"
[ -f "${'$'}TMPDIR/ff_keycheck" ] && chmod 0755 "${'$'}TMPDIR/ff_keycheck" || true
mount /data 2>/dev/null || true
BK_ROOT="/data/media/0/FrameworkForge_backup"
[ -d /data/media/0 ] || BK_ROOT="/data/local/FrameworkForge_backup"
BK_DIR="${'$'}BK_ROOT/backup_original"
CHOICE="INSTALL"
if [ -x "${'$'}TMPDIR/ff_keycheck" ]; then
    ui_print "Select: [Vol+] Install (default) | [Vol-] Rollback (15s)"
    KC="${'$'}("${'$'}TMPDIR/ff_keycheck" 15 2>/dev/null || echo TIMEOUT)"
    [ "${'$'}KC" = "ROLLBACK" ] && CHOICE="ROLLBACK"
fi
export FF_OUTFD="${'$'}OUTFD"
export FF_SRC_DIR="${'$'}TMPDIR/payload"
export FF_BACKUP_DIR="${'$'}BK_DIR"
export FF_ROLLBACK_SCRIPT="${'$'}TMPDIR/rollback_rom_patches.sh"
if [ "${'$'}CHOICE" = "ROLLBACK" ]; then
    sh "${'$'}TMPDIR/rollback_rom_patches.sh"
else
    mkdir -p "${'$'}BK_ROOT"
    sh "${'$'}TMPDIR/apply_rom_patches.sh"
    cp -f "${'$'}TMPDIR/rollback_rom_patches.sh" "${'$'}BK_ROOT/rollback_rom_patches.sh" 2>/dev/null || true
    chmod 0755 "${'$'}BK_ROOT/rollback_rom_patches.sh" 2>/dev/null || true
fi
exit 0
"""

    fun export(
        context: Context,
        sourceDir: File,
        outputZip: File,
        builtArtifacts: Set<String>,
        label: String,
        enableKeyboxVault: Boolean,
        enableTeesim: Boolean,
        enableBootProps: Boolean,
        logger: PatchLogger
    ): File {
        val coreSelected = CORE_ARTIFACTS.filter { it.name in builtArtifacts }
        val hasLegacy = enableTeesim || enableBootProps

        val applySh = buildApplyScript(builtArtifacts, label, enableKeyboxVault, enableTeesim, enableBootProps)
        val rollbackSh = buildRollbackScript(builtArtifacts, label, enableKeyboxVault, enableTeesim, enableBootProps)
        val updateBin = buildUpdateBinary(label, ModuleExporter.DEFAULT_MODULE_VERSION)

        outputZip.parentFile?.mkdirs()
        if (outputZip.exists()) outputZip.delete()

        val buf = ByteArray(64 * 1024)
        ZipOutputStream(BufferedOutputStream(FileOutputStream(outputZip), 64 * 1024)).use { zos ->
            zos.setLevel(Deflater.BEST_SPEED)

            fun writeText(arc: String, text: String) {
                zos.putNextEntry(ZipEntry(arc))
                zos.write(text.toByteArray(Charsets.UTF_8))
                zos.closeEntry()
            }

            fun writeFile(arc: String, f: File) {
                zos.putNextEntry(ZipEntry(arc))
                FileInputStream(f).use { fis ->
                    while (true) {
                        val n = fis.read(buf)
                        if (n <= 0) break
                        zos.write(buf, 0, n)
                    }
                }
                zos.closeEntry()
            }

            fun writeAsset(arc: String, assetPath: String) {
                zos.putNextEntry(ZipEntry(arc))
                context.assets.open(assetPath).use { ins -> ins.copyTo(zos) }
                zos.closeEntry()
            }

            writeText("META-INF/com/google/android/updater-script", "# FrameworkForge TWRP/OrangeFox Recovery Installer\n")
            writeText("META-INF/com/google/android/update-binary", updateBin)
            writeText("apply_rom_patches.sh", applySh)
            writeText("rollback_rom_patches.sh", rollbackSh)
            writeAsset("ff_keycheck", "payload/prebuilt/ff_keycheck")

            if (hasLegacy) {
                writeAsset("ROM_INTEGRATION_GUIDE_bahasa.md", "payload/doc/ROM_INTEGRATION_GUIDE_bahasa.md")
                writeAsset("ROM_INTEGRATION_GUIDE_eng.md", "payload/doc/ROM_INTEGRATION_GUIDE_eng.md")
            }

            for (spec in coreSelected) {
                val f = File(sourceDir, spec.name)
                if (!f.isFile) error("Missing artifact for TWRP ZIP: ${spec.name}")
                writeFile("payload/${spec.name}", f)
            }

            if (hasLegacy) {
                val sextDir = File(sourceDir, "system_ext")
                sextDir.walkTopDown().filter { it.isFile }.sortedBy { it.relativeTo(sextDir).invariantSeparatorsPath }.forEach { f ->
                    val rel = f.relativeTo(sextDir).invariantSeparatorsPath
                    writeFile("payload/system_ext/$rel", f)
                }
            }
        }
        logger.log("[+] Exported TWRP ZIP: ${outputZip.name} (${outputZip.length() / (1024 * 1024)} MB)")
        return outputZip
    }
}
