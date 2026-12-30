package com.frameworkforge.patcher.engine

import android.content.Context
import com.reandroid.apk.ApkModule
import com.reandroid.archive.ByteInputSource
import com.reandroid.arsc.chunk.PackageBlock
import com.reandroid.arsc.chunk.xml.ResXmlDocument
import com.reandroid.arsc.chunk.xml.ResXmlElement
import java.io.ByteArrayOutputStream
import java.io.File

/**
 * Pure-Java `Settings.apk` patcher powered by `io.github.reandroid:ARSCLib:1.4.0`.
 * Edits binary AXML and `resources.arsc` directly without `apktool`, `aapt2`, or `framework-res.apk`.
 */
object SettingsPatcher {

    const val ANDROID_NS = "http://schemas.android.com/apk/res/android"
    const val RES_AUTO_NS = "http://schemas.android.com/apk/res-auto"

    // Standard Android public attr resource IDs (verified from framework-res.apk)
    const val ATTR_TITLE = 0x010101e1
    const val ATTR_KEY = 0x010101e8
    const val ATTR_SUMMARY = 0x010101e9
    const val ATTR_DEFAULT_VALUE = 0x010101ed
    const val ATTR_FRAGMENT = 0x010102e3

    private const val PREF_CLS = "com.android.settingslib.miuisettings.preference.Preference"
    private const val PREF_CAT_CLS = "com.android.settingslib.miuisettings.preference.PreferenceCategory"
    private const val CHECKBOX_PREF_CLS = "com.android.settingslib.miuisettings.preference.CheckBoxPreference"
    private const val VALUE_PREF_CLS = "com.android.settingslib.miuisettings.preference.ValuePreference"

    private fun ResXmlDocument.toBinaryBytes(): ByteArray {
        refreshFull()
        val baos = ByteArrayOutputStream()
        writeBytes(baos)
        return baos.toByteArray()
    }

    private fun addCategory(root: ResXmlElement, title: String, key: String): ResXmlElement {
        val cat = root.newElement(PREF_CAT_CLS)
        cat.getOrCreateAndroidAttribute("title", ATTR_TITLE).setValueAsString(title)
        cat.getOrCreateAndroidAttribute("key", ATTR_KEY).setValueAsString(key)
        return cat
    }

    private fun addCheckBox(
        cat: ResXmlElement,
        key: String,
        title: String,
        summary: String,
        defaultValue: Boolean
    ) {
        val el = cat.newElement(CHECKBOX_PREF_CLS)
        el.getOrCreateAndroidAttribute("key", ATTR_KEY).setValueAsString(key)
        el.getOrCreateAndroidAttribute("title", ATTR_TITLE).setValueAsString(title)
        el.getOrCreateAndroidAttribute("summary", ATTR_SUMMARY).setValueAsString(summary)
        el.getOrCreateAndroidAttribute("defaultValue", ATTR_DEFAULT_VALUE).setValueAsBoolean(defaultValue)
    }

    private fun addPreference(cat: ResXmlElement, key: String, title: String, summary: String) {
        val el = cat.newElement(PREF_CLS)
        el.getOrCreateAndroidAttribute("key", ATTR_KEY).setValueAsString(key)
        el.getOrCreateAndroidAttribute("title", ATTR_TITLE).setValueAsString(title)
        el.getOrCreateAndroidAttribute("summary", ATTR_SUMMARY).setValueAsString(summary)
    }

    private fun addValuePreference(
        cat: ResXmlElement,
        key: String,
        title: String,
        summary: String,
        settingsPrefix: String?,
        showRightArrowId: Int
    ) {
        val el = cat.newElement(VALUE_PREF_CLS)
        el.getOrCreateAndroidAttribute("key", ATTR_KEY).setValueAsString(key)
        el.getOrCreateAndroidAttribute("title", ATTR_TITLE).setValueAsString(title)
        el.getOrCreateAndroidAttribute("summary", ATTR_SUMMARY).setValueAsString(summary)
        if (showRightArrowId != 0 && settingsPrefix != null) {
            el.getOrCreateAttribute(RES_AUTO_NS, settingsPrefix, "showRightArrow", showRightArrowId)
                .setValueAsBoolean(true)
        }
    }

