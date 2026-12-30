package com.frameworkforge.patcher

import com.frameworkforge.patcher.engine.BinaryArscPatcher
import com.frameworkforge.patcher.engine.ModuleExporter
import com.frameworkforge.patcher.engine.SettingsPatcher
import com.frameworkforge.patcher.engine.SmaliPatchUtils
import com.frameworkforge.patcher.engine.TwrpExporter
import com.frameworkforge.patcher.engine.ZipAligner
import com.frameworkforge.patcher.model.AttestationMode
import com.frameworkforge.patcher.model.PatchConfig
import com.reandroid.arsc.chunk.TableBlock
import com.reandroid.arsc.chunk.xml.ResXmlDocument
import com.reandroid.arsc.chunk.xml.ResXmlElement
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import java.io.ByteArrayInputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.util.zip.CRC32
import java.util.zip.ZipEntry
import java.util.zip.ZipFile
import java.util.zip.ZipOutputStream

class PatchEngineUnitTest {

    @Test
    fun testPatchConfigInFrameworkRequirements() {
        val cfg = PatchConfig(
            attestationMode = AttestationMode.IN_FRAMEWORK,
            enableFlagSecure = false,
            enableCnNotifFix = false,
            addSpoofMenu = true,
            includePhotosMenu = true,
            includeAppSpoofMenu = true,
            includeFlagSecureInSpoofMenu = true
        )
        assertTrue(cfg.enablePif)
        assertTrue(cfg.enableKeyboxVault)
        assertFalse(cfg.activeTeesim)
        assertFalse(cfg.activeBootProps)
        assertTrue(cfg.effectiveSpoofMenu)
        assertTrue(cfg.effectivePhotosSpoof)
        assertTrue(cfg.effectivePhotosMenu)
        assertTrue(cfg.effectiveAppSpoofMenu)
        assertFalse(cfg.effectiveFlagSecureMenu)
        assertTrue(cfg.needsFrameworkJar)
        assertTrue(cfg.needsServicesJar)
        assertFalse(cfg.needsMiuiServicesJar)
        assertFalse(cfg.needsPowerKeeperApk)
        assertTrue(cfg.needsSettingsApk)
        assertEquals("FrameworkForge_spoof", cfg.zipPrefix())
    }

    @Test
    fun testPatchConfigNativeAndCnGranular() {
        // Native always bundles TEESimulator-RS + BootProps; skipping Settings.apk keeps Photos hook
        val cfgSkipUi = PatchConfig(
            attestationMode = AttestationMode.NATIVE,
            enableFlagSecure = false,
            enableCnNotifFix = true,
            addSpoofMenu = false,
            includePhotosMenu = false,
            addNotifMenu = false
        )
        assertFalse(cfgSkipUi.enableKeyboxVault)
        assertTrue(cfgSkipUi.activeTeesim)
        assertTrue(cfgSkipUi.activeBootProps)
        assertTrue(cfgSkipUi.enableNotifCore)
        assertTrue(cfgSkipUi.enablePowerKeeper)
        assertTrue(cfgSkipUi.effectivePhotosSpoof)
        assertFalse(cfgSkipUi.effectiveSpoofMenu)
        assertFalse(cfgSkipUi.enableNotifUi)
        assertTrue(cfgSkipUi.needsFrameworkJar)
        assertFalse(cfgSkipUi.needsServicesJar)
        assertTrue(cfgSkipUi.needsMiuiServicesJar)
        assertTrue(cfgSkipUi.needsPowerKeeperApk)
        assertFalse(cfgSkipUi.needsSettingsApk)
        assertEquals("FrameworkForge_both_native", cfgSkipUi.zipPrefix())

        // Native WITH Settings.apk and Photos unchecked strips Photos hook and menu
        val cfgNoPhotos = PatchConfig(
            attestationMode = AttestationMode.NATIVE,
            addSpoofMenu = true,
            includePhotosMenu = false,
            includeAppSpoofMenu = false
        )
        assertFalse(cfgNoPhotos.effectivePhotosSpoof)
        assertFalse(cfgNoPhotos.effectivePhotosMenu)
        assertFalse(cfgNoPhotos.effectiveAppSpoofMenu)
        assertTrue(cfgNoPhotos.needsSettingsApk)

        // Default ON for standalone FLAG_SECURE menu and CN Notification menu when enabled
        val cfgDefaultFlag = PatchConfig(
            attestationMode = AttestationMode.NONE,
            enableFlagSecure = true
        )
        assertTrue(cfgDefaultFlag.addStandaloneFlagSecureMenu)
        assertTrue(cfgDefaultFlag.effectiveFlagSecureMenu)
        assertTrue(cfgDefaultFlag.needsSettingsApk)
        assertTrue(cfgDefaultFlag.selectedFeatures().contains("flag-secure-ui"))

        val cfgDefaultCn = PatchConfig(
            attestationMode = AttestationMode.NONE,
            enableCnNotifFix = true
        )
        assertTrue(cfgDefaultCn.addNotifMenu)
        assertTrue(cfgDefaultCn.enableNotifUi)
        assertTrue(cfgDefaultCn.needsSettingsApk)
        assertTrue(cfgDefaultCn.needsMiuiServicesJar)
        assertTrue(cfgDefaultCn.needsPowerKeeperApk)

        // Explicitly unchecked skips Settings.apk
        val cfgFlagOff = PatchConfig(
            attestationMode = AttestationMode.NONE,
            enableFlagSecure = true,
            addStandaloneFlagSecureMenu = false
        )
        assertFalse(cfgFlagOff.enablePif)
        assertFalse(cfgFlagOff.needsSettingsApk)
        assertFalse(cfgFlagOff.effectiveFlagSecureMenu)
    }

