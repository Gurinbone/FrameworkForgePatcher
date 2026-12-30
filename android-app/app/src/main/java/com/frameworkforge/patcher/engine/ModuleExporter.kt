package com.frameworkforge.patcher.engine

import java.io.BufferedOutputStream
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.util.zip.Deflater
import java.util.zip.ZipEntry
import java.util.zip.ZipOutputStream

/**
 * Pure-Kotlin 1-to-1 port of `patcher/module_exporter.py`
 * (KernelSU / APatch / Magisk / Kam-compatible systemless module ZIP).
 */
object ModuleExporter {

    const val DEFAULT_MODULE_ID = "frameworkforge_patcher"
    const val DEFAULT_MODULE_NAME = "FrameworkForge HyperOS Patcher"
    const val DEFAULT_MODULE_VERSION = "v2.1.3"
    const val DEFAULT_MODULE_VERSION_CODE = "213"
    const val DEFAULT_MODULE_AUTHOR = "jefino9488"

    private val MODULE_TEESIM_DAEMON_SH = """
        #!/system/bin/sh
        MOD_TEESIM="${'$'}{1:-${'$'}(cd "${'$'}(dirname "${'$'}0")" && pwd)}"
        cd "${'$'}MOD_TEESIM" || exit 1
        [ -x "${'$'}MOD_TEESIM/teesim_sync" ] && "${'$'}MOD_TEESIM/teesim_sync" --once 2>/dev/null || true
        export LD_LIBRARY_PATH="/system_ext/lib64:/system/lib64"
        exec /system/bin/app_process \
            -Djava.class.path="${'$'}MOD_TEESIM/tee_classes.dex" \
            "${'$'}MOD_TEESIM" \
            --nice-name=TEESimulator \
            org.matrix.TEESimulator.App
    """.trimIndent() + "\n"

    private const val SEPOLICY_RULE_TEESIM =
        "allow keystore {adb_data_file system_data_file system_lib_file} file *\n" +
            "allow crash_dump keystore process *\n"

    private val CANDIDATE_MAPPINGS = listOf(
        "framework.jar" to "system/framework/framework.jar",
        "services.jar" to "system/framework/services.jar",
        "libnativespoof.so" to "system/lib64/libnativespoof.so",
        "miui-services.jar" to "system/system_ext/framework/miui-services.jar",
        "PowerKeeper.apk" to "system/system_ext/app/PowerKeeper/PowerKeeper.apk",
        "Settings.apk" to "system/system_ext/priv-app/Settings/Settings.apk"
    )

    private fun patchModuleBootPropsScript(rawScript: String): String {
        return rawScript.replaceFirst(
            "RP=\"/system_ext/bin/resetprop\"",
            "MOD_BIN=\"\$(cd \"\$(dirname \"\$0\")\" && pwd)\"\nRP=\"\$(command -v resetprop 2>/dev/null || true)\"\n[ -x \"\$RP\" ] || RP=\"\$MOD_BIN/resetprop\""
        )
    }

    fun buildModuleProp(moduleId: String, name: String, version: String, versionCode: String, author: String, description: String): String =
        "id=$moduleId\nname=$name\nversion=$version\nversionCode=$versionCode\nauthor=$author\ndescription=$description\n"

    fun buildKamToml(moduleId: String, name: String, version: String, versionCode: String, author: String, description: String): String =
        """
            [kam.module]
            id = "$moduleId"
            name = "$name"
            version = "$version"
            versionCode = $versionCode
            author = "$author"
            description = "$description"

            [kam.build]
            targets = ["magisk", "kernelsu", "apatch"]
            webui = false
        """.trimIndent() + "\n"

