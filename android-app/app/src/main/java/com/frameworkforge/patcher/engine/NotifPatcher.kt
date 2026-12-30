package com.frameworkforge.patcher.engine

import android.content.Context
import java.io.File

/**
 * Pure-Kotlin 1-to-1 port of `patcher/notif_patcher.py` (`miui-services.jar` + `PowerKeeper.apk`).
 */
object NotifPatcher {

    fun patchJobServiceContext(content: String): String {
        val methodIdx = content.indexOf(".method public checkIfCancelJob(")
        if (methodIdx == -1) error("checkIfCancelJob not found in JobServiceContextImpl.smali")
        val endIdx = content.indexOf(".end method", methodIdx)
        val body = content.substring(methodIdx, endIdx)
        val anchor = "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n    if-nez v0, :cond_2"
        val repl = "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n" +
            "    if-nez v0, :cond_2\n\n" +
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n" +
            "    move-result v0\n\n" +
            "    if-nez v0, :cond_2"
        return content.substring(0, methodIdx) +
            SmaliPatchUtils.replaceOnce(body, anchor, repl, "JobServiceContextImpl.checkIfCancelJob") +
            content.substring(endIdx)
    }

    fun patchNotificationManagerImpl(content: String): String {
        val methodIdx = content.indexOf(".method public checkFullScreenIntent(")
        if (methodIdx == -1) error("checkFullScreenIntent not found in NotificationManagerServiceImpl.smali")
        val endIdx = content.indexOf(".end method", methodIdx)
        val body = content.substring(methodIdx, endIdx)
        val anchor = "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n    if-nez v0, :cond_0"
        val repl = "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n" +
            "    if-nez v0, :cond_0\n\n" +
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n" +
            "    move-result v0\n\n" +
            "    if-nez v0, :cond_0"
        return content.substring(0, methodIdx) +
            SmaliPatchUtils.replaceOnce(body, anchor, repl, "NotificationManagerServiceImpl.checkFullScreenIntent") +
            content.substring(endIdx)
    }

    fun patchBroadcastQueueStub(content: String): String {
        var c = content

        val m1Idx = c.indexOf(".method private isInternationalSpecialAction(")
        if (m1Idx == -1) error("isInternationalSpecialAction not found")
        val m1End = c.indexOf(".end method", m1Idx)
        val m1Body = c.substring(m1Idx, m1End)
        val a1 = listOf(
            "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n    const/4 v1, 0x0\n\n    if-eqz v0, :cond_2",
            "    const/4 v0, 0x1\n\n    const/4 v1, 0x0\n\n    if-eqz v0, :cond_2"
        )
        val r1 = "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n" +
            "    if-nez v0, :cond_notiffix_isa\n\n" +
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->isEnabled()Z\n\n" +
            "    move-result v0\n\n" +
            "    :cond_notiffix_isa\n" +
            "    const/4 v1, 0x0\n\n" +
            "    if-eqz v0, :cond_2"
        c = c.substring(0, m1Idx) +
            SmaliPatchUtils.replaceAnyOnce(m1Body, a1, r1, "BroadcastQueueModernStubImpl.isInternationalSpecialAction") +
            c.substring(m1End)

        val m2Idx = c.indexOf(".method public checkApplicationAutoStart(")
        if (m2Idx == -1) error("checkApplicationAutoStart not found")
        val m2End = c.indexOf(".end method", m2Idx)
        val m2Body = c.substring(m2Idx, m2End)
        val a2 = listOf(
            "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n    if-eqz v2, :cond_1\n\n    const-string v2, \"com.google.android.c2dm.intent.RECEIVE\"",
            "    const/4 v2, 0x1\n\n    if-eqz v2, :cond_1\n\n    const-string v2, \"com.google.android.c2dm.intent.RECEIVE\""
        )
        val r2 = "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n" +
            "    if-nez v2, :cond_notiffix_c2dm\n\n" +
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n" +
            "    move-result v2\n\n" +
            "    :cond_notiffix_c2dm\n" +
            "    if-eqz v2, :cond_1\n\n" +
            "    const-string v2, \"com.google.android.c2dm.intent.RECEIVE\""
        var m2New = SmaliPatchUtils.replaceAnyOnce(m2Body, a2, r2, "BroadcastQueueModernStubImpl.c2dmToggle")

        val a3 = "    :cond_11\n    const-string v2, \" auto start\""
        val r3 = "    :cond_11\n" +
            "    iget-object v4, v0, Lcom/android/server/am/BroadcastQueueModernStubImpl;->mContext:Landroid/content/Context;\n\n" +
            "    invoke-static {v4, v10}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldAllowStartOrRestart(Landroid/content/Context;Ljava/lang/String;)Z\n\n" +
            "    move-result v4\n\n" +
            "    if-eqz v4, :cond_notiffix_reject_as\n\n" +
            "    return v17\n\n" +
            "    :cond_notiffix_reject_as\n" +
            "    const-string v2, \" auto start\""
        m2New = SmaliPatchUtils.replaceOnce(m2New, a3, r3, "BroadcastQueueModernStubImpl.allowPushAutoStart")
        return c.substring(0, m2Idx) + m2New + c.substring(m2End)
    }