    fun buildSpoofSettingsDoc(
        pkg: PackageBlock?,
        showRightArrowId: Int,
        includeFlagSecure: Boolean
    ): ResXmlDocument {
        val doc = ResXmlDocument()
        if (pkg != null) doc.setPackageBlock(pkg)
        val root = doc.getOrCreateElement("PreferenceScreen")
        root.getOrCreateNamespace(ANDROID_NS, "android")
        val settingsPrefix = if (showRightArrowId != 0) {
            root.getOrCreateNamespace(RES_AUTO_NS, "settings").prefix
        } else {
            null
        }
        root.getOrCreateAndroidAttribute("title", ATTR_TITLE).setValueAsString("Spoofing & integrity")

        val masterCat = addCategory(root, "Master switch", "master_controls_category")
        addCheckBox(
            masterCat,
            "persist.sys.spoof.master",
            "Enable spoofing",
            "Global switch for device spoofing and integrity features",
            true
        )

        val featCat = addCategory(root, "Play Integrity", "features_category")
        addCheckBox(featCat, "persist.sys.spoof.pif_gms", "Google Play Services", "Pass Play Integrity verification checks", true)
        addCheckBox(featCat, "persist.sys.spoof.pif_vending", "Google Play Store", "Spoof Store identity using active PIF profile", true)
        addCheckBox(featCat, "persist.sys.spoof.photos", "Google Photos", "Unlimited original-quality backup (Pixel XL)", true)
        if (includeFlagSecure) {
            addCheckBox(
                featCat,
                "persist.sys.spoof.disable_secure_window",
                "Disable secure window flag",
                "Allow screenshots and screen recording across all apps",
                true
            )
        }

        val pifCat = addCategory(root, "Device profile", "pif_profile_category")
        addPreference(pifCat, "fetch_pif_profile", "Fetch official Pixel profile", "Browse and choose latest Google Pixel Canary or Beta fingerprint")
        addValuePreference(pifCat, "select_pif_file", "Active profile", "Using stock device fingerprint — fetch above or tap to import .json/.prop", settingsPrefix, showRightArrowId)
        addPreference(pifCat, "clear_pif_file", "Clear active profile", "Remove spoofed profile and use stock device fingerprint")
        addCheckBox(pifCat, "persist.sys.spoof.spoof_sdk", "Spoof initial SDK (<= 32)", "Cap first API level to 32; off uses real devices SDK", true)

        val kbCat = addCategory(root, "Hardware keystore", "keybox_category")
        addCheckBox(kbCat, "persist.sys.spoof.auto_keybox", "Auto-fetch keybox", "Validate on boot & daily; auto-fetch if missing, revoked, or updated", true)
        addPreference(kbCat, "fetch_keybox", "Fetch keybox", "Download & verify latest keybox (AlwaysStrong mirror + Google CRL)")
        addValuePreference(kbCat, "select_keybox_file", "Attestation keybox", "Tap to import custom keybox .xml file", settingsPrefix, showRightArrowId)
        addPreference(kbCat, "clear_keybox_file", "Clear custom keybox", "Revert to device physical hardware TEE")
        addCheckBox(kbCat, "persist.sys.spoof.tee_all_apps", "Auto-target all user apps (TEE)", "Automatically include installed third-party apps in hardware attestation", true)

        val appCat = addCategory(root, "App spoofing", "app_spoof_category")
        addValuePreference(appCat, "manage_app_spoof", "Configured applications", "Select apps and choose specific device profiles", settingsPrefix, showRightArrowId)
        addValuePreference(appCat, "manage_custom_profiles", "Custom device profiles", "Create, edit, and save custom device models", settingsPrefix, showRightArrowId)
        addPreference(appCat, "kill_spoofed_apps", "Restart spoofed applications", "Force stop configured apps to apply changes immediately")

        return doc
    }

