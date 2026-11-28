#!/usr/bin/env python3
"""Native App Spoofing & Play Integrity Fix (PIF) Build & Patch Pipeline.

Automates the disassembly, modification, bytecode verification, and repackaging
of framework.jar and Settings.apk for Xiaomi HyperOS 4 (Android 17, API 37).
Generates unified .diff patches and SMALI_HOOKS_GUIDE.md.
"""

import argparse
import difflib
import importlib.util
import hashlib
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

FRAMEWORK_JAR = ROM_TARGETS / "framework.jar"
SERVICES_JAR = ROM_TARGETS / "services.jar"
SETTINGS_APK = ROM_TARGETS / "Settings.apk"


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while chunk := f.read(65536):
            h.update(chunk)
    return h.hexdigest()


def run_cmd(cmd: list[str] | str, cwd: Path | None = None, shell: bool = False) -> str:
    res = subprocess.run(
        cmd, cwd=str(cwd) if cwd else None, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, shell=shell
    )
    if res.returncode != 0:
        cmd_str = cmd if isinstance(cmd, str) else ' '.join(cmd)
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
    orig_zf = zipfile.ZipFile(orig_archive, "r")
    orig_entries = [info.filename for info in orig_zf.infolist()]
    orig_zf.close()

    if out_archive.exists():
        out_archive.unlink()

    with zipfile.ZipFile(out_archive, "w") as out_zf:
        written = set()
        # First write files present in original order
        for name in orig_entries:
            file_path = unpacked_dir / name
            if file_path.is_file():
                compress = zipfile.ZIP_STORED if name.startswith("classes") and name.endswith(".dex") else zipfile.ZIP_DEFLATED
                out_zf.write(file_path, arcname=name, compress_type=compress)
                written.add(name)

        # Write any new files (e.g. classes7.dex, classes13.dex)
        for root, _, files in os.walk(unpacked_dir):
            for file in files:
                rel = os.path.relpath(os.path.join(root, file), unpacked_dir)
                if rel not in written:
                    compress = zipfile.ZIP_STORED if rel.startswith("classes") and rel.endswith(".dex") else zipfile.ZIP_DEFLATED
                    out_zf.write(unpacked_dir / rel, arcname=rel, compress_type=compress)
                    written.add(rel)

    # Verify archive integrity
    run_cmd(["unzip", "-tq", str(out_archive)])


# ==========================================
# 1. FRAMEWORK SMALI HOOK LOGIC
# ==========================================

def patch_activity_thread(content: str) -> str:
    pattern = re.compile(
        r"(iput-object\s+([vp]\d+),\s*([vp]\d+),\s*Landroid/app/ActivityThread;->mBoundApplication:Landroid/app/ActivityThread\$AppBindData;)"
    )
    m = pattern.search(content)
    if not m:
        raise ValueError("Could not find mBoundApplication assignment anchor in ActivityThread.smali")

    reg = m.group(2)
    hook = f"\n\n    # --- Native Spoof Hook ---\n    invoke-static {{{reg}}}, Landroid/security/spoof/NativeSpoofHook;->init(Ljava/lang/Object;)V\n    # -------------------------"
    return content[:m.end()] + hook + content[m.end():]


def _inject_after_prologue(content: str, method_sig: str, hook_smali: str, desc: str, min_locals: int = 2) -> str:
    idx = content.find(method_sig)
    if idx == -1:
        raise ValueError(f"Could not find {method_sig} ({desc})")
    end_idx = content.find(".end method", idx)
    if end_idx == -1:
        raise ValueError(f"Missing .end method for {method_sig} ({desc})")
    body = content[idx:end_idx]
    loc_m = re.search(r"\.locals\s+(\d+)", body)
    if not loc_m:
        raise ValueError(f"Missing .locals in {method_sig} ({desc})")
    if int(loc_m.group(1)) < min_locals:
        body = body[:loc_m.start(1)] + str(min_locals) + body[loc_m.end(1):]
        loc_m = re.search(r"\.locals\s+(\d+)", body)

    insert_pos = loc_m.end()
    offset = 0
    in_annot = False
    for ln in body[insert_pos:].splitlines(keepends=True):
        s = ln.strip()
        if s.startswith(".annotation"):
            in_annot = True
            offset += len(ln)
            continue
        if in_annot:
            offset += len(ln)
            if s == ".end annotation":
                in_annot = False
            continue
        if s == "" or s.startswith((".param", ".line", ".local")):
            offset += len(ln)
            continue
        break
    pos = insert_pos + offset
    new_body = body[:pos] + hook_smali + body[pos:]
    return content[:idx] + new_body + content[end_idx:]


def patch_disable_secure_param(content: str, method_sig: str, param_reg: str, override_val: str, label_tag: str, desc: str) -> str:
    hook = (
        "\n    # --- Native Spoof Disable Secure Window Override ---\n"
        '    const-string v0, "persist.sys.spoof.disable_secure_window"\n\n'
        "    const/4 v1, 0x0\n\n"
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        f"    if-eqz v0, :cond_{label_tag}\n\n"
        f"    const/4 {param_reg}, {override_val}\n\n"
        f"    :cond_{label_tag}\n"
        "    # -------------------------------------------------\n"
    )
    return _inject_after_prologue(content, method_sig, hook, desc, min_locals=2)


