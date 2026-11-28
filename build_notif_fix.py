#!/usr/bin/env python3
"""Standalone CN HyperOS Notification Fix Build & Patch Pipeline.

Completely independent from native-spoof-pif.
Automates Smali verification, patching, DEX assembly, APK repackaging, unified
.diff generation, SMALI_HOOKS_GUIDE.md export, and deployment to hos_4dash/hos4_dash
for:
  1. /system_ext/framework/miui-services.jar
  2. /system_ext/app/PowerKeeper/PowerKeeper.apk
  3. /system_ext/priv-app/Settings/Settings.apk (additive toggle UI)
"""

import argparse
import difflib
import hashlib
import importlib.util
import os
import re
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
ROM_TARGETS = BASE_DIR / "rom_targets"
OUT_DIR = BASE_DIR / "out"
PATCHES_DIR = BASE_DIR / "patches"
WORK_DIR = BASE_DIR / "work"

MIUI_SERVICES_JAR = ROM_TARGETS / "miui-services.jar"
POWERKEEPER_APK = ROM_TARGETS / "PowerKeeper.apk"
SETTINGS_APK = ROM_TARGETS / "Settings.apk"
SETTINGS_EXPLICIT = False

KITCHEN_TARGETS = [
    Path("/home/jefino9488/MIO-KITCHEN/hos_4dash"),
    Path("/home/jefino9488/MIO-KITCHEN/hos4_dash"),
]


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while chunk := f.read(65536):
            h.update(chunk)
    return h.hexdigest()


def run_cmd(cmd: list[str] | str, cwd: Path | None = None, shell: bool = False) -> str:
    res = subprocess.run(
        cmd,
        cwd=str(cwd) if cwd else None,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        shell=shell,
    )
    if res.returncode != 0:
        cmd_str = cmd if isinstance(cmd, str) else " ".join(cmd)
        print(f"[!] Command failed: {cmd_str}")
        print(f"[!] stdout:\n{res.stdout}")
        print(f"[!] stderr:\n{res.stderr}")
        raise RuntimeError(f"Command exited with code {res.returncode}")
    return res.stdout


def disassemble_dex(dex_path: Path, out_dir: Path):
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    temp_jar = out_dir.parent / f"temp_{dex_path.stem}.jar"
    with zipfile.ZipFile(temp_jar, "w") as zf:
        zf.write(dex_path, arcname="classes.dex")
    run_cmd(["apktool", "d", "-r", "-f", str(temp_jar), "-o", str(out_dir)])
    if temp_jar.exists():
        temp_jar.unlink()


def assemble_smali(smali_root: Path, out_dex: Path):
    temp_out_jar = smali_root.parent / f"built_{out_dex.stem}.jar"
    if temp_out_jar.exists():
        temp_out_jar.unlink()
    run_cmd(["apktool", "b", str(smali_root), "-o", str(temp_out_jar)])
    with zipfile.ZipFile(temp_out_jar, "r") as zf:
        dex_data = zf.read("classes.dex")
    with open(out_dex, "wb") as f:
        f.write(dex_data)
    if temp_out_jar.exists():
        temp_out_jar.unlink()
    if not out_dex.exists() or out_dex.stat().st_size == 0:
        raise RuntimeError(f"Assembled DEX missing or empty: {out_dex}")


def repack_archive(unpacked_dir: Path, orig_archive: Path, out_archive: Path):
    with zipfile.ZipFile(orig_archive, "r") as orig_zf:
        orig_entries = [info.filename for info in orig_zf.infolist()]

    if out_archive.exists():
        out_archive.unlink()

    with zipfile.ZipFile(out_archive, "w") as out_zf:
        written = set()
        for name in orig_entries:
            file_path = unpacked_dir / name
            if file_path.is_file():
                compress = (
                    zipfile.ZIP_STORED
                    if name.startswith("classes") and name.endswith(".dex")
                    else zipfile.ZIP_DEFLATED
                )
                out_zf.write(file_path, arcname=name, compress_type=compress)
                written.add(name)

        for root, _, files in os.walk(unpacked_dir):
            for file in sorted(files):
                rel = os.path.relpath(os.path.join(root, file), unpacked_dir)
                if rel not in written:
                    compress = (
                        zipfile.ZIP_STORED
                        if rel.startswith("classes") and rel.endswith(".dex")
                        else zipfile.ZIP_DEFLATED
                    )
                    out_zf.write(unpacked_dir / rel, arcname=rel, compress_type=compress)
                    written.add(rel)

    run_cmd(["unzip", "-tq", str(out_archive)])


def replace_once(content: str, pattern: str, replacement: str, desc: str) -> str:
    if pattern not in content:
        raise ValueError(f"Anchor not found for [{desc}]")
    count = content.count(pattern)
    if count != 1:
        raise ValueError(f"Expected 1 occurrence for [{desc}], found {count}")
    return content.replace(pattern, replacement, 1)


