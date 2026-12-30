package com.frameworkforge.patcher.engine

import android.content.Context
import java.io.File

/**
 * Pure-Kotlin 1-to-1 port of `patcher/spoof_patcher.py`.
 */
object SpoofPatcher {

    fun patchActivityThread(content: String): String {
        if (content.contains("NativeSpoofHook;->init")) return content
        val rx = Regex("""(iput-object\s+([vp]\d+),\s*([vp]\d+),\s*Landroid/app/ActivityThread;->mBoundApplication:Landroid/app/ActivityThread\${'$'}AppBindData;)""")
        val m = rx.find(content) ?: error("Could not find mBoundApplication assignment anchor in ActivityThread.smali")
        val reg = m.groupValues[2]
        val hook = "\n\n    # --- Native Spoof Hook ---\n" +
            "    invoke-static {$reg}, Landroid/security/spoof/NativeSpoofHook;->init(Ljava/lang/Object;)V\n" +
            "    # -------------------------"
        return content.substring(0, m.range.last + 1) + hook + content.substring(m.range.last + 1)
    }

    fun patchApplicationPackageManager(content: String): String {
        if (content.contains("NativeSpoofHook;->hasSystemFeature")) return content
        val hook = """
    # --- Native Spoof SystemFeature Hook ---
    invoke-static {p1, p2}, Landroid/security/spoof/NativeSpoofHook;->hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :cond_stock_has_feature
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    return v0
    :cond_stock_has_feature
    # ---------------------------------------
"""
        return SmaliPatchUtils.injectAfterPrologue(
            content,
            ".method public whitelist hasSystemFeature(Ljava/lang/String;I)Z",
            hook,
            "ApplicationPackageManager.hasSystemFeature",
            minLocals = 1
        )
    }

    fun patchBuildFields(content: String): String {
        val fields = listOf(
            "BRAND", "BRAND_FOR_ATTESTATION", "DEVICE", "DEVICE_FOR_ATTESTATION",
            "FINGERPRINT", "HARDWARE", "ID", "MANUFACTURER", "MANUFACTURER_FOR_ATTESTATION",
            "MODEL", "MODEL_FOR_ATTESTATION", "PRODUCT", "PRODUCT_FOR_ATTESTATION",
            "TAGS", "TYPE", "USER"
        )
        var patched = content
        for (f in fields) {
            val rx = Regex("""(\.field public static(?: [a-z\-]+)*) final(.*? $f:Ljava/lang/String;)""")
            patched = rx.replace(patched, "$1$2 = null")
        }
        return Regex("""(\.field public static(?: [a-z\-]+)*) final(.*? TIME:J)""")
            .replace(patched, "$1$2")
    }

    fun patchBuildVersionFields(content: String): String {
        val fields = listOf(
            "RELEASE", "RELEASE_OR_CODENAME", "RELEASE_OR_PREVIEW_DISPLAY",
            "SECURITY_PATCH", "DEVICE_INITIAL_SDK_INT", "INCREMENTAL"
        )
        var patched = content
        for (f in fields) {
            val rx = Regex("""(\.field public static(?: [a-z\-]+)*) final(.*? $f:[^\s]+)""")
            patched = rx.replace(patched, "$1$2")
        }
        return patched
    }