    fun patchAutostartStub(content: String): String {
        var c = content

        val m1Idx = c.indexOf(".method public canRestartServiceLocked(Ljava/lang/String;ILjava/lang/String;Landroid/content/ComponentName;Z)Z")
        if (m1Idx == -1) error("canRestartServiceLocked not found")
        val m1End = c.indexOf(".end method", m1Idx)
        val m1Body = c.substring(m1Idx, m1End)
        val stockRe = Regex("""(    \.local p1, "mode":I\n    :goto_0\n)    if-nez p1, (:cond_\w+)\n\n((?:    \.line \d+\n)?    return v1\n\n)((?:    \.line \d+\n)?    \2)""")
        val patchedRe = Regex("""(    \.local p1, "mode":I\n    :goto_0\n)    return v1\n\n(    \.line \d+)""")

        val m1New = if (stockRe.containsMatchIn(m1Body)) {
            SmaliPatchUtils.replaceRegexOnce(m1Body, stockRe, "AutoStartManagerServiceStubImpl.canRestartServiceLocked.stock") { m ->
                "${m.groupValues[1]}    if-nez p1, :cond_notiffix_rs_check\n\n${m.groupValues[3]}" +
                    "    :cond_notiffix_rs_check\n" +
                    "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n" +
                    "    move-result p1\n\n" +
                    "    if-eqz p1, ${m.groupValues[2]}\n\n" +
                    "    return v1\n\n${m.groupValues[4]}"
            }
        } else {
            SmaliPatchUtils.replaceRegexOnce(m1Body, patchedRe, "AutoStartManagerServiceStubImpl.canRestartServiceLocked") { m ->
                "${m.groupValues[1]}    if-nez p1, :cond_notiffix_rs_check\n\n" +
                    "    return v1\n\n" +
                    "    :cond_notiffix_rs_check\n" +
                    "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n" +
                    "    move-result p1\n\n" +
                    "    if-eqz p1, :cond_notiffix_rs_fallthrough\n\n" +
                    "    return v1\n\n" +
                    "    :cond_notiffix_rs_fallthrough\n${m.groupValues[2]}"
            }
        }
        c = c.substring(0, m1Idx) + m1New + c.substring(m1End)

        val m2Idx = c.indexOf(".method public isAllowStartService(Landroid/content/Context;Landroid/content/Intent;II)Z")
        if (m2Idx == -1) error("isAllowStartService not found")
        val m2End = c.indexOf(".end method", m2Idx)
        val m2Body = c.substring(m2Idx, m2End)
        val a2 = "    :cond_c\n    new-instance v8, Ljava/lang/StringBuilder;"
        val r2 = "    :cond_c\n" +
            "    invoke-static {v14, v10}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldAllowStartOrRestart(Landroid/content/Context;Ljava/lang/String;)Z\n\n" +
            "    move-result v7\n\n" +
            "    if-eqz v7, :cond_notiffix_allow_svc_no\n\n" +
            "    return v3\n\n" +
            "    :cond_notiffix_allow_svc_no\n" +
            "    new-instance v8, Ljava/lang/StringBuilder;"
        return c.substring(0, m2Idx) +
            SmaliPatchUtils.replaceOnce(m2Body, a2, r2, "AutoStartManagerServiceStubImpl.isAllowStartService") +
            c.substring(m2End)
    }

