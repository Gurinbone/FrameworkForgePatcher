#!/usr/bin/env python3
"""Spoofing (PIF, Google Photos, Per-App Device Spoof) & Complete FLAG_SECURE Bypass Patcher."""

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
    next_dex_name,
    repack_archive,
    sha256_file,
)


# ==========================================
# PIF / SPOOF HOOKS
# ==========================================


def patch_activity_thread(content: str) -> str:
    if "NativeSpoofHook;->init" in content:
        return content
    pattern = re.compile(
        r"(iput-object\s+([vp]\d+),\s*([vp]\d+),\s*Landroid/app/ActivityThread;->mBoundApplication:Landroid/app/ActivityThread\$AppBindData;)"
    )
    m = pattern.search(content)
    if not m:
        raise ValueError("Could not find mBoundApplication assignment anchor in ActivityThread.smali")

    reg = m.group(2)
    hook = (
        f"\n\n    # --- Native Spoof Hook ---\n"
        f"    invoke-static {{{reg}}}, Landroid/security/spoof/NativeSpoofHook;->init(Ljava/lang/Object;)V\n"
        f"    # -------------------------"
    )
    return content[: m.end()] + hook + content[m.end() :]


def patch_application_package_manager(content: str) -> str:
    if "NativeSpoofHook;->hasSystemFeature" in content:
        return content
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
    return inject_after_prologue(
        content,
        ".method public whitelist hasSystemFeature(Ljava/lang/String;I)Z",
        hook,
        "ApplicationPackageManager.hasSystemFeature",
        min_locals=1,
    )


def patch_build_fields(content: str) -> str:
    fields = [
        "BRAND",
        "BRAND_FOR_ATTESTATION",
        "DEVICE",
        "DEVICE_FOR_ATTESTATION",
        "FINGERPRINT",
        "HARDWARE",
        "ID",
        "MANUFACTURER",
        "MANUFACTURER_FOR_ATTESTATION",
        "MODEL",
        "MODEL_FOR_ATTESTATION",
        "PRODUCT",
        "PRODUCT_FOR_ATTESTATION",
        "TAGS",
        "TYPE",
        "USER",
    ]
    patched = content
    for f in fields:
        patched = re.sub(
            rf"(\.field public static(?: [a-z\-]+)*) final(.*? {f}:Ljava/lang/String;)",
            r"\1\2 = null",
            patched,
        )
    return re.sub(r"(\.field public static(?: [a-z\-]+)*) final(.*? TIME:J)", r"\1\2", patched)


def patch_build_version_fields(content: str) -> str:
    fields = [
        "RELEASE",
        "RELEASE_OR_CODENAME",
        "RELEASE_OR_PREVIEW_DISPLAY",
        "SECURITY_PATCH",
        "DEVICE_INITIAL_SDK_INT",
        "INCREMENTAL",
    ]
    patched = content
    for f in fields:
        patched = re.sub(
            rf"(\.field public static(?: [a-z\-]+)*) final(.*? {f}:[^\s]+)",
            r"\1\2",
            patched,
        )
    return patched


def patch_system_properties(content: str) -> str:
    p1 = re.compile(
        r"(\.method public static(?: [a-z\-]+)* get\(Ljava/lang/String;\)Ljava/lang/String;[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0\}, Landroid/os/SystemProperties;->native_get)"
    )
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
    content = content[: m1.start(2)] + hook1 + content[m1.start(2) :]

    p2 = re.compile(
        r"(\.method public static(?: [a-z\-]+)* get\(Ljava/lang/String;Ljava/lang/String;\)Ljava/lang/String;[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get)"
    )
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
    content = content[: m2.start(2)] + hook2 + content[m2.start(2) :]

    p3 = re.compile(
        r"(\.method public static(?: [a-z\-]+)* getInt\(Ljava/lang/String;I\)I[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get_int)"
    )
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
    content = content[: m3.start(2)] + hook3 + content[m3.start(2) :]

    p4 = re.compile(
        r"(\.method public static(?: [a-z\-]+)* getBoolean\(Ljava/lang/String;Z\)Z[\s\S]*?\.annotation[\s\S]*?\.end annotation\s+)([\s\S]*?invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get_boolean)"
    )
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
    return content[: m4.start(2)] + hook4 + content[m4.start(2) :]


