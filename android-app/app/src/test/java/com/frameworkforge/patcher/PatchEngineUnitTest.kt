package com.frameworkforge.patcher

import com.frameworkforge.patcher.engine.ModuleExporter
import com.frameworkforge.patcher.engine.SettingsPatcher
import com.frameworkforge.patcher.engine.SmaliPatchUtils
import com.frameworkforge.patcher.engine.TwrpExporter
import com.frameworkforge.patcher.engine.ZipAligner
import com.frameworkforge.patcher.model.AttestationMode
import com.frameworkforge.patcher.model.PatchConfig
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
import java.util.zip.ZipOutputStream

class PatchEngineUnitTest {

    @Test
    fun testPatchConfigInFrameworkRequirements() {
        val cfg = PatchConfig(
            attestationMode = AttestationMode.IN_FRAMEWORK,
            enablePif = true,
            enableSpoofUi = true,
            enableFlagSecure = false,
            enableNotifCore = false,
            enablePowerKeeper = false,
            enableNotifUi = false
        )
        assertTrue(cfg.enableKeyboxVault)
        assertFalse(cfg.activeTeesim)
        assertTrue(cfg.needsFrameworkJar)
        assertTrue(cfg.needsServicesJar)
        assertFalse(cfg.needsMiuiServicesJar)
        assertFalse(cfg.needsPowerKeeperApk)
        assertTrue(cfg.needsSettingsApk)
        assertEquals("FrameworkForge_spoof", cfg.zipPrefix())
    }

    @Test
    fun testPatchConfigNativeAndCnGranular() {
        val cfg = PatchConfig(
            attestationMode = AttestationMode.NATIVE,
            enablePif = true,
            enableSpoofUi = false,
            enableFlagSecure = false,
            enableTeesim = true,
            enableBootProps = true,
            enablePowerKeeper = true,
            enableNotifCore = false,
            enableNotifUi = false
        )
        assertFalse(cfg.enableKeyboxVault)
        assertTrue(cfg.activeTeesim)
        assertTrue(cfg.activeBootProps)
        assertTrue(cfg.needsFrameworkJar)
        assertFalse(cfg.needsServicesJar)
        assertFalse(cfg.needsMiuiServicesJar)
        assertTrue(cfg.needsPowerKeeperApk)
        assertFalse(cfg.needsSettingsApk)
        assertEquals("FrameworkForge_both_native", cfg.zipPrefix())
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

        val spoofDocWithFlag = SettingsPatcher.buildSpoofSettingsDoc(null, 0x7f0408f4, includeFlagSecure = true)
        spoofDocWithFlag.refreshFull()
        val withFlagOut = ByteArrayOutputStream().also { spoofDocWithFlag.writeBytes(it) }.toByteArray()
        val parsedWith = ResXmlDocument().apply { readBytes(ByteArrayInputStream(withFlagOut)) }
        assertEquals("PreferenceScreen", parsedWith.documentElement.name)
        val keysWith = collectKeys(parsedWith)
        assertTrue(keysWith.contains("persist.sys.spoof.disable_secure_window"))
        assertTrue(keysWith.contains("persist.sys.spoof.master"))
        assertTrue(keysWith.contains("select_pif_file"))
        assertTrue(hasTrueAttrById(parsedWith, 0x7f0408f4))

        val spoofDocNoFlag = SettingsPatcher.buildSpoofSettingsDoc(null, 0x7f0408f4, includeFlagSecure = false)
        spoofDocNoFlag.refreshFull()
        val noFlagOut = ByteArrayOutputStream().also { spoofDocNoFlag.writeBytes(it) }.toByteArray()
        val parsedNo = ResXmlDocument().apply { readBytes(ByteArrayInputStream(noFlagOut)) }
        val keysNo = collectKeys(parsedNo)
        assertFalse(keysNo.contains("persist.sys.spoof.disable_secure_window"))
        assertTrue(keysNo.contains("persist.sys.spoof.master"))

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
