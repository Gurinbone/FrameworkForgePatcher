#!/usr/bin/env python3
"""CN HyperOS Notification Fix Patcher (`miui-services.jar` + `PowerKeeper.apk`)."""

from __future__ import annotations

import shutil
import zipfile
from pathlib import Path

from .common import (
    assemble_smali,
    disassemble_dex,
    inject_after_prologue,
    make_diff,
    repack_archive,
    replace_any_once,
    replace_once,
    run_cmd,
    sha256_file,
)


# ==========================================
# MIUI-SERVICES.JAR NOTIFICATION HOOKS
# ==========================================


def patch_job_service_context(content: str) -> str:
    method_idx = content.find(".method public checkIfCancelJob(")
    if method_idx == -1:
        raise ValueError("checkIfCancelJob not found in JobServiceContextImpl.smali")
    end_idx = content.find(".end method", method_idx)
    body = content[method_idx:end_idx]
    anchor = (
        "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v0, :cond_2"
    )
    repl = (
        "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v0, :cond_2\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_2"
    )
    return content[:method_idx] + replace_once(body, anchor, repl, "JobServiceContextImpl.checkIfCancelJob") + content[end_idx:]


def patch_notification_manager_impl(content: str) -> str:
    method_idx = content.find(".method public checkFullScreenIntent(")
    if method_idx == -1:
        raise ValueError("checkFullScreenIntent not found in NotificationManagerServiceImpl.smali")
    end_idx = content.find(".end method", method_idx)
    body = content[method_idx:end_idx]
    anchor = (
        "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v0, :cond_0"
    )
    repl = (
        "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v0, :cond_0\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_0"
    )
    return (
        content[:method_idx]
        + replace_once(body, anchor, repl, "NotificationManagerServiceImpl.checkFullScreenIntent")
        + content[end_idx:]
    )


def patch_broadcast_queue_stub(content: str) -> str:
    m1_idx = content.find(".method private isInternationalSpecialAction(")
    if m1_idx == -1:
        raise ValueError("isInternationalSpecialAction not found")
    m1_end = content.find(".end method", m1_idx)
    m1_body = content[m1_idx:m1_end]
    a1_variants = [
        (
            "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
            "    const/4 v1, 0x0\n\n"
            "    if-eqz v0, :cond_2"
        ),
        (
            "    const/4 v0, 0x1\n\n"
            "    const/4 v1, 0x0\n\n"
            "    if-eqz v0, :cond_2"
        ),
    ]
    r1 = (
        "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v0, :cond_notiffix_isa\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->isEnabled()Z\n\n"
        "    move-result v0\n\n"
        "    :cond_notiffix_isa\n"
        "    const/4 v1, 0x0\n\n"
        "    if-eqz v0, :cond_2"
    )
    m1_new = replace_any_once(m1_body, a1_variants, r1, "BroadcastQueueModernStubImpl.isInternationalSpecialAction")
    content = content[:m1_idx] + m1_new + content[m1_end:]

    m2_idx = content.find(".method public checkApplicationAutoStart(")
    if m2_idx == -1:
        raise ValueError("checkApplicationAutoStart not found")
    m2_end = content.find(".end method", m2_idx)
    m2_body = content[m2_idx:m2_end]
    a2_variants = [
        (
            "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
            "    if-eqz v2, :cond_1\n\n"
            '    const-string v2, "com.google.android.c2dm.intent.RECEIVE"'
        ),
        (
            "    const/4 v2, 0x1\n\n"
            "    if-eqz v2, :cond_1\n\n"
            '    const-string v2, "com.google.android.c2dm.intent.RECEIVE"'
        ),
    ]
    r2 = (
        "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v2, :cond_notiffix_c2dm\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v2\n\n"
        "    :cond_notiffix_c2dm\n"
        "    if-eqz v2, :cond_1\n\n"
        '    const-string v2, "com.google.android.c2dm.intent.RECEIVE"'
    )
    m2_new = replace_any_once(m2_body, a2_variants, r2, "BroadcastQueueModernStubImpl.c2dmToggle")

    a3 = '    :cond_11\n    const-string v2, " auto start"'
    r3 = (
        "    :cond_11\n"
        "    iget-object v4, v0, Lcom/android/server/am/BroadcastQueueModernStubImpl;->mContext:Landroid/content/Context;\n\n"
        "    invoke-static {v4, v10}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldAllowStartOrRestart(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
        "    move-result v4\n\n"
        "    if-eqz v4, :cond_notiffix_reject_as\n\n"
        "    return v17\n\n"
        "    :cond_notiffix_reject_as\n"
        '    const-string v2, " auto start"'
    )
    m2_new = replace_once(m2_new, a3, r3, "BroadcastQueueModernStubImpl.allowPushAutoStart")
    return content[:m2_idx] + m2_new + content[m2_end:]


