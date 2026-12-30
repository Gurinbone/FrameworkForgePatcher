package com.frameworkforge.patcher.engine

import com.android.tools.smali.baksmali.Baksmali
import com.android.tools.smali.baksmali.BaksmaliOptions
import com.android.tools.smali.dexlib2.DexFileFactory
import com.android.tools.smali.smali.Smali
import com.android.tools.smali.smali.SmaliOptions
import java.io.BufferedOutputStream
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.util.zip.CRC32
import java.util.zip.ZipEntry
import java.util.zip.ZipFile
import java.util.zip.ZipOutputStream

/**
 * Pure-Java DEX / Smali / Archive utilities (replaces apktool + zipalign subprocesses).
 */
object DexUtils {

    private val DEX_NAME_RE = Regex("""^classes(\d*)\.dex$""")

    fun listDexFiles(unpackedDir: File): List<File> {
        return unpackedDir.listFiles()
            ?.filter { it.isFile && DEX_NAME_RE.matches(it.name) }
            ?.sortedBy { f ->
                val g = DEX_NAME_RE.matchEntire(f.name)!!.groupValues[1]
                if (g.isEmpty()) 1 else g.toInt()
            }
            ?: emptyList()
    }

    /** Fast header-level DEX class definition scan (mirrors `common.py:dex_defined_classes`). */
    fun dexDefinedClasses(dexFile: File): Set<String> {
        val data = dexFile.readBytes()
        if (data.size < 112) return emptySet()
        if (data[0] != 'd'.code.toByte() || data[1] != 'e'.code.toByte() ||
            data[2] != 'x'.code.toByte() || data[3] != '\n'.code.toByte()
        ) {
            return emptySet()
        }
        val bb = ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN)
        val strOff = bb.getInt(60)
        val typOff = bb.getInt(68)
        val clsCnt = bb.getInt(96)
        val clsOff = bb.getInt(100)