    fun buildNotifSettingsDoc(pkg: PackageBlock?): ResXmlDocument {
        val doc = ResXmlDocument()
        if (pkg != null) doc.setPackageBlock(pkg)
        val root = doc.getOrCreateElement("PreferenceScreen")
        root.getOrCreateNamespace(ANDROID_NS, "android")
        root.getOrCreateAndroidAttribute("title", ATTR_TITLE).setValueAsString("CN notification fix")

        val masterCat = addCategory(root, "Master switch", "notiffix_master_category")
        addCheckBox(
            masterCat,
            "persist.sys.notiffix.enable",
            "Fix CN notifications",
            "Deliver push notifications reliably without switching ROM UI to Global",
            true
        )

        val rulesCat = addCategory(root, "Delivery & keep-alive rules", "notiffix_rules_category")
        addCheckBox(rulesCat, "persist.sys.notiffix.keep_gms", "Keep GMS & FCM push unfrozen", "Prevent Greeze and PowerKeeper from freezing Play Services and deferring GCM/FCM broadcasts while screen is off", true)
        addCheckBox(rulesCat, "persist.sys.notiffix.bypass_bg", "Global background push policy", "Use Global Greeze push exemption, keep JobScheduler jobs, allow WakePath/AutoStart push restarts, and allow full-screen call alerts", true)
        addCheckBox(rulesCat, "persist.sys.notiffix.swipe_protect", "Protect push apps on Recents swipe", "Close only the UI task card without killing FCM/push-capable background app processes when swiped from Recents", true)

        val actCat = addCategory(root, "Diagnostics & tools", "notiffix_actions_category")
        addPreference(actCat, "notiffix_apply_now", "Apply & wake GMS / push", "Clear Greeze GMS net limit, disable GMS idle throttle, and reset PowerKeeper GMS limit state now")
        addPreference(actCat, "notiffix_status", "Current policy status", "Checking active hooks...")

        return doc
    }

    private fun elementHasKey(root: ResXmlElement, key: String): Boolean {
        val it = root.recursiveElements()
        while (it.hasNext()) {
            val el = it.next() as? ResXmlElement ?: continue
            val attrs = el.attributes
            while (attrs.hasNext()) {
                val a = attrs.next()
                if ((a.nameId == ATTR_KEY || a.name == "key") && a.valueAsString == key) {
                    return true
                }
            }
        }
        return false
    }

    private fun findElementByKey(root: ResXmlElement, key: String): ResXmlElement? {
        val it = root.recursiveElements()
        while (it.hasNext()) {
            val el = it.next() as? ResXmlElement ?: continue
            val attrs = el.attributes
            while (attrs.hasNext()) {
                val a = attrs.next()
                if ((a.nameId == ATTR_KEY || a.name == "key") && a.valueAsString == key) {
                    return el
                }
            }
        }
        return null
    }

    private fun findNextDexNameFromZipMap(apkModule: ApkModule, markerDescriptor: String): String {
        val dexNameRe = Regex("""^classes(\d*)\.dex$""")
        var maxNum = 1
        val zmap = apkModule.zipEntryMap
        for (src in zmap.listInputSources()) {
            val m = dexNameRe.matchEntire(src.name) ?: continue
            val num = if (m.groupValues[1].isEmpty()) 1 else m.groupValues[1].toInt()
            if (num > maxNum) maxNum = num
            val tmp = ByteArrayOutputStream()
            src.openStream().use { it.copyTo(tmp) }
            if (String(tmp.toByteArray(), Charsets.ISO_8859_1).contains(markerDescriptor)) {
                return src.name
            }
        }
        return "classes${maxNum + 1}.dex"
    }