def patch_keystore_spi(content: str) -> str:
    sig = "engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;"
    idx = content.find(sig)
    if idx == -1:
        raise ValueError("Could not find engineGetCertificateChain in AndroidKeyStoreSpi.smali")

    end_idx = content.find(".end method", idx)
    method_chunk = content[idx:end_idx]
    if "NativeSpoofHook;->interceptCertificateChain" in method_chunk:
        return content

    ret_pattern = re.compile(r"(aput-object\s+[vp]\d+,\s*([vp]\d+),\s*[vp]\d+)\s+return-object\s+\2")
    m = ret_pattern.search(method_chunk)
    if not m:
        ret_matches = list(re.finditer(r"return-object\s+([vp]\d+)", method_chunk))
        if len(ret_matches) < 2:
            raise ValueError("Could not identify return-object anchor in engineGetCertificateChain")
        target_ret = ret_matches[-2]
        reg = target_ret.group(1)
        hook = (
            f"invoke-static {{{reg}}}, Landroid/security/spoof/NativeSpoofHook;->interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;\n"
            f"    move-result-object {reg}\n    "
        )
        new_chunk = method_chunk[: target_ret.start()] + hook + method_chunk[target_ret.start() :]
    else:
        aput_stmt = m.group(1)
        reg = m.group(2)
        hook = (
            f"{aput_stmt}\n"
            f"    invoke-static {{{reg}}}, Landroid/security/spoof/NativeSpoofHook;->interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;\n"
            f"    move-result-object {reg}\n"
            f"    return-object {reg}"
        )
        new_chunk = method_chunk[: m.start()] + hook + method_chunk[m.end() :]

    return content[:idx] + new_chunk + content[end_idx:]


def patch_keystore_security_level(content: str) -> str:
    """Hook KeyStoreSecurityLevel.generateKey() to sign hardware attestation leaf certs via KeyboxVault."""
    m_sig = re.search(
        r"^\.method public(?: [a-z0-9\-]+)* generateKey\(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I\[B\)Landroid/system/keystore2/KeyMetadata;\s*$",
        content,
        re.MULTILINE,
    )
    if not m_sig:
        raise ValueError("generateKey() not found in KeyStoreSecurityLevel.smali")
    m_start = m_sig.start()
    m_end = content.find(".end method", m_start)
    if m_end == -1:
        raise ValueError(".end method not found for KeyStoreSecurityLevel.generateKey()")

    body = content[m_start:m_end]
    if "NativeSpoofHook;->onAfterGenerateKey" in body:
        return content

    retry_anchor = "    invoke-direct {p0, v0}, Landroid/security/KeyStoreSecurityLevel;->retryBusyException(Landroid/security/CheckedRemoteRequest;)Ljava/lang/Object;"
    ret_anchor = "    return-object p1"
    r_pos = body.find(retry_anchor)
    ret_pos = body.rfind(ret_anchor)
    if r_pos == -1 or ret_pos == -1 or ret_pos <= r_pos:
        raise ValueError("Expected retryBusyException / return-object p1 anchors not found in KeyStoreSecurityLevel.generateKey()")

    body = (
        body[:r_pos]
        + "    :try_start_kbv_gen\n"
        + retry_anchor
        + "\n    :try_end_kbv_gen\n"
        + "    .catch Landroid/security/KeyStoreException; {:try_start_kbv_gen .. :try_end_kbv_gen} :catch_kbv_gen\n"
        + body[r_pos + len(retry_anchor) : ret_pos]
        + "\n    # --- In-Framework KeyboxVault Attestation Hook ---\n"
        + "    move-object v0, p1\n"
        + "    invoke-static {v1, v2, v3, v4, v0}, Landroid/security/spoof/NativeSpoofHook;->onAfterGenerateKey(Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;Landroid/system/keystore2/KeyMetadata;)Landroid/system/keystore2/KeyMetadata;\n"
        + "    move-result-object p1\n"
        + "    # -------------------------------------------------\n\n"
        + ret_anchor
        + "\n\n    :catch_kbv_gen\n"
        + "    move-exception v0\n"
        + "    invoke-static/range {v0 .. v6}, Landroid/security/spoof/NativeSpoofHook;->onGenerateKeyFailed(Landroid/security/KeyStoreException;Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;\n"
        + "    move-result-object p1\n"
        + "    return-object p1\n"
        + body[ret_pos + len(ret_anchor) :]
    )
    return content[:m_start] + body + content[m_end:]


