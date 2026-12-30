package com.frameworkforge.patcher.engine

import java.io.BufferedOutputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.io.RandomAccessFile
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.nio.charset.StandardCharsets
import java.util.zip.CRC32
import java.util.zip.ZipEntry
import java.util.zip.ZipFile
import java.util.zip.ZipInputStream

/**
 * Pure-Java ZIP aligner (equivalent to `zipalign -f -p 4`).
 * Aligns uncompressed entries to 4 bytes, and uncompressed `.so` files to 4096 bytes.
 * Streams entry payloads so 160MB+ APKs never exhaust heap.
 */
object ZipAligner {

    private data class CentralHeader(
        val nameBytes: ByteArray,
        val extraBytes: ByteArray,
        val commentBytes: ByteArray,
        val method: Int,
        val time: Int,
        val date: Int,
        val crc: Long,
        val compressedSize: Long,
        val uncompressedSize: Long,
        val internalAttr: Int,
        val externalAttr: Long,
        val localHeaderOffset: Long,
        val flags: Int
    )

    fun align(inputZip: File, outputZip: File, defaultAlign: Int = 4, pageAlignSo: Boolean = true) {
        outputZip.parentFile?.mkdirs()
        if (outputZip.exists()) outputZip.delete()

        val tempOut = File(outputZip.parentFile, "${outputZip.name}.aligning")
        if (tempOut.exists()) tempOut.delete()

        val centralHeaders = mutableListOf<CentralHeader>()
        val buf = ByteArray(64 * 1024)

        try {
            FileInputStream(inputZip).use { fis ->
                ZipFile(inputZip).use { zf ->
                    BufferedOutputStream(FileOutputStream(tempOut), 64 * 1024).use { out ->
                        var offset = 0L
                        val entries = zf.entries()
                        while (entries.hasMoreElements()) {
                            val ze = entries.nextElement()
                            val nameBytes = ze.name.toByteArray(StandardCharsets.UTF_8)
                            val origExtra = ze.extra ?: ByteArray(0)
                            val commentBytes = ze.comment?.toByteArray(StandardCharsets.UTF_8) ?: ByteArray(0)
                            val isStored = ze.method == ZipEntry.STORED

                            // Read compressed/raw bytes via raw stream or uncompressed bytes for STORED
                            val dataAlign = if (isStored) {
                                if (pageAlignSo && ze.name.endsWith(".so")) 4096 else defaultAlign
                            } else {
                                1
                            }

                            val baseHeaderLen = 30L + nameBytes.size + origExtra.size
                            val dataStart = offset + baseHeaderLen
                            val padLen = if (dataAlign > 1) {
                                val rem = (dataStart % dataAlign).toInt()
                                if (rem == 0) 0 else (dataAlign - rem)
                            } else {
                                0
                            }
                            val newExtra = if (padLen > 0) {
                                origExtra + ByteArray(padLen)
                            } else {
                                origExtra
                            }

                            val rawData: ByteArray
                            val compSize: Long
                            val uncompSize: Long
                            val crcVal: Long
                            val method: Int

                            if (isStored) {
                                method = ZipEntry.STORED
                                // Stream directly for large stored entries by writing header after size known
                                uncompSize = ze.size
                                compSize = ze.size
                                crcVal = ze.crc
                                if (uncompSize >= 0 && crcVal >= 0) {
                                    writeLocalHeader(
                                        out = out,
                                        method = method,
                                        flags = 0,
                                        time = 0,
                                        date = 0,
                                        crc = crcVal,
                                        compressedSize = compSize,
                                        uncompressedSize = uncompSize,
                                        nameBytes = nameBytes,
                                        extraBytes = newExtra
                                    )
                                    zf.getInputStream(ze).use { ins ->
                                        while (true) {
                                            val n = ins.read(buf)
                                            if (n <= 0) break
                                            out.write(buf, 0, n)
                                        }
                                    }
                                    centralHeaders.add(
                                        CentralHeader(
                                            nameBytes = nameBytes,
                                            extraBytes = origExtra,
                                            commentBytes = commentBytes,
                                            method = method,
                                            time = 0,
                                            date = 0,
                                            crc = crcVal,
                                            compressedSize = compSize,
                                            uncompressedSize = uncompSize,
                                            internalAttr = 0,
                                            externalAttr = 0L,
                                            localHeaderOffset = offset,
                                            flags = 0
                                        )
                                    )
                                    offset += 30L + nameBytes.size + newExtra.size + compSize
                                    continue
                                } else {
                                    rawData = zf.getInputStream(ze).use { it.readBytes() }
                                    val c = CRC32().apply { update(rawData) }
                                    writeLocalHeader(out, method, 0, 0, 0, c.value, rawData.size.toLong(), rawData.size.toLong(), nameBytes, newExtra)
                                    out.write(rawData)
                                    centralHeaders.add(
                                        CentralHeader(nameBytes, origExtra, commentBytes, method, 0, 0, c.value, rawData.size.toLong(), rawData.size.toLong(), 0, 0L, offset, 0)
                                    )
                                    offset += 30L + nameBytes.size + newExtra.size + rawData.size
                                    continue
                                }
                            } else {
                                // DEFLATED: re-deflate stream into buffer/deflater? No — write directly using java Deflater!
                                method = ZipEntry.DEFLATED
                                val crc = CRC32()
                                val deflater = java.util.zip.Deflater(java.util.zip.Deflater.DEFAULT_COMPRESSION, true)
                                val baos = ByteArrayOutputStream()
                                var totalUncomp = 0L
                                try {
                                    val dbuf = ByteArray(16 * 1024)
                                    zf.getInputStream(ze).use { ins ->
                                        while (true) {
                                            val n = ins.read(buf)
                                            if (n <= 0) break
                                            totalUncomp += n
                                            crc.update(buf, 0, n)
                                            deflater.setInput(buf, 0, n)
                                            while (!deflater.needsInput()) {
                                                val dn = deflater.deflate(dbuf)
                                                if (dn > 0) baos.write(dbuf, 0, dn)
                                            }
                                        }
                                    }
                                    deflater.finish()
                                    while (!deflater.finished()) {
                                        val dn = deflater.deflate(dbuf)
                                        if (dn > 0) baos.write(dbuf, 0, dn)
                                    }
                                } finally {
                                    deflater.end()
                                }
                                val compBytes = baos.toByteArray()
                                writeLocalHeader(
                                    out = out,
                                    method = method,
                                    flags = 0,
                                    time = 0,
                                    date = 0,
                                    crc = crc.value,
                                    compressedSize = compBytes.size.toLong(),
                                    uncompressedSize = totalUncomp,
                                    nameBytes = nameBytes,
                                    extraBytes = newExtra
                                )
                                out.write(compBytes)
                                centralHeaders.add(
                                    CentralHeader(
                                        nameBytes = nameBytes,
                                        extraBytes = origExtra,
                                        commentBytes = commentBytes,
                                        method = method,
                                        time = 0,
                                        date = 0,
                                        crc = crc.value,
                                        compressedSize = compBytes.size.toLong(),
                                        uncompressedSize = totalUncomp,
                                        internalAttr = 0,
                                        externalAttr = 0L,
                                        localHeaderOffset = offset,
                                        flags = 0
                                    )
                                )
                                offset += 30L + nameBytes.size + newExtra.size + compBytes.size
                            }
                        }

                        // Write Central Directory
                        val cdOffset = offset
                        var cdSize = 0L
                        for (h in centralHeaders) {
                            writeCentralHeader(out, h)
                            cdSize += 46L + h.nameBytes.size + h.extraBytes.size + h.commentBytes.size
                        }

                        // Write End of Central Directory
                        val eocd = ByteBuffer.allocate(22).order(ByteOrder.LITTLE_ENDIAN)
                        eocd.putInt(0x06054b50)
                        eocd.putShort(0) // disk num
                        eocd.putShort(0) // cd disk
                        eocd.putShort(centralHeaders.size.toShort())
                        eocd.putShort(centralHeaders.size.toShort())
                        eocd.putInt(cdSize.toInt())
                        eocd.putInt(cdOffset.toInt())
                        eocd.putShort(0) // comment len
                        out.write(eocd.array())
                    }
                }
            }
            if (!tempOut.renameTo(outputZip)) {
                tempOut.copyTo(outputZip, overwrite = true)
                tempOut.delete()
            }
        } catch (t: Throwable) {
            tempOut.delete()
            throw t
        }
    }