def patch_application_package_manager(content: str) -> str:
    target_sig = ".method public whitelist hasSystemFeature(Ljava/lang/String;I)Z"
    idx = content.find(target_sig)
    if idx == -1:
        # Check without whitelist modifier
        target_sig = ".method public hasSystemFeature(Ljava/lang/String;I)Z"
        idx = content.find(target_sig)
    if idx == -1:
        raise ValueError("Could not find hasSystemFeature(Ljava/lang/String;I)Z in ApplicationPackageManager.smali")
    
    # Locate first instruction after .param or .line
    method_body_start = content.find("\n", idx) + 1
    # Find insertion point after parameters
    p2_idx = content.find(".param p2", method_body_start)
    if p2_idx == -1:
        raise ValueError("Could not locate parameter declaration in hasSystemFeature")
    p2_end = content.find("\n", p2_idx) + 1

    hook = """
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
    return content[:p2_end] + hook + content[p2_end:]


def patch_build_fields(content: str) -> str:
    fields = [
        "BRAND", "BRAND_FOR_ATTESTATION", "DEVICE", "DEVICE_FOR_ATTESTATION",
        "FINGERPRINT", "HARDWARE", "ID", "MANUFACTURER", "MANUFACTURER_FOR_ATTESTATION",
        "MODEL", "MODEL_FOR_ATTESTATION", "PRODUCT", "PRODUCT_FOR_ATTESTATION",
        "TAGS", "TYPE", "USER"
    ]
    patched = content
    for f in fields:
        # Remove final modifier: .field public static final ... -> .field public static ...
        patched = re.sub(
            rf"(\.field public static(?: [a-z\-]+)*) final(.*? {f}:Ljava/lang/String;)",
            r"\1\2 = null",
            patched
        )
    # Patch TIME
    patched = re.sub(
        r"(\.field public static(?: [a-z\-]+)*) final(.*? TIME:J)",
        r"\1\2",
        patched
    )
    return patched


def patch_build_version_fields(content: str) -> str:
    fields = [
        "RELEASE", "RELEASE_OR_CODENAME", "RELEASE_OR_PREVIEW_DISPLAY",
        "SECURITY_PATCH", "DEVICE_INITIAL_SDK_INT", "INCREMENTAL"
    ]
    patched = content
    for f in fields:
        patched = re.sub(
            rf"(\.field public static(?: [a-z\-]+)*) final(.*? {f}:[^\s]+)",
            r"\1\2",
            patched
        )
    return patched


def patch_system_properties(content: str) -> str:
    # 1. get(String)
    p1 = re.compile(r'(\.method public static(?: [a-z\-]+)* get\(Ljava/lang/String;\)Ljava/lang/String;[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0\}, Landroid/os/SystemProperties;->native_get)')
    m1 = p1.search(content)
    if not m1:
        raise ValueError("Could not find get(String) in SystemProperties.smali")
    hook1 = """
    # --- Native Spoof SystemProperties Hook ---
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->onGetProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_stock_get
    return-object v0
    :cond_stock_get
    # ------------------------------------------
    """
    content = content[:m1.start(2)] + hook1 + content[m1.start(2):]

    # 2. get(String, String)
    p2 = re.compile(r'(\.method public static(?: [a-z\-]+)* get\(Ljava/lang/String;Ljava/lang/String;\)Ljava/lang/String;[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get)')
    m2 = p2.search(content)
    if not m2:
        raise ValueError("Could not find get(String, String) in SystemProperties.smali")
    hook2 = """
    # --- Native Spoof SystemProperties Hook ---
    invoke-static {p0, p1}, Landroid/security/spoof/NativeSpoofHook;->onGetProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_stock_get_def
    return-object v0
    :cond_stock_get_def
    # ------------------------------------------
    """
    content = content[:m2.start(2)] + hook2 + content[m2.start(2):]

    # 3. getInt(String, int)
    p3 = re.compile(r'(\.method public static(?: [a-z\-]+)* getInt\(Ljava/lang/String;I\)I[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get_int)')
    m3 = p3.search(content)
    if not m3:
        raise ValueError("Could not find getInt(String, int) in SystemProperties.smali")
    hook3 = """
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
    content = content[:m3.start(2)] + hook3 + content[m3.start(2):]

    # 4. getBoolean(String, boolean)
    p4 = re.compile(r'(\.method public static(?: [a-z\-]+)* getBoolean\(Ljava/lang/String;Z\)Z[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get_boolean)')
    m4 = p4.search(content)
    if not m4:
        raise ValueError("Could not find getBoolean(String, boolean) in SystemProperties.smali")
    hook4 = """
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
    content = content[:m4.start(2)] + hook4 + content[m4.start(2):]

    return content


def patch_keystore_spi(content: str) -> str:
    sig = "engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;"
    idx = content.find(sig)
    if idx == -1:
        raise ValueError("Could not find engineGetCertificateChain in AndroidKeyStoreSpi.smali")
    
    end_idx = content.find(".end method", idx)
    method_chunk = content[idx:end_idx]

    # Find the leaf insertion: aput-object v2, v3, v4 followed by return-object v3
    ret_pattern = re.compile(r"aput-object\s+[vp]\d+,\s*([vp]\d+),\s*[vp]\d+\s+return-object\s+\1")
    m = ret_pattern.search(method_chunk)
    if not m:
        # Fallback to general return-object before .end method
        ret_matches = list(re.finditer(r"return-object\s+([vp]\d+)", method_chunk))
        if len(ret_matches) < 2:
            raise ValueError("Could not identify return-object anchor in engineGetCertificateChain")
        target_ret = ret_matches[-2] # The array return before the null return
        reg = target_ret.group(1)
        hook = f"invoke-static {{{reg}}}, Landroid/security/spoof/NativeSpoofHook;->interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;\n    move-result-object {reg}\n    "
        new_chunk = method_chunk[:target_ret.start()] + hook + method_chunk[target_ret.start():]
    else:
        reg = m.group(1)
        hook = f"aput-object v2, {reg}, v4\n    invoke-static {{{reg}}}, Landroid/security/spoof/NativeSpoofHook;->interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;\n    move-result-object {reg}\n    return-object {reg}"
        new_chunk = method_chunk[:m.start()] + hook + method_chunk[m.end():]

    return content[:idx] + new_chunk + content[end_idx:]


# ==========================================
# 1B. SERVICES SMALI HOOK LOGIC (FLAG_SECURE BYPASS)
# ==========================================

def patch_window_state(content: str) -> str:
    sig = ".method isSecureLocked()Z"
    idx = content.find(sig)
    if idx == -1:
        raise ValueError("Could not find isSecureLocked()Z in WindowState.smali")
    locals_m = re.search(r"\.locals\s+(\d+)", content[idx:])
    if not locals_m:
        raise ValueError("Could not find .locals in isSecureLocked")
    insert_pos = idx + locals_m.end()
    hook_ws = """

    # --- Native Spoof Disable Secure Window Hook ---
    const-string v0, "persist.sys.spoof.disable_secure_window"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :cond_spoof_secure_continue
    const/4 v0, 0x0
    return v0
    :cond_spoof_secure_continue
    # -----------------------------------------------"""
    return content[:insert_pos] + hook_ws + content[insert_pos:]


def patch_window_manager_service(content: str) -> str:
    sig = ".method getDisableSecureWindows()Z"
    idx = content.find(sig)
    if idx == -1:
        raise ValueError("Could not find getDisableSecureWindows()Z in WindowManagerService.smali")
    end_idx = content.find(".end method", idx)
    m_body = content[idx:end_idx]
    m_body = re.sub(r"\.locals\s+1", ".locals 2", m_body)
    loc_m = re.search(r"\.locals\s+(\d+)", m_body)
    if not loc_m:
        raise ValueError("Could not find .locals in getDisableSecureWindows")
    insert_pos = loc_m.end()
    hook_wms = """

    # --- Native Spoof Disable Secure Window Hook ---
    const-string v0, "persist.sys.spoof.disable_secure_window"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :cond_spoof_wms_continue
    const/4 v0, 0x1
    return v0
    :cond_spoof_wms_continue
    # -----------------------------------------------"""
    new_body = m_body[:insert_pos] + hook_wms + m_body[insert_pos:]
    return content[:idx] + new_body + content[end_idx:]


def patch_miui_wms_impl(content: str) -> str:
    # 1. lambda$notAllowCaptureDisplay$14 -> return false when disable_secure_window=true
    hook_cap = (
        "\n    # --- Native Spoof Disable Secure Capture Bypass ---\n"
        '    const-string v0, "persist.sys.spoof.disable_secure_window"\n\n'
        "    const/4 v1, 0x0\n\n"
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_spoof_miui_cap_continue\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n\n"
        "    :cond_spoof_miui_cap_continue\n"
        "    # --------------------------------------------------\n"
    )
    content = _inject_after_prologue(
        content,
        ".method private synthetic lambda$notAllowCaptureDisplay$14(Lcom/android/server/wm/WindowState;)Z",
        hook_cap,
        "WindowManagerServiceImpl.lambda$notAllowCaptureDisplay$14",
        min_locals=2,
    )

    # 2. onSecureChangedListener -> suppress hasSecure=true notification for screen recorder / cast
    sig = ".method public onSecureChangedListener(Lcom/android/server/wm/WindowState;Z)V"
    idx = content.find(sig)
    if idx == -1:
        raise ValueError("Could not find onSecureChangedListener in WindowManagerServiceImpl.smali")
    end_idx = content.find(".end method", idx)
    body = content[idx:end_idx]
    anchor = (
        "    :goto_0\n"
        "    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;"
    )
    if anchor not in body:
        raise ValueError("Could not find hasSecure anchor in WindowManagerServiceImpl.onSecureChangedListener")
    repl = (
        "    :goto_0\n"
        "    if-eqz v0, :cond_spoof_miui_sec_done\n\n"
        '    const-string v3, "persist.sys.spoof.disable_secure_window"\n\n'
        "    invoke-static {v3, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_spoof_miui_sec_done\n\n"
        "    const/4 v0, 0x0\n\n"
        "    :cond_spoof_miui_sec_done\n"
        "    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;"
    )
    body = body.replace(anchor, repl, 1)
    return content[:idx] + body + content[end_idx:]


# ==========================================
# 2. SETTINGS SMALI HOOK LOGIC
# ==========================================