def replace_any_once(content: str, patterns: list[str], replacement: str, desc: str) -> str:
    for pattern in patterns:
        if pattern in content:
            count = content.count(pattern)
            if count != 1:
                raise ValueError(f"Expected 1 occurrence for [{desc}], found {count}")
            return content.replace(pattern, replacement, 1)
    raise ValueError(f"Anchor not found for [{desc}]")


def make_diff(rel_path: str, orig: str, patched: str) -> str:
    return "".join(
        difflib.unified_diff(
            orig.splitlines(True),
            patched.splitlines(True),
            fromfile=f"a/{rel_path}",
            tofile=f"b/{rel_path}",
        )
    )


def inject_method_entry(content: str, method_sig: str, hook_smali: str, desc: str, min_locals: int | None = None) -> str:
    idx = content.find(method_sig)
    if idx == -1:
        raise ValueError(f"Method signature not found: {method_sig} ({desc})")
    end_idx = content.find(".end method", idx)
    if end_idx == -1:
        raise ValueError(f"Missing .end method for {method_sig} ({desc})")
    body = content[idx:end_idx]
    loc_m = re.search(r"\.locals\s+(\d+)", body)
    if not loc_m:
        raise ValueError(f"Missing .locals in {method_sig} ({desc})")
    if min_locals is not None and int(loc_m.group(1)) < min_locals:
        body = body[:loc_m.start(1)] + str(min_locals) + body[loc_m.end(1):]
        loc_m = re.search(r"\.locals\s+(\d+)", body)
    insert_pos = loc_m.end()
    # Skip .param / .annotation lines if right after .locals
    lines = body[insert_pos:].splitlines(keepends=True)
    offset = 0
    in_annot = False
    for ln in lines:
        stripped = ln.strip()
        if stripped.startswith(".annotation"):
            in_annot = True
            offset += len(ln)
            continue
        if in_annot:
            offset += len(ln)
            if stripped == ".end annotation":
                in_annot = False
            continue
        if stripped.startswith(".param") or stripped == "":
            offset += len(ln)
            continue
        break
    pos = insert_pos + offset
    new_body = body[:pos] + hook_smali + body[pos:]
    return content[:idx] + new_body + content[end_idx:]


# ==========================================
# 1. MIUI-SERVICES.JAR PATCHES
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
    new_body = replace_once(body, anchor, repl, "JobServiceContextImpl.checkIfCancelJob")
    return content[:method_idx] + new_body + content[end_idx:]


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
    new_body = replace_once(body, anchor, repl, "NotificationManagerServiceImpl.checkFullScreenIntent")
    return content[:method_idx] + new_body + content[end_idx:]


def patch_broadcast_queue_stub(content: str) -> str:
    # 1. isInternationalSpecialAction -> toggleable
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

    # 2. checkApplicationAutoStart -> make c2dm toggleable + exempt push-capable pkgs before reject
    m2_idx = content.find(".method public checkApplicationAutoStart(")
    if m2_idx == -1:
        raise ValueError("checkApplicationAutoStart not found")
    m2_end = content.find(".end method", m2_idx)
    m2_body = content[m2_idx:m2_end]

    a2_variants = [
        (
            "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
            "    if-eqz v2, :cond_1\n\n"
            "    const-string v2, \"com.google.android.c2dm.intent.RECEIVE\""
        ),
        (
            "    const/4 v2, 0x1\n\n"
            "    if-eqz v2, :cond_1\n\n"
            "    const-string v2, \"com.google.android.c2dm.intent.RECEIVE\""
        ),
    ]
    r2 = (
        "    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v2, :cond_notiffix_c2dm\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v2\n\n"
        "    :cond_notiffix_c2dm\n"
        "    if-eqz v2, :cond_1\n\n"
        "    const-string v2, \"com.google.android.c2dm.intent.RECEIVE\""
    )
    m2_new = replace_any_once(m2_body, a2_variants, r2, "BroadcastQueueModernStubImpl.c2dmToggle")

    a3 = (
        "    :cond_11\n"
        "    const-string v2, \" auto start\""
    )
    r3 = (
        "    :cond_11\n"
        "    iget-object v4, v0, Lcom/android/server/am/BroadcastQueueModernStubImpl;->mContext:Landroid/content/Context;\n\n"
        "    invoke-static {v4, v10}, Lcom/miui/server/notiffix/CnNotifFixHook;->shouldAllowStartOrRestart(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
        "    move-result v4\n\n"
        "    if-eqz v4, :cond_notiffix_reject_as\n\n"
        "    return v17\n\n"
        "    :cond_notiffix_reject_as\n"
        "    const-string v2, \" auto start\""
    )
    m2_new = replace_once(m2_new, a3, r3, "BroadcastQueueModernStubImpl.allowPushAutoStart")
    return content[:m2_idx] + m2_new + content[m2_end:]