        val out = HashSet<String>(clsCnt * 2)
        for (i in 0 until clsCnt) {
            val classIdx = bb.getInt(clsOff + i * 32)
            val descIdx = bb.getInt(typOff + classIdx * 4)
            val sOff = bb.getInt(strOff + descIdx * 4)
            var p = sOff
            while ((data[p].toInt() and 0x80) != 0) p++
            p++ // skip last uleb128 byte
            var end = p
            while (end < data.size && data[end] != 0.toByte()) end++
            out.add(String(data, p, end - p, Charsets.UTF_8))
        }
        return out
    }

    fun smaliRelToDescriptor(relSmali: String): String {
        val norm = relSmali.replace('\\', '/').removeSuffix(".smali")
        return "L$norm;"
    }

    fun mapClassesToDex(unpackedDir: File, relSmaliPaths: List<String>): Map<String, String> {
        val wanted = relSmaliPaths.associateBy { smaliRelToDescriptor(it) }
        val found = mutableMapOf<String, String>()
        for (dexFile in listDexFiles(unpackedDir)) {
            if (found.size == wanted.size) break
            val defined = dexDefinedClasses(dexFile)
            for ((desc, rel) in wanted) {
                if (rel !in found && desc in defined) {
                    found[rel] = dexFile.name
                }
            }
        }
        val missing = relSmaliPaths.filter { it !in found }
        if (missing.isNotEmpty()) {
            error("Target class(es) not found in any DEX of ${unpackedDir.name}: ${missing.joinToString(", ")}")
        }
        return found
    }

    fun nextDexName(unpackedDir: File, existingMarkerClass: String? = null): String {
        var maxNum = 1
        for (p in listDexFiles(unpackedDir)) {
            val g = DEX_NAME_RE.matchEntire(p.name)?.groupValues?.get(1) ?: ""
            val num = if (g.isEmpty()) 1 else g.toInt()
            if (num > maxNum) maxNum = num
            if (existingMarkerClass != null && existingMarkerClass in dexDefinedClasses(p)) {
                return p.name
            }
        }
        return "classes${maxNum + 1}.dex"
    }

    /** Returns detected API level from the DEX header opcodes. */
    fun disassembleDex(dexFile: File, outDir: File): Int {
        outDir.deleteRecursively()
        outDir.mkdirs()

        val dexBacked = DexFileFactory.loadDexFile(dexFile, null)
        val apiLevel = dexBacked.opcodes.api
        val options = BaksmaliOptions().apply {
            this.apiLevel = apiLevel
            localsDirective = true
            parameterRegisters = true
            debugInfo = true
            sequentialLabels = false
        }
        val jobs = Runtime.getRuntime().availableProcessors().coerceIn(1, 4)
        val ok = Baksmali.disassembleDexFile(dexBacked, outDir, jobs, options)
        if (!ok) {
            error("Baksmali failed disassembling ${dexFile.name}")
        }
        return apiLevel
    }

    fun assembleSmali(smaliRoot: File, outDex: File, apiLevel: Int) {
        if (outDex.exists()) outDex.delete()
        val options = SmaliOptions().apply {
            this.apiLevel = apiLevel
            outputDexFile = outDex.absolutePath
            jobs = Runtime.getRuntime().availableProcessors().coerceIn(1, 4)
        }
        val ok = Smali.assemble(options, listOf(smaliRoot.absolutePath))
        if (!ok || !outDex.isFile || outDex.length() == 0L) {
            error("Smali failed assembling ${outDex.name}")
        }
    }

    fun unzipAll(archive: File, destDir: File) {
        destDir.deleteRecursively()
        destDir.mkdirs()
        val buf = ByteArray(64 * 1024)
        ZipFile(archive).use { zf ->
            val entries = zf.entries()
            while (entries.hasMoreElements()) {
                val e = entries.nextElement()
                val outFile = File(destDir, e.name)
                if (e.isDirectory) {
                    outFile.mkdirs()
                } else {
                    outFile.parentFile?.mkdirs()
                    zf.getInputStream(e).use { ins ->
                        BufferedOutputStream(FileOutputStream(outFile), 64 * 1024).use { bos ->
                            while (true) {
                                val n = ins.read(buf)
                                if (n <= 0) break
                                bos.write(buf, 0, n)
                            }
                        }
                    }
                }
            }
        }
    }

    fun repackArchive(unpackedDir: File, origArchive: File, outArchive: File) {
        val origEntries = mutableListOf<String>()
        ZipFile(origArchive).use { zf ->
            val e = zf.entries()
            while (e.hasMoreElements()) {
                origEntries.add(e.nextElement().name)
            }
        }

        outArchive.parentFile?.mkdirs()
        if (outArchive.exists()) outArchive.delete()
        val tmpUnaligned = File(outArchive.parentFile, "${outArchive.name}.unaligned")
        if (tmpUnaligned.exists()) tmpUnaligned.delete()

        val buf = ByteArray(64 * 1024)
        try {
            ZipOutputStream(BufferedOutputStream(FileOutputStream(tmpUnaligned), 64 * 1024)).use { zos ->
                val written = HashSet<String>()

                fun addFile(rel: String, f: File) {
                    val isDex = rel.startsWith("classes") && rel.endsWith(".dex")
                    val entry = ZipEntry(rel)
                    if (isDex) {
                        entry.method = ZipEntry.STORED
                        val crc = CRC32()
                        var size = 0L
                        FileInputStream(f).use { fis ->
                            while (true) {
                                val n = fis.read(buf)
                                if (n <= 0) break
                                crc.update(buf, 0, n)
                                size += n
                            }
                        }
                        entry.size = size
                        entry.compressedSize = size
                        entry.crc = crc.value
                    } else {
                        entry.method = ZipEntry.DEFLATED
                    }
                    zos.putNextEntry(entry)
                    FileInputStream(f).use { fis ->
                        while (true) {
                            val n = fis.read(buf)
                            if (n <= 0) break
                            zos.write(buf, 0, n)
                        }
                    }
                    zos.closeEntry()
                    written.add(rel)
                }

                for (name in origEntries) {
                    val f = File(unpackedDir, name)
                    if (f.isFile) addFile(name, f)
                }

                unpackedDir.walkTopDown()
                    .filter { it.isFile }
                    .sortedBy { it.relativeTo(unpackedDir).invariantSeparatorsPath }
                    .forEach { f ->
                        val rel = f.relativeTo(unpackedDir).invariantSeparatorsPath
                        if (rel !in written) addFile(rel, f)
                    }
            }

            ZipAligner.align(tmpUnaligned, outArchive, defaultAlign = 4, pageAlignSo = true)
            ZipAligner.verifyZip(outArchive)
        } finally {
            tmpUnaligned.delete()
        }
    }
}