    @Test
    fun testInjectAfterPrologueSkipsAnnotationsAndBumpsLocals() {
        val sample = """
            .method public blacklist hasSystemFeature(Ljava/lang/String;I)Z
                .locals 0
                .param p1, "name"    # Ljava/lang/String;
                .annotation runtime Ljava/lang/Deprecated;
                .end annotation
                .line 10
                const/4 v0, 0x0
                return v0
            .end method
        """.trimIndent()

        val hook = "    invoke-static {p1, p2}, LTest;->check(Ljava/lang/String;I)V\n"
        val out = SmaliPatchUtils.injectAfterPrologue(
            sample,
            ".method public whitelist hasSystemFeature(Ljava/lang/String;I)Z",
            hook,
            "test-hook",
            minLocals = 2
        )
        assertTrue(out.contains(".locals 2"))
        val annotEnd = out.indexOf(".end annotation")
        val hookIdx = out.indexOf("invoke-static {p1, p2}")
        assertTrue(hookIdx > annotEnd)
    }

    @Test
    fun testZipAlignerAlignsStoredDexAndSo() {
        val tmpDir = createTempDir("ff_zipalign_test")
        try {
            val rawZip = File(tmpDir, "raw.zip")
            val alignedZip = File(tmpDir, "aligned.zip")

            ZipOutputStream(rawZip.outputStream()).use { zos ->
                // Deflated small entry to create odd offset
                zos.putNextEntry(ZipEntry("a.txt"))
                zos.write("hello!".toByteArray())
                zos.closeEntry()

                // Stored DEX entry
                val dexBytes = ByteArray(123) { it.toByte() }
                val dexCrc = CRC32().apply { update(dexBytes) }.value
                zos.putNextEntry(ZipEntry("classes.dex").apply {
                    method = ZipEntry.STORED
                    size = dexBytes.size.toLong()
                    compressedSize = dexBytes.size.toLong()
                    crc = dexCrc
                })
                zos.write(dexBytes)
                zos.closeEntry()

                // Stored .so entry
                val soBytes = ByteArray(64) { 0x5A }
                val soCrc = CRC32().apply { update(soBytes) }.value
                zos.putNextEntry(ZipEntry("lib/arm64-v8a/libtest.so").apply {
                    method = ZipEntry.STORED
                    size = soBytes.size.toLong()
                    compressedSize = soBytes.size.toLong()
                    crc = soCrc
                })
                zos.write(soBytes)
                zos.closeEntry()
            }

            ZipAligner.align(rawZip, alignedZip, defaultAlign = 4, pageAlignSo = true)
            ZipAligner.verifyZip(alignedZip)

            // Parse local file headers directly to confirm exact alignment
            val bytes = alignedZip.readBytes()
            val bb = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
            var off = 0
            while (bb.getInt(off) == 0x04034b50) {
                val method = bb.getShort(off + 8).toInt()
                val compSize = bb.getInt(off + 18)
                val nameLen = bb.getShort(off + 26).toInt()
                val extraLen = bb.getShort(off + 28).toInt()
                val name = String(bytes, off + 30, nameLen)
                val dataOff = off + 30 + nameLen + extraLen
                if (method == ZipEntry.STORED && name == "classes.dex") {
                    assertEquals("classes.dex must be 4-byte aligned", 0, dataOff % 4)
                }
                if (method == ZipEntry.STORED && name.endsWith(".so")) {
                    assertEquals(".so must be 4096-byte aligned", 0, dataOff % 4096)
                }
                off = dataOff + compSize
            }
        } finally {
            tmpDir.deleteRecursively()
        }
    }