    fun patchSystemProperties(content: String): String {
        var c = content

        val p1 = Regex("""(\.method public static(?: [a-z\-]+)* get\(Ljava/lang/String;\)Ljava/lang/String;[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0\}, Landroid/os/SystemProperties;->native_get)""")
        val m1 = p1.find(c) ?: error("Could not find get(String) in SystemProperties.smali")
        val hook1 = """
    # --- Native Spoof SystemProperties Hook ---
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->onGetProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_stock_get
    return-object v0
    :cond_stock_get
    # ------------------------------------------
    """
        c = c.substring(0, m1.groups[2]!!.range.first) + hook1 + c.substring(m1.groups[2]!!.range.first)

        val p2 = Regex("""(\.method public static(?: [a-z\-]+)* get\(Ljava/lang/String;Ljava/lang/String;\)Ljava/lang/String;[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get)""")
        val m2 = p2.find(c) ?: error("Could not find get(String, String) in SystemProperties.smali")
        val hook2 = """
    # --- Native Spoof SystemProperties Hook ---
    invoke-static {p0, p1}, Landroid/security/spoof/NativeSpoofHook;->onGetProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_stock_get_def
    return-object v0
    :cond_stock_get_def
    # ------------------------------------------
    """
        c = c.substring(0, m2.groups[2]!!.range.first) + hook2 + c.substring(m2.groups[2]!!.range.first)

        val p3 = Regex("""(\.method public static(?: [a-z\-]+)* getInt\(Ljava/lang/String;I\)I[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get_int)""")
        val m3 = p3.find(c) ?: error("Could not find getInt(String, int) in SystemProperties.smali")
        val hook3 = """
    # --- Native Spoof SystemProperties Hook ---
    invoke-static {p0, p1}, Landroid/security/spoof/NativeSpoofHook;->onGetIntProperty(Ljava/lang/String;I)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :cond_stock_get_int
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
    :cond_stock_get_int
    # ------------------------------------------
    """
        c = c.substring(0, m3.groups[2]!!.range.first) + hook3 + c.substring(m3.groups[2]!!.range.first)

        val p4 = Regex("""(\.method public static(?: [a-z\-]+)* getBoolean\(Ljava/lang/String;Z\)Z[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get_boolean)""")
        val m4 = p4.find(c) ?: error("Could not find getBoolean(String, boolean) in SystemProperties.smali")
        val hook4 = """
    # --- Native Spoof SystemProperties Hook ---
    invoke-static {p0, p1}, Landroid/security/spoof/NativeSpoofHook;->onGetBooleanProperty(Ljava/lang/String;Z)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :cond_stock_get_bool
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    return v0
    :cond_stock_get_bool
    # ------------------------------------------
    """
        return c.substring(0, m4.groups[2]!!.range.first) + hook4 + c.substring(m4.groups[2]!!.range.first)
    }

    fun patchKeystoreSpi(content: String): String {
        val sig = "engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;"
        val idx = content.indexOf(sig)
        if (idx == -1) error("Could not find engineGetCertificateChain in AndroidKeyStoreSpi.smali")
        val endIdx = content.indexOf(".end method", idx)
        val chunk = content.substring(idx, endIdx)
        if (chunk.contains("NativeSpoofHook;->interceptCertificateChain")) return content

        val retPattern = Regex("""(aput-object\s+[vp]\d+,\s*([vp]\d+),\s*[vp]\d+)\s+return-object\s+\2""")
        val m = retPattern.find(chunk)
        val newChunk = if (m != null) {
            val aputStmt = m.groupValues[1]
            val reg = m.groupValues[2]
            val hook = "$aputStmt\n" +
                "    invoke-static {$reg}, Landroid/security/spoof/NativeSpoofHook;->interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;\n" +
                "    move-result-object $reg\n" +
                "    return-object $reg"
            chunk.substring(0, m.range.first) + hook + chunk.substring(m.range.last + 1)
        } else {
            val retMatches = Regex("""return-object\s+([vp]\d+)""").findAll(chunk).toList()
            if (retMatches.size < 2) error("Could not identify return-object anchor in engineGetCertificateChain")
            val target = retMatches[retMatches.size - 2]
            val reg = target.groupValues[1]
            val hook = "invoke-static {$reg}, Landroid/security/spoof/NativeSpoofHook;->interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;\n" +
                "    move-result-object $reg\n    "
            chunk.substring(0, target.range.first) + hook + chunk.substring(target.range.first)
        }
        return content.substring(0, idx) + newChunk + content.substring(endIdx)
    }

