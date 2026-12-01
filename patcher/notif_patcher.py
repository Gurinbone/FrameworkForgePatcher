#!/usr/bin/env python3
"""CN HyperOS Notification Fix Patcher (`miui-services.jar` + `PowerKeeper.apk`)."""

from __future__ import annotations

import re
import shutil
import zipfile
from pathlib import Path

from .common import (
    assemble_smali,
    disassemble_dex,
    inject_after_prologue,
    list_dex_files,
    make_diff,
    map_classes_to_dex,
    repack_archive,
    replace_any_once,
    replace_once,
    replace_regex_once,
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
    stock_re = re.compile(
        r'(    \.local p1, "mode":I\n'
        r"    :goto_0\n)"
        r"    if-nez p1, (:cond_\w+)\n\n"
        r"((?:    \.line \d+\n)?    return v1\n\n)"
        r"((?:    \.line \d+\n)?    \2)"
    )
    patched_re = re.compile(
        r'(    \.local p1, "mode":I\n'
        r"    :goto_0\n)"
        r"    return v1\n\n"
        r"(    \.line \d+)"
    )
    if stock_re.search(m1_body):
        m1_new = replace_regex_once(
            m1_body,
            stock_re,
            lambda m: (
                f"{m.group(1)}"
                "    if-nez p1, :cond_notiffix_rs_check\n\n"
                f"{m.group(3)}"
                "    :cond_notiffix_rs_check\n"
                "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n"
                "    move-result p1\n\n"
                f"    if-eqz p1, {m.group(2)}\n\n"
                "    return v1\n\n"
                f"{m.group(4)}"
            ),
            "AutoStartManagerServiceStubImpl.canRestartServiceLocked.stock",
        )
    else:
        m1_new = replace_regex_once(
            m1_body,
            patched_re,
            lambda m: (
                f"{m.group(1)}"
                "    if-nez p1, :cond_notiffix_rs_check\n\n"
                "    return v1\n\n"
                "    :cond_notiffix_rs_check\n"
                "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n"
                "    move-result p1\n\n"
                "    if-eqz p1, :cond_notiffix_rs_fallthrough\n\n"
                "    return v1\n\n"
                "    :cond_notiffix_rs_fallthrough\n"
                f"{m.group(2)}"
            ),
            "AutoStartManagerServiceStubImpl.canRestartServiceLocked",
        )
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
    pat = re.compile(
        r"    (?:sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z|const/4 v0, 0x1)\n\n"
        r"    const/4 v2, 0x0\n\n"
        r"    if-eqz v0, (:cond_\w+)\n\n"
        r"((?:    \.line \d+\n)?    return v2)"
    )
    patched_body = replace_regex_once(
        body,
        pat,
        lambda m: (
            "    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
            "    const/4 v2, 0x0\n\n"
            "    if-nez v0, :cond_notiffix_fs_skip\n\n"
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->isEnabled()Z\n\n"
            "    move-result v0\n\n"
            "    :cond_notiffix_fs_skip\n"
            f"    if-eqz v0, {m.group(1)}\n\n"
            f"{m.group(2)}"
        ),
        "ProcessManagerService.isForceStopEnable",
    )
    return content[:m_idx] + patched_body + content[m_end:]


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

    a2_re = re.compile(
        r"(    if-nez v4, (:cond_\w+)\n\n)"
        r"((?:    \.line \d+\n)?    invoke-virtual \{p1\}, Lmiui/process/ProcessConfig;->getPolicy\(\)I)"
    )
    m1_new = replace_regex_once(
        m1_new,
        a2_re,
        lambda m: (
            f"{m.group(1)}"
            "    iget-object v4, p0, Lcom/android/server/am/ProcessSceneCleaner;->mContext:Landroid/content/Context;\n\n"
            "    invoke-static {v4, v0}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldProtectOnSwipe(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
            "    move-result v4\n\n"
            f"    if-nez v4, {m.group(2)}\n\n"
            f"{m.group(3)}"
        ),
        "ProcessSceneCleaner.handleSwipeKill.skipPushKill",
    )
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

    a4_re = re.compile(
        r"(    if-nez v2, (:cond_\w+)\n\n)"
        r"((?:    \.line \d+\n)?    invoke-virtual \{p0, v4\}, Lcom/android/server/am/ProcessSceneCleaner;->getKillReason\(I\)Ljava/lang/String;)"
    )
    m2_new = replace_regex_once(
        m2_new,
        a4_re,
        lambda m: (
            f"{m.group(1)}"
            "    iget-object v2, p0, Lcom/android/server/am/ProcessSceneCleaner;->mContext:Landroid/content/Context;\n\n"
            "    iget-object v5, v3, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;\n\n"
            "    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;\n\n"
            "    invoke-static {v2, v5}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldProtectOnSwipe(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
            "    move-result v2\n\n"
            f"    if-nez v2, {m.group(2)}\n\n"
            f"{m.group(3)}"
        ),
        "ProcessSceneCleaner.killAppForHasOtherTask.skipPushKill",
    )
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
    gms_re = re.compile(
        r'(    const-string v0, "com\.google\.android\.gms"\n\n'
        r"    invoke-virtual \{p4, v0\}, Ljava/lang/String;->contains\(Ljava/lang/CharSequence;\)Z\n\n"
        r"    move-result v0\n\n"
        r"    if-eqz v0, (:cond_\w+)\n\n"
        r"    iget-boolean v0, p0, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z\n\n"
        r"    if-nez v0, \2\n\n)"
        r"((?:    \.line \d+\n)?    return v1)"
    )
    patched_body = replace_regex_once(
        body,
        gms_re,
        lambda m: (
            f"{m.group(1)}"
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
            "    move-result v0\n\n"
            f"    if-nez v0, {m.group(2)}\n\n"
            f"{m.group(3)}"
        ),
        "GreezeManagerService.isAllowBroadcast.gms",
    )
    return content[:m_idx] + patched_body + content[m_end:]


def patch_greeze_lambda11(content: str) -> str:
    pat = re.compile(
        r'(    const-string v0, "com\.google\.android\.gms"\n\n'
        r"    iget-object v1, p0, Lcom/miui/server/greeze/GreezeManagerService\$\d+;->val\$pkgName:Ljava/lang/String;\n\n"
        r"    invoke-virtual \{v0, v1\}, Ljava/lang/Object;->equals\(Ljava/lang/Object;\)Z\n\n"
        r"    move-result v0\n\n"
        r"    if-eqz v0, (:cond_\w+))"
    )
    return replace_regex_once(
        content,
        pat,
        lambda m: (
            f"{m.group(1)}\n\n"
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
            "    move-result v0\n\n"
            f"    if-nez v0, {m.group(2)}"
        ),
        "GreezeManagerService$inner.run.gms",
    )


def patch_aurogon_immobulus(content: str) -> str:
    m_idx = content.find(".method public triggerQuickFreezeAction(I)V")
    if m_idx == -1:
        raise ValueError("triggerQuickFreezeAction not found")
    m_end = content.find(".end method", m_idx)
    body = content[m_idx:m_end]
    pat = re.compile(
        r'(    const-string v1, "com\.google\.android\.gms"\n\n'
        r"    iget-object v2, v0, Lcom/miui/server/greeze/AurogonAppInfo;->mPackageName:Ljava/lang/String;\n\n"
        r"    invoke-virtual \{v1, v2\}, Ljava/lang/Object;->equals\(Ljava/lang/Object;\)Z\n\n"
        r"    move-result v1\n\n"
        r"    if-eqz v1, (:cond_\w+)\n\n)"
        r"(    iget-object v1, p0, Lcom/miui/server/greeze/AurogonImmobulusMode;->mGreezeService:Lcom/miui/server/greeze/GreezeManagerService;\n\n"
        r"    iget-boolean v1, v1, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z\n\n"
        r"    if-eqz v1, \2\n\n"
        r"(?:    \.line \d+\n)?    return-void)"
    )
    patched_body = replace_regex_once(
        body,
        pat,
        lambda m: (
            f"{m.group(1)}"
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :cond_notiffix_qf_scron\n\n"
            "    return-void\n\n"
            "    :cond_notiffix_qf_scron\n"
            f"{m.group(3)}"
        ),
        "AurogonImmobulusMode.triggerQuickFreezeAction",
    )
    return content[:m_idx] + patched_body + content[m_end:]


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
    pat = re.compile(
        r"((?:    \.line \d+\n)?    :cond_\w+\n"
        r"    (:try_start_\w+)\n"
        r"    sget-boolean (v\d+), Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n)"
        r"(    (:try_end_\w+)\n"
        r"    \.catchall \{\2 \.\. \5\} :catchall_\w+\n\n"
        r"    if-nez \3, :cond_\w+)"
    )
    return replace_regex_once(
        content,
        pat,
        lambda m: (
            f"{m.group(1)}\n"
            f"    if-nez {m.group(3)}, :cond_notiffix_wp\n\n"
            "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->bypassBg()Z\n\n"
            f"    move-result {m.group(3)}\n\n"
            "    :cond_notiffix_wp\n"
            f"{m.group(4)}"
        ),
        "WakePathChecker.allowServiceProvider",
    )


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


def _find_greeze_gms_inner_smali(smali_root: Path) -> Path:
    greeze_dir = smali_root / "smali/com/miui/server/greeze"
    matches: list[Path] = []
    for p in sorted(greeze_dir.glob("GreezeManagerService$*.smali")):
        txt = p.read_text(encoding="utf-8")
        if (
            '"com.google.android.gms"' in txt
            and "->val$pkgName:Ljava/lang/String;" in txt
            and "->mScreenOn:Z" in txt
        ):
            matches.append(p)
    if len(matches) != 1:
        raise ValueError(
            f"Expected 1 GreezeManagerService$*.smali GMS inner class, found {len(matches)}: "
            f"{[p.name for p in matches]}"
        )
    return matches[0]


def _find_smali_in_decoded(decoded: Path, rel: str) -> Path:
    candidates = [decoded / "smali"] + sorted(decoded.glob("smali_classes*"))
    for root in candidates:
        fp = root / rel
        if fp.is_file():
            return fp
    raise FileNotFoundError(f"Could not find {rel} in any smali* directory under {decoded}")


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

    stock_hashes = {}
    for d in list_dex_files(unpacked):
        stock_hashes[d.name] = sha256_file(d)
        print(f"[*] Target {d.name:12s}: {stock_hashes[d.name]}")

    named_targets: list[tuple[str, object]] = [
        ("com/android/server/job/JobServiceContextImpl.smali", patch_job_service_context),
        ("com/android/server/notification/NotificationManagerServiceImpl.smali", patch_notification_manager_impl),
        ("com/android/server/am/BroadcastQueueModernStubImpl.smali", patch_broadcast_queue_stub),
        ("com/android/server/am/AutoStartManagerServiceStubImpl.smali", patch_autostart_stub),
        ("com/android/server/am/ProcessManagerService.smali", patch_process_manager_service),
        ("com/android/server/am/ProcessSceneCleaner.smali", patch_process_scene_cleaner),
        ("com/miui/server/greeze/PolicyManagerConfig.smali", patch_policy_manager_config),
        ("com/miui/server/greeze/DomesticPolicyManager.smali", patch_domestic_policy_manager),
        ("com/miui/server/greeze/InternationalPolicyManager.smali", patch_international_policy_manager),
        ("com/miui/server/greeze/GreezeManagerService.smali", patch_greeze_manager_service),
        ("com/miui/server/greeze/AurogonImmobulusMode.smali", patch_aurogon_immobulus),
        ("com/miui/server/greeze/power/PolicyMaker.smali", patch_policy_maker),
        ("com/miui/server/WakePathChecker.smali", patch_wake_path_checker),
    ]
    dex_map = map_classes_to_dex(unpacked, [rel for rel, _ in named_targets])
    greeze_dex = dex_map["com/miui/server/greeze/GreezeManagerService.smali"]

    grouped: dict[str, list[tuple[str, object]]] = {}
    for rel, fn in named_targets:
        grouped.setdefault(dex_map[rel], []).append((rel, fn))

    diffs: list[str] = []
    touched: set[str] = set()
    for dex_path in list_dex_files(unpacked):
        dex_name = dex_path.name
        if dex_name not in grouped:
            continue
        smali_dir = ms_work / f"smali_{dex_path.stem}"
        disassemble_dex(dex_path, smali_dir)

        if dex_name == greeze_dex:
            hook_dst = smali_dir / "smali/com/miui/server/notiffix"
            hook_dst.mkdir(parents=True, exist_ok=True)
            shutil.copy2(
                notif_dir / "smali/com/miui/server/notiffix/CnNotifFixHook.smali",
                hook_dst / "CnNotifFixHook.smali",
            )
            print(f"[+] Injected com/miui/server/notiffix/CnNotifFixHook.smali into {dex_name}")

        for rel, fn in grouped[dex_name]:
            fp = smali_dir / "smali" / rel
            print(f"[*] Patching {dex_name}/{rel}...")
            orig = fp.read_text(encoding="utf-8")
            patched = fn(orig)
            fp.write_text(patched, encoding="utf-8")
            diffs.append(make_diff(rel, orig, patched))

        if dex_name == greeze_dex:
            inner_fp = _find_greeze_gms_inner_smali(smali_dir)
            inner_rel = str(inner_fp.relative_to(smali_dir / "smali"))
            print(f"[*] Patching {dex_name}/{inner_rel}...")
            orig_in = inner_fp.read_text(encoding="utf-8")
            patched_in = patch_greeze_lambda11(orig_in)
            inner_fp.write_text(patched_in, encoding="utf-8")
            diffs.append(make_diff(inner_rel, orig_in, patched_in))

        assemble_smali(smali_dir, dex_path)
        print(f"[+] Patched {dex_name}: {sha256_file(dex_path)}")
        touched.add(dex_name)

    for u in [d for d in stock_hashes if d not in touched]:
        assert sha256_file(unpacked / u) == stock_hashes[u], f"Untouched {u} mismatch in miui-services.jar!"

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
        fp = _find_smali_in_decoded(decoded, rel)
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