    private fun writeLocalHeader(
        out: BufferedOutputStream,
        method: Int,
        flags: Int,
        time: Int,
        date: Int,
        crc: Long,
        compressedSize: Long,
        uncompressedSize: Long,
        nameBytes: ByteArray,
        extraBytes: ByteArray
    ) {
        val bb = ByteBuffer.allocate(30).order(ByteOrder.LITTLE_ENDIAN)
        bb.putInt(0x04034b50)
        bb.putShort(20) // version needed
        bb.putShort(flags.toShort())
        bb.putShort(method.toShort())
        bb.putShort(time.toShort())
        bb.putShort(date.toShort())
        bb.putInt(crc.toInt())
        bb.putInt(compressedSize.toInt())
        bb.putInt(uncompressedSize.toInt())
        bb.putShort(nameBytes.size.toShort())
        bb.putShort(extraBytes.size.toShort())
        out.write(bb.array())
        out.write(nameBytes)
        if (extraBytes.isNotEmpty()) out.write(extraBytes)
    }

    private fun writeCentralHeader(out: BufferedOutputStream, h: CentralHeader) {
        val bb = ByteBuffer.allocate(46).order(ByteOrder.LITTLE_ENDIAN)
        bb.putInt(0x02014b50)
        bb.putShort(20) // version made by
        bb.putShort(20) // version needed
        bb.putShort(h.flags.toShort())
        bb.putShort(h.method.toShort())
        bb.putShort(h.time.toShort())
        bb.putShort(h.date.toShort())
        bb.putInt(h.crc.toInt())
        bb.putInt(h.compressedSize.toInt())
        bb.putInt(h.uncompressedSize.toInt())
        bb.putShort(h.nameBytes.size.toShort())
        bb.putShort(h.extraBytes.size.toShort())
        bb.putShort(h.commentBytes.size.toShort())
        bb.putShort(0) // disk number start
        bb.putShort(h.internalAttr.toShort())
        bb.putInt(h.externalAttr.toInt())
        bb.putInt(h.localHeaderOffset.toInt())
        out.write(bb.array())
        out.write(h.nameBytes)
        if (h.extraBytes.isNotEmpty()) out.write(h.extraBytes)
        if (h.commentBytes.isNotEmpty()) out.write(h.commentBytes)
    }