    private fun putBinaryEntry(apkModule: ApkModule, path: String, bytes: ByteArray) {
        val zmap = apkModule.zipEntryMap
        zmap.remove(path)
        zmap.add(ByteInputSource(bytes, path))
    }

    fun patchSettings(
        context: Context,
        settingsIn: File,
        settingsOut: File,
        workDir: File,
        includeSpoofUi: Boolean,
        includeNotifUi: Boolean,
        includeFlagSecure: Boolean,
        logger: PatchLogger
    ) {
        if (!includeSpoofUi && !includeNotifUi) return
        logger.log(">>> PATCHING SETTINGS.APK (PURE JAVA ARSCLib 1.4.0)")

        val settingsWork = File(workDir, "settings").apply { deleteRecursively(); mkdirs() }
        val unaligned = File(settingsWork, "Settings_unaligned.apk")

        val apkModule = ApkModule.loadApkFile(settingsIn)
        try {
            val table = apkModule.tableBlock ?: error("resources.arsc missing in Settings.apk")
            val pkg = table.currentPackage
                ?: table.packages.let { if (it.hasNext()) it.next() else null }
                ?: error("No PackageBlock found in Settings.apk")
            val showRightArrowId = pkg.getEntry("", "attr", "showRightArrow")?.resourceId ?: 0
            logger.log("[*] Loaded Settings.apk package=${pkg.name} (showRightArrow=0x${showRightArrowId.toString(16)})")

            if (includeSpoofUi) {
                val spoofXmlPath = "res/xml/device_spoof_pif_settings.xml"
                val spoofDoc = buildSpoofSettingsDoc(pkg, showRightArrowId, includeFlagSecure)
                putBinaryEntry(apkModule, spoofXmlPath, spoofDoc.toBinaryBytes())
                val entry = pkg.getOrCreate("", "xml", "device_spoof_pif_settings")
                entry.setValueAsString(spoofXmlPath)
                logger.log("[+] Registered $spoofXmlPath (id=0x${entry.resourceId.toString(16)}, flag_secure=$includeFlagSecure)")

                val opsPath = "res/xml/other_personal_settings.xml"
                val opsDoc = apkModule.loadResXmlDocument(opsPath)
                    ?: error("Could not load $opsPath from Settings.apk")
                val opsRoot = opsDoc.documentElement
                if (!elementHasKey(opsRoot, "device_spoof_pif_settings")) {
                    val settingsPrefix = if (showRightArrowId != 0) {
                        opsRoot.getOrCreateNamespace(RES_AUTO_NS, "settings").prefix
                    } else {
                        null
                    }
                    val targetParent = findElementByKey(opsRoot, "special_feature_category") ?: opsRoot
                    val prefEl = targetParent.newElementAt(0, PREF_CLS)
                    prefEl.getOrCreateAndroidAttribute("title", ATTR_TITLE).setValueAsString("Spoofing & integrity")
                    prefEl.getOrCreateAndroidAttribute("key", ATTR_KEY).setValueAsString("device_spoof_pif_settings")
                    prefEl.getOrCreateAndroidAttribute("summary", ATTR_SUMMARY)
                        .setValueAsString("Manage device profiles, Play Integrity certification, and app spoofing")
                    prefEl.getOrCreateAndroidAttribute("fragment", ATTR_FRAGMENT)
                        .setValueAsString("com.android.settings.spoof.SpoofSettingsFragment")
                    if (showRightArrowId != 0 && settingsPrefix != null) {
                        prefEl.getOrCreateAttribute(RES_AUTO_NS, settingsPrefix, "showRightArrow", showRightArrowId)
                            .setValueAsBoolean(true)
                    }
                    putBinaryEntry(apkModule, opsPath, opsDoc.toBinaryBytes())
                    logger.log("[+] Added 'Spoofing & integrity' entry to $opsPath")
                }

                val dexBytes = context.assets.open("payload/spoof/spoof_settings_ui.dex").use { it.readBytes() }
                val dexName = findNextDexNameFromZipMap(apkModule, "Lcom/android/settings/spoof/SpoofSettingsFragment;")
                putBinaryEntry(apkModule, dexName, dexBytes)
                logger.log("[+] Injected SpoofSettingsFragment into $dexName (${dexBytes.size} bytes)")
            }

            if (includeNotifUi) {
                val notifXmlPath = "res/xml/cn_notif_fix_settings.xml"
                val notifDoc = buildNotifSettingsDoc(pkg)
                putBinaryEntry(apkModule, notifXmlPath, notifDoc.toBinaryBytes())
                val entry = pkg.getOrCreate("", "xml", "cn_notif_fix_settings")
                entry.setValueAsString(notifXmlPath)
                logger.log("[+] Registered $notifXmlPath (id=0x${entry.resourceId.toString(16)})")

                val nsbPath = "res/xml/notification_status_bar_settings.xml"
                val nsbDoc = apkModule.loadResXmlDocument(nsbPath)
                    ?: error("Could not load $nsbPath from Settings.apk")
                val nsbRoot = nsbDoc.documentElement
                if (!elementHasKey(nsbRoot, "cn_notif_fix_settings")) {
                    var targetParent: ResXmlElement = nsbRoot
                    var insertIdx = 0
                    for (anchorKey in listOf("ai_notification_settings", "notification_style_settings", "notification_managing")) {
                        val anchorEl = findElementByKey(nsbRoot, anchorKey)
                        if (anchorEl != null) {
                            val parent = anchorEl.parentElement ?: nsbRoot
                            targetParent = parent
                            val idx = parent.indexOf(anchorEl)
                            insertIdx = if (idx >= 0) idx + 1 else parent.elementsCount
                            break
                        }
                    }
                    val prefEl = targetParent.newElementAt(insertIdx, "Preference")
                    prefEl.getOrCreateAndroidAttribute("title", ATTR_TITLE).setValueAsString("CN notification fix")
                    prefEl.getOrCreateAndroidAttribute("key", ATTR_KEY).setValueAsString("cn_notif_fix_settings")
                    prefEl.getOrCreateAndroidAttribute("summary", ATTR_SUMMARY)
                        .setValueAsString("Keep GMS/FCM push active and bypass CN background restrictions")
                    prefEl.getOrCreateAndroidAttribute("fragment", ATTR_FRAGMENT)
                        .setValueAsString("com.android.settings.notiffix.NotifFixSettingsFragment")
                    putBinaryEntry(apkModule, nsbPath, nsbDoc.toBinaryBytes())
                    logger.log("[+] Added 'CN notification fix' entry to $nsbPath")
                }

                val dexBytes = context.assets.open("payload/notif/notif_settings_ui.dex").use { it.readBytes() }
                val dexName = findNextDexNameFromZipMap(apkModule, "Lcom/android/settings/notiffix/NotifFixSettingsFragment;")
                putBinaryEntry(apkModule, dexName, dexBytes)
                logger.log("[+] Injected NotifFixSettingsFragment into $dexName (${dexBytes.size} bytes)")
            }

            apkModule.refreshTable()?.let { warn ->
                logger.log("[i] ARSCLib refreshTable notice: $warn")
            }

            logger.log("[*] Writing modified Settings.apk...")
            apkModule.writeApk(unaligned)
        } finally {
            apkModule.close()
        }

        logger.log("[*] Zipaligning & verifying Settings.apk...")
        ZipAligner.align(unaligned, settingsOut, defaultAlign = 4, pageAlignSo = true)
        ZipAligner.verifyZip(settingsOut)
        settingsWork.deleteRecursively()
        logger.log("[+] Generated Settings.apk (SHA-256: ${SmaliPatchUtils.sha256File(settingsOut).take(16)}...)")
    }
}