    fun patchProcessManagerService(content: String): String {
        val mIdx = content.indexOf(".method public isForceStopEnable(Lcom/android/server/am/ProcessRecord;I)Z")
        if (mIdx == -1) error("isForceStopEnable not found")
        val mEnd = content.indexOf(".end method", mIdx)
        val body = content.substring(mIdx, mEnd)
        val pat = Regex("""    (?:sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z|const/4 v0, 0x1)\n\n    const/4 v2, 0x0\n\n    if-eqz v0, (:cond_\w+)\n\n((?:    \.line \d+\n)?    return v2)""")
        val patched = SmaliPatchUtils.replaceRegexOnce(body, pat, "ProcessManagerService.isForceStopEnable") { m ->
            "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n" +
                "    const/4 v2, 0x0\n\n" +
                "    if-nez v0, :cond_notiffix_fs_skip\n\n" +
                "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->isEnabled()Z\n\n" +
                "    move-result v0\n\n" +
                "    :cond_notiffix_fs_skip\n" +
                "    if-eqz v0, ${m.groupValues[1]}\n\n${m.groupValues[2]}"
        }
        return content.substring(0, mIdx) + patched + content.substring(mEnd)
    }

    fun patchProcessSceneCleaner(content: String): String {
        var c = content

        val m1Idx = c.indexOf(".method private handleSwipeKill(Lmiui/process/ProcessConfig;)Z")
        if (m1Idx == -1) error("handleSwipeKill not found")
        val m1End = c.indexOf(".end method", m1Idx)
        var m1New = SmaliPatchUtils.replaceAnyOnce(
            c.substring(m1Idx, m1End),
            listOf(
                "    sget-boolean v4, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n    if-eqz v4, :cond_4\n\n    iget-object v4, v5, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;",
                "    const/4 v4, 0x1\n\n    if-eqz v4, :cond_4\n\n    iget-object v4, v5, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;"
            ),
            "    sget-boolean v4, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n" +
                "    if-nez v4, :cond_notiffix_fgs\n\n" +
                "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->protectSwipe()Z\n\n" +
                "    move-result v4\n\n" +
                "    :cond_notiffix_fgs\n" +
                "    if-eqz v4, :cond_4\n\n" +
                "    iget-object v4, v5, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;",
            "ProcessSceneCleaner.handleSwipeKill.fgToggle"
        )
        val a2Re = Regex("""(    if-nez v4, (:cond_\w+)\n\n)((?:    \.line \d+\n)?    invoke-virtual \{p1\}, Lmiui/process/ProcessConfig;->getPolicy\(\)I)""")
        m1New = SmaliPatchUtils.replaceRegexOnce(m1New, a2Re, "ProcessSceneCleaner.handleSwipeKill.skipPushKill") { m ->
            "${m.groupValues[1]}    iget-object v4, p0, Lcom/android/server/am/ProcessSceneCleaner;->mContext:Landroid/content/Context;\n\n" +
                "    invoke-static {v4, v0}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldProtectOnSwipe(Landroid/content/Context;Ljava/lang/String;)Z\n\n" +
                "    move-result v4\n\n" +
                "    if-nez v4, ${m.groupValues[2]}\n\n${m.groupValues[3]}"
        }
        c = c.substring(0, m1Idx) + m1New + c.substring(m1End)

        val m2Idx = c.indexOf(".method private killAppForHasOtherTask(ILmiui/process/ProcessConfig;)Z")
        if (m2Idx == -1) error("killAppForHasOtherTask not found")
        val m2End = c.indexOf(".end method", m2Idx)
        var m2New = SmaliPatchUtils.replaceAnyOnce(
            c.substring(m2Idx, m2End),
            listOf(
                "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n    if-eqz v2, :cond_1\n\n    iget-object v2, v3, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;",
                "    const/4 v2, 0x1\n\n    if-eqz v2, :cond_1\n\n    iget-object v2, v3, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;"
            ),
            "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n" +
                "    if-nez v2, :cond_notiffix_other_fgs\n\n" +
                "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->protectSwipe()Z\n\n" +
                "    move-result v2\n\n" +
                "    :cond_notiffix_other_fgs\n" +
                "    if-eqz v2, :cond_1\n\n" +
                "    iget-object v2, v3, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;",
            "ProcessSceneCleaner.killAppForHasOtherTask.fgToggle"
        )
        val a4Re = Regex("""(    if-nez v2, (:cond_\w+)\n\n)((?:    \.line \d+\n)?    invoke-virtual \{p0, v4\}, Lcom/android/server/am/ProcessSceneCleaner;->getKillReason\(I\)Ljava/lang/String;)""")
        m2New = SmaliPatchUtils.replaceRegexOnce(m2New, a4Re, "ProcessSceneCleaner.killAppForHasOtherTask.skipPushKill") { m ->
            "${m.groupValues[1]}    iget-object v2, p0, Lcom/android/server/am/ProcessSceneCleaner;->mContext:Landroid/content/Context;\n\n" +
                "    iget-object v5, v3, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;\n\n" +
                "    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;\n\n" +
                "    invoke-static {v2, v5}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldProtectOnSwipe(Landroid/content/Context;Ljava/lang/String;)Z\n\n" +
                "    move-result v2\n\n" +
                "    if-nez v2, ${m.groupValues[2]}\n\n${m.groupValues[3]}"
        }
        return c.substring(0, m2Idx) + m2New + c.substring(m2End)
    }