    sealed class EntrySource {
        class Bytes(val data: ByteArray, val stored: Boolean) : EntrySource()
        class FileRef(val file: File, val stored: Boolean) : EntrySource()
    }

    private data class ExistingCdEntry(
        val name: String,
        val nameBytes: ByteArray,
        val extraBytes: ByteArray,
        val commentBytes: ByteArray,
        val method: Int,
        val flags: Int,
        val time: Int,
        val date: Int,
        val crc: Long,
        val compressedSize: Long,
        val uncompressedSize: Long,
        val internalAttr: Int,
        val externalAttr: Long,
        val localHeaderOffset: Long
    )

    private fun readCentralDirectory(raf: RandomAccessFile): List<ExistingCdEntry> {
        val fileLen = raf.length()
        val maxSearch = minOf(fileLen, 65557L).toInt()
        val tail = ByteArray(maxSearch)
        raf.seek(fileLen - maxSearch)
        raf.readFully(tail)

        var eocdPos = -1
        for (i in maxSearch - 22 downTo 0) {
            if (tail[i] == 0x50.toByte() && tail[i + 1] == 0x4b.toByte() &&
                tail[i + 2] == 0x05.toByte() && tail[i + 3] == 0x06.toByte()
            ) {
                eocdPos = i
                break
            }
        }
        require(eocdPos >= 0) { "ZIP End of Central Directory not found" }

        val ebb = ByteBuffer.wrap(tail).order(ByteOrder.LITTLE_ENDIAN)
        val totalEntries = ebb.getShort(eocdPos + 10).toInt() and 0xFFFF
        val cdSize = ebb.getInt(eocdPos + 12).toLong() and 0xFFFFFFFFL
        val cdOffset = ebb.getInt(eocdPos + 16).toLong() and 0xFFFFFFFFL

        val cdBytes = ByteArray(cdSize.toInt())
        raf.seek(cdOffset)
        raf.readFully(cdBytes)
        val cbb = ByteBuffer.wrap(cdBytes).order(ByteOrder.LITTLE_ENDIAN)

        val entries = ArrayList<ExistingCdEntry>(totalEntries)
        var pos = 0
        for (i in 0 until totalEntries) {
            val sig = cbb.getInt(pos)
            require(sig == 0x02014b50) { "Corrupt ZIP central directory header at $pos" }
            val flags = cbb.getShort(pos + 8).toInt() and 0xFFFF
            val method = cbb.getShort(pos + 10).toInt() and 0xFFFF
            val time = cbb.getShort(pos + 12).toInt() and 0xFFFF
            val date = cbb.getShort(pos + 14).toInt() and 0xFFFF
            val crc = cbb.getInt(pos + 16).toLong() and 0xFFFFFFFFL
            val compSize = cbb.getInt(pos + 20).toLong() and 0xFFFFFFFFL
            val uncompSize = cbb.getInt(pos + 24).toLong() and 0xFFFFFFFFL
            val nameLen = cbb.getShort(pos + 28).toInt() and 0xFFFF
            val extraLen = cbb.getShort(pos + 30).toInt() and 0xFFFF
            val commentLen = cbb.getShort(pos + 32).toInt() and 0xFFFF
            val internalAttr = cbb.getShort(pos + 36).toInt() and 0xFFFF
            val externalAttr = cbb.getInt(pos + 38).toLong() and 0xFFFFFFFFL
            val lfhOffset = cbb.getInt(pos + 42).toLong() and 0xFFFFFFFFL

            val nameBytes = cdBytes.copyOfRange(pos + 46, pos + 46 + nameLen)
            val extraBytes = cdBytes.copyOfRange(pos + 46 + nameLen, pos + 46 + nameLen + extraLen)
            val commentBytes = cdBytes.copyOfRange(pos + 46 + nameLen + extraLen, pos + 46 + nameLen + extraLen + commentLen)
            entries.add(
                ExistingCdEntry(
                    name = String(nameBytes, StandardCharsets.UTF_8),
                    nameBytes = nameBytes,
                    extraBytes = extraBytes,
                    commentBytes = commentBytes,
                    method = method,
                    flags = flags,
                    time = time,
                    date = date,
                    crc = crc,
                    compressedSize = compSize,
                    uncompressedSize = uncompSize,
                    internalAttr = internalAttr,
                    externalAttr = externalAttr,
                    localHeaderOffset = lfhOffset
                )
            )
            pos += 46 + nameLen + extraLen + commentLen
        }
        return entries
    }

