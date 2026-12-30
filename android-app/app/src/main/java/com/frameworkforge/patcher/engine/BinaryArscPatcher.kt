package com.frameworkforge.patcher.engine

import java.io.BufferedOutputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileOutputStream
import java.io.RandomAccessFile
import java.nio.ByteBuffer
import java.nio.ByteOrder

/**
 * Streaming pure-Kotlin binary `resources.arsc` patcher.
 *
 * Uses < 5 MB RAM even on 100 MB+ HyperOS `resources.arsc` files by streaming the global
 * StringPool and unmodified `ResTable_type` chunks directly from disk without building an
 * object DOM. Supports UTF-8/UTF-16 string pools, styled pools, dense-32, dense-16
 * (`FLAG_OFFSET16`), sparse (`FLAG_SPARSE`), and compact (`FLAG_COMPACT`) entries.
 */
object BinaryArscPatcher {

    private const val RES_STRING_POOL_TYPE = 0x0001
    private const val RES_TABLE_TYPE = 0x0002
    private const val RES_TABLE_PACKAGE_TYPE = 0x0200
    private const val RES_TABLE_TYPE_TYPE = 0x0201
    private const val RES_TABLE_TYPE_SPEC_TYPE = 0x0202

    private const val SORTED_FLAG = 1
    private const val UTF8_FLAG = 1 shl 8

    private const val TYPE_FLAG_SPARSE = 0x01
    private const val TYPE_FLAG_OFFSET16 = 0x02

    private const val ENTRY_FLAG_PUBLIC = 0x0002
    private const val ENTRY_FLAG_COMPACT = 0x0008

    private const val TYPE_STRING = 0x03
    private const val NO_ENTRY = -1 // 0xFFFFFFFF

    private const val COPY_BUF_SIZE = 64 * 1024

    data class XmlEntrySpec(
        val entryName: String,
        val xmlPath: String
    )

    data class ArscPatchResult(
        val packageName: String,
        val packageId: Int,
        val showRightArrowId: Int,
        val xmlResourceIds: Map<String, Int>,
        val modified: Boolean
    )

    private data class ChunkHeader(
        val type: Int,
        val headerSize: Int,
        val size: Long
    )

    private data class StringPoolHeader(
        val chunkHeader: ChunkHeader,
        val stringCount: Int,
        val styleCount: Int,
        val flags: Int,
        val stringsStart: Int,
        val stylesStart: Int
    ) {
        val isUtf8: Boolean get() = (flags and UTF8_FLAG) != 0
        val oldStrDataLen: Long
            get() = (if (stylesStart > 0) stylesStart.toLong() else chunkHeader.size) - stringsStart.toLong()
        val oldStylesDataLen: Long
            get() = if (stylesStart > 0) chunkHeader.size - stylesStart.toLong() else 0L
    }

    private data class EncodedAppendPool(
        val appendedStrings: List<String>,
        val newOffsets: IntArray,
        val paddedData: ByteArray,
        val deltaSize: Long,
        val firstNewIndex: Int
    )

    private fun readChunkHeader(raf: RandomAccessFile, offset: Long): ChunkHeader {
        val b = ByteArray(8)
        raf.seek(offset)
        raf.readFully(b)
        val bb = ByteBuffer.wrap(b).order(ByteOrder.LITTLE_ENDIAN)
        return ChunkHeader(
            type = bb.short.toInt() and 0xFFFF,
            headerSize = bb.short.toInt() and 0xFFFF,
            size = bb.int.toLong() and 0xFFFFFFFFL
        )
    }

    private fun readStringPoolHeader(raf: RandomAccessFile, offset: Long): StringPoolHeader {
        val b = ByteArray(28)
        raf.seek(offset)
        raf.readFully(b)
        val bb = ByteBuffer.wrap(b).order(ByteOrder.LITTLE_ENDIAN)
        val ch = ChunkHeader(
            type = bb.short.toInt() and 0xFFFF,
            headerSize = bb.short.toInt() and 0xFFFF,
            size = bb.int.toLong() and 0xFFFFFFFFL
        )
        require(ch.type == RES_STRING_POOL_TYPE) {
            "Expected RES_STRING_POOL_TYPE (0x0001) at $offset, got 0x${ch.type.toString(16)}"
        }
        return StringPoolHeader(
            chunkHeader = ch,
            stringCount = bb.int,
            styleCount = bb.int,
            flags = bb.int,
            stringsStart = bb.int,
            stylesStart = bb.int
        )
    }