def patch_autostart_stub(content: str) -> str:
    # 1. canRestartServiceLocked -> stock mode check OR previously-hardcoded 'return v1' -> toggle + mode check
    m1_idx = content.find(".method public canRestartServiceLocked(Ljava/lang/String;ILjava/lang/String;Landroid/content/ComponentName;Z)Z")
    if m1_idx == -1:
        raise ValueError("canRestartServiceLocked not found")
    m1_end = content.find(".end method", m1_idx)
    m1_body = content[m1_idx:m1_end]
    a1_stock = (
        "    .local p1, \"mode\":I\n"
        "    :goto_0\n"
        "    if-nez p1, :cond_3\n\n"
        "    .line 270\n"
        "    return v1\n\n"
        "    .line 273\n"
        "    :cond_3"
    )
    r1_stock = (
        "    .local p1, \"mode\":I\n"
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
    a1_patched = (
        "    .local p1, \"mode\":I\n"
        "    :goto_0\n"
        "    return v1\n\n"
        "    .line 273"
    )
    r1_patched = (
        "    .local p1, \"mode\":I\n"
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

    # 2. isAllowStartService -> allow push-capable apps before rejecting
    m2_idx = content.find(".method public isAllowStartService(Landroid/content/Context;Landroid/content/Intent;II)Z")
    if m2_idx == -1:
        raise ValueError("isAllowStartService not found")
    m2_end = content.find(".end method", m2_idx)
    m2_body = content[m2_idx:m2_end]
    a2 = (
        "    :cond_c\n"
        "    new-instance v8, Ljava/lang/StringBuilder;"
    )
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
    new_body = replace_any_once(body, anchor_variants, repl, "ProcessManagerService.isForceStopEnable")
    return content[:m_idx] + new_body + content[m_end:]


def patch_process_scene_cleaner(content: str) -> str:
    # 1. handleSwipeKill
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

    # 2. killAppForHasOtherTask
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
    # 1. isCnModel()Z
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
    m1_new = replace_once(m1_body, a1, r1, "PolicyManagerConfig.isCnModel")
    content = content[:m1_idx] + m1_new + content[m1_end:]

    # 2. setCnModel(Z)V
    hook2 = (
        "    invoke-static {p0}, Lcom/miui/server/notiffix/CnNotifFixHook;->resolveSetCnModel(Z)Z\n\n"
        "    move-result p0\n\n"
    )
    return inject_method_entry(content, ".method public static setCnModel(Z)V", hook2, "PolicyManagerConfig.setCnModel")


def patch_domestic_policy_manager(content: str) -> str:
    hook = (
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_defer\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n\n"
        "    :cond_notiffix_defer\n\n"
    )
    return inject_method_entry(content, ".method public deferBroadcast(Ljava/lang/String;)Z", hook, "DomesticPolicyManager.deferBroadcast")


def patch_international_policy_manager(content: str) -> str:
    m_idx = content.find(".method private isPushApp(Ljava/lang/String;)Z")
    if m_idx == -1:
        raise ValueError("InternationalPolicyManager.isPushApp not found")
    m_end = content.find(".end method", m_idx)
    body = content[m_idx:m_end]
    anchor = (
        "    const/4 v3, 0x6\n\n"
        "    const/4 v4, 0x0\n\n"
        "    if-ge v2, v3, :cond_1"
    )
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
    new_body = replace_once(body, anchor, repl, "InternationalPolicyManager.isPushApp")
    return content[:m_idx] + new_body + content[m_end:]


def patch_greeze_manager_service(content: str) -> str:
    # 1. triggerGMSLimitAction()V
    hook_gms = (
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_gms_limit\n\n"
        "    return-void\n\n"
        "    :cond_notiffix_gms_limit\n\n"
    )
    content = inject_method_entry(content, ".method public triggerGMSLimitAction()V", hook_gms, "GreezeManagerService.triggerGMSLimitAction")

    # 2. updateGmsNetStatus(Z)Z
    hook_net = (
        "    if-eqz p1, :cond_notiffix_gms_net\n\n"
        "    invoke-static {}, Lcom/miui/server/notiffix/CnNotifFixHook;->keepGms()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_gms_net\n\n"
        "    const/4 p1, 0x0\n\n"
        "    :cond_notiffix_gms_net\n\n"
    )
    content = inject_method_entry(content, ".method public updateGmsNetStatus(Z)Z", hook_net, "GreezeManagerService.updateGmsNetStatus")

    # 3. isAllowByGoogleFreeze(ILjava/lang/String;)Z
    hook_gfreeze = (
        "    invoke-static {p2}, Lcom/miui/server/notiffix/CnNotifFixHook;->isProtectedGmsPackage(Ljava/lang/String;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_gfreeze\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n\n"
        "    :cond_notiffix_gfreeze\n\n"
    )
    content = inject_method_entry(content, ".method private isAllowByGoogleFreeze(ILjava/lang/String;)Z", hook_gfreeze, "GreezeManagerService.isAllowByGoogleFreeze")

    # 4. isAllowBroadcast -> allow com.google.android.gms on screen off
    m_idx = content.find(".method isAllowBroadcast(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)Z")
    if m_idx == -1:
        raise ValueError("GreezeManagerService.isAllowBroadcast not found")
    m_end = content.find(".end method", m_idx)
    body = content[m_idx:m_end]
    anchor = (
        "    const-string v0, \"com.google.android.gms\"\n\n"
        "    invoke-virtual {p4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_c\n\n"
        "    iget-boolean v0, p0, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z\n\n"
        "    if-nez v0, :cond_c\n\n"
        "    .line 5174\n"
        "    return v1"
    )
    repl = (
        "    const-string v0, \"com.google.android.gms\"\n\n"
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
    new_body = replace_once(body, anchor, repl, "GreezeManagerService.isAllowBroadcast.gms")
    return content[:m_idx] + new_body + content[m_end:]


def patch_greeze_lambda11(content: str) -> str:
    anchor = (
        "    const-string v0, \"com.google.android.gms\"\n\n"
        "    iget-object v1, p0, Lcom/miui/server/greeze/GreezeManagerService$11;->val$pkgName:Ljava/lang/String;\n\n"
        "    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_3"
    )
    repl = (
        "    const-string v0, \"com.google.android.gms\"\n\n"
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
        "    const-string v1, \"com.google.android.gms\"\n\n"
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
        "    const-string v1, \"com.google.android.gms\"\n\n"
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
    new_body = replace_once(body, anchor, repl, "AurogonImmobulusMode.triggerQuickFreezeAction")
    return content[:m_idx] + new_body + content[m_end:]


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
# 2. POWERKEEPER.APK PATCHES
# ==========================================

def patch_pk_gms_observer(content: str) -> str:
    hook = (
        "    if-eqz p1, :cond_notiffix_pk\n\n"
        "    const-string v0, \"persist.sys.notiffix.enable\"\n\n"
        "    const/4 v1, 0x1\n\n"
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_pk\n\n"
        "    const-string v0, \"persist.sys.notiffix.keep_gms\"\n\n"
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_notiffix_pk\n\n"
        "    const/4 p1, 0x0\n\n"
        "    :cond_notiffix_pk\n\n"
    )
    return inject_method_entry(content, ".method updateFrameworkGmsNetStatus(Z)Z", hook, "GmsObserver.updateFrameworkGmsNetStatus")


def patch_pk_cloud_update_hide(content: str) -> str:
    anchor = (
        "    if-eqz v3, :cond_17\n\n"
        "    sget-boolean v3, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    xor-int/2addr v3, v8"
    )
    repl = (
        "    if-eqz v3, :cond_17\n\n"
        "    sget-boolean v3, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez v3, :cond_notiffix_hide_gms\n\n"
        "    const-string v3, \"persist.sys.notiffix.enable\"\n\n"
        "    invoke-static {v3, v8}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_notiffix_hide_off\n\n"
        "    const-string v3, \"persist.sys.notiffix.keep_gms\"\n\n"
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
# 3. SETTINGS.APK PATCHES (ADDITIVE UI ONLY)
# ==========================================

def patch_notification_status_bar_xml(xml_content: str) -> str:
    if "cn_notif_fix_settings" in xml_content:
        return xml_content
    marker = 'android:key="ai_notification_settings"'
    idx = xml_content.find(marker)
    if idx == -1:
        raise ValueError("Could not find ai_notification_settings in notification_status_bar_settings.xml")
    end_pref = xml_content.find("</Preference>", idx)
    if end_pref == -1:
        raise ValueError("Could not find closing </Preference> after ai_notification_settings")
    insert_pos = end_pref + len("</Preference>")
    entry = (
        '\n        <Preference android:title="CN notification fix" '
        'android:key="cn_notif_fix_settings" '
        'android:summary="Keep GMS/FCM push active and bypass CN background restrictions" '
        'android:fragment="com.android.settings.notiffix.NotifFixSettingsFragment" />'
    )
    return xml_content[:insert_pos] + entry + xml_content[insert_pos:]


# ==========================================
# 4. PIPELINE STAGES
# ==========================================

def process_miui_services() -> list[str]:
    print("\n" + "=" * 65)
    print(">>> [PHASE 1] PATCHING MIUI-SERVICES.JAR (CN NOTIFICATION FIX)")
    print("=" * 65)

    ms_work = WORK_DIR / "miui_services"
    if ms_work.exists():
        shutil.rmtree(ms_work)
    ms_work.mkdir(parents=True, exist_ok=True)

    unpacked = ms_work / "unpacked"
    with zipfile.ZipFile(MIUI_SERVICES_JAR, "r") as zf:
        zf.extractall(unpacked)

    c1_hashes = sha256_file(unpacked / "classes.dex")
    c2_hashes = sha256_file(unpacked / "classes2.dex")
    print(f"[*] Target classes.dex : {c1_hashes}")
    print(f"[*] Target classes2.dex: {c2_hashes}")

    diffs = []

    # Disassemble classes.dex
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

    # Disassemble classes2.dex
    smali_c2 = ms_work / "smali_c2"
    disassemble_dex(unpacked / "classes2.dex", smali_c2)

    # Inject CnNotifFixHook.smali cleanly into classes2.dex
    hook_dst = smali_c2 / "smali/com/miui/server/notiffix"
    hook_dst.mkdir(parents=True, exist_ok=True)
    shutil.copy2(BASE_DIR / "smali/com/miui/server/notiffix/CnNotifFixHook.smali", hook_dst / "CnNotifFixHook.smali")
    print("[+] Injected com/miui/server/notiffix/CnNotifFixHook.smali into classes2.dex")

    c2_targets = [
        ("com/miui/server/greeze/PolicyManagerConfig.smali", patch_policy_manager_config),
        ("com/miui/server/greeze/DomesticPolicyManager.smali", patch_domestic_policy_manager),
        ("com/miui/server/greeze/InternationalPolicyManager.smali", patch_international_policy_manager),
        ("com/miui/server/greeze/GreezeManagerService.smali", patch_greeze_manager_service),
        ("com/miui/server/greeze/GreezeManagerService$11.smali", patch_greeze_lambda11),
        ("com/miui/server/greeze/AurogonImmobulusMode.smali", patch_aurogon_immobulus),
        ("com/miui/server/greeze/power/PolicyMaker.smali", patch_policy_manager if False else patch_policy_maker),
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

    out_jar = OUT_DIR / "miui-services.jar"
    repack_archive(unpacked, MIUI_SERVICES_JAR, out_jar)
    print(f"[+] Generated miui-services.jar (SHA-256: {sha256_file(out_jar)})")

    diff_path = PATCHES_DIR / "miui_services_notiffix.diff"
    diff_path.write_text("".join(diffs), encoding="utf-8")
    print(f"[+] Saved miui-services diff to {diff_path}")
    return [r for r, _ in c1_targets + c2_targets]


def process_powerkeeper():
    print("\n" + "=" * 65)
    print(">>> [PHASE 2] PATCHING POWERKEEPER.APK (GMS CONTROL BYPASS)")
    print("=" * 65)

    pk_work = WORK_DIR / "powerkeeper"
    if pk_work.exists():
        shutil.rmtree(pk_work)
    pk_work.mkdir(parents=True, exist_ok=True)

    decoded = pk_work / "decoded"
    run_cmd(["apktool", "d", "-r", "-f", str(POWERKEEPER_APK), "-o", str(decoded)])

    diffs = []
    targets = [
        ("com/miui/powerkeeper/utils/GmsObserver.smali", patch_pk_gms_observer),
        ("com/miui/powerkeeper/cloudcontrol/CloudUpdateHideMode.smali", patch_pk_cloud_update_hide),
    ]
    for rel, fn in targets:
        fp = decoded / "smali" / rel
        print(f"[*] Patching PowerKeeper/{rel}...")
        orig = fp.read_text(encoding="utf-8")
        patched = fn(orig)
        fp.write_text(patched, encoding="utf-8")
        diffs.append(make_diff(f"PowerKeeper/{rel}", orig, patched))

    unaligned_pk = pk_work / "PowerKeeper_unaligned.apk"
    out_pk = OUT_DIR / "PowerKeeper.apk"
    print(f"[*] Rebuilding & zipaligning PowerKeeper.apk (--copy-original) to {out_pk}...")
    run_cmd(["apktool", "b", "--copy-original", str(decoded), "-o", str(unaligned_pk)])
    run_cmd(["zipalign", "-f", "-p", "4", str(unaligned_pk), str(out_pk)])
    print(f"[+] Generated PowerKeeper.apk (SHA-256: {sha256_file(out_pk)})")

    diff_path = PATCHES_DIR / "powerkeeper_notiffix.diff"
    diff_path.write_text("".join(diffs), encoding="utf-8")
    print(f"[+] Saved PowerKeeper diff to {diff_path}")


def resolve_settings_input() -> Path:
    """Layer on top of current hos_4dash Settings.apk if not yet tagged with cn_notif_fix_settings."""
    if SETTINGS_EXPLICIT:
        return SETTINGS_APK
    hos_settings = KITCHEN_TARGETS[0] / "system_ext/priv-app/Settings/Settings.apk"
    if hos_settings.is_file():
        with zipfile.ZipFile(hos_settings, "r") as zf:
            names = set(zf.namelist())
        if "res/xml/cn_notif_fix_settings.xml" not in names:
            print(f"[*] Refreshing base Settings.apk from {hos_settings} (preserves existing Settings mods)...")
            shutil.copy2(hos_settings, SETTINGS_APK)
    return SETTINGS_APK


def apply_notif_settings_to_decoded(decoded: Path) -> str:
    """Inject CN Notification Fix UI XML and compiled Smali fragment into decoded Settings dir."""
    os.makedirs(decoded / "res/xml", exist_ok=True)
    shutil.copy2(BASE_DIR / "res/xml/cn_notif_fix_settings.xml", decoded / "res/xml/cn_notif_fix_settings.xml")
    print("[+] Injected res/xml/cn_notif_fix_settings.xml")

    nsb_xml = decoded / "res/xml/notification_status_bar_settings.xml"
    orig_nsb = nsb_xml.read_text(encoding="utf-8")
    patched_nsb = patch_notification_status_bar_xml(orig_nsb)
    nsb_xml.write_text(patched_nsb, encoding="utf-8")

    existing_nums = [1]
    for p in decoded.glob("smali_classes*"):
        suf = p.name.replace("smali_classes", "")
        if suf.isdigit():
            existing_nums.append(int(suf))
    target_dex_dir = None
    for p in decoded.glob("smali*"):
        if (p / "com/android/settings/notiffix").exists():
            target_dex_dir = p
            break
    if target_dex_dir is None:
        next_num = max(existing_nums) + 1
        target_dex_dir = decoded / f"smali_classes{next_num}"

    notif_smali_dst = target_dex_dir / "com/android/settings/notiffix"
    if notif_smali_dst.exists():
        shutil.rmtree(notif_smali_dst)
    os.makedirs(notif_smali_dst, exist_ok=True)
    for sf in sorted((BASE_DIR / "smali/com/android/settings/notiffix").glob("*.smali")):
        shutil.copy2(sf, notif_smali_dst / sf.name)
    print(f"[+] Injected NotifFixSettingsFragment into {target_dex_dir.name}/com/android/settings/notiffix")

    return make_diff("res/xml/notification_status_bar_settings.xml", orig_nsb, patched_nsb)


def process_settings():
    print("\n" + "=" * 65)
    print(">>> [PHASE 3] PATCHING SETTINGS.APK (CN NOTIFICATION FIX UI)")
    print("=" * 65)

    settings_in = resolve_settings_input()
    st_work = WORK_DIR / "settings"
    if st_work.exists():
        shutil.rmtree(st_work)
    st_work.mkdir(parents=True, exist_ok=True)

    decoded = st_work / "decoded"
    print("[*] Decoding Settings.apk with apktool...")
    run_cmd(["apktool", "d", "-f", str(settings_in), "-o", str(decoded)])

    diff_text = apply_notif_settings_to_decoded(decoded)

    unaligned_settings = st_work / "Settings_unaligned.apk"
    out_settings = OUT_DIR / "Settings.apk"
    print(f"[*] Rebuilding & zipaligning Settings.apk (--copy-original) to {out_settings}...")
    run_cmd(["apktool", "b", "--copy-original", str(decoded), "-o", str(unaligned_settings)])
    run_cmd(["zipalign", "-f", "-p", "4", str(unaligned_settings), str(out_settings)])
    print(f"[+] Generated Settings.apk (SHA-256: {sha256_file(out_settings)})")

    diff_path = PATCHES_DIR / "settings_notiffix_xml.diff"
    diff_path.write_text(diff_text, encoding="utf-8")
    print(f"[+] Saved Settings XML diff to {diff_path}")


def remove_stale_oat(target_dir: Path):
    """Remove stale .odex/.vdex/.art for modified miui-services.jar and PowerKeeper.apk and sync fs configs."""
    removed_rel_paths = []
    candidates = [
        "system_ext/framework/oat/arm64/miui-services.odex",
        "system_ext/framework/oat/arm64/miui-services.odex.fsv_meta",
        "system_ext/framework/oat/arm64/miui-services.vdex",
        "system_ext/framework/oat/arm64/miui-services.vdex.fsv_meta",
        "system_ext/framework/oat/arm64/miui-services.art",
        "system_ext/framework/oat/arm64/miui-services.art.fsv_meta",
        "system_ext/app/PowerKeeper/oat/arm64/PowerKeeper.odex",
        "system_ext/app/PowerKeeper/oat/arm64/PowerKeeper.vdex",
        "system_ext/app/PowerKeeper/oat/arm64",
        "system_ext/app/PowerKeeper/oat",
    ]
    for rel in candidates:
        p = target_dir / rel
        if p.is_file():
            p.unlink()
            removed_rel_paths.append(rel)
        elif p.is_dir():
            try:
                p.rmdir()
                removed_rel_paths.append(rel)
            except OSError:
                pass

    if not removed_rel_paths:
        return

    removed_set = set(removed_rel_paths)
    fs_cfg = target_dir / "config/system_ext_fs_config"
    if fs_cfg.exists():
        kept = []
        for line in fs_cfg.read_text(encoding="utf-8").splitlines(keepends=True):
            entry = line.split(" ", 1)[0].strip()
            if entry not in removed_set:
                kept.append(line)
        fs_cfg.write_text("".join(kept), encoding="utf-8")

    fc_cfg = target_dir / "config/system_ext_file_contexts"
    if fc_cfg.exists():
        # Match escaped regex path lines like /system_ext/app/PowerKeeper/oat(/arm64(/PowerKeeper\.odex)?)?
        fc_targets = {f"/{r}".replace(".", r"\.") for r in removed_rel_paths}
        kept_fc = []
        for line in fc_cfg.read_text(encoding="utf-8").splitlines(keepends=True):
            token = line.split(" ", 1)[0].strip()
            if token not in fc_targets:
                kept_fc.append(line)
        fc_cfg.write_text("".join(kept_fc), encoding="utf-8")
    print(f"[+] Cleaned stale oat entries from {target_dir.name}: {len(removed_rel_paths)}")


def generate_guide():
    guide_path = BASE_DIR / "SMALI_HOOKS_GUIDE.md"
    content = """# CN HyperOS Notification Fix — Smali Hook & Architecture Reference

This standalone pipeline fixes delayed and missing push notifications on CN HyperOS 4 (Android 17) while keeping CN UI (`ro.miui.build.region=cn`, `ro.product.mod_device=xaga`, `miui.os.Build.IS_INTERNATIONAL_BUILD=false`) intact.

## SystemProperties Controls
All fixes are dynamically toggleable via **Settings -> Notifications & status bar -> CN notification fix**:
- `persist.sys.notiffix.enable` (default `true`): Master switch
- `persist.sys.notiffix.keep_gms` (default `true`): Prevents Greeze & PowerKeeper from freezing GMS/FCM (`com.google.android.gms`) or deferring GCM/FCM broadcasts while screen is off
- `persist.sys.notiffix.bypass_bg` (default `true`): Switches Greeze/Aurogon (`PolicyManagerConfig`) to `InternationalPolicyManager` + `ConfigManager.isGlobal=true`, exempts `JobScheduler` jobs, bypasses `WakePathChecker` `0x2718` blocks, grants `FullScreenIntent`, and allows push-capable app service/broadcast restarts
- `persist.sys.notiffix.swipe_protect` (default `true`): Removes UI task card on Recents swipe-up without killing FCM/push-capable background app processes

## Modified Targets
1. `/system_ext/framework/miui-services.jar`:
   - Injected `com/miui/server/notiffix/CnNotifFixHook.smali` into `classes2.dex`
   - `PolicyManagerConfig` (`isCnModel`, `setCnModel`), `DomesticPolicyManager.deferBroadcast`, `InternationalPolicyManager.isPushApp`, `GreezeManagerService` (`triggerGMSLimitAction`, `updateGmsNetStatus`, `isAllowByGoogleFreeze`, `isAllowBroadcast`), `GreezeManagerService$11.run`, `AurogonImmobulusMode.triggerQuickFreezeAction`, `PolicyMaker` (`isGoogleApps`), `WakePathChecker`
   - `JobServiceContextImpl.checkIfCancelJob`, `NotificationManagerServiceImpl.checkFullScreenIntent`, `BroadcastQueueModernStubImpl`, `AutoStartManagerServiceStubImpl`, `ProcessManagerService.isForceStopEnable`, `ProcessSceneCleaner` (`handleSwipeKill`, `killAppForHasOtherTask`)
2. `/system_ext/app/PowerKeeper/PowerKeeper.apk`:
   - `GmsObserver.updateFrameworkGmsNetStatus` & `CloudUpdateHideMode` (`gms_control` default)
3. `/system_ext/priv-app/Settings/Settings.apk`:
   - Added `res/xml/cn_notif_fix_settings.xml`, entry in `res/xml/notification_status_bar_settings.xml`, and `com.android.settings.notiffix.NotifFixSettingsFragment`
"""
    guide_path.write_text(content, encoding="utf-8")
    print(f"[+] Generated {guide_path}")


def parse_args():
    parser = argparse.ArgumentParser(description="Standalone CN HyperOS Notification Fix Pipeline")
    parser.add_argument("--input-dir", type=Path, help="Directory containing stock miui-services.jar, PowerKeeper.apk, Settings.apk")
    parser.add_argument("--output-dir", type=Path, help="Directory to write patched outputs (skips kitchen deploy unless --deploy is passed)")
    parser.add_argument("--no-deploy", action="store_true", help="Skip deploying outputs to hos_4dash/hos4_dash")
    parser.add_argument("--deploy", action="store_true", help="Force deploy to hos_4dash/hos4_dash even with --output-dir")
    parser.add_argument("--export-module", action="store_true", help="Package patched outputs as a flashable KernelSU/APatch/Magisk module ZIP")
    parser.add_argument("--pack-only", action="store_true", help="Package existing files in --output-dir (or out/) without rebuilding")
    parser.add_argument("--module-zip", type=Path, help="Output path for exported module ZIP (implies --export-module)")
    parser.add_argument("--module-id", default="hyperos_cn_notiffix", help="Module ID in module.prop / kam.toml")
    parser.add_argument("--module-name", default="HyperOS CN Notification Fix", help="Display name in module.prop / kam.toml")
    parser.add_argument("--module-version", default="v1.0.0", help="Module version string")
    parser.add_argument("--module-author", default="jefino9488", help="Module author string")
    args = parser.parse_args()
    if args.module_zip is not None or args.pack_only:
        args.export_module = True
    return args


def _load_module_exporter():
    mod_path = BASE_DIR.parent / "native-spoof-pif/module_exporter.py"
    if not mod_path.is_file():
        raise FileNotFoundError(f"module_exporter.py not found at {mod_path}")
    spec = importlib.util.spec_from_file_location("module_exporter", str(mod_path))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def main():
    global MIUI_SERVICES_JAR, POWERKEEPER_APK, SETTINGS_APK, SETTINGS_EXPLICIT, OUT_DIR, PATCHES_DIR
    args = parse_args()
    if args.input_dir is not None:
        in_dir = args.input_dir.resolve()
        MIUI_SERVICES_JAR = in_dir / "miui-services.jar"
        POWERKEEPER_APK = in_dir / "PowerKeeper.apk"
        SETTINGS_APK = in_dir / "Settings.apk"
        SETTINGS_EXPLICIT = True
    if args.output_dir is not None:
        OUT_DIR = args.output_dir.resolve()
        PATCHES_DIR = OUT_DIR / "patches"

    do_deploy = not args.no_deploy and (args.output_dir is None or args.deploy) and not args.pack_only

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    if not args.pack_only:
        PATCHES_DIR.mkdir(parents=True, exist_ok=True)
        WORK_DIR.mkdir(parents=True, exist_ok=True)

    print("=" * 65)
    print("CN HYPEROS NOTIFICATION FIX STANDALONE PIPELINE")
    print("=" * 65)

    if not args.pack_only:
        process_miui_services()
        process_powerkeeper()
        process_settings()
        if args.output_dir is None:
            generate_guide()

    if do_deploy:
        for target_dir in KITCHEN_TARGETS:
            if not target_dir.exists():
                continue
            ms_dst = target_dir / "system_ext/framework/miui-services.jar"
            pk_dst = target_dir / "system_ext/app/PowerKeeper/PowerKeeper.apk"
            st_dst = target_dir / "system_ext/priv-app/Settings/Settings.apk"
            if ms_dst.parent.exists():
                shutil.copy2(OUT_DIR / "miui-services.jar", ms_dst)
                print(f"[+] Deployed to {ms_dst}")
            if pk_dst.parent.exists():
                shutil.copy2(OUT_DIR / "PowerKeeper.apk", pk_dst)
                print(f"[+] Deployed to {pk_dst}")
            if st_dst.parent.exists():
                shutil.copy2(OUT_DIR / "Settings.apk", st_dst)
                print(f"[+] Deployed to {st_dst}")
            remove_stale_oat(target_dir)

    exported_zip = None
    if args.export_module:
        mod_zip = args.module_zip.resolve() if args.module_zip is not None else (OUT_DIR / "HyperOS_CN_NotifFix_module.zip")
        exporter = _load_module_exporter()
        exported_zip = exporter.export_root_module(
            source_dir=OUT_DIR,
            output_zip=mod_zip,
            mode="notif",
            module_id=args.module_id,
            module_name=args.module_name,
            version=args.module_version,
            author=args.module_author,
        )
        print(f"[+] Exported KernelSU/APatch/Magisk module: {exported_zip} ({exported_zip.stat().st_size / 1024 / 1024:.2f} MB)")

    if WORK_DIR.exists():
        shutil.rmtree(WORK_DIR)
    print("\n" + "=" * 65)
    print(">>> CN NOTIFICATION FIX PIPELINE COMPLETED SUCCESSFULLY!")
    if not args.pack_only:
        print(f">>> Patched miui-services.jar: {OUT_DIR / 'miui-services.jar'}")
        print(f">>> Patched PowerKeeper.apk:   {OUT_DIR / 'PowerKeeper.apk'}")
        print(f">>> Patched Settings.apk:      {OUT_DIR / 'Settings.apk'}")
    if exported_zip is not None:
        print(f">>> Flashable Root Module:     {exported_zip}")
    print("=" * 65)


if __name__ == "__main__":
    main()
