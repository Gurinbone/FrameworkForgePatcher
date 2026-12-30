package com.frameworkforge.patcher.engine

import java.io.File
import java.io.FileInputStream
import java.security.MessageDigest

/**
 * Exact 1-to-1 Kotlin port of `patcher/common.py` text/smali anchoring utilities.
 */
object SmaliPatchUtils {

    fun sha256File(file: File): String {
        val md = MessageDigest.getInstance("SHA-256")
        val buf = ByteArray(64 * 1024)
        FileInputStream(file).use { fis ->
            while (true) {
                val n = fis.read(buf)
                if (n <= 0) break
                md.update(buf, 0, n)
            }
        }
        return md.digest().joinToString("") { "%02x".format(it) }
    }

    fun countOccurrences(haystack: String, needle: String): Int {
        if (needle.isEmpty()) return 0
        var count = 0
        var idx = 0
        while (true) {
            val found = haystack.indexOf(needle, idx)
            if (found == -1) break
            count++
            idx = found + needle.length
        }
        return count
    }

    fun replaceOnce(content: String, pattern: String, replacement: String, desc: String): String {
        val count = countOccurrences(content, pattern)
        if (count == 0) error("Anchor not found for [$desc]")
        if (count != 1) error("Expected 1 occurrence for [$desc], found $count")
        val idx = content.indexOf(pattern)
        return content.substring(0, idx) + replacement + content.substring(idx + pattern.length)
    }

    fun replaceAnyOnce(content: String, patterns: List<String>, replacement: String, desc: String): String {
        for (p in patterns) {
            if (content.contains(p)) {
                val count = countOccurrences(content, p)
                if (count != 1) error("Expected 1 occurrence for [$desc], found $count")
                val idx = content.indexOf(p)
                return content.substring(0, idx) + replacement + content.substring(idx + p.length)
            }
        }
        error("Anchor not found for [$desc]")
    }

    fun replaceRegexOnce(
        content: String,
        regex: Regex,
        desc: String,
        repl: (MatchResult) -> String
    ): String {
        val matches = regex.findAll(content).toList()
        if (matches.isEmpty()) error("Anchor not found for [$desc]")
        if (matches.size != 1) error("Expected 1 occurrence for [$desc], found ${matches.size}")
        val m = matches[0]
        return content.substring(0, m.range.first) + repl(m) + content.substring(m.range.last + 1)
    }

    fun findMethodHeader(content: String, methodSig: String): Int {
        val direct = content.indexOf(methodSig)
        if (direct != -1) return direct

        // Tolerate hidden-API flag differences (whitelist/blacklist/greylist*) across A17 ROMs
        val parts = methodSig.trim().split(Regex("\\s+"))
        if (parts.size >= 2 && parts[0] == ".method") {
            val nameAndDesc = Regex.escape(parts.last())
            val isStatic = parts.subList(1, parts.size - 1).contains("static")
            val rx = if (isStatic) {
                Regex("""^\.method(?: [a-z0-9\-]+)* static(?: [a-z0-9\-]+)* $nameAndDesc\s*$""", RegexOption.MULTILINE)
            } else {
                Regex("""^\.method(?: (?!static\b)[a-z0-9\-]+)* $nameAndDesc\s*$""", RegexOption.MULTILINE)
            }
            return rx.find(content)?.range?.first ?: -1
        }
        return -1
    }

    fun injectAfterPrologue(
        content: String,
        methodSig: String,
        hookSmali: String,
        desc: String,
        minLocals: Int? = null
    ): String {
        val idx = findMethodHeader(content, methodSig)
        if (idx == -1) error("Could not find $methodSig ($desc)")
        val endIdx = content.indexOf(".end method", idx)
        if (endIdx == -1) error("Missing .end method for $methodSig ($desc)")

        var body = content.substring(idx, endIdx)
        val localsRe = Regex("""\.locals\s+(\d+)""")
        var locMatch = localsRe.find(body) ?: error("Missing .locals in $methodSig ($desc)")
        if (minLocals != null && locMatch.groupValues[1].toInt() < minLocals) {
            val g1 = locMatch.groups[1]!!
            body = body.substring(0, g1.range.first) + minLocals.toString() + body.substring(g1.range.last + 1)
            locMatch = localsRe.find(body)!!
        }

        val insertPos = locMatch.range.last + 1
        var offset = 0
        var inAnnot = false
        val rest = body.substring(insertPos)
        var cursor = 0
        while (cursor < rest.length) {
            val nl = rest.indexOf('\n', cursor)
            val lineEnd = if (nl == -1) rest.length else nl + 1
            val line = rest.substring(cursor, lineEnd)
            val trimmed = line.trim()
            cursor = lineEnd

            if (trimmed.startsWith(".annotation")) {
                inAnnot = true
                offset += line.length
                continue
            }
            if (inAnnot) {
                offset += line.length
                if (trimmed == ".end annotation") {
                    inAnnot = false
                }
                continue
            }
            if (trimmed.isEmpty() ||
                trimmed.startsWith(".param") ||
                trimmed.startsWith(".line") ||
                trimmed.startsWith(".local")
            ) {
                offset += line.length
                continue
            }
            break
        }
        val pos = insertPos + offset
        val newBody = body.substring(0, pos) + hookSmali + body.substring(pos)
        return content.substring(0, idx) + newBody + content.substring(endIdx)
    }

    /**
     * Normalize CRLF/blank line formatting differences emitted by baksmali 3.x vs apktool
     * so anchor comparisons stay predictable.
     */
    fun normalizeLineEndings(s: String): String = s.replace("\r\n", "\n").replace('\r', '\n')
}