def patch_other_personal_settings(content: str) -> str:
    target_method = ".method public onCreate(Landroid/os/Bundle;)V"
    idx = content.find(target_method)
    if idx == -1:
        raise ValueError("Could not find onCreate in OtherPersonalSettings.smali")
    
    end_idx = content.find(".end method", idx)
    method_body = content[idx:end_idx]

    # Insert right before return-void
    ret_idx = method_body.rfind("return-void")
    if ret_idx == -1:
        raise ValueError("Could not find return-void in OtherPersonalSettings.onCreate")
    
    hook = """
    # --- Inject Device Spoofing & Play Integrity Preference ---
    new-instance v0, Landroidx/preference/Preference;
    iget-object v1, p0, Lcom/android/settings/personal/OtherPersonalSettings;->mContext:Landroid/content/Context;
    invoke-direct {v0, v1}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V
    const-string v1, "device_spoof_pif_settings"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setKey(Ljava/lang/String;)V
    const-string v1, "Device Spoofing & Play Integrity"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V
    const-string v1, "Manage Play Integrity Fix, Google Photos unlimited backup, and custom app device models"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
    const-string v1, "com.android.settings.spoof.SpoofSettingsFragment"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setFragment(Ljava/lang/String;)V
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;
    move-result-object v1
    if-eqz v1, :cond_no_spoof_screen
    invoke-virtual {v1, v0}, Landroidx/preference/PreferenceGroup;->addPreference(Landroidx/preference/Preference;)Z
    :cond_no_spoof_screen
    # -----------------------------------------------------------
    """
    new_body = method_body[:ret_idx] + hook + method_body[ret_idx:]
    return content[:idx] + new_body + content[end_idx:]


# ==========================================
# 3. PIPELINE ORCHESTRATION
# ==========================================

def process_framework():
    print("\n" + "=" * 65)
    print(">>> [PHASE 1] PATCHING FRAMEWORK.JAR")
    print("=" * 65)

    fw_work = WORK_DIR / "framework"
    if fw_work.exists():
        shutil.rmtree(fw_work)
    fw_work.mkdir(parents=True, exist_ok=True)

    unpacked = fw_work / "unpacked"
    with zipfile.ZipFile(FRAMEWORK_JAR, "r") as zf:
        zf.extractall(unpacked)

    stock_hashes = {}
    for d in sorted(unpacked.glob("classes*.dex")):
        stock_hashes[d.name] = sha256_file(d)
        print(f"[*] Stock {d.name}: {stock_hashes[d.name]}")

    # 1. Disassemble classes.dex
    print("\n[*] Disassembling classes.dex...")
    smali_c1 = fw_work / "smali_classes1"
    disassemble_dex(unpacked / "classes.dex", smali_c1)

    # 1a. Patch ActivityThread.smali
    at_file = smali_c1 / "smali/android/app/ActivityThread.smali"
    print(f"[*] Patching {at_file.name}...")
    orig_at = at_file.read_text(encoding="utf-8")
    patched_at = patch_activity_thread(orig_at)
    at_file.write_text(patched_at, encoding="utf-8")

    # 1b. Patch ApplicationPackageManager.smali
    apm_file = smali_c1 / "smali/android/app/ApplicationPackageManager.smali"
    print(f"[*] Patching {apm_file.name}...")
    orig_apm = apm_file.read_text(encoding="utf-8")
    patched_apm = patch_application_package_manager(orig_apm)
    apm_file.write_text(patched_apm, encoding="utf-8")

    # Record diffs for classes.dex
    diff_at = "".join(difflib.unified_diff(
        orig_at.splitlines(True), patched_at.splitlines(True),
        fromfile="a/android/app/ActivityThread.smali", tofile="b/android/app/ActivityThread.smali"
    ))
    diff_apm = "".join(difflib.unified_diff(
        orig_apm.splitlines(True), patched_apm.splitlines(True),
        fromfile="a/android/app/ApplicationPackageManager.smali", tofile="b/android/app/ApplicationPackageManager.smali"
    ))

    # Reassemble classes.dex
    print("[*] Reassembling classes.dex...")
    assemble_smali(smali_c1, unpacked / "classes.dex")
    print(f"[+] Patched classes.dex: {sha256_file(unpacked / 'classes.dex')}")

    # 2. Disassemble classes3.dex
    print("\n[*] Disassembling classes3.dex...")
    smali_c3 = fw_work / "smali_classes3"
    disassemble_dex(unpacked / "classes3.dex", smali_c3)

    # 2a. Patch Build.smali
    build_file = smali_c3 / "smali/android/os/Build.smali"
    print(f"[*] Patching {build_file.name}...")
    orig_build = build_file.read_text(encoding="utf-8")
    patched_build = patch_build_fields(orig_build)
    build_file.write_text(patched_build, encoding="utf-8")

    # 2b. Patch Build$VERSION.smali
    bver_file = smali_c3 / "smali/android/os/Build$VERSION.smali"
    print(f"[*] Patching {bver_file.name}...")
    orig_bver = bver_file.read_text(encoding="utf-8")
    patched_bver = patch_build_version_fields(orig_bver)
    bver_file.write_text(patched_bver, encoding="utf-8")

    # 2c. Patch AndroidKeyStoreSpi.smali
    ks_file = smali_c3 / "smali/android/security/keystore2/AndroidKeyStoreSpi.smali"
    print(f"[*] Patching {ks_file.name}...")
    orig_ks = ks_file.read_text(encoding="utf-8")
    patched_ks = patch_keystore_spi(orig_ks)
    ks_file.write_text(patched_ks, encoding="utf-8")

    # 2d. Patch SystemProperties.smali
    sp_file = smali_c3 / "smali/android/os/SystemProperties.smali"
    print(f"[*] Patching {sp_file.name}...")
    orig_sp = sp_file.read_text(encoding="utf-8")
    patched_sp = patch_system_properties(orig_sp)
    sp_file.write_text(patched_sp, encoding="utf-8")

    # Record diffs for classes3.dex
    diff_build = "".join(difflib.unified_diff(
        orig_build.splitlines(True), patched_build.splitlines(True),
        fromfile="a/android/os/Build.smali", tofile="b/android/os/Build.smali"
    ))
    diff_bver = "".join(difflib.unified_diff(
        orig_bver.splitlines(True), patched_bver.splitlines(True),
        fromfile="a/android/os/Build$VERSION.smali", tofile="b/android/os/Build$VERSION.smali"
    ))
    diff_ks = "".join(difflib.unified_diff(
        orig_ks.splitlines(True), patched_ks.splitlines(True),
        fromfile="a/android/security/keystore2/AndroidKeyStoreSpi.smali", tofile="b/android/security/keystore2/AndroidKeyStoreSpi.smali"
    ))
    diff_sp = "".join(difflib.unified_diff(
        orig_sp.splitlines(True), patched_sp.splitlines(True),
        fromfile="a/android/os/SystemProperties.smali", tofile="b/android/os/SystemProperties.smali"
    ))

    # Reassemble classes3.dex
    print("[*] Reassembling classes3.dex...")
    assemble_smali(smali_c3, unpacked / "classes3.dex")
    print(f"[+] Patched classes3.dex: {sha256_file(unpacked / 'classes3.dex')}")

    # 3. Disassemble & patch classes4.dex + classes5.dex (SurfaceView, SurfaceControl, ScreenCapture FLAG_SECURE)
    print("\n[*] Disassembling classes4.dex (SurfaceView / SurfaceControl FLAG_SECURE)...")
    smali_c4 = fw_work / "smali_classes4"
    disassemble_dex(unpacked / "classes4.dex", smali_c4)

    sv_file = smali_c4 / "smali/android/view/SurfaceView.smali"
    orig_sv = sv_file.read_text(encoding="utf-8")
    patched_sv = patch_disable_secure_param(
        orig_sv, ".method public whitelist setSecure(Z)V", "p1", "0x0", "spoof_sv_sec", "SurfaceView.setSecure"
    )
    sv_file.write_text(patched_sv, encoding="utf-8")

    scb_file = smali_c4 / "smali/android/view/SurfaceControl$Builder.smali"
    orig_scb = scb_file.read_text(encoding="utf-8")
    patched_scb = patch_disable_secure_param(
        orig_scb,
        ".method public greylist-max-o setSecure(Z)Landroid/view/SurfaceControl$Builder;",
        "p1",
        "0x0",
        "spoof_scb_sec",
        "SurfaceControl$Builder.setSecure",
    )
    scb_file.write_text(patched_scb, encoding="utf-8")

    sct_file = smali_c4 / "smali/android/view/SurfaceControl$Transaction.smali"
    orig_sct = sct_file.read_text(encoding="utf-8")
    patched_sct = patch_disable_secure_param(
        orig_sct,
        ".method public greylist-max-o setSecure(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;",
        "p2",
        "0x0",
        "spoof_sct_sec",
        "SurfaceControl$Transaction.setSecure",
    )
    sct_file.write_text(patched_sct, encoding="utf-8")

    diff_sv = "".join(difflib.unified_diff(orig_sv.splitlines(True), patched_sv.splitlines(True), fromfile="a/android/view/SurfaceView.smali", tofile="b/android/view/SurfaceView.smali"))
    diff_scb = "".join(difflib.unified_diff(orig_scb.splitlines(True), patched_scb.splitlines(True), fromfile="a/android/view/SurfaceControl$Builder.smali", tofile="b/android/view/SurfaceControl$Builder.smali"))
    diff_sct = "".join(difflib.unified_diff(orig_sct.splitlines(True), patched_sct.splitlines(True), fromfile="a/android/view/SurfaceControl$Transaction.smali", tofile="b/android/view/SurfaceControl$Transaction.smali"))

    print("[*] Reassembling classes4.dex...")
    assemble_smali(smali_c4, unpacked / "classes4.dex")
    print(f"[+] Patched classes4.dex: {sha256_file(unpacked / 'classes4.dex')}")

    print("\n[*] Disassembling classes5.dex (ScreenCapture policy bypass)...")
    smali_c5 = fw_work / "smali_classes5"
    disassemble_dex(unpacked / "classes5.dex", smali_c5)

    sci_file = smali_c5 / "smali/android/window/ScreenCaptureInternal$CaptureArgs$Builder.smali"
    orig_sci = sci_file.read_text(encoding="utf-8")
    patched_sci = patch_disable_secure_param(
        orig_sci,
        ".method public blacklist setSecureContentPolicy(I)Landroid/window/ScreenCaptureInternal$CaptureArgs$Builder;",
        "p1",
        "0x1",
        "spoof_sci_pol",
        "ScreenCaptureInternal$CaptureArgs$Builder.setSecureContentPolicy",
    )
    sci_file.write_text(patched_sci, encoding="utf-8")

    scp_file = smali_c5 / "smali/android/window/ScreenCapture$ScreenCaptureParams$Builder.smali"
    orig_scp = scp_file.read_text(encoding="utf-8")
    patched_scp = patch_disable_secure_param(
        orig_scp,
        ".method public blacklist setSecureContentPolicy(I)Landroid/window/ScreenCapture$ScreenCaptureParams$Builder;",
        "p1",
        "0x1",
        "spoof_scp_pol",
        "ScreenCapture$ScreenCaptureParams$Builder.setSecureContentPolicy",
    )
    scp_file.write_text(patched_scp, encoding="utf-8")

    diff_sci = "".join(difflib.unified_diff(orig_sci.splitlines(True), patched_sci.splitlines(True), fromfile="a/android/window/ScreenCaptureInternal$CaptureArgs$Builder.smali", tofile="b/android/window/ScreenCaptureInternal$CaptureArgs$Builder.smali"))
    diff_scp = "".join(difflib.unified_diff(orig_scp.splitlines(True), patched_scp.splitlines(True), fromfile="a/android/window/ScreenCapture$ScreenCaptureParams$Builder.smali", tofile="b/android/window/ScreenCapture$ScreenCaptureParams$Builder.smali"))

    print("[*] Reassembling classes5.dex...")
    assemble_smali(smali_c5, unpacked / "classes5.dex")
    print(f"[+] Patched classes5.dex: {sha256_file(unpacked / 'classes5.dex')}")

    # 4. Append NativeSpoofHook as classes7.dex
    print("\n[*] Assembling NativeSpoofHook payload as classes7.dex...")
    payload_dex = BASE_DIR / "bin/classes.dex"
    if not payload_dex.exists():
        raise RuntimeError("NativeSpoofHook classes.dex not found in bin/")
    shutil.copyfile(payload_dex, unpacked / "classes7.dex")
    print(f"[+] Injected classes7.dex: {sha256_file(unpacked / 'classes7.dex')}")

    # 5. Verify untouched DEXes
    print("\n[*] Verifying untouched DEX splits...")
    untouched = ["classes2.dex", "classes6.dex"]
    for u in untouched:
        curr = sha256_file(unpacked / u)
        assert curr == stock_hashes[u], f"Hash mismatch on untouched {u}!"
        print(f"    [OK] {u} untouched: {curr}")

    # 6. Repackage framework.jar
    out_fw = OUT_DIR / "framework.jar"
    print(f"\n[*] Packaging patched framework JAR to {out_fw}...")
    repack_archive(unpacked, FRAMEWORK_JAR, out_fw)
    print(f"[+] Generated framework.jar (SHA-256: {sha256_file(out_fw)})")

    # Save framework diffs
    fw_diff_path = PATCHES_DIR / "framework_hooks.diff"
    fw_diff_path.write_text(diff_at + diff_apm + diff_build + diff_bver + diff_ks + diff_sp + diff_sv + diff_scb + diff_sct + diff_sci + diff_scp, encoding="utf-8")
    print(f"[+] Saved framework diff to {fw_diff_path}")