    fun patchPolicyManagerConfig(content: String): String {
        val m1Idx = content.indexOf(".method public static isCnModel()Z")
        if (m1Idx == -1) error("PolicyManagerConfig.isCnModel not found")
        val m1End = content.indexOf(".end method", m1Idx)
        val c1 = content.substring(0, m1Idx) + SmaliPatchUtils.replaceOnce(
            content.substring(m1Idx, m1End),
            "    sget-boolean v0, Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z\n\n    return v0",
            "    sget-boolean v0, Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z\n\n" +
                "    invoke-static {v0}, Lcom/miui/server/notiffix/CnNotifFixHook;->resolveCnModel(Z)Z\n\n" +
                "    move-result v0\n\n    return v0",
            "PolicyManagerConfig.isCnModel"
        ) + content.substring(m1End)

        return SmaliPatchUtils.injectAfterPrologue(
            c1,
            ".method public static setCnModel(Z)V",
            "    invoke-static {p0}, Lcom/miui/server/notiffix/CnNotifFixHook;->resolveSetCnModel(Z)Z\n\n    move-result p0\n\n",
            "PolicyManagerConfig.setCnModel"
        )
    }

    fun patchDomesticPolicyManager(content: String): String {
        val hook = "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n" +
            "    move-result v0\n\n" +
            "    if-eqz v0, :cond_notiffix_defer\n\n" +
            "    const/4 v0, 0x0\n\n" +
            "    return v0\n\n" +
            "    :cond_notiffix_defer\n\n"
        return SmaliPatchUtils.injectAfterPrologue(
            content, ".method public deferBroadcast(Ljava/lang/String;)Z", hook, "DomesticPolicyManager.deferBroadcast"
        )
    }

    fun patchInternationalPolicyManager(content: String): String {
        val mIdx = content.indexOf(".method private isPushApp(Ljava/lang/String;)Z")
        if (mIdx == -1) error("InternationalPolicyManager.isPushApp not found")
        val mEnd = content.indexOf(".end method", mIdx)
        val anchor = "    const/4 v3, 0x6\n\n    const/4 v4, 0x0\n\n    if-ge v2, v3, :cond_1"
        val repl = "    const/4 v3, 0x6\n\n" +
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n" +
            "    move-result v4\n\n" +
            "    if-eqz v4, :cond_notiffix_push_min\n\n" +
            "    const/4 v3, 0x1\n\n" +
            "    :cond_notiffix_push_min\n" +
            "    const/4 v4, 0x0\n\n" +
            "    if-ge v2, v3, :cond_1"
        return content.substring(0, mIdx) +
            SmaliPatchUtils.replaceOnce(content.substring(mIdx, mEnd), anchor, repl, "InternationalPolicyManager.isPushApp") +
            content.substring(mEnd)
    }