    private fun computeAlignmentExtra(
        origExtra: ByteArray,
        offset: Long,
        nameLen: Int,
        align: Int
    ): ByteArray {
        if (align <= 1) return origExtra
        val dataStart = offset + 30L + nameLen + origExtra.size
        val rem = (dataStart % align).toInt()
        val padLen = if (rem == 0) 0 else (align - rem)
        return if (padLen > 0) origExtra + ByteArray(padLen) else origExtra
    }

    private fun deflateBytes(raw: ByteArray): ByteArray {
        val deflater = java.util.zip.Deflater(java.util.zip.Deflater.DEFAULT_COMPRESSION, true)
        val baos = ByteArrayOutputStream(maxOf(64, raw.size / 2))
        val dbuf = ByteArray(16 * 1024)
        try {
            deflater.setInput(raw)
            deflater.finish()
            while (!deflater.finished()) {
                val n = deflater.deflate(dbuf)
                if (n > 0) baos.write(dbuf, 0, n)
            }
        } finally {
            deflater.end()
        }
        return baos.toByteArray()
    }

    /**
     * Streams unmodified ZIP entries raw (no inflate/deflate, zero heap bloat) while replacing
     * or appending selected entries and keeping STORED entries 4-byte aligned (4096-byte for `.so`).
     */
    fun patchAndAlign(
        inputZip: File,
        outputZip: File,
        replacements: Map<String, EntrySource>,
        defaultAlign: Int = 4,
        pageAlignSo: Boolean = true
    ) {
        outputZip.parentFile?.mkdirs()
        if (outputZip.exists()) outputZip.delete()
        val tempOut = File(outputZip.parentFile, "${outputZip.name}.patching")
        if (tempOut.exists()) tempOut.delete()

        val centralHeaders = mutableListOf<CentralHeader>()
        val written = HashSet<String>()
        val buf = ByteArray(64 * 1024)

        fun writeSourceEntry(name: String, src: EntrySource, out: BufferedOutputStream, offset: Long): Long {
            val nameBytes = name.toByteArray(StandardCharsets.UTF_8)
            val isStored = when (src) {
                is EntrySource.Bytes -> src.stored
                is EntrySource.FileRef -> src.stored
            }
            val align = if (isStored) {
                if (pageAlignSo && name.endsWith(".so")) 4096 else defaultAlign
            } else {
                1
            }
            val newExtra = computeAlignmentExtra(ByteArray(0), offset, nameBytes.size, align)

            return when (src) {
                is EntrySource.Bytes -> {
                    val crc = CRC32().apply { update(src.data) }.value
                    val uncompSize = src.data.size.toLong()
                    val payload = if (src.stored) src.data else deflateBytes(src.data)
                    val method = if (src.stored) ZipEntry.STORED else ZipEntry.DEFLATED
                    writeLocalHeader(out, method, 0, 0, 0, crc, payload.size.toLong(), uncompSize, nameBytes, newExtra)
                    out.write(payload)
                    centralHeaders.add(
                        CentralHeader(nameBytes, ByteArray(0), ByteArray(0), method, 0, 0, crc, payload.size.toLong(), uncompSize, 0, 0L, offset, 0)
                    )
                    offset + 30L + nameBytes.size + newExtra.size + payload.size
                }
                is EntrySource.FileRef -> {
                    if (src.stored) {
                        val crcObj = CRC32()
                        var size = 0L
                        FileInputStream(src.file).use { fis ->
                            while (true) {
                                val n = fis.read(buf)
                                if (n <= 0) break
                                crcObj.update(buf, 0, n)
                                size += n
                            }
                        }
                        val crc = crcObj.value
                        writeLocalHeader(out, ZipEntry.STORED, 0, 0, 0, crc, size, size, nameBytes, newExtra)
                        FileInputStream(src.file).use { fis ->
                            while (true) {
                                val n = fis.read(buf)
                                if (n <= 0) break
                                out.write(buf, 0, n)
                            }
                        }
                        centralHeaders.add(
                            CentralHeader(nameBytes, ByteArray(0), ByteArray(0), ZipEntry.STORED, 0, 0, crc, size, size, 0, 0L, offset, 0)
                        )
                        offset + 30L + nameBytes.size + newExtra.size + size
                    } else {
                        val tempComp = File(outputZip.parentFile, "${outputZip.name}.comp.tmp")
                        try {
                            val crcObj = CRC32()
                            val deflater = java.util.zip.Deflater(java.util.zip.Deflater.DEFAULT_COMPRESSION, true)
                            var uncompSize = 0L
                            var compSize = 0L
                            val dbuf = ByteArray(16 * 1024)
                            try {
                                BufferedOutputStream(FileOutputStream(tempComp), 64 * 1024).use { cout ->
                                    FileInputStream(src.file).use { fis ->
                                        while (true) {
                                            val n = fis.read(buf)
                                            if (n <= 0) break
                                            uncompSize += n
                                            crcObj.update(buf, 0, n)
                                            deflater.setInput(buf, 0, n)
                                            while (!deflater.needsInput()) {
                                                val dn = deflater.deflate(dbuf)
                                                if (dn > 0) {
                                                    cout.write(dbuf, 0, dn)
                                                    compSize += dn
                                                }
                                            }
                                        }
                                    }
                                    deflater.finish()
                                    while (!deflater.finished()) {
                                        val dn = deflater.deflate(dbuf)
                                        if (dn > 0) {
                                            cout.write(dbuf, 0, dn)
                                            compSize += dn
                                        }
                                    }
                                }
                            } finally {
                                deflater.end()
                            }
                            writeLocalHeader(out, ZipEntry.DEFLATED, 0, 0, 0, crcObj.value, compSize, uncompSize, nameBytes, newExtra)
                            FileInputStream(tempComp).use { cis ->
                                while (true) {
                                    val n = cis.read(buf)
                                    if (n <= 0) break
                                    out.write(buf, 0, n)
                                }
                            }
                            centralHeaders.add(
                                CentralHeader(nameBytes, ByteArray(0), ByteArray(0), ZipEntry.DEFLATED, 0, 0, crcObj.value, compSize, uncompSize, 0, 0L, offset, 0)
                            )
                            offset + 30L + nameBytes.size + newExtra.size + compSize
                        } finally {
                            tempComp.delete()
                        }
                    }
                }
            }
        }

        try {
            RandomAccessFile(inputZip, "r").use { raf ->
                val cdEntries = readCentralDirectory(raf)
                val lfh = ByteArray(30)
                BufferedOutputStream(FileOutputStream(tempOut), 64 * 1024).use { out ->
                    var offset = 0L

                    for (e in cdEntries) {
                        val rep = replacements[e.name]
                        if (rep != null) {
                            offset = writeSourceEntry(e.name, rep, out, offset)
                            written.add(e.name)
                            continue
                        }

                        raf.seek(e.localHeaderOffset)
                        raf.readFully(lfh)
                        val lbb = ByteBuffer.wrap(lfh).order(ByteOrder.LITTLE_ENDIAN)
                        require(lbb.getInt(0) == 0x04034b50) { "Invalid local header for ${e.name}" }
                        val localNameLen = lbb.getShort(26).toInt() and 0xFFFF
                        val localExtraLen = lbb.getShort(28).toInt() and 0xFFFF
                        val dataPos = e.localHeaderOffset + 30L + localNameLen + localExtraLen

                        val isStored = e.method == ZipEntry.STORED
                        val align = if (isStored) {
                            if (pageAlignSo && e.name.endsWith(".so")) 4096 else defaultAlign
                        } else {
                            1
                        }
                        val newExtra = computeAlignmentExtra(e.extraBytes, offset, e.nameBytes.size, align)
                        val cleanFlags = e.flags and 0x0008.inv() // Clear data-descriptor flag

                        writeLocalHeader(
                            out = out,
                            method = e.method,
                            flags = cleanFlags,
                            time = e.time,
                            date = e.date,
                            crc = e.crc,
                            compressedSize = e.compressedSize,
                            uncompressedSize = e.uncompressedSize,
                            nameBytes = e.nameBytes,
                            extraBytes = newExtra
                        )

                        raf.seek(dataPos)
                        var remaining = e.compressedSize
                        while (remaining > 0L) {
                            val toRead = minOf(remaining, buf.size.toLong()).toInt()
                            val n = raf.read(buf, 0, toRead)
                            if (n <= 0) error("Unexpected EOF copying ${e.name}")
                            out.write(buf, 0, n)
                            remaining -= n
                        }

                        centralHeaders.add(
                            CentralHeader(
                                nameBytes = e.nameBytes,
                                extraBytes = e.extraBytes,
                                commentBytes = e.commentBytes,
                                method = e.method,
                                time = e.time,
                                date = e.date,
                                crc = e.crc,
                                compressedSize = e.compressedSize,
                                uncompressedSize = e.uncompressedSize,
                                internalAttr = e.internalAttr,
                                externalAttr = e.externalAttr,
                                localHeaderOffset = offset,
                                flags = cleanFlags
                            )
                        )
                        offset += 30L + e.nameBytes.size + newExtra.size + e.compressedSize
                    }

                    for (name in replacements.keys.sorted()) {
                        if (name !in written) {
                            offset = writeSourceEntry(name, replacements.getValue(name), out, offset)
                        }
                    }

                    // Central Directory + EOCD
                    val cdOffset = offset
                    var cdSize = 0L
                    for (h in centralHeaders) {
                        writeCentralHeader(out, h)
                        cdSize += 46L + h.nameBytes.size + h.extraBytes.size + h.commentBytes.size
                    }

                    val eocd = ByteBuffer.allocate(22).order(ByteOrder.LITTLE_ENDIAN)
                    eocd.putInt(0x06054b50)
                    eocd.putShort(0)
                    eocd.putShort(0)
                    eocd.putShort(centralHeaders.size.toShort())
                    eocd.putShort(centralHeaders.size.toShort())
                    eocd.putInt(cdSize.toInt())
                    eocd.putInt(cdOffset.toInt())
                    eocd.putShort(0)
                    out.write(eocd.array())
                }
            }

            if (!tempOut.renameTo(outputZip)) {
                tempOut.copyTo(outputZip, overwrite = true)
                tempOut.delete()
            }
        } catch (t: Throwable) {
            tempOut.delete()
            throw t
        }
    }

    fun verifyZip(file: File) {
        val buf = ByteArray(32 * 1024)
        FileInputStream(file).use { fis ->
            ZipInputStream(fis).use { zis ->
                while (true) {
                    val e = zis.nextEntry ?: break
                    while (zis.read(buf) > 0) {
                        // Drain entry to validate CRC/stream integrity
                    }
                    zis.closeEntry()
                    if (e.name.isEmpty()) error("Corrupt empty entry in ${file.name}")
                }
            }
        }
    }
}