    fun buildCustomizeSh(
        label: String,
        hasPk: Boolean,
        hasSettings: Boolean,
        hasLib: Boolean,
        hasKeyboxVault: Boolean,
        hasTeesim: Boolean,
        hasBootProps: Boolean
    ): String {
        val replaceDirs = mutableListOf<String>()
        if (hasPk) replaceDirs.add("/system/system_ext/app/PowerKeeper")
        if (hasSettings) replaceDirs.add("/system/system_ext/priv-app/Settings")
        val replaceBlock = if (replaceDirs.isNotEmpty()) {
            "REPLACE=\"\n${replaceDirs.joinToString("\n")}\n\"\n"
        } else {
            ""
        }
        val extraPerms = mutableListOf<String>()
        if (hasLib) extraPerms.add("""set_perm "${'$'}MODPATH/system/lib64/libnativespoof.so" 0 0 0644""")
        if (hasTeesim) {
            extraPerms.addAll(
                listOf(
                    """set_perm_recursive "${'$'}MODPATH/teesim" 0 0 0755 0644""",
                    """set_perm "${'$'}MODPATH/teesim/supervisor" 0 0 0755""",
                    """set_perm "${'$'}MODPATH/teesim/teesim_sync" 0 0 0755""",
                    """set_perm "${'$'}MODPATH/teesim/daemon" 0 0 0755""",
                    """set_perm "${'$'}MODPATH/teesim/inject" 0 0 0755""",
                    """set_perm "${'$'}MODPATH/system/system_ext/lib64/libcertgen.so" 0 0 0644"""
                )
            )
        }
        if (hasBootProps) {
            extraPerms.add("""set_perm_recursive "${'$'}MODPATH/bin" 0 0 0755 0755""")
        }

        val teesimInit = when {
            hasTeesim -> """
ui_print "- Preparing /data/system/teesim (native Settings keybox integration)..."
mkdir -p /data/system/teesim/logs /data/system/teesim/persistent_keys 2>/dev/null
chmod 0755 /data/system/teesim /data/system/teesim/logs 2>/dev/null
chmod 0700 /data/system/teesim/persistent_keys 2>/dev/null
if [ ! -s /data/system/keybox.xml ] && [ -s /data/adb/tricky_store/keybox.xml ]; then
  cp -f /data/adb/tricky_store/keybox.xml /data/system/keybox.xml 2>/dev/null
  chown 1000:1000 /data/system/keybox.xml 2>/dev/null
  chmod 0640 /data/system/keybox.xml 2>/dev/null
  rm -f /data/local/tmp/keybox.xml 2>/dev/null
fi
if [ -d /data/adb/modules/tricky_store ] && [ "${'$'}(basename "${'$'}MODPATH")" != "tricky_store" ]; then
  touch /data/adb/modules/tricky_store/disable 2>/dev/null
fi
"""
            hasKeyboxVault -> """
if [ ! -s /data/system/keybox.xml ] && [ -s /data/adb/tricky_store/keybox.xml ]; then
  cp -f /data/adb/tricky_store/keybox.xml /data/system/keybox.xml 2>/dev/null
  chown 1000:1000 /data/system/keybox.xml 2>/dev/null
  chmod 0600 /data/system/keybox.xml 2>/dev/null
  rm -f /data/local/tmp/keybox.xml 2>/dev/null
elif [ -s /data/system/keybox.xml ]; then
  chown 1000:1000 /data/system/keybox.xml 2>/dev/null
  chmod 0600 /data/system/keybox.xml 2>/dev/null
  rm -f /data/local/tmp/keybox.xml 2>/dev/null
fi
if [ -d /data/adb/modules/tricky_store ] && [ "${'$'}(basename "${'$'}MODPATH")" != "tricky_store" ]; then
  touch /data/adb/modules/tricky_store/disable 2>/dev/null
fi
"""
            else -> ""
        }

        return """#!/system/bin/sh
SKIPUNZIP=0

${replaceBlock}ui_print "============================================="
ui_print " FrameworkForge HyperOS Patcher"
ui_print " Scope: $label | API: ${'$'}API | Arch: ${'$'}ARCH"
ui_print "============================================="

shadow_stale_oat() {
  for rel in "${'$'}@"; do
    if [ -f "${'$'}rel" ]; then
      target="${'$'}MODPATH${'$'}rel"
      mkdir -p "${'$'}(dirname "${'$'}target")"
      : > "${'$'}target"
    elif [ -f "/system${'$'}rel" ]; then
      target="${'$'}MODPATH/system${'$'}rel"
      mkdir -p "${'$'}(dirname "${'$'}target")"
      : > "${'$'}target"
    fi
  done
}

if [ -f "${'$'}MODPATH/system/system_ext/framework/miui-services.jar" ]; then
  shadow_stale_oat "/system_ext/framework/oat/arm64/miui-services.odex" "/system_ext/framework/oat/arm64/miui-services.vdex" "/system_ext/framework/oat/arm64/miui-services.art"
fi
if [ -f "${'$'}MODPATH/system/framework/services.jar" ]; then
  shadow_stale_oat "/system/framework/oat/arm64/services.odex" "/system/framework/oat/arm64/services.vdex" "/system/framework/oat/arm64/services.art"
fi

rm -rf /data/system/package_cache/* 2>/dev/null
rm -rf /data/dalvik-cache/arm64/*framework* /data/dalvik-cache/arm64/*services* /data/dalvik-cache/arm64/*PowerKeeper* /data/dalvik-cache/arm64/*Settings* 2>/dev/null
$teesimInit
[ -d "${'$'}MODPATH/system" ] && set_perm_recursive "${'$'}MODPATH/system" 0 0 0755 0644
${extraPerms.joinToString("\n")}
set_perm "${'$'}MODPATH/post-fs-data.sh" 0 0 0755
set_perm "${'$'}MODPATH/service.sh" 0 0 0755
set_perm "${'$'}MODPATH/action.sh" 0 0 0755
set_perm "${'$'}MODPATH/uninstall.sh" 0 0 0755

ui_print "- Done! Reboot to apply."
"""
    }