    fun patchKeystoreSecurityLevel(content: String): String {
        val sigRe = Regex(
            """^\.method public(?: [a-z0-9\-]+)* generateKey\(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I\[B\)Landroid/system/keystore2/KeyMetadata;\s*$""",
            RegexOption.MULTILINE
        )
        val mSig = sigRe.find(content) ?: error("generateKey() not found in KeyStoreSecurityLevel.smali")
        val mStart = mSig.range.first
        val mEnd = content.indexOf(".end method", mStart)
        if (mEnd == -1) error(".end method not found for KeyStoreSecurityLevel.generateKey()")

        val body = content.substring(mStart, mEnd)
        if (body.contains("NativeSpoofHook;->onAfterGenerateKey")) return content

        val retryAnchor = "    invoke-direct {p0, v0}, Landroid/security/KeyStoreSecurityLevel;->retryBusyException(Landroid/security/CheckedRemoteRequest;)Ljava/lang/Object;"
        val retAnchor = "    return-object p1"
        val rPos = body.indexOf(retryAnchor)
        val retPos = body.lastIndexOf(retAnchor)
        if (rPos == -1 || retPos == -1 || retPos <= rPos) {
            error("Expected retryBusyException / return-object p1 anchors not found in KeyStoreSecurityLevel.generateKey()")
        }

        val patchedBody = body.substring(0, rPos) +
            "    :try_start_kbv_gen\n" +
            retryAnchor +
            "\n    :try_end_kbv_gen\n" +
            "    .catch Landroid/security/KeyStoreException; {:try_start_kbv_gen .. :try_end_kbv_gen} :catch_kbv_gen\n" +
            body.substring(rPos + retryAnchor.length, retPos) +
            "\n    # --- In-Framework KeyboxVault Attestation Hook ---\n" +
            "    move-object v0, p1\n" +
            "    invoke-static {v1, v2, v3, v4, v0}, Landroid/security/spoof/NativeSpoofHook;->onAfterGenerateKey(Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;Landroid/system/keystore2/KeyMetadata;)Landroid/system/keystore2/KeyMetadata;\n" +
            "    move-result-object p1\n" +
            "    # -------------------------------------------------\n\n" +
            retAnchor +
            "\n\n    :catch_kbv_gen\n" +
            "    move-exception v0\n" +
            "    invoke-static/range {v0 .. v6}, Landroid/security/spoof/NativeSpoofHook;->onGenerateKeyFailed(Landroid/security/KeyStoreException;Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;\n" +
            "    move-result-object p1\n" +
            "    return-object p1\n" +
            body.substring(retPos + retAnchor.length)

        return content.substring(0, mStart) + patchedBody + content.substring(mEnd)
    }

    fun patchKeystore2(content: String): String {
        val sigRe = Regex(
            """^\.method public(?: [a-z0-9\-]+)* getKeyEntry\(Landroid/system/keystore2/KeyDescriptor;\)Landroid/system/keystore2/KeyEntryResponse;\s*$""",
            RegexOption.MULTILINE
        )
        val mSig = sigRe.find(content) ?: error("getKeyEntry() not found in KeyStore2.smali")
        val mStart = mSig.range.first
        val mEnd = content.indexOf(".end method", mStart)
        if (mEnd == -1) error(".end method not found for KeyStore2.getKeyEntry()")

        val body = content.substring(mStart, mEnd)
        if (body.contains("NativeSpoofHook;->onAfterGetKeyEntry")) return content

        val retMatches = Regex("""^[ \t]*return-object ([vp]\d+)\s*$""", RegexOption.MULTILINE).findAll(body).toList()
        if (retMatches.isEmpty()) error("return-object anchor not found in KeyStore2.getKeyEntry()")
        val lastRet = retMatches.last()
        val retReg = lastRet.groupValues[1]

        val hook = "\n    # --- In-Framework KeyboxVault Cache Hook ---\n" +
            "    invoke-static {p1, $retReg}, Landroid/security/spoof/NativeSpoofHook;->onAfterGetKeyEntry(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyEntryResponse;)Landroid/system/keystore2/KeyEntryResponse;\n" +
            "    move-result-object $retReg\n" +
            "    # -------------------------------------------\n\n"
        val patchedBody = body.substring(0, lastRet.range.first) + hook + body.substring(lastRet.range.first)
        return content.substring(0, mStart) + patchedBody + content.substring(mEnd)
    }