def patch_keystore2(content: str) -> str:
    """Hook KeyStore2.getKeyEntry() as Vault chain-cache backup."""
    m_sig = re.search(
        r"^\.method public(?: [a-z0-9\-]+)* getKeyEntry\(Landroid/system/keystore2/KeyDescriptor;\)Landroid/system/keystore2/KeyEntryResponse;\s*$",
        content,
        re.MULTILINE,
    )
    if not m_sig:
        raise ValueError("getKeyEntry() not found in KeyStore2.smali")
    m_start = m_sig.start()
    m_end = content.find(".end method", m_start)
    if m_end == -1:
        raise ValueError(".end method not found for KeyStore2.getKeyEntry()")

    body = content[m_start:m_end]
    if "NativeSpoofHook;->onAfterGetKeyEntry" in body:
        return content

    ret_matches = list(re.finditer(r"^[ \t]*return-object ([vp]\d+)\s*$", body, re.MULTILINE))
    if not ret_matches:
        raise ValueError("return-object anchor not found in KeyStore2.getKeyEntry()")
    last_ret = ret_matches[-1]
    ret_reg = last_ret.group(1)

    hook = (
        "\n    # --- In-Framework KeyboxVault Cache Hook ---\n"
        f"    invoke-static {{p1, {ret_reg}}}, Landroid/security/spoof/NativeSpoofHook;->onAfterGetKeyEntry(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyEntryResponse;)Landroid/system/keystore2/KeyEntryResponse;\n"
        f"    move-result-object {ret_reg}\n"
        "    # -------------------------------------------\n\n"
    )
    body = body[: last_ret.start()] + hook + body[last_ret.start() :]
    return content[:m_start] + body + content[m_end:]


def patch_ams_keybox_vault(content: str) -> str:
    """Hook ActivityManagerService.onTransact() ('_KBV' = 0x5f4b4256) and finishBooting() for KeyboxVaultService."""
    # 1. Hook onTransact(int, Parcel, Parcel, int)Z
    ot_sig = ".method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z"
    ot_start = content.find(ot_sig)
    if ot_start == -1:
        raise ValueError("onTransact() not found in ActivityManagerService.smali")
    ot_end = content.find(".end method", ot_start)
    ot_body = content[ot_start:ot_end]

    if "KeyboxVaultService;->handleTransact" not in ot_body:
        ot_hook = (
            "\n    # --- KeyboxVault Binder IPC Hook ('_KBV' = 0x5f4b4256) ---\n"
            "    const v0, 0x5f4b4256\n"
            "    if-ne p1, v0, :cond_skip_kbv\n"
            "    move-object/from16 v0, p0\n"
            "    move-object/from16 v1, p2\n"
            "    move-object/from16 v2, p3\n"
            "    invoke-static {v0, v1, v2}, Lcom/android/server/spoof/KeyboxVaultService;->handleTransact(Lcom/android/server/am/ActivityManagerService;Landroid/os/Parcel;Landroid/os/Parcel;)Z\n"
            "    move-result v0\n"
            "    return v0\n"
            "    :cond_skip_kbv\n"
            "    # ---------------------------------------------------------\n"
        )
        content = inject_after_prologue(
            content,
            ot_sig,
            ot_hook,
            "ActivityManagerService.onTransact",
            min_locals=3,
        )

    # 2. Hook finishBooting()V right before final traceEnd() -> return-void
    m_fb = re.search(r"^\.method(?: [a-z0-9\-]+)* finishBooting\(\)V\s*$", content, re.MULTILINE)
    if not m_fb:
        raise ValueError("finishBooting() not found in ActivityManagerService.smali")
    fb_start = m_fb.start()
    fb_end = content.find(".end method", fb_start)
    fb_body = content[fb_start:fb_end]

    if "KeyboxVaultService;->onBootCompleted" not in fb_body:
        trace_matches = list(
            re.finditer(
                r"^[ \t]*invoke-virtual \{[vp]\d+\}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd\(\)V\s*$",
                fb_body,
                re.MULTILINE,
            )
        )
        if not trace_matches:
            raise ValueError("traceEnd() anchor not found in ActivityManagerService.finishBooting()")
        t_pos = trace_matches[-1].start()
        fb_hook = (
            "\n    # --- KeyboxVault Boot & Daily Scheduler Hook ---\n"
            "    invoke-static {p0}, Lcom/android/server/spoof/KeyboxVaultService;->onBootCompleted(Lcom/android/server/am/ActivityManagerService;)V\n"
            "    # -----------------------------------------------\n\n"
        )
        fb_body = fb_body[:t_pos] + fb_hook + fb_body[t_pos:]
        content = content[:fb_start] + fb_body + content[fb_end:]

    return content


