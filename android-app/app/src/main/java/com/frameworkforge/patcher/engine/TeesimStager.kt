package com.frameworkforge.patcher.engine

import android.content.Context
import java.io.File

/**
 * Kotlin port of `patcher/teesim_patcher.py` staging logic.
 * Copies embedded native payloads into `<outDir>/system_ext/` and writes SELinux CIL/file_contexts fragments.
 */
object TeesimStager {

    data class FsEntry(
        val rel: String,
        val uid: Int,
        val gid: Int,
        val mode: String,
        val secontext: String,
        val isDir: Boolean
    )

    val TEESIM_FS_ENTRIES = listOf(
        FsEntry("etc/teesim", 0, 0, "0755", "u:object_r:system_file:s0", true),
        FsEntry("etc/teesim/supervisor", 0, 2000, "0755", "u:object_r:teesim_exec:s0", false),
        FsEntry("etc/teesim/teesim_sync", 0, 2000, "0755", "u:object_r:teesim_exec:s0", false),
        FsEntry("etc/teesim/daemon", 0, 2000, "0755", "u:object_r:system_file:s0", false),
        FsEntry("etc/teesim/inject", 0, 2000, "0755", "u:object_r:system_file:s0", false),
        FsEntry("etc/teesim/tee_classes.dex", 0, 0, "0644", "u:object_r:system_file:s0", false),
        FsEntry("etc/teesim/keybox_fetch.dex", 0, 0, "0644", "u:object_r:system_file:s0", false),
        FsEntry("etc/teesim/default_target.txt", 0, 0, "0644", "u:object_r:system_file:s0", false),
        FsEntry("etc/teesim/default_security_patch.txt", 0, 0, "0644", "u:object_r:system_file:s0", false),
        FsEntry("lib64/libcertgen.so", 0, 0, "0644", "u:object_r:system_lib_file:s0", false),
        FsEntry("lib64/libTEESimulator.so", 0, 0, "0644", "u:object_r:system_lib_file:s0", false),
        FsEntry("etc/init/init.teesim.rc", 0, 0, "0644", "u:object_r:system_file:s0", false)
    )

    val BOOTPROPS_FS_ENTRIES = listOf(
        FsEntry("bin/resetprop", 0, 2000, "0755", "u:object_r:system_file:s0", false),
        FsEntry("bin/bootprops_spoof.sh", 0, 2000, "0755", "u:object_r:bootprops_spoof_exec:s0", false),
        FsEntry("etc/init/init.bootprops.rc", 0, 0, "0644", "u:object_r:system_file:s0", false),
        FsEntry("etc/init/init.secureboot.rc", 0, 0, "0644", "u:object_r:system_file:s0", false)
    )

    const val SELINUX_MARKER_TEESIM = "=== FrameworkForge TEESimulator-RS ==="
    const val SELINUX_MARKER_BOOTPROPS = "=== FrameworkForge BootProps ==="

    private fun copyAsset(context: Context, assetPath: String, dst: File) {
        dst.parentFile?.mkdirs()
        context.assets.open(assetPath).use { ins ->
            dst.outputStream().use { outs -> ins.copyTo(outs) }
        }
    }

    fun stage(
        context: Context,
        outDir: File,
        enableTeesim: Boolean,
        enableBootProps: Boolean,
        logger: PatchLogger
    ): File {
        val sextOut = File(outDir, "system_ext")
        sextOut.deleteRecursively()
        if (!enableTeesim && !enableBootProps) return sextOut

        logger.log(">>> STAGING SYSTEM_EXT INTEGRATION (teesim=$enableTeesim, boot_props=$enableBootProps)")
        sextOut.mkdirs()

        if (enableTeesim) {
            listOf(
                "payload/teesim/prebuilt/supervisor" to "etc/teesim/supervisor",
                "payload/teesim/prebuilt/teesim_sync" to "etc/teesim/teesim_sync",
                "payload/teesim/scripts/daemon" to "etc/teesim/daemon",
                "payload/teesim/prebuilt/inject" to "etc/teesim/inject",
                "payload/teesim/prebuilt/tee_classes.dex" to "etc/teesim/tee_classes.dex",
                "payload/teesim/prebuilt/keybox_fetch.dex" to "etc/teesim/keybox_fetch.dex",
                "payload/teesim/config/default_target.txt" to "etc/teesim/default_target.txt",
                "payload/teesim/config/default_security_patch.txt" to "etc/teesim/default_security_patch.txt",
                "payload/teesim/prebuilt/libcertgen.so" to "lib64/libcertgen.so",
                "payload/teesim/prebuilt/libTEESimulator.so" to "lib64/libTEESimulator.so",
                "payload/teesim/init/init.teesim.rc" to "etc/init/init.teesim.rc"
            ).forEach { (asset, rel) ->
                copyAsset(context, asset, File(sextOut, rel))
            }
            logger.log("[+] Staged TEESimulator-RS stack")
        }

        if (enableBootProps) {
            listOf(
                "payload/teesim/prebuilt/resetprop" to "bin/resetprop",
                "payload/teesim/scripts/bootprops_spoof.sh" to "bin/bootprops_spoof.sh",
                "payload/teesim/init/init.bootprops.rc" to "etc/init/init.bootprops.rc",
                "payload/teesim/init/init.secureboot.rc" to "etc/init/init.secureboot.rc"
            ).forEach { (asset, rel) ->
                copyAsset(context, asset, File(sextOut, rel))
            }
            logger.log("[+] Staged BootProps stack")
        }

        val selinuxOut = File(sextOut, "etc/selinux").apply { mkdirs() }
        if (enableTeesim) {
            copyAsset(context, "payload/teesim/selinux/teesim_file_contexts", File(selinuxOut, "teesim_file_contexts.fragment"))
            copyAsset(context, "payload/teesim/selinux/teesim_sepolicy.cil", File(selinuxOut, "teesim_sepolicy.cil.fragment"))
        }
        if (enableBootProps) {
            copyAsset(context, "payload/teesim/selinux/bootprops_file_contexts", File(selinuxOut, "bootprops_file_contexts.fragment"))
            copyAsset(context, "payload/teesim/selinux/bootprops_sepolicy.cil", File(selinuxOut, "bootprops_sepolicy.cil.fragment"))
        }
        logger.log("[i] Wrote SELinux policy fragments (host secilc check skipped in app mode; verified on TWRP flash)")
        return sextOut
    }
}