    fun patchAmsKeyboxVault(content: String): String {
        var c = content
        val otSig = ".method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z"
        val otStart = c.indexOf(otSig)
        if (otStart == -1) error("onTransact() not found in ActivityManagerService.smali")
        val otEnd = c.indexOf(".end method", otStart)
        val otBody = c.substring(otStart, otEnd)

        if (!otBody.contains("KeyboxVaultService;->handleTransact")) {
            val otHook = "\n    # --- KeyboxVault Binder IPC Hook ('_KBV' = 0x5f4b4256) ---\n" +
                "    const v0, 0x5f4b4256\n" +
                "    if-ne p1, v0, :cond_skip_kbv\n" +
                "    move-object/from16 v0, p0\n" +
                "    move-object/from16 v1, p2\n" +
                "    move-object/from16 v2, p3\n" +
                "    invoke-static {v0, v1, v2}, Lcom/android/server/spoof/KeyboxVaultService;->handleTransact(Lcom/android/server/am/ActivityManagerService;Landroid/os/Parcel;Landroid/os/Parcel;)Z\n" +
                "    move-result v0\n" +
                "    return v0\n" +
                "    :cond_skip_kbv\n" +
                "    # ---------------------------------------------------------\n"
            c = SmaliPatchUtils.injectAfterPrologue(c, otSig, otHook, "ActivityManagerService.onTransact", minLocals = 3)
        }

        val mFb = Regex("""^\.method(?: [a-z0-9\-]+)* finishBooting\(\)V\s*$""", RegexOption.MULTILINE).find(c)
            ?: error("finishBooting() not found in ActivityManagerService.smali")
        val fbStart = mFb.range.first
        val fbEnd = c.indexOf(".end method", fbStart)
        val fbBody = c.substring(fbStart, fbEnd)

        if (!fbBody.contains("KeyboxVaultService;->onBootCompleted")) {
            val traceMatches = Regex(
                """^[ \t]*invoke-virtual \{[vp]\d+\}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd\(\)V\s*$""",
                RegexOption.MULTILINE
            ).findAll(fbBody).toList()
            if (traceMatches.isEmpty()) error("traceEnd() anchor not found in ActivityManagerService.finishBooting()")
            val tPos = traceMatches.last().range.first
            val fbHook = "\n    # --- KeyboxVault Boot & Daily Scheduler Hook ---\n" +
                "    invoke-static {p0}, Lcom/android/server/spoof/KeyboxVaultService;->onBootCompleted(Lcom/android/server/am/ActivityManagerService;)V\n" +
                "    # -----------------------------------------------\n\n"
            val patchedFb = fbBody.substring(0, tPos) + fbHook + fbBody.substring(tPos)
            c = c.substring(0, fbStart) + patchedFb + c.substring(fbEnd)
        }
        return c
    }

    fun patchDisableSecureParam(
        content: String,
        methodSig: String,
        paramReg: String,
        overrideVal: String,
        labelTag: String,
        desc: String
    ): String {
        val hook = "\n    # --- Native Spoof Disable Secure Window Override ---\n" +
            "    const-string v0, \"persist.sys.spoof.disable_secure_window\"\n\n" +
            "    const/4 v1, 0x1\n\n" +
            "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n" +
            "    move-result v0\n\n" +
            "    if-eqz v0, :cond_$labelTag\n\n" +
            "    const/4 $paramReg, $overrideVal\n\n" +
            "    :cond_$labelTag\n" +
            "    # -------------------------------------------------\n"
        return SmaliPatchUtils.injectAfterPrologue(content, methodSig, hook, desc, minLocals = 2)
    }

    fun patchClearSecureBitParam(
        content: String,
        methodSig: String,
        paramReg: String,
        labelTag: String,
        desc: String
    ): String {
        val hook = "\n    # --- Native Spoof Strip SurfaceControl.SECURE (0x80) Bit ---\n" +
            "    const-string v0, \"persist.sys.spoof.disable_secure_window\"\n\n" +
            "    const/4 v1, 0x1\n\n" +
            "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n" +
            "    move-result v0\n\n" +
            "    if-eqz v0, :cond_$labelTag\n\n" +
            "    and-int/lit16 $paramReg, $paramReg, -0x81\n\n" +
            "    :cond_$labelTag\n" +
            "    # -----------------------------------------------------------\n"
        return SmaliPatchUtils.injectAfterPrologue(content, methodSig, hook, desc, minLocals = 2)
    }