    fun patchGreezeManagerService(content: String): String {
        var c = SmaliPatchUtils.injectAfterPrologue(
            content,
            ".method public triggerGMSLimitAction()V",
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n" +
                "    move-result v0\n\n    if-eqz v0, :cond_notiffix_gms_limit\n\n    return-void\n\n    :cond_notiffix_gms_limit\n\n",
            "GreezeManagerService.triggerGMSLimitAction"
        )
        c = SmaliPatchUtils.injectAfterPrologue(
            c,
            ".method public updateGmsNetStatus(Z)Z",
            "    if-eqz p1, :cond_notiffix_gms_net\n\n" +
                "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n" +
                "    move-result v0\n\n    if-eqz v0, :cond_notiffix_gms_net\n\n    const/4 p1, 0x0\n\n    :cond_notiffix_gms_net\n\n",
            "GreezeManagerService.updateGmsNetStatus"
        )
        c = SmaliPatchUtils.injectAfterPrologue(
            c,
            ".method private isAllowByGoogleFreeze(ILjava/lang/String;)Z",
            "    invoke-static {p2}, Lcom/miui/server/notiffix/CnNotifFixHook;->isProtectedGmsPackage(Ljava/lang/String;)Z\n\n" +
                "    move-result v0\n\n    if-eqz v0, :cond_notiffix_gfreeze\n\n    const/4 v0, 0x0\n\n    return v0\n\n    :cond_notiffix_gfreeze\n\n",
            "GreezeManagerService.isAllowByGoogleFreeze"
        )
        val mIdx = c.indexOf(".method isAllowBroadcast(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)Z")
        if (mIdx == -1) error("GreezeManagerService.isAllowBroadcast not found")
        val mEnd = c.indexOf(".end method", mIdx)
        val gmsRe = Regex("""(    const-string v0, "com\.google\.android\.gms"\n\n    invoke-virtual \{p4, v0\}, Ljava/lang/String;->contains\(Ljava/lang/CharSequence;\)Z\n\n    move-result v0\n\n    if-eqz v0, (:cond_\w+)\n\n    iget-boolean v0, p0, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z\n\n    if-nez v0, \2\n\n)((?:    \.line \d+\n)?    return v1)""")
        val patched = SmaliPatchUtils.replaceRegexOnce(c.substring(mIdx, mEnd), gmsRe, "GreezeManagerService.isAllowBroadcast.gms") { m ->
            "${m.groupValues[1]}    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n" +
                "    move-result v0\n\n    if-nez v0, ${m.groupValues[2]}\n\n${m.groupValues[3]}"
        }
        return c.substring(0, mIdx) + patched + c.substring(mEnd)
    }

    fun patchGreezeLambda11(content: String): String {
        val pat = Regex("""(    const-string v0, "com\.google\.android\.gms"\n\n    iget-object v1, p0, Lcom/miui/server/greeze/GreezeManagerService\$\d+;->val\${'$'}pkgName:Ljava/lang/String;\n\n    invoke-virtual \{v0, v1\}, Ljava/lang/Object;->equals\(Ljava/lang/Object;\)Z\n\n    move-result v0\n\n    if-eqz v0, (:cond_\w+))""")
        return SmaliPatchUtils.replaceRegexOnce(content, pat, "GreezeManagerService\$inner.run.gms") { m ->
            "${m.groupValues[1]}\n\n    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n" +
                "    move-result v0\n\n    if-nez v0, ${m.groupValues[2]}"
        }
    }

    fun patchAurogonImmobulus(content: String): String {
        val mIdx = content.indexOf(".method public triggerQuickFreezeAction(I)V")
        if (mIdx == -1) error("triggerQuickFreezeAction not found")
        val mEnd = content.indexOf(".end method", mIdx)
        val pat = Regex("""(    const-string v1, "com\.google\.android\.gms"\n\n    iget-object v2, v0, Lcom/miui/server/greeze/AurogonAppInfo;->mPackageName:Ljava/lang/String;\n\n    invoke-virtual \{v1, v2\}, Ljava/lang/Object;->equals\(Ljava/lang/Object;\)Z\n\n    move-result v1\n\n    if-eqz v1, (:cond_\w+)\n\n)(    iget-object v1, p0, Lcom/miui/server/greeze/AurogonImmobulusMode;->mGreezeService:Lcom/miui/server/greeze/GreezeManagerService;\n\n    iget-boolean v1, v1, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z\n\n    if-eqz v1, \2\n\n(?:    \.line \d+\n)?    return-void)""")
        val patched = SmaliPatchUtils.replaceRegexOnce(content.substring(mIdx, mEnd), pat, "AurogonImmobulusMode.triggerQuickFreezeAction") { m ->
            "${m.groupValues[1]}    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n" +
                "    move-result v1\n\n    if-eqz v1, :cond_notiffix_qf_scron\n\n    return-void\n\n    :cond_notiffix_qf_scron\n${m.groupValues[3]}"
        }
        return content.substring(0, mIdx) + patched + content.substring(mEnd)
    }