    private fun decodePoolString(pool: ByteArray, stringsStart: Int, strRelOff: Int, isUtf8: Boolean): String {
        var p = stringsStart + strRelOff
        if (isUtf8) {
            // Skip UTF-16 length (1 or 2 bytes)
            val b16 = pool[p].toInt() and 0xFF
            p += if ((b16 and 0x80) != 0) 2 else 1
            // Read UTF-8 length (1 or 2 bytes)
            val b8 = pool[p++].toInt() and 0xFF
            val len = if ((b8 and 0x80) != 0) {
                ((b8 and 0x7F) shl 8) or (pool[p++].toInt() and 0xFF)
            } else {
                b8
            }
            return String(pool, p, len, Charsets.UTF_8)
        } else {
            val u1 = (pool[p].toInt() and 0xFF) or ((pool[p + 1].toInt() and 0xFF) shl 8)
            p += 2
            val len = if ((u1 and 0x8000) != 0) {
                val u2 = (pool[p].toInt() and 0xFF) or ((pool[p + 1].toInt() and 0xFF) shl 8)
                p += 2
                ((u1 and 0x7FFF) shl 16) or u2
            } else {
                u1
            }
            return String(pool, p, len * 2, Charsets.UTF_16LE)
        }
    }

    private fun readStringPoolIndexMap(raf: RandomAccessFile, offset: Long, wanted: Set<String>?): Pair<StringPoolHeader, List<String>?> {
        val hdr = readStringPoolHeader(raf, offset)
        val poolBytes = ByteArray(hdr.chunkHeader.size.toInt())
        raf.seek(offset)
        raf.readFully(poolBytes)
        val bb = ByteBuffer.wrap(poolBytes).order(ByteOrder.LITTLE_ENDIAN)
        if (wanted == null) {
            val list = ArrayList<String>(hdr.stringCount)
            for (i in 0 until hdr.stringCount) {
                val rel = bb.getInt(hdr.chunkHeader.headerSize + i * 4)
                list.add(decodePoolString(poolBytes, hdr.stringsStart, rel, hdr.isUtf8))
            }
            return hdr to list
        }
        return hdr to null
    }

    private fun findKeyIndices(raf: RandomAccessFile, offset: Long, wanted: Set<String>): Pair<StringPoolHeader, Map<String, Int>> {
        val hdr = readStringPoolHeader(raf, offset)
        val poolBytes = ByteArray(hdr.chunkHeader.size.toInt())
        raf.seek(offset)
        raf.readFully(poolBytes)
        val bb = ByteBuffer.wrap(poolBytes).order(ByteOrder.LITTLE_ENDIAN)
        val found = mutableMapOf<String, Int>()
        for (i in 0 until hdr.stringCount) {
            val rel = bb.getInt(hdr.chunkHeader.headerSize + i * 4)
            val s = decodePoolString(poolBytes, hdr.stringsStart, rel, hdr.isUtf8)
            if (s in wanted && s !in found) {
                found[s] = i
                if (found.size == wanted.size) break
            }
        }
        return hdr to found
    }

    private fun writeUtf8Len(out: ByteArrayOutputStream, len: Int) {
        if (len >= 0x80) {
            out.write(((len shr 8) and 0x7F) or 0x80)
            out.write(len and 0xFF)
        } else {
            out.write(len)
        }
    }

    private fun writeUtf16Len(out: ByteArrayOutputStream, len: Int) {
        if (len >= 0x8000) {
            val hi = ((len shr 16) and 0x7FFF) or 0x8000
            val lo = len and 0xFFFF
            out.write(hi and 0xFF)
            out.write((hi shr 8) and 0xFF)
            out.write(lo and 0xFF)
            out.write((lo shr 8) and 0xFF)
        } else {
            out.write(len and 0xFF)
            out.write((len shr 8) and 0xFF)
        }
    }

    private fun buildAppendPool(hdr: StringPoolHeader, toAppend: List<String>): EncodedAppendPool {
        val raw = ByteArrayOutputStream()
        val offsets = IntArray(toAppend.size)
        val oldStrDataLen = hdr.oldStrDataLen.toInt()
        for ((i, s) in toAppend.withIndex()) {
            offsets[i] = oldStrDataLen + raw.size()
            if (hdr.isUtf8) {
                val utf8 = s.toByteArray(Charsets.UTF_8)
                writeUtf8Len(raw, s.length)
                writeUtf8Len(raw, utf8.size)
                raw.write(utf8)
                raw.write(0)
            } else {
                val utf16 = s.toByteArray(Charsets.UTF_16LE)
                writeUtf16Len(raw, s.length)
                raw.write(utf16)
                raw.write(0)
                raw.write(0)
            }
        }
        val totalStrData = oldStrDataLen + raw.size()
        val pad = (4 - (totalStrData % 4)) % 4
        repeat(pad) { raw.write(0) }
        val padded = raw.toByteArray()
        val delta = toAppend.size.toLong() * 4L + padded.size.toLong()
        return EncodedAppendPool(
            appendedStrings = toAppend,
            newOffsets = offsets,
            paddedData = padded,
            deltaSize = delta,
            firstNewIndex = hdr.stringCount
        )
    }