    @Test
    fun testArscLibSpoofAndNotifXmlRoundTrip() {
        fun collectKeys(doc: ResXmlDocument): Set<String> {
            val keys = mutableSetOf<String>()
            val it = doc.documentElement.recursiveElements()
            while (it.hasNext()) {
                val el = it.next() as? ResXmlElement ?: continue
                val attrs = el.attributes
                while (attrs.hasNext()) {
                    val a = attrs.next()
                    if (a.nameId == SettingsPatcher.ATTR_KEY) {
                        a.valueAsString?.let { keys.add(it) }
                    }
                }
            }
            return keys
        }

        fun hasTrueAttrById(doc: ResXmlDocument, attrId: Int): Boolean {
            val it = doc.documentElement.recursiveElements()
            while (it.hasNext()) {
                val el = it.next() as? ResXmlElement ?: continue
                val attrs = el.attributes
                while (attrs.hasNext()) {
                    val a = attrs.next()
                    if (a.nameId == attrId && a.valueAsBoolean) {
                        return true
                    }
                }
            }
            return false
        }

        // 1. Full Spoof + Photos + AppSpoof + FLAG_SECURE
        val spoofDocFull = SettingsPatcher.buildSpoofSettingsDoc(
            pkg = null,
            showRightArrowId = 0x7f0408f4,
            includePifKeybox = true,
            includePhotos = true,
            includeAppSpoof = true,
            includeFlagSecure = true
        )
        spoofDocFull.refreshFull()
        val fullOut = ByteArrayOutputStream().also { spoofDocFull.writeBytes(it) }.toByteArray()
        val parsedFull = ResXmlDocument().apply { readBytes(ByteArrayInputStream(fullOut)) }
        assertEquals("PreferenceScreen", parsedFull.documentElement.name)
        val keysFull = collectKeys(parsedFull)
        assertTrue(keysFull.contains("persist.sys.spoof.disable_secure_window"))
        assertTrue(keysFull.contains("persist.sys.spoof.photos"))
        assertTrue(keysFull.contains("manage_app_spoof"))
        assertTrue(keysFull.contains("persist.sys.spoof.master"))
        assertTrue(keysFull.contains("select_pif_file"))
        assertTrue(hasTrueAttrById(parsedFull, 0x7f0408f4))

        // 2. Minimal Spoof (Photos=false, AppSpoof=false, FLAG_SECURE=false)
        val spoofDocMin = SettingsPatcher.buildSpoofSettingsDoc(
            pkg = null,
            showRightArrowId = 0x7f0408f4,
            includePifKeybox = true,
            includePhotos = false,
            includeAppSpoof = false,
            includeFlagSecure = false
        )
        spoofDocMin.refreshFull()
        val minOut = ByteArrayOutputStream().also { spoofDocMin.writeBytes(it) }.toByteArray()
        val parsedMin = ResXmlDocument().apply { readBytes(ByteArrayInputStream(minOut)) }
        val keysMin = collectKeys(parsedMin)
        assertFalse(keysMin.contains("persist.sys.spoof.disable_secure_window"))
        assertFalse(keysMin.contains("persist.sys.spoof.photos"))
        assertFalse(keysMin.contains("manage_app_spoof"))
        assertFalse(keysMin.contains("manage_custom_profiles"))
        assertTrue(keysMin.contains("persist.sys.spoof.master"))
        assertTrue(keysMin.contains("select_pif_file"))

        // 3. Standalone FLAG_SECURE menu (No Attestation mode)
        val flagOnlyDoc = SettingsPatcher.buildSpoofSettingsDoc(
            pkg = null,
            showRightArrowId = 0x7f0408f4,
            includePifKeybox = false,
            includePhotos = false,
            includeAppSpoof = false,
            includeFlagSecure = true
        )
        flagOnlyDoc.refreshFull()
        val flagOnlyOut = ByteArrayOutputStream().also { flagOnlyDoc.writeBytes(it) }.toByteArray()
        val parsedFlagOnly = ResXmlDocument().apply { readBytes(ByteArrayInputStream(flagOnlyOut)) }
        val keysFlagOnly = collectKeys(parsedFlagOnly)
        assertTrue(keysFlagOnly.contains("persist.sys.spoof.disable_secure_window"))
        assertFalse(keysFlagOnly.contains("persist.sys.spoof.master"))
        assertFalse(keysFlagOnly.contains("select_pif_file"))
        assertFalse(keysFlagOnly.contains("select_keybox_file"))

        // 4. CN Notif XML
        val notifDoc = SettingsPatcher.buildNotifSettingsDoc(null)
        notifDoc.refreshFull()
        val notifOut = ByteArrayOutputStream().also { notifDoc.writeBytes(it) }.toByteArray()
        val parsedNotif = ResXmlDocument().apply { readBytes(ByteArrayInputStream(notifOut)) }
        assertEquals("PreferenceScreen", parsedNotif.documentElement.name)
        val keysNotif = collectKeys(parsedNotif)
        assertTrue(keysNotif.contains("persist.sys.notiffix.enable"))
        assertTrue(keysNotif.contains("persist.sys.notiffix.keep_gms"))
        assertTrue(keysNotif.contains("notiffix_apply_now"))
    }