# ==========================================
# FLAG_SECURE & CAPTURE BYPASS HOOKS
# ==========================================


def patch_disable_secure_param(
    content: str,
    method_sig: str,
    param_reg: str,
    override_val: str,
    label_tag: str,
    desc: str,
) -> str:
    hook = (
        "\n    # --- Native Spoof Disable Secure Window Override ---\n"
        '    const-string v0, "persist.sys.spoof.disable_secure_window"\n\n'
        "    const/4 v1, 0x1\n\n"
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        f"    if-eqz v0, :cond_{label_tag}\n\n"
        f"    const/4 {param_reg}, {override_val}\n\n"
        f"    :cond_{label_tag}\n"
        "    # -------------------------------------------------\n"
    )
    return inject_after_prologue(content, method_sig, hook, desc, min_locals=2)


def patch_clear_secure_bit_param(
    content: str,
    method_sig: str,
    param_reg: str,
    label_tag: str,
    desc: str,
) -> str:
    hook = (
        "\n    # --- Native Spoof Strip SurfaceControl.SECURE (0x80) Bit ---\n"
        '    const-string v0, "persist.sys.spoof.disable_secure_window"\n\n'
        "    const/4 v1, 0x1\n\n"
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        f"    if-eqz v0, :cond_{label_tag}\n\n"
        f"    and-int/lit16 {param_reg}, {param_reg}, -0x81\n\n"
        f"    :cond_{label_tag}\n"
        "    # -----------------------------------------------------------\n"
    )
    return inject_after_prologue(content, method_sig, hook, desc, min_locals=2)


def patch_window_state(content: str) -> str:
    hook_ws = """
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
    return inject_after_prologue(content, ".method isSecureLocked()Z", hook_ws, "WindowState.isSecureLocked", min_locals=2)


def patch_window_manager_service(content: str) -> str:
    hook_wms = """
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
    return inject_after_prologue(content, ".method getDisableSecureWindows()Z", hook_wms, "WindowManagerService.getDisableSecureWindows", min_locals=2)


def patch_miui_wms_impl(content: str) -> str:
    hook_cap = (
        "\n    # --- Native Spoof Disable Secure Capture Bypass ---\n"
        '    const-string v0, "persist.sys.spoof.disable_secure_window"\n\n'
        "    const/4 v1, 0x1\n\n"
        "    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_spoof_miui_cap_continue\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n\n"
        "    :cond_spoof_miui_cap_continue\n"
        "    # --------------------------------------------------\n"
    )
    content = inject_after_prologue(
        content,
        ".method public notAllowCaptureDisplay(Lcom/android/server/wm/RootWindowContainer;I)Z",
        hook_cap,
        "WindowManagerServiceImpl.notAllowCaptureDisplay",
        min_locals=2,
    )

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
        "    invoke-static {v3, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_spoof_miui_sec_done\n\n"
        "    const/4 v0, 0x0\n\n"
        "    :cond_spoof_miui_sec_done\n"
        "    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;"
    )
    body = body.replace(anchor, repl, 1)
    return content[:idx] + body + content[end_idx:]


# ==========================================
# STAGE RUNNERS
# ==========================================


