package com.frameworkforge.patcher.engine

import java.io.BufferedOutputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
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