    @Test
    fun testBinaryArscPatcherRoundTripWithArscLib() {
        val tmpDir = kotlin.io.path.createTempDirectory("ff_arsc_test").toFile()
        try {
            val origArsc = File(tmpDir, "orig.arsc")
            val patchedArsc = File(tmpDir, "patched.arsc")
            val repatchedArsc = File(tmpDir, "repatched.arsc")

            val table = TableBlock()
            table.stringPool.setUtf8(true)
            // Ensure styleCount > 0 in global StringPool so styled-pool streaming path is exercised
            table.stringPool.getOrCreateStyled("<b>Hello</b> world")

            val pkg = table.newPackage(0x7f, "com.android.settings")
            val showRightArrow = pkg.getOrCreate("", "attr", "showRightArrow")
            showRightArrow.setValueAsString("boolean")
            val expectedShowRightArrowId = showRightArrow.resourceId
            val existingXml = pkg.getOrCreate("", "xml", "other_personal_settings")
            existingXml.setValueAsString("res/xml/other_personal_settings.xml")
            table.refreshFull()
            table.writeBytes(origArsc)

            val specs = listOf(
                BinaryArscPatcher.XmlEntrySpec("device_spoof_pif_settings", "res/xml/device_spoof_pif_settings.xml"),
                BinaryArscPatcher.XmlEntrySpec("cn_notif_fix_settings", "res/xml/cn_notif_fix_settings.xml")
            )
            val res1 = BinaryArscPatcher.patch(origArsc, patchedArsc, specs)
            assertTrue("First patch must modify resources.arsc", res1.modified)
            assertEquals("com.android.settings", res1.packageName)
            assertEquals(expectedShowRightArrowId, res1.showRightArrowId)
            assertEquals(2, res1.xmlResourceIds.size)

            val parsed = TableBlock()
            parsed.readBytes(patchedArsc)
            val parsedPkg = parsed.getPackages(0x7f).next()
            assertEquals(
                "res/xml/other_personal_settings.xml",
                parsedPkg.getEntry("", "xml", "other_personal_settings")?.getResValue()?.valueAsString
            )
            assertEquals(
                "res/xml/device_spoof_pif_settings.xml",
                parsedPkg.getEntry("", "xml", "device_spoof_pif_settings")?.getResValue()?.valueAsString
            )
            assertEquals(
                "res/xml/cn_notif_fix_settings.xml",
                parsedPkg.getEntry("", "xml", "cn_notif_fix_settings")?.getResValue()?.valueAsString
            )
            assertEquals(
                res1.xmlResourceIds["device_spoof_pif_settings"],
                parsedPkg.getEntry("", "xml", "device_spoof_pif_settings")?.resourceId
            )
            assertEquals(
                res1.xmlResourceIds["cn_notif_fix_settings"],
                parsedPkg.getEntry("", "xml", "cn_notif_fix_settings")?.resourceId
            )

            // Idempotency check
            val res2 = BinaryArscPatcher.patch(patchedArsc, repatchedArsc, specs)
            assertFalse("Second patch must be idempotent", res2.modified)
            assertEquals(res1.xmlResourceIds, res2.xmlResourceIds)
        } finally {
            tmpDir.deleteRecursively()
        }
    }