    fun patchPolicyMaker(content: String): String {
        val anchor = "    :cond_4\n    sget-boolean v1, Lcom/miui/server/greeze/power/ConfigManager;->isGlobal:Z\n\n    if-eqz v1, :cond_5\n\n    iget-object v1, p0, Lcom/miui/server/greeze/power/PolicyMaker;->mMode:Lcom/miui/server/greeze/power/PowerStrategyMode;"
        val repl = "    :cond_4\n" +
            "    sget-boolean v1, Lcom/miui/server/greeze/power/ConfigManager;->isGlobal:Z\n\n" +
            "    if-nez v1, :cond_notiffix_pm_global\n\n" +
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n" +
            "    move-result v1\n\n" +
            "    :cond_notiffix_pm_global\n" +
            "    if-eqz v1, :cond_5\n\n" +
            "    iget-object v1, p0, Lcom/miui/server/greeze/power/PolicyMaker;->mMode:Lcom/miui/server/greeze/power/PowerStrategyMode;"
        return SmaliPatchUtils.replaceOnce(content, anchor, repl, "PolicyMaker.isGoogleApps")
    }

    fun patchWakePathChecker(content: String): String {
        val pat = Regex("""((?:    \.line \d+\n)?    :cond_\w+\n    (:try_start_\w+)\n    sget-boolean (v\d+), Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n)(    (:try_end_\w+)\n    \.catchall \{\2 \.\. \5\} :catchall_\w+\n\n    if-nez \3, :cond_\w+)""")
        return SmaliPatchUtils.replaceRegexOnce(content, pat, "WakePathChecker.allowServiceProvider") { m ->
            "${m.groupValues[1]}\n    if-nez ${m.groupValues[3]}, :cond_notiffix_wp\n\n" +
                "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n" +
                "    move-result ${m.groupValues[3]}\n\n    :cond_notiffix_wp\n${m.groupValues[4]}"
        }
    }

    fun patchPkGmsObserver(content: String): String {
        val hook = "    if-eqz p1, :cond_notiffix_pk\n\n" +
            "    const-string v0, \"persist.sys.notiffix.enable\"\n\n" +
            "    const/4 v1, 0x1\n\n" +
            "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n" +
            "    move-result v0\n\n" +
            "    if-eqz v0, :cond_notiffix_pk\n\n" +
            "    const-string v0, \"persist.sys.notiffix.keep_gms\"\n\n" +
            "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n" +
            "    move-result v0\n\n" +
            "    if-eqz v0, :cond_notiffix_pk\n\n" +
            "    const/4 p1, 0x0\n\n" +
            "    :cond_notiffix_pk\n\n"
        return SmaliPatchUtils.injectAfterPrologue(
            content, ".method updateFrameworkGmsNetStatus(Z)Z", hook, "GmsObserver.updateFrameworkGmsNetStatus"
        )
    }

    fun patchPkCloudUpdateHide(content: String): String {
        val anchor = "    if-eqz v3, :cond_17\n\n    sget-boolean v3, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n    xor-int/2addr v3, v8"
        val repl = "    if-eqz v3, :cond_17\n\n" +
            "    sget-boolean v3, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n" +
            "    if-nez v3, :cond_notiffix_hide_gms\n\n" +
            "    const-string v3, \"persist.sys.notiffix.enable\"\n\n" +
            "    invoke-static {v3, v8}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n" +
            "    move-result v3\n\n" +
            "    if-eqz v3, :cond_notiffix_hide_off\n\n" +
            "    const-string v3, \"persist.sys.notiffix.keep_gms\"\n\n" +
            "    invoke-static {v3, v8}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n" +
            "    move-result v3\n\n" +
            "    goto :cond_notiffix_hide_gms\n\n" +
            "    :cond_notiffix_hide_off\n" +
            "    const/4 v3, 0x0\n\n" +
            "    :cond_notiffix_hide_gms\n" +
            "    xor-int/2addr v3, v8"
        return SmaliPatchUtils.replaceOnce(content, anchor, repl, "CloudUpdateHideMode.gmsControlDefault")
    }