    private fun streamBytes(raf: RandomAccessFile, offset: Long, length: Long, out: BufferedOutputStream, buf: ByteArray) {
        raf.seek(offset)
        var remaining = length
        while (remaining > 0L) {
            val toRead = minOf(remaining, buf.size.toLong()).toInt()
            val n = raf.read(buf, 0, toRead)
            if (n <= 0) error("Unexpected EOF while streaming resources.arsc (remaining=$remaining)")
            out.write(buf, 0, n)
            remaining -= n
        }
    }

    private fun writeAppendedStringPool(
        raf: RandomAccessFile,
        offset: Long,
        hdr: StringPoolHeader,
        append: EncodedAppendPool,
        out: BufferedOutputStream,
        buf: ByteArray
    ) {
        val nAdd = append.appendedStrings.size
        val newChunkSize = (hdr.chunkHeader.size + append.deltaSize).toInt()
        val newStrCount = hdr.stringCount + nAdd
        val newFlags = hdr.flags and SORTED_FLAG.inv()
        val newStringsStart = hdr.stringsStart + nAdd * 4
        val newStylesStart = if (hdr.stylesStart > 0) {
            (hdr.stylesStart.toLong() + append.deltaSize).toInt()
        } else {
            0
        }

        val hbb = ByteBuffer.allocate(28).order(ByteOrder.LITTLE_ENDIAN)
        hbb.putShort(RES_STRING_POOL_TYPE.toShort())
        hbb.putShort(hdr.chunkHeader.headerSize.toShort())
        hbb.putInt(newChunkSize)
        hbb.putInt(newStrCount)
        hbb.putInt(hdr.styleCount)
        hbb.putInt(newFlags)
        hbb.putInt(newStringsStart)
        hbb.putInt(newStylesStart)
        out.write(hbb.array())

        // Preserve any extended header bytes (rare, > 28)
        if (hdr.chunkHeader.headerSize > 28) {
            streamBytes(raf, offset + 28L, (hdr.chunkHeader.headerSize - 28).toLong(), out, buf)
        }

        // Old string offsets
        val oldStrOffsPos = offset + hdr.chunkHeader.headerSize.toLong()
        val oldStrOffsLen = hdr.stringCount.toLong() * 4L
        streamBytes(raf, oldStrOffsPos, oldStrOffsLen, out, buf)

        // New string offsets
        val obb = ByteBuffer.allocate(nAdd * 4).order(ByteOrder.LITTLE_ENDIAN)
        for (o in append.newOffsets) obb.putInt(o)
        out.write(obb.array())

        // Old style offsets (if any)
        val styleOffsPos = oldStrOffsPos + oldStrOffsLen
        val styleOffsLen = hdr.styleCount.toLong() * 4L
        if (styleOffsLen > 0L) {
            streamBytes(raf, styleOffsPos, styleOffsLen, out, buf)
        }

        // Any padding between offset tables and stringsStart
        val afterTables = hdr.chunkHeader.headerSize.toLong() + oldStrOffsLen + styleOffsLen
        if (hdr.stringsStart.toLong() > afterTables) {
            streamBytes(raf, offset + afterTables, hdr.stringsStart.toLong() - afterTables, out, buf)
        }

        // Old string data + newly appended padded string data
        streamBytes(raf, offset + hdr.stringsStart.toLong(), hdr.oldStrDataLen, out, buf)
        out.write(append.paddedData)

        // Old styles data (if any)
        if (hdr.stylesStart > 0 && hdr.oldStylesDataLen > 0L) {
            streamBytes(raf, offset + hdr.stylesStart.toLong(), hdr.oldStylesDataLen, out, buf)
        }
    }

    private fun readEntryKeyIndex(bb: ByteBuffer, entryAbsOff: Int): Int {
        val w0 = bb.getShort(entryAbsOff).toInt() and 0xFFFF
        val w1 = bb.getShort(entryAbsOff + 2).toInt() and 0xFFFF
        return if ((w1 and ENTRY_FLAG_COMPACT) != 0) {
            // Compact entry: uint16 key is at +0
            w0
        } else {
            // Standard ResTable_entry: uint32 key is at +4
            bb.getInt(entryAbsOff + 4)
        }
    }