def process_services():
    print("\n" + "=" * 65)
    print(">>> [PHASE 1B] PATCHING SERVICES.JAR (FLAG_SECURE BYPASS)")
    print("=" * 65)

    srv_work = WORK_DIR / "services"
    if srv_work.exists():
        shutil.rmtree(srv_work)
    srv_work.mkdir(parents=True, exist_ok=True)

    unpacked = srv_work / "unpacked"
    with zipfile.ZipFile(SERVICES_JAR, "r") as zf:
        zf.extractall(unpacked)

    stock_hashes = {}
    for d in sorted(unpacked.glob("classes*.dex")):
        stock_hashes[d.name] = sha256_file(d)
        print(f"[*] Stock services {d.name}: {stock_hashes[d.name]}")

    # 1. Disassemble classes4.dex
    print("\n[*] Disassembling classes4.dex...")
    smali_c4 = srv_work / "smali_classes4"
    disassemble_dex(unpacked / "classes4.dex", smali_c4)

    # 1a. Patch WindowState.smali (isSecureLocked + setSecureLocked)
    ws_file = smali_c4 / "smali/com/android/server/wm/WindowState.smali"
    print(f"[*] Patching {ws_file.name} (isSecureLocked, setSecureLocked)...")
    orig_ws = ws_file.read_text(encoding="utf-8")
    patched_ws = patch_window_state(orig_ws)
    patched_ws = patch_disable_secure_param(
        patched_ws, ".method setSecureLocked(Z)V", "p1", "0x0", "spoof_ws_set_sec", "WindowState.setSecureLocked"
    )
    ws_file.write_text(patched_ws, encoding="utf-8")

    # 1b. Patch WindowManagerService.smali (getDisableSecureWindows + getCaptureArgs)
    wms_file = smali_c4 / "smali/com/android/server/wm/WindowManagerService.smali"
    print(f"[*] Patching {wms_file.name} (getDisableSecureWindows, getCaptureArgs)...")
    orig_wms = wms_file.read_text(encoding="utf-8")
    patched_wms = patch_window_manager_service(orig_wms)
    patched_wms = patch_disable_secure_param(
        patched_wms,
        ".method getCaptureArgs(ILandroid/window/ScreenCaptureInternal$CaptureArgs;I)Landroid/window/ScreenCaptureInternal$LayerCaptureArgs;",
        "p3",
        "0x0",
        "spoof_wms_cap_err",
        "WindowManagerService.getCaptureArgs",
    )
    wms_file.write_text(patched_wms, encoding="utf-8")

    # Record diffs
    diff_ws = "".join(difflib.unified_diff(
        orig_ws.splitlines(True), patched_ws.splitlines(True),
        fromfile="a/com/android/server/wm/WindowState.smali", tofile="b/com/android/server/wm/WindowState.smali"
    ))
    diff_wms = "".join(difflib.unified_diff(
        orig_wms.splitlines(True), patched_wms.splitlines(True),
        fromfile="a/com/android/server/wm/WindowManagerService.smali", tofile="b/com/android/server/wm/WindowManagerService.smali"
    ))

    # Reassemble classes4.dex
    print("[*] Reassembling classes4.dex...")
    assemble_smali(smali_c4, unpacked / "classes4.dex")
    print(f"[+] Patched classes4.dex: {sha256_file(unpacked / 'classes4.dex')}")

    # Verify untouched DEX splits
    print("\n[*] Verifying untouched services DEX splits...")
    untouched = ["classes.dex", "classes2.dex", "classes3.dex"]
    for u in untouched:
        curr = sha256_file(unpacked / u)
        assert curr == stock_hashes[u], f"Hash mismatch on untouched {u} in services.jar!"
        print(f"    [OK] {u} untouched: {curr}")

    # Repackage services.jar
    out_srv = OUT_DIR / "services.jar"
    print(f"\n[*] Packaging patched services JAR to {out_srv}...")
    repack_archive(unpacked, SERVICES_JAR, out_srv)
    print(f"[+] Generated services.jar (SHA-256: {sha256_file(out_srv)})")

    # Save services diff
    srv_diff_path = PATCHES_DIR / "services_hooks.diff"
    srv_diff_path.write_text(diff_ws + diff_wms, encoding="utf-8")
    print(f"[+] Saved services diff to {srv_diff_path}")