    private fun findGreezeGmsInnerSmali(smaliRoot: File): File {
        val greezeDir = File(smaliRoot, "com/miui/server/greeze")
        val matches = greezeDir.listFiles()
            ?.filter { it.isFile && it.name.startsWith("GreezeManagerService$") && it.name.endsWith(".smali") }
            ?.filter { f ->
                val txt = f.readText(Charsets.UTF_8)
                txt.contains("\"com.google.android.gms\"") &&
                    txt.contains("->val\$pkgName:Ljava/lang/String;") &&
                    txt.contains("->mScreenOn:Z")
            }
            ?.sortedBy { it.name }
            ?: emptyList()
        if (matches.size != 1) {
            error("Expected 1 GreezeManagerService\$*.smali GMS inner class, found ${matches.size}: ${matches.map { it.name }}")
        }
        return matches[0]
    }

    fun patchMiuiServicesNotif(
        context: Context,
        miuiIn: File,
        miuiOut: File,
        workDir: File,
        logger: PatchLogger
    ) {
        logger.log(">>> PATCHING MIUI-SERVICES.JAR (CN NOTIFICATION FIX)")
        val msWork = File(workDir, "miui_services_notif").apply { deleteRecursively(); mkdirs() }
        val unpacked = File(msWork, "unpacked")
        DexUtils.unzipAll(miuiIn, unpacked)

        val stockHashes = DexUtils.listDexFiles(unpacked).associate { it.name to SmaliPatchUtils.sha256File(it) }
        val namedTargets: List<Pair<String, (String) -> String>> = listOf(
            "com/android/server/job/JobServiceContextImpl.smali" to ::patchJobServiceContext,
            "com/android/server/notification/NotificationManagerServiceImpl.smali" to ::patchNotificationManagerImpl,
            "com/android/server/am/BroadcastQueueModernStubImpl.smali" to ::patchBroadcastQueueStub,
            "com/android/server/am/AutoStartManagerServiceStubImpl.smali" to ::patchAutostartStub,
            "com/android/server/am/ProcessManagerService.smali" to ::patchProcessManagerService,
            "com/android/server/am/ProcessSceneCleaner.smali" to ::patchProcessSceneCleaner,
            "com/miui/server/greeze/PolicyManagerConfig.smali" to ::patchPolicyManagerConfig,
            "com/miui/server/greeze/DomesticPolicyManager.smali" to ::patchDomesticPolicyManager,
            "com/miui/server/greeze/InternationalPolicyManager.smali" to ::patchInternationalPolicyManager,
            "com/miui/server/greeze/GreezeManagerService.smali" to ::patchGreezeManagerService,
            "com/miui/server/greeze/AurogonImmobulusMode.smali" to ::patchAurogonImmobulus,
            "com/miui/server/greeze/power/PolicyMaker.smali" to ::patchPolicyMaker,
            "com/miui/server/WakePathChecker.smali" to ::patchWakePathChecker
        )

        val dexMap = DexUtils.mapClassesToDex(unpacked, namedTargets.map { it.first })
        val greezeDex = dexMap.getValue("com/miui/server/greeze/GreezeManagerService.smali")
        val grouped = namedTargets.groupBy { dexMap.getValue(it.first) }
        val touched = mutableSetOf<String>()

        for (dexFile in DexUtils.listDexFiles(unpacked)) {
            val dexTargets = grouped[dexFile.name] ?: continue
            logger.log("[*] Disassembling ${dexFile.name} (${dexTargets.size} CN notif hooks)...")
            val smaliDir = File(msWork, "smali_${dexFile.nameWithoutExtension}")
            val apiLevel = DexUtils.disassembleDex(dexFile, smaliDir)

            if (dexFile.name == greezeDex) {
                val hookDst = File(smaliDir, "com/miui/server/notiffix/CnNotifFixHook.smali")
                hookDst.parentFile?.mkdirs()
                context.assets.open("payload/notif/CnNotifFixHook.smali").use { ins ->
                    hookDst.writeBytes(ins.readBytes())
                }
                logger.log("[+] Injected CnNotifFixHook.smali into ${dexFile.name}")
            }

            for ((rel, fn) in dexTargets) {
                val fp = File(smaliDir, rel)
                logger.log("[*] Patching ${dexFile.name}/$rel...")
                val orig = SmaliPatchUtils.normalizeLineEndings(fp.readText(Charsets.UTF_8))
                fp.writeText(fn(orig), Charsets.UTF_8)
            }

            if (dexFile.name == greezeDex) {
                val innerFp = findGreezeGmsInnerSmali(smaliDir)
                logger.log("[*] Patching ${dexFile.name}/${innerFp.name}...")
                val origIn = SmaliPatchUtils.normalizeLineEndings(innerFp.readText(Charsets.UTF_8))
                innerFp.writeText(patchGreezeLambda11(origIn), Charsets.UTF_8)
            }

            DexUtils.assembleSmali(smaliDir, dexFile, apiLevel)
            smaliDir.deleteRecursively()
            System.gc()
            logger.log("[+] Patched ${dexFile.name}: ${SmaliPatchUtils.sha256File(dexFile).take(16)}...")
            touched.add(dexFile.name)
        }

        for ((name, origHash) in stockHashes) {
            if (name !in touched) {
                check(SmaliPatchUtils.sha256File(File(unpacked, name)) == origHash) {
                    "Untouched $name mismatch in miui-services.jar!"
                }
            }
        }

        DexUtils.repackArchive(unpacked, miuiIn, miuiOut)
        msWork.deleteRecursively()
        logger.log("[+] Generated miui-services.jar (SHA-256: ${SmaliPatchUtils.sha256File(miuiOut).take(16)}...)")
    }