    private fun readTypeChunkBytes(raf: RandomAccessFile, offset: Long, size: Int): ByteArray {
        val b = ByteArray(size)
        raf.seek(offset)
        raf.readFully(b)
        return b
    }

    private fun isDefaultConfig(chunkBytes: ByteArray): Boolean {
        val cfgSize = ByteBuffer.wrap(chunkBytes).order(ByteOrder.LITTLE_ENDIAN).getInt(20)
        val end = minOf(20 + cfgSize, chunkBytes.size)
        for (i in 24 until end) {
            if (chunkBytes[i] != 0.toByte()) return false
        }
        return true
    }

    private fun scanTypeEntriesForKeys(chunkBytes: ByteArray): Map<Int, Int> {
        val bb = ByteBuffer.wrap(chunkBytes).order(ByteOrder.LITTLE_ENDIAN)
        val hs = bb.getShort(2).toInt() and 0xFFFF
        val flags = bb.get(9).toInt() and 0xFF
        val entryCount = bb.getInt(12)
        val entriesStart = bb.getInt(16)
        val isSparse = (flags and TYPE_FLAG_SPARSE) != 0
        val isOff16 = (flags and TYPE_FLAG_OFFSET16) != 0

        val keyToEntryId = mutableMapOf<Int, Int>()
        if (isSparse) {
            for (i in 0 until entryCount) {
                val entryId = bb.getShort(hs + i * 4).toInt() and 0xFFFF
                val offDiv4 = bb.getShort(hs + i * 4 + 2).toInt() and 0xFFFF
                if (offDiv4 == 0xFFFF) continue
                val keyIdx = readEntryKeyIndex(bb, entriesStart + offDiv4 * 4)
                keyToEntryId.putIfAbsent(keyIdx, entryId)
            }
        } else if (isOff16) {
            for (entryId in 0 until entryCount) {
                val offDiv4 = bb.getShort(hs + entryId * 2).toInt() and 0xFFFF
                if (offDiv4 == 0xFFFF) continue
                val keyIdx = readEntryKeyIndex(bb, entriesStart + offDiv4 * 4)
                keyToEntryId.putIfAbsent(keyIdx, entryId)
            }
        } else {
            for (entryId in 0 until entryCount) {
                val rel = bb.getInt(hs + entryId * 4)
                if (rel == NO_ENTRY) continue
                val keyIdx = readEntryKeyIndex(bb, entriesStart + rel)
                keyToEntryId.putIfAbsent(keyIdx, entryId)
            }
        }
        return keyToEntryId
    }