def patch_autostart_stub(content: str) -> str:
    m1_idx = content.find(
        ".method public canRestartServiceLocked(Ljava/lang/String;ILjava/lang/String;Landroid/content/ComponentName;Z)Z"
    )
    if m1_idx == -1:
        raise ValueError("canRestartServiceLocked not found")
    m1_end = content.find(".end method", m1_idx)
    m1_body = content[m1_idx:m1_end]
    a1_stock = (
        '    .local p1, "mode":I\n'
        "    :goto_0\n"
        "    if-nez p1, :cond_3\n\n"
        "    .line 270\n"
        "    return v1\n\n"
        "    .line 273\n"
        "    :cond_3"
    )
    r1_stock = (
        '    .local p1, "mode":I\n'
        "    :goto_0\n"
        "    if-nez p1, :cond_notiffix_rs_check\n\n"
        "    .line 270\n"
        "    return v1\n\n"
        "    :cond_notiffix_rs_check\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n"
        "    move-result p1\n\n"
        "    if-eqz p1, :cond_3\n\n"
        "    return v1\n\n"
        "    .line 273\n"
        "    :cond_3"
    )
    a1_patched = '    .local p1, "mode":I\n    :goto_0\n    return v1\n\n    .line 273'
    r1_patched = (
        '    .local p1, "mode":I\n'
        "    :goto_0\n"
        "    if-nez p1, :cond_notiffix_rs_check\n\n"
        "    return v1\n\n"
        "    :cond_notiffix_rs_check\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n"
        "    move-result p1\n\n"
        "    if-eqz p1, :cond_notiffix_rs_fallthrough\n\n"
        "    return v1\n\n"
        "    :cond_notiffix_rs_fallthrough\n"
        "    .line 273"
    )
    if a1_stock in m1_body:
        m1_new = replace_once(m1_body, a1_stock, r1_stock, "AutoStartManagerServiceStubImpl.canRestartServiceLocked.stock")
    else:
        m1_new = replace_once(m1_body, a1_patched, r1_patched, "AutoStartManagerServiceStubImpl.canRestartServiceLocked")
    content = content[:m1_idx] + m1_new + content[m1_end:]

    m2_idx = content.find(".method public isAllowStartService(Landroid/content/Context;Landroid/content/Intent;II)Z")
    if m2_idx == -1:
        raise ValueError("isAllowStartService not found")
    m2_end = content.find(".end method", m2_idx)
    m2_body = content[m2_idx:m2_end]
    a2 = "    :cond_c\n    new-instance v8, Ljava/lang/StringBuilder;"
    r2 = (
        "    :cond_c\n"
        "    invoke-static {v14, v10}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldAllowStartOrRestart(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
        "    move-result v7\n\n"
        "    if-eqz v7, :cond_notiffix_allow_svc_no\n\n"
        "    return v3\n\n"
        "    :cond_notiffix_allow_svc_no\n"
        "    new-instance v8, Ljava/lang/StringBuilder;"
    )
    m2_new = replace_once(m2_body, a2, r2, "AutoStartManagerServiceStubImpl.isAllowStartService")
    return content[:m2_idx] + m2_new + content[m2_end:]