    fun patchPowerKeeper(
        pkIn: File,
        pkOut: File,
        workDir: File,
        logger: PatchLogger
    ) {
        logger.log(">>> PATCHING POWERKEEPER.APK (PURE JAVA DEXLIB2)")
        val pkWork = File(workDir, "powerkeeper").apply { deleteRecursively(); mkdirs() }
        val unpacked = File(pkWork, "unpacked")
        DexUtils.unzipAll(pkIn, unpacked)

        val targets: List<Pair<String, (String) -> String>> = listOf(
            "com/miui/powerkeeper/utils/GmsObserver.smali" to ::patchPkGmsObserver,
            "com/miui/powerkeeper/cloudcontrol/CloudUpdateHideMode.smali" to ::patchPkCloudUpdateHide
        )
        val dexMap = DexUtils.mapClassesToDex(unpacked, targets.map { it.first })
        val grouped = targets.groupBy { dexMap.getValue(it.first) }

        for (dexFile in DexUtils.listDexFiles(unpacked)) {
            val dexTargets = grouped[dexFile.name] ?: continue
            logger.log("[*] Disassembling PowerKeeper/${dexFile.name}...")
            val smaliDir = File(pkWork, "smali_${dexFile.nameWithoutExtension}")
            val apiLevel = DexUtils.disassembleDex(dexFile, smaliDir)

            for ((rel, fn) in dexTargets) {
                val fp = File(smaliDir, rel)
                logger.log("[*] Patching PowerKeeper/$rel...")
                val orig = SmaliPatchUtils.normalizeLineEndings(fp.readText(Charsets.UTF_8))
                fp.writeText(fn(orig), Charsets.UTF_8)
            }

            DexUtils.assembleSmali(smaliDir, dexFile, apiLevel)
            smaliDir.deleteRecursively()
            System.gc()
        }

        DexUtils.repackArchive(unpacked, pkIn, pkOut)
        pkWork.deleteRecursively()
        logger.log("[+] Generated PowerKeeper.apk (SHA-256: ${SmaliPatchUtils.sha256File(pkOut).take(16)}...)")
    }
}