    private fun buildUpdateBinary(): String = """#!/sbin/sh
OUTFD="${'$'}2"
ZIPFILE="${'$'}3"
TMPDIR="/dev/tmp/module_install"
rm -rf "${'$'}TMPDIR"
mkdir -p "${'$'}TMPDIR"
unzip -o "${'$'}ZIPFILE" "customize.sh" -d "${'$'}TMPDIR" >/dev/null 2>&1
if [ -f "${'$'}TMPDIR/customize.sh" ]; then
  ui_print() { echo "ui_print ${'$'}1" >> "/proc/self/fd/${'$'}OUTFD"; echo "ui_print" >> "/proc/self/fd/${'$'}OUTFD"; }
  ui_print "- Flash via Magisk, KernelSU, or APatch Manager app."
fi
exit 0
"""

    private fun buildPostFsDataSh(hasBootProps: Boolean): String {
        val bp = if (hasBootProps) {
            "\nif [ -x \"\$MODDIR/bin/bootprops_spoof.sh\" ]; then\n  sh \"\$MODDIR/bin/bootprops_spoof.sh\" early 2>/dev/null || true\nfi\n"
        } else ""
        return """#!/system/bin/sh
MODDIR=${'$'}{0%/*}
MARKER="${'$'}MODDIR/.cache_cleaned"
PROP_VER="${'$'}(grep '^versionCode=' "${'$'}MODDIR/module.prop" 2>/dev/null | cut -d= -f2)"
LAST_VER="${'$'}(cat "${'$'}MARKER" 2>/dev/null)"
if [ "${'$'}PROP_VER" != "${'$'}LAST_VER" ]; then
  rm -rf /data/system/package_cache/* 2>/dev/null
  echo "${'$'}PROP_VER" > "${'$'}MARKER"
fi
$bp"""
    }