    @Test
    fun testZipAlignerPatchAndAlign() {
        val tmpDir = kotlin.io.path.createTempDirectory("ff_zip_patch_test").toFile()
        try {
            val origApk = File(tmpDir, "orig.apk")
            val outApk = File(tmpDir, "out.apk")
            val newArscFile = File(tmpDir, "resources_patched.arsc").apply {
                writeBytes(ByteArray(12345) { (it % 251).toByte() })
            }
            val origXmlBytes = "<PreferenceScreen/>".toByteArray(Charsets.UTF_8)
            val newXmlBytes = "<PreferenceScreen title=\"patched\"/>".toByteArray(Charsets.UTF_8)
            val keepBytes = ByteArray(2048) { (it xor 0x5A).toByte() }
            val soBytes = ByteArray(1024) { 0x7F.toByte() }
            val dex2Bytes = ByteArray(512) { 0x64.toByte() }

            ZipOutputStream(origApk.outputStream()).use { zos ->
                fun writeStored(name: String, data: ByteArray) {
                    val crc = CRC32().apply { update(data) }.value
                    val e = ZipEntry(name).apply {
                        method = ZipEntry.STORED
                        size = data.size.toLong()
                        compressedSize = data.size.toLong()
                        this.crc = crc
                    }
                    zos.putNextEntry(e)
                    zos.write(data)
                    zos.closeEntry()
                }
                writeStored("resources.arsc", ByteArray(400) { 0x01 })
                writeStored("classes.dex", keepBytes)
                writeStored("lib/arm64-v8a/libtest.so", soBytes)
                zos.putNextEntry(ZipEntry("res/xml/other.xml"))
                zos.write(origXmlBytes)
                zos.closeEntry()
            }

            val replacements = linkedMapOf<String, ZipAligner.EntrySource>(
                "resources.arsc" to ZipAligner.EntrySource.FileRef(newArscFile, stored = true),
                "res/xml/other.xml" to ZipAligner.EntrySource.Bytes(newXmlBytes, stored = false),
                "classes2.dex" to ZipAligner.EntrySource.Bytes(dex2Bytes, stored = true)
            )
            ZipAligner.patchAndAlign(origApk, outApk, replacements, defaultAlign = 4, pageAlignSo = true)
            ZipAligner.verifyZip(outApk)

            // Check alignment in local headers
            val raw = outApk.readBytes()
            val bb = ByteBuffer.wrap(raw).order(ByteOrder.LITTLE_ENDIAN)
            var off = 0
            while (bb.getInt(off) == 0x04034b50) {
                val method = bb.getShort(off + 8).toInt()
                val compSize = bb.getInt(off + 18)
                val nameLen = bb.getShort(off + 26).toInt()
                val extraLen = bb.getShort(off + 28).toInt()
                val name = String(raw, off + 30, nameLen)
                val dataOff = off + 30 + nameLen + extraLen
                if (method == ZipEntry.STORED && (name == "resources.arsc" || name == "classes.dex" || name == "classes2.dex")) {
                    assertEquals("$name must be 4-byte aligned", 0, dataOff % 4)
                }
                if (method == ZipEntry.STORED && name.endsWith(".so")) {
                    assertEquals("$name must be 4096-byte aligned", 0, dataOff % 4096)
                }
                off = dataOff + compSize
            }

            // Check exact contents
            ZipFile(outApk).use { zf ->
                assertTrue(zf.getInputStream(zf.getEntry("resources.arsc")).readBytes().contentEquals(newArscFile.readBytes()))
                assertTrue(zf.getInputStream(zf.getEntry("classes.dex")).readBytes().contentEquals(keepBytes))
                assertTrue(zf.getInputStream(zf.getEntry("lib/arm64-v8a/libtest.so")).readBytes().contentEquals(soBytes))
                assertTrue(zf.getInputStream(zf.getEntry("res/xml/other.xml")).readBytes().contentEquals(newXmlBytes))
                assertTrue(zf.getInputStream(zf.getEntry("classes2.dex")).readBytes().contentEquals(dex2Bytes))
            }
        } finally {
            tmpDir.deleteRecursively()
        }
    }

    @Test
    fun testExportersGenerateValidScripts() {
        val cust = ModuleExporter.buildCustomizeSh(
            label = "pif,keybox-vault",
            hasPk = false,
            hasSettings = true,
            hasLib = true,
            hasKeyboxVault = true,
            hasTeesim = false,
            hasBootProps = false
        )
        assertTrue(cust.contains("KeyboxVault") || cust.contains("/data/system/keybox.xml"))
        assertTrue(cust.contains("/system/system_ext/priv-app/Settings"))

        val apply = TwrpExporter.buildApplyScript(
            builtArtifacts = setOf("framework.jar", "libnativespoof.so", "teesim", "boot-props"),
            label = "pif,teesim,boot-props",
            enableKeyboxVault = false,
            enableTeesim = true,
            enableBootProps = true
        )
        assertTrue(apply.contains("u:object_r:teesim_exec:s0"))
        assertTrue(apply.contains("u:object_r:bootprops_spoof_exec:s0"))
        assertTrue(apply.contains("libTEESimulator.so"))
    }
}