    private fun rebuildXmlTypeChunk(
        oldBytes: ByteArray,
        newTotalEntryCount: Int,
        newEntries: List<Pair<Int, Int>>?, // (keyIdx, globalStrIdx), non-null only for default config
        newBaseEntryId: Int
    ): ByteArray {
        val bb = ByteBuffer.wrap(oldBytes).order(ByteOrder.LITTLE_ENDIAN)
        val hs = bb.getShort(2).toInt() and 0xFFFF
        val flags = bb.get(9).toInt() and 0xFF
        val oldEntryCount = bb.getInt(12)
        val oldEntriesStart = bb.getInt(16)
        val oldSize = bb.getInt(4)
        val isSparse = (flags and TYPE_FLAG_SPARSE) != 0
        val isOff16 = (flags and TYPE_FLAG_OFFSET16) != 0

        if (isSparse) {
            if (newEntries == null) {
                return oldBytes
            }
            val oldPairs = ByteArray(oldEntryCount * 4)
            System.arraycopy(oldBytes, hs, oldPairs, 0, oldPairs.size)
            val oldDataLen = oldSize - oldEntriesStart
            val newEntryCount = oldEntryCount + newEntries.size
            val newEntriesStart = hs + newEntryCount * 4
            val out = ByteArrayOutputStream(oldSize + newEntries.size * 20)
            val newTotalSize = newEntriesStart + oldDataLen + newEntries.size * 16

            val hbb = ByteBuffer.allocate(hs).order(ByteOrder.LITTLE_ENDIAN)
            hbb.put(oldBytes, 0, hs)
            hbb.putInt(4, newTotalSize)
            hbb.putInt(12, newEntryCount)
            hbb.putInt(16, newEntriesStart)
            out.write(hbb.array())

            out.write(oldPairs)
            val newPairBuf = ByteBuffer.allocate(newEntries.size * 4).order(ByteOrder.LITTLE_ENDIAN)
            var nextRel = oldDataLen
            for (i in newEntries.indices) {
                newPairBuf.putShort((newBaseEntryId + i).toShort())
                newPairBuf.putShort((nextRel / 4).toShort())
                nextRel += 16
            }
            out.write(newPairBuf.array())
            out.write(oldBytes, oldEntriesStart, oldDataLen)
            val ebuf = ByteBuffer.allocate(newEntries.size * 16).order(ByteOrder.LITTLE_ENDIAN)
            for ((keyIdx, strIdx) in newEntries) {
                ebuf.putShort(8) // ResTable_entry.size
                ebuf.putShort(ENTRY_FLAG_PUBLIC.toShort())
                ebuf.putInt(keyIdx)
                ebuf.putShort(8) // Res_value.size
                ebuf.put(0) // res0
                ebuf.put(TYPE_STRING.toByte())
                ebuf.putInt(strIdx)
            }
            out.write(ebuf.array())
            return out.toByteArray()
        }

        // Dense-32 or Dense-16 (upgrade Dense-16 to Dense-32 so offsets can never overflow 0xFFFF)
        val finalCount = maxOf(oldEntryCount, newTotalEntryCount)
        val offsets = IntArray(finalCount) { NO_ENTRY }
        if (isOff16) {
            for (i in 0 until oldEntryCount) {
                val offDiv4 = bb.getShort(hs + i * 2).toInt() and 0xFFFF
                offsets[i] = if (offDiv4 == 0xFFFF) NO_ENTRY else offDiv4 * 4
            }
        } else {
            for (i in 0 until oldEntryCount) {
                offsets[i] = bb.getInt(hs + i * 4)
            }
        }

        val oldDataLen = oldSize - oldEntriesStart
        val appendDataBytes: ByteArray
        if (newEntries != null && newEntries.isNotEmpty()) {
            val ebuf = ByteBuffer.allocate(newEntries.size * 16).order(ByteOrder.LITTLE_ENDIAN)
            var nextRel = oldDataLen
            for ((i, pair) in newEntries.withIndex()) {
                offsets[newBaseEntryId + i] = nextRel
                ebuf.putShort(8) // ResTable_entry.size
                ebuf.putShort(ENTRY_FLAG_PUBLIC.toShort())
                ebuf.putInt(pair.first)
                ebuf.putShort(8) // Res_value.size
                ebuf.put(0) // res0
                ebuf.put(TYPE_STRING.toByte())
                ebuf.putInt(pair.second)
                nextRel += 16
            }
            appendDataBytes = ebuf.array()
        } else {
            appendDataBytes = ByteArray(0)
        }

        val newFlags = flags and TYPE_FLAG_OFFSET16.inv()
        val newEntriesStart = hs + finalCount * 4
        val newTotalSize = newEntriesStart + oldDataLen + appendDataBytes.size

        val out = ByteArrayOutputStream(newTotalSize)
        val hbb = ByteBuffer.allocate(hs).order(ByteOrder.LITTLE_ENDIAN)
        hbb.put(oldBytes, 0, hs)
        hbb.putInt(4, newTotalSize)
        hbb.put(9, newFlags.toByte())
        hbb.putInt(12, finalCount)
        hbb.putInt(16, newEntriesStart)
        out.write(hbb.array())

        val obb = ByteBuffer.allocate(finalCount * 4).order(ByteOrder.LITTLE_ENDIAN)
        for (o in offsets) obb.putInt(o)
        out.write(obb.array())

        out.write(oldBytes, oldEntriesStart, oldDataLen)
        if (appendDataBytes.isNotEmpty()) {
            out.write(appendDataBytes)
        }
        return out.toByteArray()
    }

    private fun rebuildXmlTypeSpecChunk(oldBytes: ByteArray, newEntryCount: Int): ByteArray {
        val bb = ByteBuffer.wrap(oldBytes).order(ByteOrder.LITTLE_ENDIAN)
        val hs = bb.getShort(2).toInt() and 0xFFFF
        val oldCount = bb.getInt(12)
        if (newEntryCount <= oldCount) return oldBytes
        val addCount = newEntryCount - oldCount
        val newSize = hs + newEntryCount * 4
        val out = ByteArray(newSize)
        System.arraycopy(oldBytes, 0, out, 0, hs + oldCount * 4)
        val obb = ByteBuffer.wrap(out).order(ByteOrder.LITTLE_ENDIAN)
        obb.putInt(4, newSize)
        obb.putInt(12, newEntryCount)
        // Newly added flags default to 0x00000000 (ByteArray zero-initialized)
        return out
    }