def _patch_sc_builder(content: str) -> str:
    patched = patch_disable_secure_param(
        content,
        ".method public greylist-max-o setSecure(Z)Landroid/view/SurfaceControl$Builder;",
        "p1",
        "0x0",
        "SurfaceControl_Builder_setSecure",
        "SurfaceControl$Builder.setSecure",
    )
    return patch_clear_secure_bit_param(
        patched,
        ".method public greylist-max-o setFlags(I)Landroid/view/SurfaceControl$Builder;",
        "p1",
        "SurfaceControl_Builder_setFlags",
        "SurfaceControl$Builder.setFlags",
    )


def _apply_dex_tasks(
    unpacked: Path,
    work_root: Path,
    tasks: list[tuple[str, object]],
    diffs: list[str],
) -> set[str]:
    dex_map = map_classes_to_dex(unpacked, [rel for rel, _ in tasks])
    grouped: dict[str, list[tuple[str, object]]] = {}
    for rel, fn in tasks:
        grouped.setdefault(dex_map[rel], []).append((rel, fn))

    touched: set[str] = set()
    for dex_path in list_dex_files(unpacked):
        dex_name = dex_path.name
        if dex_name not in grouped:
            continue
        dex_tasks = grouped[dex_name]
        names = ", ".join(Path(rel).stem for rel, _ in dex_tasks)
        print(f"\n[*] Disassembling {dex_name} ({names})...")
        smali_dir = work_root / f"smali_{dex_path.stem}"
        disassemble_dex(dex_path, smali_dir)

        for rel, fn in dex_tasks:
            fp = smali_dir / "smali" / rel
            print(f"[*] Patching {dex_name}/{fp.name}...")
            orig = fp.read_text(encoding="utf-8")
            patched = fn(orig)
            fp.write_text(patched, encoding="utf-8")
            diffs.append(make_diff(rel, orig, patched))

        assemble_smali(smali_dir, dex_path)
        print(f"[+] Patched {dex_name}: {sha256_file(dex_path)}")
        touched.add(dex_name)
    return touched