def patch_miui_wms_impl(content: str) -> str:
    # 1. lambda$notAllowCaptureDisplay$14 -> return false when disable_secure_window=true
    hook_cap = (
        "\n    # --- Native Spoof Disable Secure Capture Bypass ---\n"
        '    const-string v0, "persist.sys.spoof.disable_secure_window"\n\n'
        "    const/4 v1, 0x0\n\n"
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_spoof_miui_cap_continue\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n\n"
        "    :cond_spoof_miui_cap_continue\n"
        "    # --------------------------------------------------\n"
    )
    content = _inject_after_prologue(
        content,
        ".method private synthetic lambda$notAllowCaptureDisplay$14(Lcom/android/server/wm/WindowState;)Z",
        hook_cap,
        "WindowManagerServiceImpl.lambda$notAllowCaptureDisplay$14",
        min_locals=2,
    )

    # 2. onSecureChangedListener -> suppress hasSecure=true notification for screen recorder / cast
    sig = ".method public onSecureChangedListener(Lcom/android/server/wm/WindowState;Z)V"
    idx = content.find(sig)
    if idx == -1:
        raise ValueError("Could not find onSecureChangedListener in WindowManagerServiceImpl.smali")
    end_idx = content.find(".end method", idx)
    body = content[idx:end_idx]
    anchor = (
        "    :goto_0\n"
        "    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;"
    )
    if anchor not in body:
        raise ValueError("Could not find hasSecure anchor in WindowManagerServiceImpl.onSecureChangedListener")
    repl = (
        "    :goto_0\n"
        "    if-eqz v0, :cond_spoof_miui_sec_done\n\n"
        '    const-string v3, "persist.sys.spoof.disable_secure_window"\n\n'
        "    invoke-static {v3, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_spoof_miui_sec_done\n\n"
        "    const/4 v0, 0x0\n\n"
        "    :cond_spoof_miui_sec_done\n"
        "    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;"
    )
    body = body.replace(anchor, repl, 1)
    return content[:idx] + body + content[end_idx:]


def process_miui_services_secure(miui_in: Path, miui_out: Path):
    print("\n" + "=" * 65)
    print(">>> [PHASE 1C] PATCHING MIUI-SERVICES.JAR (HYPEROS CAPTURE BYPASS)")
    print("=" * 65)

    ms_work = WORK_DIR / "miui_services_secure"
    if ms_work.exists():
        shutil.rmtree(ms_work)
    ms_work.mkdir(parents=True, exist_ok=True)

    unpacked = ms_work / "unpacked"
    with zipfile.ZipFile(miui_in, "r") as zf:
        zf.extractall(unpacked)

    c2_hash = sha256_file(unpacked / "classes2.dex")
    smali_c1 = ms_work / "smali_c1"
    disassemble_dex(unpacked / "classes.dex", smali_c1)

    wms_impl = smali_c1 / "smali/com/android/server/wm/WindowManagerServiceImpl.smali"
    print(f"[*] Patching {wms_impl.name} (notAllowCaptureDisplay, onSecureChangedListener)...")
    orig = wms_impl.read_text(encoding="utf-8")
    patched = patch_miui_wms_impl(orig)
    wms_impl.write_text(patched, encoding="utf-8")

    diff_txt = "".join(difflib.unified_diff(
        orig.splitlines(True), patched.splitlines(True),
        fromfile="a/com/android/server/wm/WindowManagerServiceImpl.smali",
        tofile="b/com/android/server/wm/WindowManagerServiceImpl.smali",
    ))

    assemble_smali(smali_c1, unpacked / "classes.dex")
    assert sha256_file(unpacked / "classes2.dex") == c2_hash, "classes2.dex mismatch!"

    tmp_out = ms_work / "miui-services.jar"
    repack_archive(unpacked, miui_in, tmp_out)
    miui_out.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(tmp_out, miui_out)
    print(f"[+] Patched miui-services.jar (SHA-256: {sha256_file(miui_out)})")

    diff_path = PATCHES_DIR / "miui_services_secure_hooks.diff"
    diff_path.write_text(diff_txt, encoding="utf-8")
    print(f"[+] Saved miui-services secure diff to {diff_path}")


def patch_other_personal_settings_xml(xml_content: str) -> str:
    if "device_spoof_pif_settings" in xml_content:
        return xml_content
    marker = 'android:key="special_feature_category">'
    idx = xml_content.find(marker)
    if idx == -1:
        idx = xml_content.find(">")
        marker = ">"
    insert_pos = idx + len(marker)
    entry = '\n        <com.android.settingslib.miuisettings.preference.Preference android:title="Spoofing &amp; integrity" android:key="device_spoof_pif_settings" android:summary="Manage device profiles, Play Integrity certification, and app spoofing" android:fragment="com.android.settings.spoof.SpoofSettingsFragment" settings:showRightArrow="true" />'
    return xml_content[:insert_pos] + entry + xml_content[insert_pos:]


