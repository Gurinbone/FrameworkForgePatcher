package com.frameworkforge.patcher.model

import java.io.File

enum class AttestationMode {
    IN_FRAMEWORK,
    NATIVE,
    NONE
}

data class PatchConfig(
    val attestationMode: AttestationMode = AttestationMode.IN_FRAMEWORK,
    val enableFlagSecure: Boolean = false,
    val enableCnNotifFix: Boolean = false,
    // Settings.apk UI menu choices (Option 2 — all default ON when parent feature is enabled)
    val addSpoofMenu: Boolean = true,
    val includePhotosMenu: Boolean = true,
    val includeAppSpoofMenu: Boolean = true,
    val includeFlagSecureInSpoofMenu: Boolean = true,
    val addStandaloneFlagSecureMenu: Boolean = true,
    val addNotifMenu: Boolean = true,
    // Outputs
    val outputRaw: Boolean = true,
    val outputModuleZip: Boolean = true,
    val outputTwrpZip: Boolean = true,
    val outputFolderName: String = "FrameworkForge_Out"
) {
    val hasSpoofMode: Boolean
        get() = attestationMode != AttestationMode.NONE

    val enablePif: Boolean
        get() = hasSpoofMode

    val enableKeyboxVault: Boolean
        get() = attestationMode == AttestationMode.IN_FRAMEWORK

    val activeTeesim: Boolean
        get() = attestationMode == AttestationMode.NATIVE

    val activeBootProps: Boolean
        get() = attestationMode == AttestationMode.NATIVE

    val enableNotifCore: Boolean
        get() = enableCnNotifFix

    val enablePowerKeeper: Boolean
        get() = enableCnNotifFix

    val hasAnyCnMod: Boolean
        get() = enableCnNotifFix

    val effectiveSpoofMenu: Boolean
        get() = hasSpoofMode && addSpoofMenu

    /**
     * When the user skips Settings.apk in a spoof mode (e.g., custom ROMs like HyperLagOS
     * that ship their own menu), keep the full Google Photos hook in framework.jar.
     * When Spoofing & Integrity menu IS included and Photos is unchecked, strip the hook too.
     */
    val effectivePhotosSpoof: Boolean
        get() = hasSpoofMode && (!addSpoofMenu || includePhotosMenu)

    val effectivePhotosMenu: Boolean
        get() = effectiveSpoofMenu && includePhotosMenu

    val effectiveAppSpoofMenu: Boolean
        get() = effectiveSpoofMenu && includeAppSpoofMenu

    val effectiveFlagSecureMenu: Boolean
        get() = enableFlagSecure && (
            (effectiveSpoofMenu && includeFlagSecureInSpoofMenu) ||
                (!hasSpoofMode && addStandaloneFlagSecureMenu)
            )

    val enableSpoofUi: Boolean
        get() = effectiveSpoofMenu || effectiveFlagSecureMenu

    val enableNotifUi: Boolean
        get() = hasAnyCnMod && addNotifMenu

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
        get() = hasSpoofMode || enableFlagSecure || hasAnyCnMod

    val hasAnyOutput: Boolean
        get() = outputRaw || outputModuleZip || outputTwrpZip

    fun selectedFeatures(): List<String> = buildList {
        if (enablePif) add("pif")
        if (enableKeyboxVault) add("keybox-vault")
        if (activeTeesim) add("teesim")
        if (activeBootProps) add("boot-props")
        if (enableFlagSecure) add("flag-secure")
        if (effectiveSpoofMenu) add("spoof-ui")
        if (!effectiveSpoofMenu && effectiveFlagSecureMenu) add("flag-secure-ui")
        if (enableNotifCore) add("notif-core")
        if (enablePowerKeeper) add("powerkeeper")
        if (enableNotifUi) add("notif-ui")
    }

    fun featureLabel(): String = selectedFeatures().joinToString(",")

    fun modeSlug(): String {
        val hasSpoof = hasSpoofMode || enableFlagSecure || enableSpoofUi
        val hasNotif = hasAnyCnMod || enableNotifUi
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