def patch_process_manager_service(content: str) -> str:
    m_idx = content.find(".method public isForceStopEnable(Lcom/android/server/am/ProcessRecord;I)Z")
    if m_idx == -1:
        raise ValueError("isForceStopEnable not found")
    m_end = content.find(".end method", m_idx)
    body = content[m_idx:m_end]
    anchor_variants = [
        (
            "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
            "    const/4 v2, 0x0\n\n"
            "    if-eqz v0, :cond_1\n\n"
            "    .line 694\n"
            "    return v2"
        ),
        (
            "    const/4 v0, 0x1\n\n"
            "    const/4 v2, 0x0\n\n"
            "    if-eqz v0, :cond_1\n\n"
            "    .line 694\n"
            "    return v2"
        ),
    ]
    repl = (
        "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    const/4 v2, 0x0\n\n"
        "    if-nez v0, :cond_notiffix_fs_skip\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->isEnabled()Z\n\n"
        "    move-result v0\n\n"
        "    :cond_notiffix_fs_skip\n"
        "    if-eqz v0, :cond_1\n\n"
        "    .line 694\n"
        "    return v2"
    )
    return (
        content[:m_idx]
        + replace_any_once(body, anchor_variants, repl, "ProcessManagerService.isForceStopEnable")
        + content[m_end:]
    )


def patch_process_scene_cleaner(content: str) -> str:
    m1_idx = content.find(".method private handleSwipeKill(Lmiui/process/ProcessConfig;)Z")
    if m1_idx == -1:
        raise ValueError("handleSwipeKill not found")
    m1_end = content.find(".end method", m1_idx)
    m1_body = content[m1_idx:m1_end]

    a1_variants = [
        (
            "    sget-boolean v4, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
            "    if-eqz v4, :cond_4\n\n"
            "    iget-object v4, v5, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;"
        ),
        (
            "    const/4 v4, 0x1\n\n"
            "    if-eqz v4, :cond_4\n\n"
            "    iget-object v4, v5, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;"
        ),
    ]
    r1 = (
        "    sget-boolean v4, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v4, :cond_notiffix_fgs\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->protectSwipe()Z\n\n"
        "    move-result v4\n\n"
        "    :cond_notiffix_fgs\n"
        "    if-eqz v4, :cond_4\n\n"
        "    iget-object v4, v5, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;"
    )
    m1_new = replace_any_once(m1_body, a1_variants, r1, "ProcessSceneCleaner.handleSwipeKill.fgToggle")

    a2 = (
        "    if-nez v4, :cond_5\n\n"
        "    .line 234\n"
        "    invoke-virtual {p1}, Lmiui/process/ProcessConfig;->getPolicy()I"
    )
    r2 = (
        "    if-nez v4, :cond_5\n\n"
        "    iget-object v4, p0, Lcom/android/server/am/ProcessSceneCleaner;->mContext:Landroid/content/Context;\n\n"
        "    invoke-static {v4, v0}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldProtectOnSwipe(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
        "    move-result v4\n\n"
        "    if-nez v4, :cond_5\n\n"
        "    .line 234\n"
        "    invoke-virtual {p1}, Lmiui/process/ProcessConfig;->getPolicy()I"
    )
    m1_new = replace_once(m1_new, a2, r2, "ProcessSceneCleaner.handleSwipeKill.skipPushKill")
    content = content[:m1_idx] + m1_new + content[m1_end:]

    m2_idx = content.find(".method private killAppForHasOtherTask(ILmiui/process/ProcessConfig;)Z")
    if m2_idx == -1:
        raise ValueError("killAppForHasOtherTask not found")
    m2_end = content.find(".end method", m2_idx)
    m2_body = content[m2_idx:m2_end]

    a3_variants = [
        (
            "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
            "    if-eqz v2, :cond_1\n\n"
            "    iget-object v2, v3, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;"
        ),
        (
            "    const/4 v2, 0x1\n\n"
            "    if-eqz v2, :cond_1\n\n"
            "    iget-object v2, v3, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;"
        ),
    ]
    r3 = (
        "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v2, :cond_notiffix_other_fgs\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->protectSwipe()Z\n\n"
        "    move-result v2\n\n"
        "    :cond_notiffix_other_fgs\n"
        "    if-eqz v2, :cond_1\n\n"
        "    iget-object v2, v3, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;"
    )
    m2_new = replace_any_once(m2_body, a3_variants, r3, "ProcessSceneCleaner.killAppForHasOtherTask.fgToggle")

    a4 = (
        "    if-nez v2, :cond_2\n\n"
        "    .line 268\n"
        "    invoke-virtual {p0, v4}, Lcom/android/server/am/ProcessSceneCleaner;->getKillReason(I)Ljava/lang/String;"
    )
    r4 = (
        "    if-nez v2, :cond_2\n\n"
        "    iget-object v2, p0, Lcom/android/server/am/ProcessSceneCleaner;->mContext:Landroid/content/Context;\n\n"
        "    iget-object v5, v3, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;\n\n"
        "    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;\n\n"
        "    invoke-static {v2, v5}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldProtectOnSwipe(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
        "    move-result v2\n\n"
        "    if-nez v2, :cond_2\n\n"
        "    .line 268\n"
        "    invoke-virtual {p0, v4}, Lcom/android/server/am/ProcessSceneCleaner;->getKillReason(I)Ljava/lang/String;"
    )
    m2_new = replace_once(m2_new, a4, r4, "ProcessSceneCleaner.killAppForHasOtherTask.skipPushKill")
    return content[:m2_idx] + m2_new + content[m2_end:]