def patch_framework(
    fw_in: Path,
    fw_out: Path,
    spoof_dir: Path,
    patches_dir: Path,
    work_dir: Path,
    enable_pif: bool = True,
    enable_flag_secure: bool = True,
):
    print("\n" + "=" * 65)
    print(f">>> PATCHING FRAMEWORK.JAR (pif={enable_pif}, flag_secure={enable_flag_secure})")
    print("=" * 65)

    fw_work = work_dir / "framework"
    if fw_work.exists():
        shutil.rmtree(fw_work)
    fw_work.mkdir(parents=True, exist_ok=True)

    unpacked = fw_work / "unpacked"
    with zipfile.ZipFile(fw_in, "r") as zf:
        zf.extractall(unpacked)

    stock_hashes = {}
    for d in list_dex_files(unpacked):
        stock_hashes[d.name] = sha256_file(d)
        print(f"[*] Stock {d.name}: {stock_hashes[d.name]}")

    tasks: list[tuple[str, object]] = []
    if enable_pif:
        tasks.extend([
            ("android/app/ActivityThread.smali", patch_activity_thread),
            ("android/app/ApplicationPackageManager.smali", patch_application_package_manager),
            ("android/os/Build.smali", patch_build_fields),
            ("android/os/Build$VERSION.smali", patch_build_version_fields),
            ("android/security/keystore2/AndroidKeyStoreSpi.smali", patch_keystore_spi),
            ("android/security/KeyStoreSecurityLevel.smali", patch_keystore_security_level),
            ("android/security/KeyStore2.smali", patch_keystore2),
            ("android/os/SystemProperties.smali", patch_system_properties),
        ])

    if enable_flag_secure:
        tasks.extend([
            (
                "android/view/SurfaceView.smali",
                lambda s: patch_disable_secure_param(
                    s,
                    ".method public whitelist setSecure(Z)V",
                    "p1",
                    "0x0",
                    "SurfaceView_setSecure",
                    "SurfaceView.setSecure",
                ),
            ),
            (
                "android/view/SurfaceControl$Transaction.smali",
                lambda s: patch_disable_secure_param(
                    s,
                    ".method public greylist-max-o setSecure(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;",
                    "p2",
                    "0x0",
                    "SurfaceControl_Transaction_setSecure",
                    "SurfaceControl$Transaction.setSecure",
                ),
            ),
            ("android/view/SurfaceControl$Builder.smali", _patch_sc_builder),
            (
                "android/window/ScreenCaptureInternal$CaptureArgs$Builder.smali",
                lambda s: patch_disable_secure_param(
                    s,
                    ".method public blacklist setSecureContentPolicy(I)Landroid/window/ScreenCaptureInternal$CaptureArgs$Builder;",
                    "p1",
                    "0x1",
                    "ScreenCaptureInternal_setSecureContentPolicy",
                    "ScreenCaptureInternal.setSecureContentPolicy",
                ),
            ),
            (
                "android/window/ScreenCapture$ScreenCaptureParams$Builder.smali",
                lambda s: patch_disable_secure_param(
                    s,
                    ".method public blacklist setSecureContentPolicy(I)Landroid/window/ScreenCapture$ScreenCaptureParams$Builder;",
                    "p1",
                    "0x1",
                    "ScreenCaptureParams_setSecureContentPolicy",
                    "ScreenCaptureParams.setSecureContentPolicy",
                ),
            ),
        ])

    diffs: list[str] = []
    touched = _apply_dex_tasks(unpacked, fw_work, tasks, diffs) if tasks else set()

    injected_dex: str | None = None
    if enable_pif:
        payload_dex = spoof_dir / "bin/classes.dex"
        if not payload_dex.is_file():
            raise RuntimeError(f"NativeSpoofHook classes.dex not found at {payload_dex}")
        if b"Lcom/android/settings/" in payload_dex.read_bytes():
            raise RuntimeError(
                f"{payload_dex} must ONLY contain android/security/spoof/* classes "
                "(found com/android/settings/*, which breaks Settings.apk via BootClassLoader!)"
            )
        injected_dex = next_dex_name(unpacked, existing_marker_class="Landroid/security/spoof/NativeSpoofHook;")
        shutil.copyfile(payload_dex, unpacked / injected_dex)
        print(f"[+] Injected {injected_dex}: {sha256_file(unpacked / injected_dex)}")

    untouched = [d for d in stock_hashes if d not in touched and d != injected_dex]
    print("\n[*] Verifying untouched framework DEX splits...")
    for u in untouched:
        curr = sha256_file(unpacked / u)
        assert curr == stock_hashes[u], f"Hash mismatch on untouched {u}!"
        print(f"    [OK] {u} untouched: {curr}")

    print(f"\n[*] Packaging patched framework.jar -> {fw_out}...")
    repack_archive(unpacked, fw_in, fw_out)
    print(f"[+] Generated framework.jar (SHA-256: {sha256_file(fw_out)})")

    diff_path = patches_dir / "framework_hooks.diff"
    diff_path.write_text("".join(diffs), encoding="utf-8")
    print(f"[+] Saved framework diff to {diff_path}")


def _patch_window_state_all(content: str) -> str:
    patched = patch_window_state(content)
    return patch_disable_secure_param(
        patched, ".method setSecureLocked(Z)V", "p1", "0x0", "spoof_ws_set_sec", "WindowState.setSecureLocked"
    )


def _patch_wms_all(content: str) -> str:
    patched = patch_window_manager_service(content)
    return patch_disable_secure_param(
        patched,
        ".method getCaptureArgs(ILandroid/window/ScreenCaptureInternal$CaptureArgs;I)Landroid/window/ScreenCaptureInternal$LayerCaptureArgs;",
        "p3",
        "0x0",
        "spoof_wms_cap_err",
        "WindowManagerService.getCaptureArgs",
    )