    private fun buildServiceSh(hasTeesim: Boolean, hasBootProps: Boolean, hasSettings: Boolean, hasNotif: Boolean): String {
        val bp = if (hasBootProps) {
            "\nif [ -x \"\$MODDIR/bin/bootprops_spoof.sh\" ]; then\n  sh \"\$MODDIR/bin/bootprops_spoof.sh\" late 2>/dev/null || true\nfi\n"
        } else ""
        val notif = if (hasNotif) {
            "\nif [ \"\$(getprop persist.sys.notiffix.enable)\" != \"false\" ] && [ \"\$(getprop persist.sys.notiffix.keep_gms)\" != \"false\" ]; then\n  dumpsys deviceidle whitelist +\"com.google.android.gms\" >/dev/null 2>&1\n  dumpsys deviceidle whitelist +\"com.google.android.gsf\" >/dev/null 2>&1\nfi\n"
        } else ""
        val teesim = if (hasTeesim) """
if [ -x "${'$'}MODDIR/teesim/teesim_sync" ]; then
  [ -z "${'$'}(getprop persist.sys.spoof.sync_seq)" ] && setprop persist.sys.spoof.sync_seq 0 2>/dev/null || true
  "${'$'}MODDIR/teesim/teesim_sync" --once 2>/dev/null || true
  if ! pidof teesim_sync >/dev/null 2>&1; then
    if [ -x "${'$'}MODDIR/teesim/supervisor" ]; then
      "${'$'}MODDIR/teesim/supervisor" "${'$'}MODDIR/teesim/teesim_sync" >/dev/null 2>&1 &
    else
      "${'$'}MODDIR/teesim/teesim_sync" >/dev/null 2>&1 &
    fi
  fi
fi
if [ -x "${'$'}MODDIR/teesim/supervisor" ] && [ -x "${'$'}MODDIR/teesim/daemon" ]; then
  if ! pidof TEESimulator >/dev/null 2>&1; then
    "${'$'}MODDIR/teesim/supervisor" "${'$'}MODDIR/teesim/daemon" "${'$'}MODDIR/teesim" >/dev/null 2>&1 &
  fi
fi
""" else ""
        val dexopt = if (hasSettings) """
DEXOPT_MARKER="${'$'}MODDIR/.settings_dexopt"
PROP_VER="${'$'}(grep '^versionCode=' "${'$'}MODDIR/module.prop" 2>/dev/null | cut -d= -f2)"
if [ "${'$'}(cat "${'$'}DEXOPT_MARKER" 2>/dev/null)" != "${'$'}PROP_VER" ]; then
  cmd package compile -m speed-profile com.android.settings >/dev/null 2>&1 || true
  echo "${'$'}PROP_VER" > "${'$'}DEXOPT_MARKER"
fi
""" else ""
        return "#!/system/bin/sh\nMODDIR=\${0%/*}\nwhile [ \"\$(getprop sys.boot_completed)\" != \"1\" ]; do\n  sleep 2\ndone\n$bp$notif$teesim$dexopt"
    }