def patch_policy_manager_config(content: str) -> str:
    m1_idx = content.find(".method public static isCnModel()Z")
    if m1_idx == -1:
        raise ValueError("PolicyManagerConfig.isCnModel not found")
    m1_end = content.find(".end method", m1_idx)
    m1_body = content[m1_idx:m1_end]
    a1 = "    sget-boolean v0, Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z\n\n    return v0"
    r1 = (
        "    sget-boolean v0, Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z\n\n"
        "    invoke-static {v0}, Lcom/miui/server/notiffix/CnNotifFixHook;->resolveCnModel(Z)Z\n\n"
        "    move-result v0\n\n"
        "    return v0"
    )
    content = content[:m1_idx] + replace_once(m1_body, a1, r1, "PolicyManagerConfig.isCnModel") + content[m1_end:]

    hook2 = (
        "    invoke-static {p0}, Lcom/miui/server/notiffix/CnNotifFixHook;->resolveSetCnModel(Z)Z\n\n"
        "    move-result p0\n\n"
    )
    return inject_after_prologue(content, ".method public static setCnModel(Z)V", hook2, "PolicyManagerConfig.setCnModel")


def patch_domestic_policy_manager(content: str) -> str:
    hook = (
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_defer\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n\n"
        "    :cond_notiffix_defer\n\n"
    )
    return inject_after_prologue(content, ".method public deferBroadcast(Ljava/lang/String;)Z", hook, "DomesticPolicyManager.deferBroadcast")