    private fun patchScBuilder(content: String): String {
        val patched = patchDisableSecureParam(
            content,
            ".method public greylist-max-o setSecure(Z)Landroid/view/SurfaceControl\$Builder;",
            "p1", "0x0", "SurfaceControl_Builder_setSecure", "SurfaceControl\$Builder.setSecure"
        )
        return patchClearSecureBitParam(
            patched,
            ".method public greylist-max-o setFlags(I)Landroid/view/SurfaceControl\$Builder;",
            "p1", "SurfaceControl_Builder_setFlags", "SurfaceControl\$Builder.setFlags"
        )
    }

    private fun patchWindowStateAll(content: String): String {
        val hookWs = """
    # --- Native Spoof Disable Secure Window Hook ---
    const-string v0, "persist.sys.spoof.disable_secure_window"
    const/4 v1, 0x1
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :cond_spoof_secure_continue
    const/4 v0, 0x0
    return v0
    :cond_spoof_secure_continue
    # -----------------------------------------------
"""
        val patched = SmaliPatchUtils.injectAfterPrologue(
            content, ".method isSecureLocked()Z", hookWs, "WindowState.isSecureLocked", minLocals = 2
        )
        return patchDisableSecureParam(
            patched, ".method setSecureLocked(Z)V", "p1", "0x0", "spoof_ws_set_sec", "WindowState.setSecureLocked"
        )
    }

    private fun patchWmsAll(content: String): String {
        val hookWms = """
    # --- Native Spoof Disable Secure Window Hook ---
    const-string v0, "persist.sys.spoof.disable_secure_window"
    const/4 v1, 0x1
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :cond_spoof_wms_continue
    const/4 v0, 0x1
    return v0
    :cond_spoof_wms_continue
    # -----------------------------------------------
"""
        val patched = SmaliPatchUtils.injectAfterPrologue(
            content, ".method getDisableSecureWindows()Z", hookWms, "WindowManagerService.getDisableSecureWindows", minLocals = 2
        )
        return patchDisableSecureParam(
            patched,
            ".method getCaptureArgs(ILandroid/window/ScreenCaptureInternal\$CaptureArgs;I)Landroid/window/ScreenCaptureInternal\$LayerCaptureArgs;",
            "p3", "0x0", "spoof_wms_cap_err", "WindowManagerService.getCaptureArgs"
        )
    }

    fun patchMiuiWmsImpl(content: String): String {
        val hookCap = "\n    # --- Native Spoof Disable Secure Capture Bypass ---\n" +
            "    const-string v0, \"persist.sys.spoof.disable_secure_window\"\n\n" +
            "    const/4 v1, 0x1\n\n" +
            "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n" +
            "    move-result v0\n\n" +
            "    if-eqz v0, :cond_spoof_miui_cap_continue\n\n" +
            "    const/4 v0, 0x0\n\n" +
            "    return v0\n\n" +
            "    :cond_spoof_miui_cap_continue\n" +
            "    # --------------------------------------------------\n"
        val c = SmaliPatchUtils.injectAfterPrologue(
            content,
            ".method public notAllowCaptureDisplay(Lcom/android/server/wm/RootWindowContainer;I)Z",
            hookCap,
            "WindowManagerServiceImpl.notAllowCaptureDisplay",
            minLocals = 2
        )

        val sig = ".method public onSecureChangedListener(Lcom/android/server/wm/WindowState;Z)V"
        val idx = c.indexOf(sig)
        if (idx == -1) error("Could not find onSecureChangedListener in WindowManagerServiceImpl.smali")
        val endIdx = c.indexOf(".end method", idx)
        val body = c.substring(idx, endIdx)
        val anchor = "    :goto_0\n    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;"
        if (!body.contains(anchor)) {
            error("Could not find hasSecure anchor in WindowManagerServiceImpl.onSecureChangedListener")
        }
        val repl = "    :goto_0\n" +
            "    if-eqz v0, :cond_spoof_miui_sec_done\n\n" +
            "    const-string v3, \"persist.sys.spoof.disable_secure_window\"\n\n" +
            "    invoke-static {v3, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n" +
            "    move-result v3\n\n" +
            "    if-eqz v3, :cond_spoof_miui_sec_done\n\n" +
            "    const/4 v0, 0x0\n\n" +
            "    :cond_spoof_miui_sec_done\n" +
            "    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;"
        val newBody = body.replaceFirst(anchor, repl)
        return c.substring(0, idx) + newBody + c.substring(endIdx)
    }