def load_notif_fix_module():
    notif_script = BASE_DIR.parent / "cn-notif-fix/build_notif_fix.py"
    if not notif_script.is_file():
        raise FileNotFoundError(f"CN notification fix pipeline not found: {notif_script}")
    spec = importlib.util.spec_from_file_location("cn_notif_fix_build", str(notif_script))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def process_settings(include_spoof: bool = True, include_notif: bool = False, notif_mod=None):
    mode_label = " + ".join(
        ([ "SPOOF UI" ] if include_spoof else []) + ([ "CN NOTIF FIX UI" ] if include_notif else [])
    )
    print("\n" + "=" * 65)
    print(f">>> [PHASE 2] PATCHING SETTINGS.APK ({mode_label})")
    print("=" * 65)

    settings_work = WORK_DIR / "settings"
    if settings_work.exists():
        shutil.rmtree(settings_work)
    settings_work.mkdir(parents=True, exist_ok=True)

    decoded = settings_work / "decoded"
    print("\n[*] Decoding stock Settings.apk with apktool...")
    run_cmd(["apktool", "d", "-f", str(SETTINGS_APK), "-o", str(decoded)])

    if include_spoof:
        # 1. Inject device_spoof_pif_settings.xml
        print("[*] Injecting res/xml/device_spoof_pif_settings.xml...")
        os.makedirs(decoded / "res/xml", exist_ok=True)
        shutil.copy2(BASE_DIR / "res/xml/device_spoof_pif_settings.xml", decoded / "res/xml/device_spoof_pif_settings.xml")

        # 2. Patch res/xml/other_personal_settings.xml
        print("[*] Injecting Additional Settings entry into other_personal_settings.xml...")
        ops_xml_file = decoded / "res/xml/other_personal_settings.xml"
        orig_ops_xml = ops_xml_file.read_text(encoding="utf-8")
        patched_ops_xml = patch_other_personal_settings_xml(orig_ops_xml)
        ops_xml_file.write_text(patched_ops_xml, encoding="utf-8")

        diff_xml = "".join(difflib.unified_diff(
            orig_ops_xml.splitlines(True), patched_ops_xml.splitlines(True),
            fromfile="a/res/xml/other_personal_settings.xml",
            tofile="b/res/xml/other_personal_settings.xml"
        ))

        # 3. Inject smali_classes13 (SpoofSettingsFragment HyperOS Native)
        print("\n[*] Injecting smali_classes13 (SpoofSettingsFragment)...")
        smali_c13_root = decoded / "smali_classes13"
        os.makedirs(smali_c13_root / "com/android/settings/spoof", exist_ok=True)

        run_cmd([f"cp -r {BASE_DIR}/smali/com/android/settings/spoof/* {smali_c13_root}/com/android/settings/spoof/"], shell=True)

        # Sanitize any unicode escapes or invalid const/high16 literals
        print("[*] Sanitizing smali bytecode...")
        for root_dir, _, smali_files in os.walk(smali_c13_root):
            for s_file in smali_files:
                if s_file.endswith(".smali"):
                    fp = Path(root_dir) / s_file
                    txt = fp.read_text(encoding="utf-8")
                    changed = False
                    if r"\u002d" in txt:
                        txt = txt.replace(r"\u002d", "-")
                        changed = True
                    def fix_const_high16(m):
                        arg = m.group(2)
                        if arg.startswith("0x") or arg.startswith("-0x") or "x" in arg:
                            return m.group(0)
                        try:
                            val = int(arg)
                            return f"const/high16 {m.group(1)}, 0x{val:04x}0000"
                        except ValueError:
                            return m.group(0)
                    new_txt = re.sub(r"const/high16\s+([vp]\d+),\s*([^\s]+)", fix_const_high16, txt)
                    if new_txt != txt:
                        txt = new_txt
                        changed = True
                    if changed:
                        fp.write_text(txt, encoding="utf-8")

        settings_diff_path = PATCHES_DIR / "settings_xml.diff"
        settings_diff_path.write_text(diff_xml, encoding="utf-8")
        print(f"[+] Saved settings XML diff to {settings_diff_path}")

    if include_notif and notif_mod is not None:
        notif_diff = notif_mod.apply_notif_settings_to_decoded(decoded)
        notif_patches_dir = notif_mod.PATCHES_DIR
        notif_patches_dir.mkdir(parents=True, exist_ok=True)
        (notif_patches_dir / "settings_notiffix_xml.diff").write_text(notif_diff, encoding="utf-8")

    # 4. Recompile Settings.apk with apktool b --copy-original + zipalign
    unaligned_settings = settings_work / "Settings_unaligned.apk"
    out_settings = OUT_DIR / "Settings.apk"
    print(f"\n[*] Rebuilding & zipaligning Settings.apk with apktool b --copy-original to {out_settings}...")
    run_cmd(["apktool", "b", "--copy-original", str(decoded), "-o", str(unaligned_settings)])
    run_cmd(["zipalign", "-f", "-p", "4", str(unaligned_settings), str(out_settings)])
    print(f"[+] Successfully generated Settings.apk with original Xiaomi signature (Size: {out_settings.stat().st_size / 1024 / 1024:.2f} MB, SHA-256: {sha256_file(out_settings)})")