    private fun buildActionSh(hasPif: Boolean, hasKeyboxVault: Boolean, hasFlagSecure: Boolean, hasNotif: Boolean, hasTeesim: Boolean, hasBootProps: Boolean): String {
        val sb = StringBuilder()
        sb.append("#!/system/bin/sh\necho \"=== FrameworkForge HyperOS Patcher ===\"\n")
        if (hasNotif) {
            sb.append("for p in persist.sys.notiffix.enable persist.sys.notiffix.keep_gms persist.sys.notiffix.bypass_bg persist.sys.notiffix.swipe_protect; do echo \"  \$p=\$(getprop \$p)\"; done\n")
        }
        if (hasPif || hasFlagSecure) {
            val props = buildList {
                if (hasPif) addAll(listOf("persist.sys.spoof.master", "persist.sys.spoof.pif_gms", "persist.sys.spoof.pif_vending", "persist.sys.spoof.photos", "persist.sys.spoof.spoof_sdk"))
                if (hasFlagSecure) add("persist.sys.spoof.disable_secure_window")
            }
            sb.append("for p in ${props.joinToString(" ")}; do echo \"  \$p=\$(getprop \$p)\"; done\n")
        }
        if (hasTeesim) {
            sb.append("echo \"  TEESimulator PID=\$(pidof TEESimulator 2>/dev/null || echo stopped)\"\n")
            sb.append("echo \"  teesim_sync PID=\$(pidof teesim_sync 2>/dev/null || echo stopped)\"\n")
        } else if (hasKeyboxVault) {
            sb.append("echo \"  KeyboxVault file=\$([ -s /data/system/keybox.xml ] && echo present || echo unset)\"\n")
        }
        if (hasBootProps) {
            sb.append("for p in ro.boot.verifiedbootstate ro.boot.vbmeta.device_state ro.boot.flash.locked; do echo \"  \$p=\$(getprop \$p)\"; done\n")
        }
        return sb.toString()
    }

    private fun buildUninstallSh(hasTeesim: Boolean, hasKeyboxVault: Boolean): String {
        val sb = StringBuilder("#!/system/bin/sh\n")
        if (hasTeesim) {
            sb.append("for proc in TEESimulator supervisor teesim_sync; do for pid in \$(pidof \"\$proc\" 2>/dev/null); do kill -9 \"\$pid\" 2>/dev/null; done; done\n")
        }
        sb.append("rm -rf /data/system/package_cache/* /data/dalvik-cache/arm64/*framework* /data/dalvik-cache/arm64/*services* /data/dalvik-cache/arm64/*PowerKeeper* /data/dalvik-cache/arm64/*Settings* 2>/dev/null\n")
        if (hasTeesim || hasKeyboxVault) {
            sb.append("rm -f /data/adb/modules/tricky_store/disable 2>/dev/null\n")
        }
        return sb.toString()
    }