    private fun applyDexTasks(
        unpacked: File,
        workRoot: File,
        tasks: List<Pair<String, (String) -> String>>,
        logger: PatchLogger
    ): Set<String> {
        val dexMap = DexUtils.mapClassesToDex(unpacked, tasks.map { it.first })
        val grouped = tasks.groupBy { dexMap.getValue(it.first) }
        val touched = mutableSetOf<String>()

        for (dexFile in DexUtils.listDexFiles(unpacked)) {
            val dexTasks = grouped[dexFile.name] ?: continue
            val names = dexTasks.joinToString(", ") { File(it.first).nameWithoutExtension }
            logger.log("[*] Disassembling ${dexFile.name} ($names)...")
            val smaliDir = File(workRoot, "smali_${dexFile.nameWithoutExtension}")
            val apiLevel = DexUtils.disassembleDex(dexFile, smaliDir)

            for ((rel, fn) in dexTasks) {
                val fp = File(smaliDir, rel)
                if (!fp.isFile) error("Missing disassembled smali: ${fp.absolutePath}")
                logger.log("[*] Patching ${dexFile.name}/${fp.name}...")
                val orig = SmaliPatchUtils.normalizeLineEndings(fp.readText(Charsets.UTF_8))
                val patched = fn(orig)
                fp.writeText(patched, Charsets.UTF_8)
            }

            DexUtils.assembleSmali(smaliDir, dexFile, apiLevel)
            smaliDir.deleteRecursively()
            System.gc()
            logger.log("[+] Patched ${dexFile.name}: ${SmaliPatchUtils.sha256File(dexFile).take(16)}...")
            touched.add(dexFile.name)
        }
        return touched
    }