def generate_guide():
    guide_path = BASE_DIR / "SMALI_HOOKS_GUIDE.md"
    content = """# Native App Spoofing & Play Integrity Fix — Smali Hook Reference Guide

This reference guide documents all framework and Settings.apk modification points for manual auditing or porting across different ROM releases.

---

## 1. `framework.jar` Modifications

### Hook 1: Process Startup Interception (`ActivityThread.smali`)
- **Target File**: `android/app/ActivityThread.smali` (in `classes.dex`)
- **Target Method**: `handleBindApplication(Landroid/app/ActivityThread$AppBindData;)V`
- **Anchor**: Right after `iput-object vX, vY, Landroid/app/ActivityThread;->mBoundApplication:Landroid/app/ActivityThread$AppBindData;`
- **Insertion**:
```smali
    # --- Native Spoof Hook ---
    invoke-static {vX}, Landroid/security/spoof/NativeSpoofHook;->init(Ljava/lang/Object;)V
    # -------------------------
```
- **Rationale**: Executes on application cold boot before any application code, ContentProvider, or Activity can query device identifiers.

---

### Hook 2: Google Photos Feature Spoofing (`ApplicationPackageManager.smali`)
- **Target File**: `android/app/ApplicationPackageManager.smali` (in `classes.dex`)
- **Target Method**: `hasSystemFeature(Ljava/lang/String;I)Z`
- **Insertion**: Immediately after parameter declarations at method entry:
```smali
    # --- Native Spoof SystemFeature Hook ---
    invoke-static {p1, p2}, Landroid/security/spoof/NativeSpoofHook;->hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :cond_stock_has_feature
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    return v0
    :cond_stock_has_feature
    # ---------------------------------------
```
- **Rationale**: Returns `TRUE` for `com.google.android.feature.PIXEL_2016_EXPERIENCE` when queried by `com.google.android.apps.photos`, enabling unlimited original quality backup.

---

### Hook 3: Build & Build$VERSION Field Un-Finalization
- **Target Files**: `android/os/Build.smali` and `android/os/Build$VERSION.smali` (in `classes3.dex`)
- **Action**: Strip `final` access modifier and set static default to `null`:
  - `BRAND`, `BRAND_FOR_ATTESTATION`, `DEVICE`, `DEVICE_FOR_ATTESTATION`
  - `FINGERPRINT`, `HARDWARE`, `ID`, `MANUFACTURER`, `MANUFACTURER_FOR_ATTESTATION`
  - `MODEL`, `MODEL_FOR_ATTESTATION`, `PRODUCT`, `PRODUCT_FOR_ATTESTATION`, `TIME`
  - `RELEASE`, `SECURITY_PATCH`, `DEVICE_INITIAL_SDK_INT`
- **Rationale**: Allows `NativeSpoofHook` to dynamically mutate device properties per-process in memory without bytecode verification faults.

---

### Hook 4: KeyStore Attestation Interception (`AndroidKeyStoreSpi.smali`)
- **Target File**: `android/security/keystore2/AndroidKeyStoreSpi.smali` (in `classes3.dex`)
- **Target Method**: `engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;`
- **Insertion**: Before returning the leaf-and-CA certificate array:
```smali
    # --- Native Spoof KeyStore Intercept ---
    invoke-static {vX}, Landroid/security/spoof/NativeSpoofHook;->interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;
    move-result-object vX
    # ---------------------------------------
```
- **Rationale**: Detects `droidguard` in the stack trace and throws `UnsupportedOperationException`, forcing Google Play Services to fall back to Basic Attestation where certified Beta fingerprints pass `MEETS_DEVICE_INTEGRITY`.

---

### Hook 5: NativeSpoofHook Engine Payload
- **Target File**: Injected as `classes7.dex` into `framework.jar`.
- **Package**: `android.security.spoof.NativeSpoofHook`
- **Features**:
  - Independent Master Switches: `persist.sys.spoof.pif_master`, `persist.sys.spoof.custom_master`, `persist.sys.spoof.photos`
  - Selective app targeting: `persist.sys.spoof.pif_gms`, `persist.sys.spoof.pif_vending`, `persist.sys.spoof.pif_apps`
  - Dynamic PIF loader: `/data/system/pif.json` with hot-reload
  - Custom per-app device spoofing: `/data/system/custom_spoof.json`

---

## 2. `Settings.apk` Modifications

### Hook 1: Additional Settings Menu Entry (`OtherPersonalSettings.smali`)
- **Target File**: `com/android/settings/personal/OtherPersonalSettings.smali` (in `classes3.dex`)
- **Target Method**: `onCreate(Landroid/os/Bundle;)V`
- **Insertion**: Preceding `return-void`:
```smali
    # --- Inject Device Spoofing & Play Integrity Preference ---
    new-instance v0, Landroidx/preference/Preference;
    iget-object v1, p0, Lcom/android/settings/personal/OtherPersonalSettings;->mContext:Landroid/content/Context;
    invoke-direct {v0, v1}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V
    const-string v1, "device_spoof_pif_settings"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setKey(Ljava/lang/String;)V
    const-string v1, "Device Spoofing & Play Integrity"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V
    const-string v1, "Manage Play Integrity Fix, Google Photos unlimited backup, and custom app device models"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
    const-string v1, "com.android.settings.spoof.SpoofSettingsFragment"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setFragment(Ljava/lang/String;)V
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;
    move-result-object v1
    if-eqz v1, :cond_no_spoof_screen
    invoke-virtual {v1, v0}, Landroidx/preference/PreferenceGroup;->addPreference(Landroidx/preference/Preference;)Z
    :cond_no_spoof_screen
```

### Hook 2: Settings UI Payload (`classes13.dex`)
- **Target File**: Injected as `classes13.dex` into `Settings.apk`.
- **Contents**:
  - `com.android.settings.spoof.SpoofSettingsFragment`: Master switch toggles, PIF GMS/Play Store toggles, banking app picker dialog, `pif.json` importer, and custom per-app device model/brand manager.
  - `androidx.preference.Xd*`: Custom preference UI components.

---

## 3. `services.jar` Modifications (FLAG_SECURE Bypass)

### Hook 1: WindowState Security Interception (`WindowState.smali`)
- **Target File**: `com/android/server/wm/WindowState.smali` (in `classes4.dex`)
- **Target Method**: `isSecureLocked()Z`
- **Insertion**: Checks `persist.sys.spoof.disable_secure_window`:
```smali
    # --- Native Spoof Disable Secure Window Hook ---
    const-string v0, "persist.sys.spoof.disable_secure_window"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :cond_spoof_secure_continue
    const/4 v0, 0x0
    return v0
    :cond_spoof_secure_continue
    # -----------------------------------------------
```

### Hook 2: WindowManagerService Disable Secure Check (`WindowManagerService.smali`)
- **Target File**: `com/android/server/wm/WindowManagerService.smali` (in `classes4.dex`)
- **Target Method**: `getDisableSecureWindows()Z`
- **Insertion**: Checks `persist.sys.spoof.disable_secure_window`:
```smali
    # --- Native Spoof Disable Secure Window Hook ---
    const-string v0, "persist.sys.spoof.disable_secure_window"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :cond_spoof_wms_continue
    const/4 v0, 0x1
    return v0
    :cond_spoof_wms_continue
    # -----------------------------------------------
```
"""
    guide_path.write_text(content.strip() + "\n", encoding="utf-8")
    print(f"[+] Generated {guide_path}")


def parse_args():
    parser = argparse.ArgumentParser(
        description="Unified Native Spoof (PIF/FLAG_SECURE) & CN Notification Fix Build Pipeline"
    )
    parser.add_argument(
        "--mode",
        choices=["both", "spoof", "notif"],
        default="both",
        help="Components to build & deploy: 'both' (default), 'spoof' (PIF/FLAG_SECURE only), or 'notif' (CN notification fix only)",
    )
    parser.add_argument("--spoof-only", action="store_true", help="Alias for --mode spoof")
    parser.add_argument("--notif-only", action="store_true", help="Alias for --mode notif")
    parser.add_argument(
        "--input-dir",
        type=Path,
        help="Override stock input directory (framework.jar, services.jar, miui-services.jar, PowerKeeper.apk, Settings.apk)",
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        help="Override output directory for patched files (skips hos_4dash/hos4_dash deploy unless --deploy is passed)",
    )
    parser.add_argument("--no-deploy", action="store_true", help="Skip deploying outputs to hos_4dash/hos4_dash")
    parser.add_argument("--deploy", action="store_true", help="Force deploy to hos_4dash/hos4_dash even when --output-dir is set")
    parser.add_argument(
        "--export-module",
        action="store_true",
        help="Package patched outputs as a flashable KernelSU/APatch/Magisk module ZIP",
    )
    parser.add_argument("--pack-only", action="store_true", help="Package existing files in --output-dir (or out/) into module ZIP without rebuilding")
    parser.add_argument("--module-zip", type=Path, help="Output path for exported module ZIP (implies --export-module)")
    parser.add_argument("--module-id", default="hyperos_spoof_notiffix", help="Module ID in module.prop / kam.toml")
    parser.add_argument("--module-name", default="HyperOS CN Notification Fix & Native Spoof", help="Display name in module.prop / kam.toml")
    parser.add_argument("--module-version", default="v1.0.0", help="Module version string")
    parser.add_argument("--module-author", default="jefino9488", help="Module author string")
    args = parser.parse_args()
    if args.spoof_only and args.notif_only:
        parser.error("Cannot specify both --spoof-only and --notif-only")
    if args.spoof_only:
        args.mode = "spoof"
    elif args.notif_only:
        args.mode = "notif"
    if args.module_zip is not None or args.pack_only:
        args.export_module = True
    return args


