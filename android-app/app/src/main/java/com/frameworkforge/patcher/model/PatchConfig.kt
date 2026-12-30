package com.frameworkforge.patcher.model

import java.io.File

enum class AttestationMode {
    IN_FRAMEWORK,
    NATIVE,
    NONE
}

data class PatchConfig(
    val attestationMode: AttestationMode = AttestationMode.IN_FRAMEWORK,
    val enablePif: Boolean = true,
    val enableSpoofUi: Boolean = true,
    val enableFlagSecure: Boolean = false,
    val enableTeesim: Boolean = false,
    val enableBootProps: Boolean = false,
    val enableNotifCore: Boolean = false,
    val enablePowerKeeper: Boolean = false,
    val enableNotifUi: Boolean = false,
    val outputRaw: Boolean = true,
    val outputModuleZip: Boolean = true,
    val outputTwrpZip: Boolean = true,
    val outputFolderName: String = "FrameworkForge_Out"
) {
    val activeTeesim: Boolean
        get() = attestationMode == AttestationMode.NATIVE && enableTeesim

    val activeBootProps: Boolean
        get() = attestationMode == AttestationMode.NATIVE && enableBootProps

    val enableKeyboxVault: Boolean
        get() = attestationMode == AttestationMode.IN_FRAMEWORK

    val needsFrameworkJar: Boolean
        get() = enablePif || enableFlagSecure

    val needsServicesJar: Boolean
        get() = enableKeyboxVault || enableFlagSecure

    val needsMiuiServicesJar: Boolean
        get() = enableNotifCore || enableFlagSecure

    val needsPowerKeeperApk: Boolean
        get() = enablePowerKeeper

    val needsSettingsApk: Boolean
        get() = enableSpoofUi || enableNotifUi

    val hasAnyFeature: Boolean
        get() = enablePif || enableKeyboxVault || enableFlagSecure || enableSpoofUi ||
            activeTeesim || activeBootProps || enableNotifCore || enablePowerKeeper || enableNotifUi

    val hasAnyOutput: Boolean
        get() = outputRaw || outputModuleZip || outputTwrpZip

    fun selectedFeatures(): List<String> = buildList {
        if (enablePif) add("pif")
        if (enableKeyboxVault) add("keybox-vault")
        if (enableFlagSecure) add("flag-secure")
        if (enableSpoofUi) add("spoof-ui")
        if (activeTeesim) add("teesim")
        if (activeBootProps) add("boot-props")
        if (enableNotifCore) add("notif-core")
        if (enablePowerKeeper) add("powerkeeper")
        if (enableNotifUi) add("notif-ui")
    }

    fun featureLabel(): String = selectedFeatures().joinToString(",")

    fun modeSlug(): String {
        val hasSpoof = enablePif || enableKeyboxVault || enableFlagSecure || enableSpoofUi || activeTeesim || activeBootProps
        val hasNotif = enableNotifCore || enablePowerKeeper || enableNotifUi
        return when {
            hasSpoof && hasNotif -> "both"
            hasSpoof -> "spoof"
            hasNotif -> "notif"
            else -> "custom"
        }
    }

    fun zipPrefix(): String {
        val base = "FrameworkForge_${modeSlug()}"
        return if (activeTeesim || activeBootProps) "${base}_native" else base
    }
}

data class InputFiles(
    val frameworkJar: File? = null,
    val servicesJar: File? = null,
    val miuiServicesJar: File? = null,
    val powerKeeperApk: File? = null,
    val settingsApk: File? = null
)