    fun patchFramework(
        context: Context,
        fwIn: File,
        fwOut: File,
        workDir: File,
        enablePif: Boolean,
        enableFlagSecure: Boolean,
        enablePhotosSpoof: Boolean = true,
        logger: PatchLogger
    ) {
        logger.log(">>> PATCHING FRAMEWORK.JAR (pif=$enablePif, photos=$enablePhotosSpoof, flag_secure=$enableFlagSecure)")
        val fwWork = File(workDir, "framework").apply { deleteRecursively(); mkdirs() }
        val unpacked = File(fwWork, "unpacked")
        DexUtils.unzipAll(fwIn, unpacked)

        val stockHashes = DexUtils.listDexFiles(unpacked).associate { it.name to SmaliPatchUtils.sha256File(it) }
        val tasks = mutableListOf<Pair<String, (String) -> String>>()
        if (enablePif) {
            tasks.add("android/app/ActivityThread.smali" to ::patchActivityThread)
            if (enablePhotosSpoof) {
                tasks.add("android/app/ApplicationPackageManager.smali" to ::patchApplicationPackageManager)
            }
            tasks.add("android/os/Build.smali" to ::patchBuildFields)
            tasks.add("android/os/Build\$VERSION.smali" to ::patchBuildVersionFields)
            tasks.add("android/security/keystore2/AndroidKeyStoreSpi.smali" to ::patchKeystoreSpi)
            tasks.add("android/security/KeyStoreSecurityLevel.smali" to ::patchKeystoreSecurityLevel)
            tasks.add("android/security/KeyStore2.smali" to ::patchKeystore2)
            tasks.add("android/os/SystemProperties.smali" to ::patchSystemProperties)
        }
        if (enableFlagSecure) {
            tasks.add("android/view/SurfaceView.smali" to {
                patchDisableSecureParam(it, ".method public whitelist setSecure(Z)V", "p1", "0x0", "SurfaceView_setSecure", "SurfaceView.setSecure")
            })
            tasks.add("android/view/SurfaceControl\$Transaction.smali" to {
                patchDisableSecureParam(
                    it,
                    ".method public greylist-max-o setSecure(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl\$Transaction;",
                    "p2", "0x0", "SurfaceControl_Transaction_setSecure", "SurfaceControl\$Transaction.setSecure"
                )
            })
            tasks.add("android/view/SurfaceControl\$Builder.smali" to ::patchScBuilder)
            tasks.add("android/window/ScreenCaptureInternal\$CaptureArgs\$Builder.smali" to {
                patchDisableSecureParam(
                    it,
                    ".method public blacklist setSecureContentPolicy(I)Landroid/window/ScreenCaptureInternal\$CaptureArgs\$Builder;",
                    "p1", "0x1", "ScreenCaptureInternal_setSecureContentPolicy", "ScreenCaptureInternal.setSecureContentPolicy"
                )
            })
            tasks.add("android/window/ScreenCapture\$ScreenCaptureParams\$Builder.smali" to {
                patchDisableSecureParam(
                    it,
                    ".method public blacklist setSecureContentPolicy(I)Landroid/window/ScreenCapture\$ScreenCaptureParams\$Builder;",
                    "p1", "0x1", "ScreenCaptureParams_setSecureContentPolicy", "ScreenCaptureParams.setSecureContentPolicy"
                )
            })
        }

        val touched = if (tasks.isNotEmpty()) applyDexTasks(unpacked, fwWork, tasks, logger) else emptySet()
        var injectedDex: String? = null
        if (enablePif) {
            val rawDexBytes = context.assets.open("payload/spoof/classes.dex").use { it.readBytes() }
            if (String(rawDexBytes, Charsets.ISO_8859_1).contains("Lcom/android/settings/")) {
                error("payload/spoof/classes.dex must NOT contain com/android/settings/* classes!")
            }
            val dexBytes = if (enablePhotosSpoof) {
                rawDexBytes
            } else {
                stripGooglePhotosSpoofFromDex(rawDexBytes, fwWork, logger)
            }
            injectedDex = DexUtils.nextDexName(unpacked, "Landroid/security/spoof/NativeSpoofHook;")
            File(unpacked, injectedDex).writeBytes(dexBytes)
            logger.log("[+] Injected $injectedDex (${dexBytes.size} bytes)")
        }

        for ((name, origHash) in stockHashes) {
            if (name !in touched && name != injectedDex) {
                val curr = SmaliPatchUtils.sha256File(File(unpacked, name))
                check(curr == origHash) { "Hash mismatch on untouched $name in framework.jar!" }
            }
        }

        DexUtils.repackArchive(unpacked, fwIn, fwOut)
        fwWork.deleteRecursively()
        logger.log("[+] Generated framework.jar (SHA-256: ${SmaliPatchUtils.sha256File(fwOut).take(16)}...)")
    }

    private fun stripGooglePhotosSpoofFromDex(
        dexBytes: ByteArray,
        fwWork: File,
        logger: PatchLogger
    ): ByteArray {
        val hookWork = File(fwWork, "spoof_dex_edit").apply { deleteRecursively(); mkdirs() }
        val inDex = File(hookWork, "in.dex").apply { writeBytes(dexBytes) }
        val smaliDir = File(hookWork, "smali")
        val outDex = File(hookWork, "out.dex")
        val apiLevel = DexUtils.disassembleDex(inDex, smaliDir)
        val hookFile = File(smaliDir, "android/security/spoof/NativeSpoofHook.smali")
        if (!hookFile.isFile) {
            error("NativeSpoofHook.smali not found in payload/spoof/classes.dex")
        }
        val orig = hookFile.readText(Charsets.UTF_8)
        val callTarget = "    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->applyGooglePhotosSpoof()V"
        if (!orig.contains(callTarget)) {
            error("applyGooglePhotosSpoof() call not found in NativeSpoofHook.smali")
        }
        val patched = orig.replace(
            callTarget,
            "    # Google Photos spoof disabled at build time\n    nop"
        )
        hookFile.writeText(patched, Charsets.UTF_8)
        DexUtils.assembleSmali(smaliDir, outDex, apiLevel)
        logger.log("[+] Disabled Google Photos spoof hook in NativeSpoofHook")
        return outDex.readBytes()
    }