def patch_services(
    srv_in: Path,
    srv_out: Path,
    patches_dir: Path,
    work_dir: Path,
    enable_flag_secure: bool = True,
    enable_keybox_vault: bool = False,
    spoof_dir: Path | None = None,
):
    print("\n" + "=" * 65)
    print(f">>> PATCHING SERVICES.JAR (keybox_vault={enable_keybox_vault}, flag_secure={enable_flag_secure})")
    print("=" * 65)

    srv_work = work_dir / "services"
    if srv_work.exists():
        shutil.rmtree(srv_work)
    srv_work.mkdir(parents=True, exist_ok=True)

    unpacked = srv_work / "unpacked"
    with zipfile.ZipFile(srv_in, "r") as zf:
        zf.extractall(unpacked)

    stock_hashes = {}
    for d in list_dex_files(unpacked):
        stock_hashes[d.name] = sha256_file(d)
        print(f"[*] Stock services {d.name}: {stock_hashes[d.name]}")

    tasks: list[tuple[str, object]] = []
    if enable_keybox_vault:
        if spoof_dir is None:
            raise RuntimeError("spoof_dir is required when enable_keybox_vault=True")
        tasks.append(("com/android/server/am/ActivityManagerService.smali", patch_ams_keybox_vault))
    if enable_flag_secure:
        tasks.extend([
            ("com/android/server/wm/WindowState.smali", _patch_window_state_all),
            ("com/android/server/wm/WindowManagerService.smali", _patch_wms_all),
        ])

    diffs: list[str] = []
    touched = _apply_dex_tasks(unpacked, srv_work, tasks, diffs) if tasks else set()

    injected_dex: str | None = None
    if enable_keybox_vault:
        assert spoof_dir is not None
        vault_dex = spoof_dir / "bin/services_keybox_vault.dex"
        if not vault_dex.is_file():
            raise RuntimeError(f"KeyboxVaultService DEX not found at {vault_dex}")
        vault_bytes = vault_dex.read_bytes()
        if b"Lcom/android/settings/" in vault_bytes:
            raise RuntimeError(f"{vault_dex} must ONLY contain com/android/server/spoof/* classes!")
        if b"Lcom/android/server/spoof/KeyboxVaultService;" not in vault_bytes:
            raise RuntimeError(f"{vault_dex} is missing KeyboxVaultService!")
        injected_dex = next_dex_name(unpacked, existing_marker_class="Lcom/android/server/spoof/KeyboxVaultService;")
        shutil.copyfile(vault_dex, unpacked / injected_dex)
        print(f"[+] Injected services {injected_dex}: {sha256_file(unpacked / injected_dex)}")

    untouched = [d for d in stock_hashes if d not in touched and d != injected_dex]
    print("\n[*] Verifying untouched services DEX splits...")
    for u in untouched:
        curr = sha256_file(unpacked / u)
        assert curr == stock_hashes[u], f"Hash mismatch on untouched {u} in services.jar!"
        print(f"    [OK] {u} untouched: {curr}")

    repack_archive(unpacked, srv_in, srv_out)
    print(f"[+] Generated services.jar (SHA-256: {sha256_file(srv_out)})")

    diff_path = patches_dir / "services_hooks.diff"
    diff_path.write_text("".join(diffs), encoding="utf-8")
    print(f"[+] Saved services diff to {diff_path}")


def patch_miui_services_secure(miui_in: Path, miui_out: Path, patches_dir: Path, work_dir: Path):
    print("\n" + "=" * 65)
    print(">>> PATCHING MIUI-SERVICES.JAR (HYPEROS CAPTURE BYPASS)")
    print("=" * 65)

    ms_work = work_dir / "miui_services_secure"
    if ms_work.exists():
        shutil.rmtree(ms_work)
    ms_work.mkdir(parents=True, exist_ok=True)

    unpacked = ms_work / "unpacked"
    with zipfile.ZipFile(miui_in, "r") as zf:
        zf.extractall(unpacked)

    stock_hashes = {d.name: sha256_file(d) for d in list_dex_files(unpacked)}
    diffs: list[str] = []
    touched = _apply_dex_tasks(
        unpacked,
        ms_work,
        [("com/android/server/wm/WindowManagerServiceImpl.smali", patch_miui_wms_impl)],
        diffs,
    )

    for u in [d for d in stock_hashes if d not in touched]:
        assert sha256_file(unpacked / u) == stock_hashes[u], f"Untouched {u} mismatch in miui-services.jar!"

    tmp_out = ms_work / "miui-services.jar"
    repack_archive(unpacked, miui_in, tmp_out)
    miui_out.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(tmp_out, miui_out)
    print(f"[+] Generated miui-services.jar (SHA-256: {sha256_file(miui_out)})")

    diff_path = patches_dir / "miui_services_secure_hooks.diff"
    diff_path.write_text("".join(diffs), encoding="utf-8")
    print(f"[+] Saved miui-services secure diff to {diff_path}")