def patch_international_policy_manager(content: str) -> str:
    m_idx = content.find(".method private isPushApp(Ljava/lang/String;)Z")
    if m_idx == -1:
        raise ValueError("InternationalPolicyManager.isPushApp not found")
    m_end = content.find(".end method", m_idx)
    body = content[m_idx:m_end]
    anchor = "    const/4 v3, 0x6\n\n    const/4 v4, 0x0\n\n    if-ge v2, v3, :cond_1"
    repl = (
        "    const/4 v3, 0x6\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n"
        "    move-result v4\n\n"
        "    if-eqz v4, :cond_notiffix_push_min\n\n"
        "    const/4 v3, 0x1\n\n"
        "    :cond_notiffix_push_min\n"
        "    const/4 v4, 0x0\n\n"
        "    if-ge v2, v3, :cond_1"
    )
    return content[:m_idx] + replace_once(body, anchor, repl, "InternationalPolicyManager.isPushApp") + content[m_end:]


def patch_greeze_manager_service(content: str) -> str:
    hook_gms = (
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_gms_limit\n\n"
        "    return-void\n\n"
        "    :cond_notiffix_gms_limit\n\n"
    )
    content = inject_after_prologue(content, ".method public triggerGMSLimitAction()V", hook_gms, "GreezeManagerService.triggerGMSLimitAction")

    hook_net = (
        "    if-eqz p1, :cond_notiffix_gms_net\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_gms_net\n\n"
        "    const/4 p1, 0x0\n\n"
        "    :cond_notiffix_gms_net\n\n"
    )
    content = inject_after_prologue(content, ".method public updateGmsNetStatus(Z)Z", hook_net, "GreezeManagerService.updateGmsNetStatus")

    hook_gfreeze = (
        "    invoke-static {p2}, Lcom/miui/server/notiffix/CnNotifFixHook;->isProtectedGmsPackage(Ljava/lang/String;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_gfreeze\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n\n"
        "    :cond_notiffix_gfreeze\n\n"
    )
    content = inject_after_prologue(content, ".method private isAllowByGoogleFreeze(ILjava/lang/String;)Z", hook_gfreeze, "GreezeManagerService.isAllowByGoogleFreeze")

    m_idx = content.find(".method isAllowBroadcast(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)Z")
    if m_idx == -1:
        raise ValueError("GreezeManagerService.isAllowBroadcast not found")
    m_end = content.find(".end method", m_idx)
    body = content[m_idx:m_end]
    anchor = (
        '    const-string v0, "com.google.android.gms"\n\n'
        "    invoke-virtual {p4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_c\n\n"
        "    iget-boolean v0, p0, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z\n\n"
        "    if-nez v0, :cond_c\n\n"
        "    .line 5174\n"
        "    return v1"
    )
    repl = (
        '    const-string v0, "com.google.android.gms"\n\n'
        "    invoke-virtual {p4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_c\n\n"
        "    iget-boolean v0, p0, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z\n\n"
        "    if-nez v0, :cond_c\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_c\n\n"
        "    .line 5174\n"
        "    return v1"
    )
    return content[:m_idx] + replace_once(body, anchor, repl, "GreezeManagerService.isAllowBroadcast.gms") + content[m_end:]


def patch_greeze_lambda11(content: str) -> str:
    anchor = (
        '    const-string v0, "com.google.android.gms"\n\n'
        "    iget-object v1, p0, Lcom/miui/server/greeze/GreezeManagerService$11;->val$pkgName:Ljava/lang/String;\n\n"
        "    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_3"
    )
    repl = (
        '    const-string v0, "com.google.android.gms"\n\n'
        "    iget-object v1, p0, Lcom/miui/server/greeze/GreezeManagerService$11;->val$pkgName:Ljava/lang/String;\n\n"
        "    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_3\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_3"
    )
    return replace_once(content, anchor, repl, "GreezeManagerService$11.run.gms")