def load_module_exporter():
    mod_path = BASE_DIR / "module_exporter.py"
    spec = importlib.util.spec_from_file_location("module_exporter", str(mod_path))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def main():
    global FRAMEWORK_JAR, SERVICES_JAR, SETTINGS_APK, OUT_DIR, PATCHES_DIR
    args = parse_args()
    include_spoof = args.mode in ("both", "spoof")
    include_notif = args.mode in ("both", "notif")

    if args.input_dir is not None:
        in_dir = args.input_dir.resolve()
        FRAMEWORK_JAR = in_dir / "framework.jar"
        SERVICES_JAR = in_dir / "services.jar"
        SETTINGS_APK = in_dir / "Settings.apk"
    if args.output_dir is not None:
        OUT_DIR = args.output_dir.resolve()
        PATCHES_DIR = OUT_DIR / "patches"

    do_deploy = not args.no_deploy and (args.output_dir is None or args.deploy) and not args.pack_only

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    if not args.pack_only:
        PATCHES_DIR.mkdir(parents=True, exist_ok=True)
        WORK_DIR.mkdir(parents=True, exist_ok=True)

    print("=" * 65)
    print(f"HYPEROS 4 ROM PATCH PIPELINE [MODE: {args.mode.upper()}]")
    print("=" * 65)
    if args.input_dir is not None:
        print(f"[*] Custom input dir : {args.input_dir.resolve()}")
    if args.output_dir is not None:
        print(f"[*] Custom output dir: {OUT_DIR}")

    notif_mod = None
    miui_services_patched_out = None
    if not args.pack_only:
        if include_spoof:
            process_framework()
            process_services()
            if args.output_dir is None:
                generate_guide()

        if include_notif:
            notif_mod = load_notif_fix_module()
            if args.input_dir is not None:
                in_dir = args.input_dir.resolve()
                notif_mod.MIUI_SERVICES_JAR = in_dir / "miui-services.jar"
                notif_mod.POWERKEEPER_APK = in_dir / "PowerKeeper.apk"
                notif_mod.SETTINGS_APK = in_dir / "Settings.apk"
                notif_mod.SETTINGS_EXPLICIT = True
            if args.output_dir is not None:
                notif_mod.OUT_DIR = OUT_DIR
                notif_mod.PATCHES_DIR = OUT_DIR / "patches"
            notif_mod.OUT_DIR.mkdir(parents=True, exist_ok=True)
            notif_mod.PATCHES_DIR.mkdir(parents=True, exist_ok=True)
            notif_mod.WORK_DIR.mkdir(parents=True, exist_ok=True)
            notif_mod.process_miui_services()
            notif_mod.process_powerkeeper()
            if args.output_dir is None:
                notif_mod.generate_guide()
            if notif_mod.WORK_DIR.exists():
                shutil.rmtree(notif_mod.WORK_DIR)
            miui_services_patched_out = notif_mod.OUT_DIR / "miui-services.jar"

        if include_spoof:
            # Layer HyperOS WindowManagerServiceImpl capture/secure-listener bypass onto miui-services.jar
            if miui_services_patched_out is not None and miui_services_patched_out.is_file():
                process_miui_services_secure(miui_services_patched_out, miui_services_patched_out)
            else:
                ms_src = (args.input_dir.resolve() / "miui-services.jar") if args.input_dir is not None else (BASE_DIR.parent / "cn-notif-fix/rom_targets/miui-services.jar")
                if ms_src.is_file():
                    miui_services_patched_out = OUT_DIR / "miui-services.jar"
                    process_miui_services_secure(ms_src, miui_services_patched_out)

        process_settings(include_spoof=include_spoof, include_notif=include_notif, notif_mod=notif_mod)

    native_so_src = BASE_DIR / "out/libnativespoof.so"
    if include_spoof and native_so_src.exists() and (OUT_DIR / "libnativespoof.so") != native_so_src:
        shutil.copy2(native_so_src, OUT_DIR / "libnativespoof.so")
        print(f"[+] Copied libnativespoof.so -> {OUT_DIR / 'libnativespoof.so'}")

    # Deploy to kitchen directories if present
    native_so = OUT_DIR / "libnativespoof.so"
    if do_deploy:
        for target_dir in [Path("/home/jefino9488/MIO-KITCHEN/hos_4dash"), Path("/home/jefino9488/MIO-KITCHEN/hos4_dash")]:
            if include_spoof:
                fw = target_dir / "system/system/framework/framework.jar"
                srv = target_dir / "system/system/framework/services.jar"
                lib_dst = target_dir / "system/system/lib64/libnativespoof.so"
                if fw.parent.exists():
                    shutil.copy2(OUT_DIR / "framework.jar", fw)
                    print(f"[+] Deployed to {fw}")
                if srv.parent.exists():
                    shutil.copy2(OUT_DIR / "services.jar", srv)
                    print(f"[+] Deployed to {srv}")
                if native_so.exists() and lib_dst.parent.exists():
                    shutil.copy2(native_so, lib_dst)
                    print(f"[+] Deployed to {lib_dst}")
                    fs_cfg = target_dir / "config/system_fs_config"
                    if fs_cfg.exists():
                        txt = fs_cfg.read_text(encoding="utf-8")
                        if "system/system/lib64/libnativespoof.so" not in txt:
                            fs_cfg.write_text(txt.rstrip("\n") + "\nsystem/system/lib64/libnativespoof.so 0 0 0644\n", encoding="utf-8")
                            print(f"[+] Added libnativespoof.so to {fs_cfg}")
                    fc_cfg = target_dir / "config/system_file_contexts"
                    if fc_cfg.exists():
                        txt = fc_cfg.read_text(encoding="utf-8")
                        additions = []
                        if "/system/lib64/libnativespoof\\.so" not in txt:
                            additions.append("/system/lib64/libnativespoof\\.so u:object_r:system_lib_file:s0")
                        if "/system/system/lib64/libnativespoof\\.so" not in txt:
                            additions.append("/system/system/lib64/libnativespoof\\.so u:object_r:system_lib_file:s0")
                        if additions:
                            fc_cfg.write_text(txt.rstrip("\n") + "\n" + "\n".join(additions) + "\n", encoding="utf-8")
                            print(f"[+] Added libnativespoof.so to {fc_cfg}")

            if include_notif and notif_mod is not None:
                ms_dst = target_dir / "system_ext/framework/miui-services.jar"
                pk_dst = target_dir / "system_ext/app/PowerKeeper/PowerKeeper.apk"
                if ms_dst.parent.exists():
                    shutil.copy2(notif_mod.OUT_DIR / "miui-services.jar", ms_dst)
                    print(f"[+] Deployed to {ms_dst}")
                if pk_dst.parent.exists():
                    shutil.copy2(notif_mod.OUT_DIR / "PowerKeeper.apk", pk_dst)
                    print(f"[+] Deployed to {pk_dst}")
                notif_mod.remove_stale_oat(target_dir)
            elif include_spoof and miui_services_patched_out is not None and miui_services_patched_out.is_file():
                ms_dst = target_dir / "system_ext/framework/miui-services.jar"
                if ms_dst.parent.exists():
                    shutil.copy2(miui_services_patched_out, ms_dst)
                    print(f"[+] Deployed to {ms_dst}")

            sett = target_dir / "system_ext/priv-app/Settings/Settings.apk"
            if sett.parent.exists():
                shutil.copy2(OUT_DIR / "Settings.apk", sett)
                print(f"[+] Deployed to {sett}")

    exported_zip = None
    if args.export_module:
        # When running in default --mode both without --output-dir, stage notif artifacts alongside spoof out/
        stage_dir = OUT_DIR
        if include_notif and notif_mod is not None and notif_mod.OUT_DIR != OUT_DIR:
            for extra in ("miui-services.jar", "PowerKeeper.apk"):
                src_extra = notif_mod.OUT_DIR / extra
                if src_extra.is_file():
                    shutil.copy2(src_extra, stage_dir / extra)
        mod_zip = args.module_zip.resolve() if args.module_zip is not None else (OUT_DIR / f"HyperOS_{args.mode}_module.zip")
        exporter = load_module_exporter()
        exported_zip = exporter.export_root_module(
            source_dir=stage_dir,
            output_zip=mod_zip,
            mode=args.mode,
            module_id=args.module_id,
            module_name=args.module_name,
            version=args.module_version,
            author=args.module_author,
            lib_fallback_dir=BASE_DIR / "out",
        )
        print(f"[+] Exported KernelSU/APatch/Magisk module: {exported_zip} ({exported_zip.stat().st_size / 1024 / 1024:.2f} MB)")

    # Clean temporary work directory
    if WORK_DIR.exists():
        shutil.rmtree(WORK_DIR)

    print("\n" + "=" * 65)
    print(f">>> PIPELINE EXECUTION COMPLETED 100% SUCCESSFULLY! [MODE: {args.mode}]")
    if not args.pack_only:
        if include_spoof:
            print(f">>> Patched framework.jar:     {OUT_DIR / 'framework.jar'}")
            print(f">>> Patched services.jar:      {OUT_DIR / 'services.jar'}")
        if include_notif and notif_mod is not None:
            print(f">>> Patched miui-services.jar: {notif_mod.OUT_DIR / 'miui-services.jar'}")
            print(f">>> Patched PowerKeeper.apk:   {notif_mod.OUT_DIR / 'PowerKeeper.apk'}")
        print(f">>> Patched Settings.apk:      {OUT_DIR / 'Settings.apk'}")
    if exported_zip is not None:
        print(f">>> Flashable Root Module:     {exported_zip}")
    print("=" * 65)


if __name__ == "__main__":
    main()
