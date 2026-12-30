package com.frameworkforge.patcher.engine

import android.content.Context
import android.os.Environment
import com.frameworkforge.patcher.model.InputFiles
import com.frameworkforge.patcher.model.PatchConfig
import java.io.File

/**
 * Coordinates the full FrameworkForge patching pipeline inside internal ext4 cache
 * (`context.cacheDir/ff_work`), then writes selected outputs to `/sdcard/<folder>/`.
 */
object PatchOrchestrator {

    fun resolveOutputDir(folderName: String): File {
        val clean = folderName.trim()
            .replace(Regex("""[/\\:*?"<>|]+"""), "_")
            .trim('.')
            .ifEmpty { "FrameworkForge_Out" }
        return File(Environment.getExternalStorageDirectory(), clean)
    }

    fun run(
        context: Context,
        config: PatchConfig,
        inputs: InputFiles,
        logger: PatchLogger
    ): File {
        require(config.hasAnyFeature) { "Select at least 1 patch option." }
        require(config.hasAnyOutput) { "Select at least 1 output format." }

        val workRoot = File(context.cacheDir, "ff_work").apply { deleteRecursively(); mkdirs() }
        val stageOut = File(workRoot, "out").apply { mkdirs() }
        val builtArtifacts = linkedSetOf<String>()

        val finalOutDir = resolveOutputDir(config.outputFolderName)
        finalOutDir.mkdirs()

        val label = config.featureLabel()
        val zipPrefix = config.zipPrefix()

        try {
            logger.log("=============================================")
            logger.log(" FrameworkForge Standalone Patcher v2.1.3")
            logger.log(" Features : $label")
            logger.log(" Output   : ${finalOutDir.absolutePath}")
            logger.log("=============================================")

            val totalSteps = listOf(
                config.needsFrameworkJar,
                config.enablePif,
                config.needsServicesJar,
                config.enableNotifCore,
                config.enableFlagSecure && config.needsMiuiServicesJar,
                config.enablePowerKeeper,
                config.needsSettingsApk,
                config.activeTeesim || config.activeBootProps,
                config.outputRaw,
                config.outputModuleZip,
                config.outputTwrpZip
            ).count { it }.coerceAtLeast(1)
            var doneSteps = 0

            fun stepDone(stageName: String) {
                doneSteps++
                val pct = ((doneSteps * 100) / totalSteps).coerceIn(0, 100)
                logger.progress(pct, stageName)
            }

            // 1. framework.jar
            if (config.needsFrameworkJar) {
                val fwIn = requireNotNull(inputs.frameworkJar) { "framework.jar is not selected." }
                logger.progress(((doneSteps * 100) / totalSteps), "Patching framework.jar...")
                SpoofPatcher.patchFramework(
                    context = context,
                    fwIn = fwIn,
                    fwOut = File(stageOut, "framework.jar"),
                    workDir = workRoot,
                    enablePif = config.enablePif,
                    enableFlagSecure = config.enableFlagSecure,
                    enablePhotosSpoof = config.effectivePhotosSpoof,
                    logger = logger
                )
                builtArtifacts.add("framework.jar")
                stepDone("framework.jar done")
            }

            // 1b. libnativespoof.so
            if (config.enablePif) {
                val soOut = File(stageOut, "libnativespoof.so")
                context.assets.open("payload/spoof/libnativespoof.so").use { ins ->
                    soOut.outputStream().use { outs -> ins.copyTo(outs) }
                }
                builtArtifacts.add("libnativespoof.so")
                logger.log("[+] Staged libnativespoof.so")
                stepDone("libnativespoof.so staged")
            }

            // 2. services.jar
            if (config.needsServicesJar) {
                val srvIn = requireNotNull(inputs.servicesJar) { "services.jar is not selected." }
                logger.progress(((doneSteps * 100) / totalSteps), "Patching services.jar...")
                SpoofPatcher.patchServices(
                    context = context,
                    srvIn = srvIn,
                    srvOut = File(stageOut, "services.jar"),
                    workDir = workRoot,
                    enableFlagSecure = config.enableFlagSecure,
                    enableKeyboxVault = config.enableKeyboxVault,
                    logger = logger
                )
                builtArtifacts.add("services.jar")
                stepDone("services.jar done")
            }

            // 3. miui-services.jar (notif-core and/or flag-secure)
            val msOut = File(stageOut, "miui-services.jar")
            if (config.enableNotifCore) {
                val msIn = requireNotNull(inputs.miuiServicesJar) { "miui-services.jar is not selected." }
                logger.progress(((doneSteps * 100) / totalSteps), "Patching miui-services.jar (CN Notif)...")
                NotifPatcher.patchMiuiServicesNotif(
                    context = context,
                    miuiIn = msIn,
                    miuiOut = msOut,
                    workDir = workRoot,
                    logger = logger
                )
                builtArtifacts.add("miui-services.jar")
                stepDone("miui-services.jar (CN Notif) done")
            }
            if (config.enableFlagSecure && config.needsMiuiServicesJar) {
                val msSrc = if (msOut.isFile) msOut else requireNotNull(inputs.miuiServicesJar) { "miui-services.jar is not selected." }
                logger.progress(((doneSteps * 100) / totalSteps), "Patching miui-services.jar (FLAG_SECURE)...")
                SpoofPatcher.patchMiuiServicesSecure(
                    miuiIn = msSrc,
                    miuiOut = msOut,
                    workDir = workRoot,
                    logger = logger
                )
                builtArtifacts.add("miui-services.jar")
                stepDone("miui-services.jar (FLAG_SECURE) done")
            }

            // 4. PowerKeeper.apk
            if (config.enablePowerKeeper) {
                val pkIn = requireNotNull(inputs.powerKeeperApk) { "PowerKeeper.apk is not selected." }
                logger.progress(((doneSteps * 100) / totalSteps), "Patching PowerKeeper.apk...")
                NotifPatcher.patchPowerKeeper(
                    pkIn = pkIn,
                    pkOut = File(stageOut, "PowerKeeper.apk"),
                    workDir = workRoot,
                    logger = logger
                )
                builtArtifacts.add("PowerKeeper.apk")
                stepDone("PowerKeeper.apk done")
            }

            // 5. Settings.apk (Streaming binary ARSC + ZIP)
            if (config.needsSettingsApk) {
                System.gc()
                val stIn = requireNotNull(inputs.settingsApk) { "Settings.apk is not selected." }
                logger.progress(((doneSteps * 100) / totalSteps), "Patching Settings.apk...")
                SettingsPatcher.patchSettings(
                    context = context,
                    settingsIn = stIn,
                    settingsOut = File(stageOut, "Settings.apk"),
                    workDir = workRoot,
                    includePifKeybox = config.effectiveSpoofMenu,
                    includePhotos = config.effectivePhotosMenu,
                    includeAppSpoof = config.effectiveAppSpoofMenu,
                    includeFlagSecureMenu = config.effectiveFlagSecureMenu,
                    includeNotifUi = config.enableNotifUi,
                    logger = logger
                )
                builtArtifacts.add("Settings.apk")
                stepDone("Settings.apk done")
            }

            // 6. Native TEESimulator-RS / BootProps staging
            if (config.activeTeesim || config.activeBootProps) {
                logger.progress(((doneSteps * 100) / totalSteps), "Staging native system_ext...")
                TeesimStager.stage(
                    context = context,
                    outDir = stageOut,
                    enableTeesim = config.activeTeesim,
                    enableBootProps = config.activeBootProps,
                    logger = logger
                )
                if (config.activeTeesim) builtArtifacts.add("teesim")
                if (config.activeBootProps) builtArtifacts.add("boot-props")
                stepDone("Native overlay staged")
            }

            // 7. Write Raw files to /sdcard/<folder>/
            if (config.outputRaw) {
                logger.progress(((doneSteps * 100) / totalSteps), "Saving raw output files...")
                val applySh = TwrpExporter.buildApplyScript(
                    builtArtifacts = builtArtifacts,
                    label = label,
                    enableKeyboxVault = config.enableKeyboxVault,
                    enableTeesim = config.activeTeesim,
                    enableBootProps = config.activeBootProps
                )
                val rollbackSh = TwrpExporter.buildRollbackScript(
                    builtArtifacts = builtArtifacts,
                    label = label,
                    enableKeyboxVault = config.enableKeyboxVault,
                    enableTeesim = config.activeTeesim,
                    enableBootProps = config.activeBootProps
                )
                File(finalOutDir, "apply_rom_patches.sh").writeText(applySh, Charsets.UTF_8)
                File(finalOutDir, "rollback_rom_patches.sh").writeText(rollbackSh, Charsets.UTF_8)

                for (name in listOf("framework.jar", "services.jar", "libnativespoof.so", "miui-services.jar", "PowerKeeper.apk", "Settings.apk")) {
                    val src = File(stageOut, name)
                    if (src.isFile) {
                        val dst = File(finalOutDir, name)
                        src.copyTo(dst, overwrite = true)
                        logger.log("[+] Saved raw: ${dst.name}")
                    }
                }
                val sextSrc = File(stageOut, "system_ext")
                if (sextSrc.isDirectory) {
                    val sextDst = File(finalOutDir, "system_ext")
                    sextDst.deleteRecursively()
                    sextSrc.copyRecursively(sextDst, overwrite = true)
                    logger.log("[+] Saved raw overlay: system_ext/")
                }
                stepDone("Raw files saved")
            }

            // 8. Export Magisk / KernelSU / APatch Module ZIP
            if (config.outputModuleZip) {
                logger.progress(((doneSteps * 100) / totalSteps), "Building Module ZIP...")
                ModuleExporter.export(
                    sourceDir = stageOut,
                    outputZip = File(finalOutDir, "${zipPrefix}_module.zip"),
                    includeArtifacts = builtArtifacts,
                    label = label,
                    enablePif = config.enablePif,
                    enableKeyboxVault = config.enableKeyboxVault,
                    enableFlagSecure = config.enableFlagSecure,
                    enableNotifCore = config.enableNotifCore,
                    logger = logger
                )
                stepDone("Module ZIP done")
            }

            // 9. Export TWRP / OrangeFox Flashable ZIP
            if (config.outputTwrpZip) {
                logger.progress(((doneSteps * 100) / totalSteps), "Building TWRP ZIP...")
                TwrpExporter.export(
                    context = context,
                    sourceDir = stageOut,
                    outputZip = File(finalOutDir, "${zipPrefix}_twrp.zip"),
                    builtArtifacts = builtArtifacts,
                    label = label,
                    enableKeyboxVault = config.enableKeyboxVault,
                    enableTeesim = config.activeTeesim,
                    enableBootProps = config.activeBootProps,
                    logger = logger
                )
                stepDone("TWRP ZIP done")
            }

            logger.progress(100, "Done!")
            logger.log("=============================================")
            logger.log("[DONE] All outputs saved to:")
            logger.log("       ${finalOutDir.absolutePath}")
            logger.log("=============================================")
            return finalOutDir
        } finally {
            workRoot.deleteRecursively()
        }
    }
}