def patch_aurogon_immobulus(content: str) -> str:
    m_idx = content.find(".method public triggerQuickFreezeAction(I)V")
    if m_idx == -1:
        raise ValueError("triggerQuickFreezeAction not found")
    m_end = content.find(".end method", m_idx)
    body = content[m_idx:m_end]
    anchor = (
        '    const-string v1, "com.google.android.gms"\n\n'
        "    iget-object v2, v0, Lcom/miui/server/greeze/AurogonAppInfo;->mPackageName:Ljava/lang/String;\n\n"
        "    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_1\n\n"
        "    iget-object v1, p0, Lcom/miui/server/greeze/AurogonImmobulusMode;->mGreezeService:Lcom/miui/server/greeze/GreezeManagerService;\n\n"
        "    iget-boolean v1, v1, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z\n\n"
        "    if-eqz v1, :cond_1\n\n"
        "    .line 1650\n"
        "    return-void"
    )
    repl = (
        '    const-string v1, "com.google.android.gms"\n\n'
        "    iget-object v2, v0, Lcom/miui/server/greeze/AurogonAppInfo;->mPackageName:Ljava/lang/String;\n\n"
        "    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_1\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_notiffix_qf_scron\n\n"
        "    return-void\n\n"
        "    :cond_notiffix_qf_scron\n"
        "    iget-object v1, p0, Lcom/miui/server/greeze/AurogonImmobulusMode;->mGreezeService:Lcom/miui/server/greeze/GreezeManagerService;\n\n"
        "    iget-boolean v1, v1, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z\n\n"
        "    if-eqz v1, :cond_1\n\n"
        "    .line 1650\n"
        "    return-void"
    )
    return content[:m_idx] + replace_once(body, anchor, repl, "AurogonImmobulusMode.triggerQuickFreezeAction") + content[m_end:]


def patch_policy_maker(content: str) -> str:
    anchor = (
        "    :cond_4\n"
        "    sget-boolean v1, Lcom/miui/server/greeze/power/ConfigManager;->isGlobal:Z\n\n"
        "    if-eqz v1, :cond_5\n\n"
        "    iget-object v1, p0, Lcom/miui/server/greeze/power/PolicyMaker;->mMode:Lcom/miui/server/greeze/power/PowerStrategyMode;"
    )
    repl = (
        "    :cond_4\n"
        "    sget-boolean v1, Lcom/miui/server/greeze/power/ConfigManager;->isGlobal:Z\n\n"
        "    if-nez v1, :cond_notiffix_pm_global\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v1\n\n"
        "    :cond_notiffix_pm_global\n"
        "    if-eqz v1, :cond_5\n\n"
        "    iget-object v1, p0, Lcom/miui/server/greeze/power/PolicyMaker;->mMode:Lcom/miui/server/greeze/power/PowerStrategyMode;"
    )
    return replace_once(content, anchor, repl, "PolicyMaker.isGoogleApps")


def patch_wake_path_checker(content: str) -> str:
    anchor = (
        "    .line 313\n"
        "    :cond_2\n"
        "    :try_start_3\n"
        "    sget-boolean v5, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n"
        "    :try_end_3\n"
        "    .catchall {:try_start_3 .. :try_end_3} :catchall_b\n\n"
        "    if-nez v5, :cond_b"
    )
    repl = (
        "    .line 313\n"
        "    :cond_2\n"
        "    :try_start_3\n"
        "    sget-boolean v5, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v5, :cond_notiffix_wp\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n"
        "    move-result v5\n\n"
        "    :cond_notiffix_wp\n"
        "    :try_end_3\n"
        "    .catchall {:try_start_3 .. :try_end_3} :catchall_b\n\n"
        "    if-nez v5, :cond_b"
    )
    return replace_once(content, anchor, repl, "WakePathChecker.allowServiceProvider")


# ==========================================
# POWERKEEPER.APK PATCHES
# ==========================================


def patch_pk_gms_observer(content: str) -> str:
    hook = (
        "    if-eqz p1, :cond_notiffix_pk\n\n"
        '    const-string v0, "persist.sys.notiffix.enable"\n\n'
        "    const/4 v1, 0x1\n\n"
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_pk\n\n"
        '    const-string v0, "persist.sys.notiffix.keep_gms"\n\n'
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_pk\n\n"
        "    const/4 p1, 0x0\n\n"
        "    :cond_notiffix_pk\n\n"
    )
    return inject_after_prologue(content, ".method updateFrameworkGmsNetStatus(Z)Z", hook, "GmsObserver.updateFrameworkGmsNetStatus")