    fun patchServices(
        context: Context,
        srvIn: File,
        srvOut: File,
        workDir: File,
        enableFlagSecure: Boolean,
        enableKeyboxVault: Boolean,
        logger: PatchLogger
    ) {
        logger.log(">>> PATCHING SERVICES.JAR (keybox_vault=$enableKeyboxVault, flag_secure=$enableFlagSecure)")
        val srvWork = File(workDir, "services").apply { deleteRecursively(); mkdirs() }
        val unpacked = File(srvWork, "unpacked")
        DexUtils.unzipAll(srvIn, unpacked)

        val stockHashes = DexUtils.listDexFiles(unpacked).associate { it.name to SmaliPatchUtils.sha256File(it) }
        val tasks = mutableListOf<Pair<String, (String) -> String>>()
        if (enableKeyboxVault) {
            tasks.add("com/android/server/am/ActivityManagerService.smali" to ::patchAmsKeyboxVault)
        }
        if (enableFlagSecure) {
            tasks.add("com/android/server/wm/WindowState.smali" to ::patchWindowStateAll)
            tasks.add("com/android/server/wm/WindowManagerService.smali" to ::patchWmsAll)
        }

        val touched = if (tasks.isNotEmpty()) applyDexTasks(unpacked, srvWork, tasks, logger) else emptySet()
        var injectedDex: String? = null
        if (enableKeyboxVault) {
            val dexBytes = context.assets.open("payload/spoof/services_keybox_vault.dex").use { it.readBytes() }
            injectedDex = DexUtils.nextDexName(unpacked, "Lcom/android/server/spoof/KeyboxVaultService;")
            File(unpacked, injectedDex).writeBytes(dexBytes)
            logger.log("[+] Injected services $injectedDex (${dexBytes.size} bytes)")
        }

        for ((name, origHash) in stockHashes) {
            if (name !in touched && name != injectedDex) {
                val curr = SmaliPatchUtils.sha256File(File(unpacked, name))
                check(curr == origHash) { "Hash mismatch on untouched $name in services.jar!" }
            }
        }

        DexUtils.repackArchive(unpacked, srvIn, srvOut)
        srvWork.deleteRecursively()
        logger.log("[+] Generated services.jar (SHA-256: ${SmaliPatchUtils.sha256File(srvOut).take(16)}...)")
    }

    fun patchMiuiServicesSecure(
        miuiIn: File,
        miuiOut: File,
        workDir: File,
        logger: PatchLogger
    ) {
        logger.log(">>> PATCHING MIUI-SERVICES.JAR (HYPEROS CAPTURE BYPASS)")
        val msWork = File(workDir, "miui_services_secure").apply { deleteRecursively(); mkdirs() }
        val unpacked = File(msWork, "unpacked")
        DexUtils.unzipAll(miuiIn, unpacked)

        val stockHashes = DexUtils.listDexFiles(unpacked).associate { it.name to SmaliPatchUtils.sha256File(it) }
        val touched = applyDexTasks(
            unpacked,
            msWork,
            listOf("com/android/server/wm/WindowManagerServiceImpl.smali" to ::patchMiuiWmsImpl),
            logger
        )

        for ((name, origHash) in stockHashes) {
            if (name !in touched) {
                val curr = SmaliPatchUtils.sha256File(File(unpacked, name))
                check(curr == origHash) { "Hash mismatch on untouched $name in miui-services.jar!" }
            }
        }

        val tmpOut = File(msWork, "miui-services.jar")
        DexUtils.repackArchive(unpacked, miuiIn, tmpOut)
        miuiOut.parentFile?.mkdirs()
        tmpOut.copyTo(miuiOut, overwrite = true)
        msWork.deleteRecursively()
        logger.log("[+] Generated miui-services.jar (SHA-256: ${SmaliPatchUtils.sha256File(miuiOut).take(16)}...)")
    }
}