    fun patch(
        inputArsc: File,
        outputArsc: File,
        xmlEntries: List<XmlEntrySpec>
    ): ArscPatchResult {
        outputArsc.parentFile?.mkdirs()
        if (outputArsc.exists()) outputArsc.delete()

        RandomAccessFile(inputArsc, "r").use { raf ->
            val tblHdr = ByteArray(12)
            raf.seek(0L)
            raf.readFully(tblHdr)
            val tbb = ByteBuffer.wrap(tblHdr).order(ByteOrder.LITTLE_ENDIAN)
            val tblType = tbb.short.toInt() and 0xFFFF
            val tblHdrSize = tbb.short.toInt() and 0xFFFF
            val tblSize = tbb.int.toLong() and 0xFFFFFFFFL
            val pkgCount = tbb.int
            require(tblType == RES_TABLE_TYPE && pkgCount >= 1) {
                "Invalid resources.arsc header (type=0x${tblType.toString(16)}, pkgCount=$pkgCount)"
            }

            // Locate Global StringPool and first Package chunk
            var globalPoolOff = -1L
            var globalPoolHdr: StringPoolHeader? = null
            var pkgOff = -1L
            var pkgHdr: ChunkHeader? = null

            var scanOff = tblHdrSize.toLong()
            while (scanOff < tblSize) {
                val ch = readChunkHeader(raf, scanOff)
                if (ch.type == RES_STRING_POOL_TYPE && globalPoolOff < 0L) {
                    globalPoolOff = scanOff
                    globalPoolHdr = readStringPoolHeader(raf, scanOff)
                } else if (ch.type == RES_TABLE_PACKAGE_TYPE && pkgOff < 0L) {
                    pkgOff = scanOff
                    pkgHdr = ch
                    break
                }
                scanOff += ch.size
            }
            require(globalPoolOff >= 0L && globalPoolHdr != null) { "Missing global StringPool in resources.arsc" }
            require(pkgOff >= 0L && pkgHdr != null) { "Missing PackageBlock in resources.arsc" }

            // Read package header
            val pkgHdrBytes = ByteArray(pkgHdr.headerSize)
            raf.seek(pkgOff)
            raf.readFully(pkgHdrBytes)
            val pbb = ByteBuffer.wrap(pkgHdrBytes).order(ByteOrder.LITTLE_ENDIAN)
            val pkgId = pbb.getInt(8)
            val pkgName = String(pkgHdrBytes, 12, 256, Charsets.UTF_16LE).trimEnd('\u0000')
            val typeStringsOff = pbb.getInt(268)
            val keyStringsOff = pbb.getInt(276)
            val lastPublicKey = pbb.getInt(280)

            // Read typeStrings (small) to locate attr & xml 1-based type IDs
            val (_, typeNames) = readStringPoolIndexMap(raf, pkgOff + typeStringsOff.toLong(), null)
            require(typeNames != null) { "Could not read typeStrings pool" }
            val attrTypeId = typeNames.indexOf("attr") + 1
            val xmlTypeId = typeNames.indexOf("xml") + 1
            require(xmlTypeId > 0) { "Resource type 'xml' not found in $pkgName" }

            // Scan keyStrings (~1.6 MB) ONLY for showRightArrow + requested xml entry names
            val wantedKeys = mutableSetOf("showRightArrow")
            xmlEntries.forEach { wantedKeys.add(it.entryName) }
            val keyPoolAbsOff = pkgOff + keyStringsOff.toLong()
            val (keyPoolHdr, keyIdxMap) = findKeyIndices(raf, keyPoolAbsOff, wantedKeys)
            val showRightArrowKeyIdx = keyIdxMap["showRightArrow"] ?: -1

            // Pass 1 over package children: resolve attr/showRightArrow and existing xml entries
            var showRightArrowId = 0
            var xmlSpecEntryCount = 0
            var maxXmlTypeEntryCount = 0
            val existingXmlEntryIds = mutableMapOf<String, Int>()
            val xmlKeyIdxToName = xmlEntries.mapNotNull { spec ->
                keyIdxMap[spec.entryName]?.let { it to spec.entryName }
            }.toMap()

            val pkgEnd = pkgOff + pkgHdr.size
            var childOff = pkgOff + pkgHdr.headerSize.toLong()
            while (childOff < pkgEnd) {
                val ch = readChunkHeader(raf, childOff)
                when (ch.type) {
                    RES_TABLE_TYPE_SPEC_TYPE -> {
                        val idBuf = ByteArray(8)
                        raf.seek(childOff + 8L)
                        raf.readFully(idBuf)
                        val ibb = ByteBuffer.wrap(idBuf).order(ByteOrder.LITTLE_ENDIAN)
                        val tid = ibb.get(0).toInt() and 0xFF
                        val ecnt = ibb.getInt(4)
                        if (tid == xmlTypeId) {
                            xmlSpecEntryCount = maxOf(xmlSpecEntryCount, ecnt)
                        }
                    }
                    RES_TABLE_TYPE_TYPE -> {
                        raf.seek(childOff + 8L)
                        val tid = raf.readUnsignedByte()
                        if (tid == attrTypeId && showRightArrowKeyIdx >= 0 && showRightArrowId == 0) {
                            val bytes = readTypeChunkBytes(raf, childOff, ch.size.toInt())
                            val map = scanTypeEntriesForKeys(bytes)
                            val entryId = map[showRightArrowKeyIdx]
                            if (entryId != null) {
                                showRightArrowId = (pkgId shl 24) or (attrTypeId shl 16) or entryId
                            }
                        } else if (tid == xmlTypeId) {
                            val bytes = readTypeChunkBytes(raf, childOff, ch.size.toInt())
                            val ecnt = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN).getInt(12)
                            val isSparse = (bytes[9].toInt() and TYPE_FLAG_SPARSE) != 0
                            if (!isSparse) {
                                maxXmlTypeEntryCount = maxOf(maxXmlTypeEntryCount, ecnt)
                            }
                            if (isDefaultConfig(bytes) && xmlKeyIdxToName.isNotEmpty()) {
                                val map = scanTypeEntriesForKeys(bytes)
                                for ((kIdx, name) in xmlKeyIdxToName) {
                                    val eid = map[kIdx]
                                    if (eid != null) {
                                        existingXmlEntryIds[name] = (pkgId shl 24) or (xmlTypeId shl 16) or eid
                                    }
                                }
                            }
                        }
                    }
                }
                childOff += ch.size
            }

            val toAdd = xmlEntries.filter { it.entryName !in existingXmlEntryIds }
            val resultIds = LinkedHashMap<String, Int>(existingXmlEntryIds)

            if (toAdd.isEmpty()) {
                // Idempotent fast path: stream copy untouched
                val buf = ByteArray(COPY_BUF_SIZE)
                BufferedOutputStream(FileOutputStream(outputArsc), COPY_BUF_SIZE).use { out ->
                    streamBytes(raf, 0L, inputArsc.length(), out, buf)
                }
                return ArscPatchResult(
                    packageName = pkgName,
                    packageId = pkgId,
                    showRightArrowId = showRightArrowId,
                    xmlResourceIds = resultIds,
                    modified = false
                )
            }

            // Prepare Global StringPool append (xml paths)
            val globalAppend = buildAppendPool(globalPoolHdr, toAdd.map { it.xmlPath })
            val xmlGlobalStrIndices = toAdd.indices.map { globalAppend.firstNewIndex + it }

            // Prepare Key StringPool append (deduplicated new entry names)
            val keysToAppend = mutableListOf<String>()
            val resolvedXmlKeyIndices = mutableListOf<Int>()
            val keyCache = HashMap(keyIdxMap)
            for (spec in toAdd) {
                val existing = keyCache[spec.entryName]
                if (existing != null) {
                    resolvedXmlKeyIndices.add(existing)
                } else {
                    val newIdx = keyPoolHdr.stringCount + keysToAppend.size
                    keysToAppend.add(spec.entryName)
                    keyCache[spec.entryName] = newIdx
                    resolvedXmlKeyIndices.add(newIdx)
                }
            }
            val keyAppend = if (keysToAppend.isNotEmpty()) buildAppendPool(keyPoolHdr, keysToAppend) else null

            val newBaseEntryId = maxOf(xmlSpecEntryCount, maxXmlTypeEntryCount)
            val newTotalXmlCount = newBaseEntryId + toAdd.size
            val newEntryPairs = toAdd.indices.map { resolvedXmlKeyIndices[it] to xmlGlobalStrIndices[it] }
            for (i in toAdd.indices) {
                resultIds[toAdd[i].entryName] = (pkgId shl 24) or (xmlTypeId shl 16) or (newBaseEntryId + i)
            }

            // Pass 2a: Pre-build rewritten xml TypeSpec / xml Type chunks (tiny, ~14 KB each) and compute exact pkgDelta
            var pkgDelta = keyAppend?.deltaSize ?: 0L
            val rewrittenChunks = mutableMapOf<Long, ByteArray>()
            var foundDefaultXmlType = false

            childOff = pkgOff + pkgHdr.headerSize.toLong()
            while (childOff < pkgEnd) {
                val ch = readChunkHeader(raf, childOff)
                when (ch.type) {
                    RES_TABLE_TYPE_SPEC_TYPE -> {
                        raf.seek(childOff + 8L)
                        val tid = raf.readUnsignedByte()
                        if (tid == xmlTypeId) {
                            val oldBytes = readTypeChunkBytes(raf, childOff, ch.size.toInt())
                            val newBytes = rebuildXmlTypeSpecChunk(oldBytes, newTotalXmlCount)
                            rewrittenChunks[childOff] = newBytes
                            pkgDelta += newBytes.size.toLong() - ch.size
                        }
                    }
                    RES_TABLE_TYPE_TYPE -> {
                        raf.seek(childOff + 8L)
                        val tid = raf.readUnsignedByte()
                        if (tid == xmlTypeId) {
                            val oldBytes = readTypeChunkBytes(raf, childOff, ch.size.toInt())
                            val isDef = isDefaultConfig(oldBytes)
                            if (isDef) foundDefaultXmlType = true
                            val newBytes = rebuildXmlTypeChunk(
                                oldBytes = oldBytes,
                                newTotalEntryCount = newTotalXmlCount,
                                newEntries = if (isDef) newEntryPairs else null,
                                newBaseEntryId = newBaseEntryId
                            )
                            rewrittenChunks[childOff] = newBytes
                            pkgDelta += newBytes.size.toLong() - ch.size
                        }
                    }
                }
                childOff += ch.size
            }
            require(foundDefaultXmlType) { "Default-config xml Type chunk not found in $pkgName" }

            val newTableSize = (tblSize + globalAppend.deltaSize + pkgDelta).toInt()
            val newPkgSize = (pkgHdr.size + pkgDelta).toInt()

            val buf = ByteArray(COPY_BUF_SIZE)
            BufferedOutputStream(FileOutputStream(outputArsc), COPY_BUF_SIZE).use { out ->
                // 1. Write updated RES_TABLE_TYPE header
                val outTblHdr = tblHdr.copyOf()
                ByteBuffer.wrap(outTblHdr).order(ByteOrder.LITTLE_ENDIAN).putInt(4, newTableSize)
                out.write(outTblHdr)
                if (tblHdrSize > 12) {
                    streamBytes(raf, 12L, (tblHdrSize - 12).toLong(), out, buf)
                }

                // 2. Stream top-level chunks before package (including rewritten global StringPool)
                var topOff = tblHdrSize.toLong()
                while (topOff < pkgOff) {
                    val ch = readChunkHeader(raf, topOff)
                    if (topOff == globalPoolOff) {
                        writeAppendedStringPool(raf, topOff, globalPoolHdr, globalAppend, out, buf)
                    } else {
                        streamBytes(raf, topOff, ch.size, out, buf)
                    }
                    topOff += ch.size
                }

                // 3. Write updated PackageBlock header
                val outPkgHdr = pkgHdrBytes.copyOf()
                val outPbb = ByteBuffer.wrap(outPkgHdr).order(ByteOrder.LITTLE_ENDIAN)
                outPbb.putInt(4, newPkgSize)
                if (keyAppend != null) {
                    if (typeStringsOff > keyStringsOff) {
                        outPbb.putInt(268, (typeStringsOff.toLong() + keyAppend.deltaSize).toInt())
                    }
                    if (lastPublicKey != 0 && lastPublicKey == keyPoolHdr.stringCount) {
                        outPbb.putInt(280, lastPublicKey + keysToAppend.size)
                    }
                }
                out.write(outPkgHdr)

                // 4. Stream PackageBlock children
                childOff = pkgOff + pkgHdr.headerSize.toLong()
                while (childOff < pkgEnd) {
                    val ch = readChunkHeader(raf, childOff)
                    val replacement = rewrittenChunks[childOff]
                    when {
                        replacement != null -> out.write(replacement)
                        childOff == keyPoolAbsOff && keyAppend != null -> {
                            writeAppendedStringPool(raf, childOff, keyPoolHdr, keyAppend, out, buf)
                        }
                        else -> streamBytes(raf, childOff, ch.size, out, buf)
                    }
                    childOff += ch.size
                }

                // 5. Stream any trailing top-level chunks after first package
                if (pkgEnd < tblSize) {
                    streamBytes(raf, pkgEnd, tblSize - pkgEnd, out, buf)
                }
            }

            return ArscPatchResult(
                packageName = pkgName,
                packageId = pkgId,
                showRightArrowId = showRightArrowId,
                xmlResourceIds = resultIds,
                modified = true
            )
        }
    }
}