def patch_pk_cloud_update_hide(content: str) -> str:
    anchor = "    if-eqz v3, :cond_17\n\n    sget-boolean v3, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n    xor-int/2addr v3, v8"
    repl = (
        "    if-eqz v3, :cond_17\n\n"
        "    sget-boolean v3, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v3, :cond_notiffix_hide_gms\n\n"
        '    const-string v3, "persist.sys.notiffix.enable"\n\n'
        "    invoke-static {v3, v8}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_notiffix_hide_off\n\n"
        '    const-string v3, "persist.sys.notiffix.keep_gms"\n\n'
        "    invoke-static {v3, v8}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v3\n\n"
        "    goto :cond_notiffix_hide_gms\n\n"
        "    :cond_notiffix_hide_off\n"
        "    const/4 v3, 0x0\n\n"
        "    :cond_notiffix_hide_gms\n"
        "    xor-int/2addr v3, v8"
    )
    return replace_once(content, anchor, repl, "CloudUpdateHideMode.gmsControlDefault")


# ==========================================
# STAGE RUNNERS
# ==========================================


def patch_miui_services_notif(
    miui_in: Path,
    miui_out: Path,
    notif_dir: Path,
    patches_dir: Path,
    work_dir: Path,
):
    print("\n" + "=" * 65)
    print(">>> PATCHING MIUI-SERVICES.JAR (CN NOTIFICATION FIX)")
    print("=" * 65)

    ms_work = work_dir / "miui_services_notif"
    if ms_work.exists():
        shutil.rmtree(ms_work)
    ms_work.mkdir(parents=True, exist_ok=True)

    unpacked = ms_work / "unpacked"
    with zipfile.ZipFile(miui_in, "r") as zf:
        zf.extractall(unpacked)

    print(f"[*] Target classes.dex : {sha256_file(unpacked / 'classes.dex')}")
    print(f"[*] Target classes2.dex: {sha256_file(unpacked / 'classes2.dex')}")

    diffs = []

    smali_c1 = ms_work / "smali_c1"
    disassemble_dex(unpacked / "classes.dex", smali_c1)
    c1_targets = [
        ("com/android/server/job/JobServiceContextImpl.smali", patch_job_service_context),
        ("com/android/server/notification/NotificationManagerServiceImpl.smali", patch_notification_manager_impl),
        ("com/android/server/am/BroadcastQueueModernStubImpl.smali", patch_broadcast_queue_stub),
        ("com/android/server/am/AutoStartManagerServiceStubImpl.smali", patch_autostart_stub),
        ("com/android/server/am/ProcessManagerService.smali", patch_process_manager_service),
        ("com/android/server/am/ProcessSceneCleaner.smali", patch_process_scene_cleaner),
    ]
    for rel, fn in c1_targets:
        fp = smali_c1 / "smali" / rel
        print(f"[*] Patching classes.dex/{rel}...")
        orig = fp.read_text(encoding="utf-8")
        patched = fn(orig)
        fp.write_text(patched, encoding="utf-8")
        diffs.append(make_diff(rel, orig, patched))

    assemble_smali(smali_c1, unpacked / "classes.dex")
    print(f"[+] Patched classes.dex: {sha256_file(unpacked / 'classes.dex')}")

    smali_c2 = ms_work / "smali_c2"
    disassemble_dex(unpacked / "classes2.dex", smali_c2)
    hook_dst = smali_c2 / "smali/com/miui/server/notiffix"
    hook_dst.mkdir(parents=True, exist_ok=True)
    shutil.copy2(notif_dir / "smali/com/miui/server/notiffix/CnNotifFixHook.smali", hook_dst / "CnNotifFixHook.smali")
    print("[+] Injected com/miui/server/notiffix/CnNotifFixHook.smali into classes2.dex")

    c2_targets = [
        ("com/miui/server/greeze/PolicyManagerConfig.smali", patch_policy_manager_config),
        ("com/miui/server/greeze/DomesticPolicyManager.smali", patch_domestic_policy_manager),
        ("com/miui/server/greeze/InternationalPolicyManager.smali", patch_international_policy_manager),
        ("com/miui/server/greeze/GreezeManagerService.smali", patch_greeze_manager_service),
        ("com/miui/server/greeze/GreezeManagerService$11.smali", patch_greeze_lambda11),
        ("com/miui/server/greeze/AurogonImmobulusMode.smali", patch_aurogon_immobulus),
        ("com/miui/server/greeze/power/PolicyMaker.smali", patch_policy_maker),
        ("com/miui/server/WakePathChecker.smali", patch_wake_path_checker),
    ]
    for rel, fn in c2_targets:
        fp = smali_c2 / "smali" / rel
        print(f"[*] Patching classes2.dex/{rel}...")
        orig = fp.read_text(encoding="utf-8")
        patched = fn(orig)
        fp.write_text(patched, encoding="utf-8")
        diffs.append(make_diff(rel, orig, patched))

    assemble_smali(smali_c2, unpacked / "classes2.dex")
    print(f"[+] Patched classes2.dex: {sha256_file(unpacked / 'classes2.dex')}")

    repack_archive(unpacked, miui_in, miui_out)
    print(f"[+] Generated miui-services.jar (SHA-256: {sha256_file(miui_out)})")

    diff_path = patches_dir / "miui_services_notiffix.diff"
    diff_path.write_text("".join(diffs), encoding="utf-8")
    print(f"[+] Saved miui-services diff to {diff_path}")