    fun export(
        sourceDir: File,
        outputZip: File,
        includeArtifacts: Set<String>,
        label: String,
        enablePif: Boolean,
        enableKeyboxVault: Boolean,
        enableFlagSecure: Boolean,
        enableNotifCore: Boolean,
        logger: PatchLogger
    ): File {
        val fileMappings = mutableListOf<Triple<File, String, Boolean>>()
        for ((fname, arc) in CANDIDATE_MAPPINGS) {
            if (fname !in includeArtifacts) continue
            val fp = File(sourceDir, fname)
            if (fp.isFile) fileMappings.add(Triple(fp, arc, false))
        }

        val sextDir = File(sourceDir, "system_ext")
        var hasTeesim = false
        if ("teesim" in includeArtifacts) {
            val teesimFiles = listOf(
                Triple("etc/teesim/supervisor", "teesim/supervisor", true),
                Triple("etc/teesim/teesim_sync", "teesim/teesim_sync", true),
                Triple("etc/teesim/inject", "teesim/inject", true),
                Triple("lib64/libTEESimulator.so", "teesim/libTEESimulator.so", false),
                Triple("etc/teesim/tee_classes.dex", "teesim/tee_classes.dex", false),
                Triple("etc/teesim/keybox_fetch.dex", "teesim/keybox_fetch.dex", false),
                Triple("lib64/libcertgen.so", "system/system_ext/lib64/libcertgen.so", false),
                Triple("etc/teesim/default_target.txt", "system/system_ext/etc/teesim/default_target.txt", false),
                Triple("etc/teesim/default_security_patch.txt", "system/system_ext/etc/teesim/default_security_patch.txt", false)
            )
            val resolved = teesimFiles.mapNotNull { (rel, arc, exec) ->
                val f = File(sextDir, rel)
                if (f.isFile) Triple(f, arc, exec) else null
            }
            if (resolved.size == teesimFiles.size) {
                fileMappings.addAll(resolved)
                hasTeesim = true
            }
        }

        var hasBootProps = false
        var bootPropsScript: String? = null
        if ("boot-props" in includeArtifacts) {
            val bpScript = File(sextDir, "bin/bootprops_spoof.sh")
            val rp = File(sextDir, "bin/resetprop")
            if (bpScript.isFile && rp.isFile) {
                bootPropsScript = patchModuleBootPropsScript(bpScript.readText(Charsets.UTF_8))
                fileMappings.add(Triple(rp, "bin/resetprop", true))
                hasBootProps = true
            }
        }

        if (fileMappings.isEmpty() && bootPropsScript == null) {
            error("No patched artifacts found to export into module ZIP.")
        }

        val hasPk = fileMappings.any { it.second.endsWith("PowerKeeper.apk") }
        val hasSettings = fileMappings.any { it.second.endsWith("Settings.apk") }
        val hasLib = fileMappings.any { it.second.endsWith("libnativespoof.so") }
        val desc = "FrameworkForge HyperOS Patcher ($label). Configure via System Settings."

        outputZip.parentFile?.mkdirs()
        if (outputZip.exists()) outputZip.delete()

        val textEntries = mutableListOf(
            Triple("module.prop", buildModuleProp(DEFAULT_MODULE_ID, DEFAULT_MODULE_NAME, DEFAULT_MODULE_VERSION, DEFAULT_MODULE_VERSION_CODE, DEFAULT_MODULE_AUTHOR, desc), false),
            Triple("kam.toml", buildKamToml(DEFAULT_MODULE_ID, DEFAULT_MODULE_NAME, DEFAULT_MODULE_VERSION, DEFAULT_MODULE_VERSION_CODE, DEFAULT_MODULE_AUTHOR, desc), false),
            Triple("META-INF/com/google/android/updater-script", "#MAGISK\n", false),
            Triple("META-INF/com/google/android/update-binary", buildUpdateBinary(), true),
            Triple("customize.sh", buildCustomizeSh(label, hasPk, hasSettings, hasLib, enableKeyboxVault, hasTeesim, hasBootProps), true),
            Triple("post-fs-data.sh", buildPostFsDataSh(hasBootProps), true),
            Triple("service.sh", buildServiceSh(hasTeesim, hasBootProps, hasSettings, enableNotifCore || hasPk), true),
            Triple("action.sh", buildActionSh(enablePif, enableKeyboxVault, enableFlagSecure, enableNotifCore || hasPk, hasTeesim, hasBootProps), true),
            Triple("uninstall.sh", buildUninstallSh(hasTeesim, enableKeyboxVault), true)
        )
        if (hasTeesim) {
            textEntries.add(Triple("teesim/daemon", MODULE_TEESIM_DAEMON_SH, true))
            textEntries.add(Triple("sepolicy.rule", SEPOLICY_RULE_TEESIM, false))
        }
        if (hasBootProps && bootPropsScript != null) {
            textEntries.add(Triple("bin/bootprops_spoof.sh", bootPropsScript, true))
        }

        val buf = ByteArray(64 * 1024)
        ZipOutputStream(BufferedOutputStream(FileOutputStream(outputZip), 64 * 1024)).use { zos ->
            zos.setLevel(Deflater.BEST_SPEED)
            for ((arc, content, _) in textEntries) {
                zos.putNextEntry(ZipEntry(arc))
                zos.write(content.toByteArray(Charsets.UTF_8))
                zos.closeEntry()
            }
            for ((src, arc, _) in fileMappings) {
                zos.putNextEntry(ZipEntry(arc))
                FileInputStream(src).use { fis ->
                    while (true) {
                        val n = fis.read(buf)
                        if (n <= 0) break
                        zos.write(buf, 0, n)
                    }
                }
                zos.closeEntry()
            }
        }
        logger.log("[+] Exported Module ZIP: ${outputZip.name} (${outputZip.length() / (1024 * 1024)} MB)")
        return outputZip
    }
}