def patch_powerkeeper(pk_in: Path, pk_out: Path, patches_dir: Path, work_dir: Path):
    print("\n" + "=" * 65)
    print(">>> PATCHING POWERKEEPER.APK (GMS CONTROL BYPASS)")
    print("=" * 65)

    pk_work = work_dir / "powerkeeper"
    if pk_work.exists():
        shutil.rmtree(pk_work)
    pk_work.mkdir(parents=True, exist_ok=True)

    decoded = pk_work / "decoded"
    run_cmd(["apktool", "d", "-r", "-f", str(pk_in), "-o", str(decoded)])

    diffs = []
    for rel, fn in [
        ("com/miui/powerkeeper/utils/GmsObserver.smali", patch_pk_gms_observer),
        ("com/miui/powerkeeper/cloudcontrol/CloudUpdateHideMode.smali", patch_pk_cloud_update_hide),
    ]:
        fp = decoded / "smali" / rel
        print(f"[*] Patching PowerKeeper/{rel}...")
        orig = fp.read_text(encoding="utf-8")
        patched = fn(orig)
        fp.write_text(patched, encoding="utf-8")
        diffs.append(make_diff(f"PowerKeeper/{rel}", orig, patched))

    unaligned = pk_work / "PowerKeeper_unaligned.apk"
    pk_out.parent.mkdir(parents=True, exist_ok=True)
    print(f"[*] Rebuilding & zipaligning PowerKeeper.apk -> {pk_out}...")
    run_cmd(["apktool", "b", "--copy-original", str(decoded), "-o", str(unaligned)])
    run_cmd(["zipalign", "-f", "-p", "4", str(unaligned), str(pk_out)])
    print(f"[+] Generated PowerKeeper.apk (SHA-256: {sha256_file(pk_out)})")

    diff_path = patches_dir / "powerkeeper_notiffix.diff"
    diff_path.write_text("".join(diffs), encoding="utf-8")
    print(f"[+] Saved PowerKeeper diff to {diff_path}")
