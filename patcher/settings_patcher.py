#!/usr/bin/env python3
"""Settings.apk Patcher: Layers Spoof UI and/or CN Notification Fix UI in one apktool pass."""

from __future__ import annotations

import os
import re
import shutil
import xml.etree.ElementTree as ET
from pathlib import Path

from .common import make_diff, run_cmd, sanitize_smali_dir, sha256_file

_SECURE_WINDOW_PREF_RE = re.compile(
    r'\n[ \t]*<[^<]*android:key="persist\.sys\.spoof\.disable_secure_window"[^>]*/>[ \t]*\n?',
    re.DOTALL,
)


def filter_spoof_settings_xml(xml_content: str, include_flag_secure: bool) -> str:
    if include_flag_secure:
        if 'android:key="persist.sys.spoof.disable_secure_window"' not in xml_content:
            raise ValueError("device_spoof_pif_settings.xml is missing disable_secure_window preference")
        ET.fromstring(xml_content)
        return xml_content

    filtered, count = _SECURE_WINDOW_PREF_RE.subn("", xml_content)
    if count != 1:
        raise ValueError(
            f"Expected 1 disable_secure_window preference in device_spoof_pif_settings.xml, stripped {count}"
        )
    if "persist.sys.spoof.disable_secure_window" in filtered:
        raise ValueError("disable_secure_window reference still present after XML filtering")
    ET.fromstring(filtered)
    return filtered


def patch_other_personal_settings_xml(xml_content: str) -> str:
    if "device_spoof_pif_settings" in xml_content:
        return xml_content
    marker = 'android:key="special_feature_category">'
    idx = xml_content.find(marker)
    if idx == -1:
        idx = xml_content.find(">")
        marker = ">"
    insert_pos = idx + len(marker)
    entry = (
        '\n        <com.android.settingslib.miuisettings.preference.Preference '
        'android:title="Spoofing &amp; integrity" '
        'android:key="device_spoof_pif_settings" '
        'android:summary="Manage device profiles, Play Integrity certification, and app spoofing" '
        'android:fragment="com.android.settings.spoof.SpoofSettingsFragment" '
        'settings:showRightArrow="true" />'
    )
    return xml_content[:insert_pos] + entry + xml_content[insert_pos:]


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


def _next_smali_classes_dir(decoded: Path, pkg_rel: str) -> Path:
    for p in decoded.glob("smali*"):
        if (p / pkg_rel).exists():
            return p
    existing_nums = [1]
    for p in decoded.glob("smali_classes*"):
        suf = p.name.replace("smali_classes", "")
        if suf.isdigit():
            existing_nums.append(int(suf))
    return decoded / f"smali_classes{max(existing_nums) + 1}"


def patch_settings(
    settings_in: Path,
    settings_out: Path,
    spoof_dir: Path,
    notif_dir: Path,
    patches_dir: Path,
    work_dir: Path,
    include_spoof_ui: bool = True,
    include_notif_ui: bool = True,
    include_flag_secure: bool = True,
):
    labels = (
        [f"SPOOF UI (flag-secure={'ON' if include_flag_secure else 'OFF'})"] if include_spoof_ui else []
    ) + (["CN NOTIF FIX UI"] if include_notif_ui else [])
    if not labels:
        print("[i] Skipping Settings.apk (no UI features selected).")
        return

    print("\n" + "=" * 65)
    print(f">>> PATCHING SETTINGS.APK ({' + '.join(labels)})")
    print("=" * 65)

    settings_work = work_dir / "settings"
    if settings_work.exists():
        shutil.rmtree(settings_work)
    settings_work.mkdir(parents=True, exist_ok=True)

    decoded = settings_work / "decoded"
    print(f"[*] Decoding {settings_in} with apktool...")
    run_cmd(["apktool", "d", "-f", str(settings_in), "-o", str(decoded)])

    if include_spoof_ui:
        os.makedirs(decoded / "res/xml", exist_ok=True)
        spoof_xml_src = spoof_dir / "res/xml/device_spoof_pif_settings.xml"
        orig_spoof_xml = spoof_xml_src.read_text(encoding="utf-8")
        rendered_spoof_xml = filter_spoof_settings_xml(orig_spoof_xml, include_flag_secure=include_flag_secure)
        (decoded / "res/xml/device_spoof_pif_settings.xml").write_text(rendered_spoof_xml, encoding="utf-8")
        print(
            "[+] Injected res/xml/device_spoof_pif_settings.xml "
            f"(disable_secure_window toggle: {'INCLUDED' if include_flag_secure else 'OMITTED'})"
        )
        spoof_xml_diff = patches_dir / "settings_spoof_xml.diff"
        if rendered_spoof_xml != orig_spoof_xml:
            spoof_xml_diff.write_text(
                make_diff("res/xml/device_spoof_pif_settings.xml", orig_spoof_xml, rendered_spoof_xml),
                encoding="utf-8",
            )
        elif spoof_xml_diff.exists():
            spoof_xml_diff.unlink()

        ops_xml_file = decoded / "res/xml/other_personal_settings.xml"
        orig_ops = ops_xml_file.read_text(encoding="utf-8")
        patched_ops = patch_other_personal_settings_xml(orig_ops)
        ops_xml_file.write_text(patched_ops, encoding="utf-8")
        (patches_dir / "settings_xml.diff").write_text(
            make_diff("res/xml/other_personal_settings.xml", orig_ops, patched_ops),
            encoding="utf-8",
        )

        target_dex = _next_smali_classes_dir(decoded, "com/android/settings/spoof")
        spoof_smali_dst = target_dex / "com/android/settings/spoof"
        if spoof_smali_dst.exists():
            shutil.rmtree(spoof_smali_dst)
        spoof_smali_dst.mkdir(parents=True, exist_ok=True)
        for sf in sorted((spoof_dir / "smali/com/android/settings/spoof").glob("*.smali")):
            shutil.copy2(sf, spoof_smali_dst / sf.name)
        sanitize_smali_dir(target_dex)
        print(f"[+] Injected SpoofSettingsFragment into {target_dex.name}/com/android/settings/spoof")

    if include_notif_ui:
        os.makedirs(decoded / "res/xml", exist_ok=True)
        shutil.copy2(
            notif_dir / "res/xml/cn_notif_fix_settings.xml",
            decoded / "res/xml/cn_notif_fix_settings.xml",
        )
        print("[+] Injected res/xml/cn_notif_fix_settings.xml")

        nsb_xml = decoded / "res/xml/notification_status_bar_settings.xml"
        orig_nsb = nsb_xml.read_text(encoding="utf-8")
        patched_nsb = patch_notification_status_bar_xml(orig_nsb)
        nsb_xml.write_text(patched_nsb, encoding="utf-8")
        (patches_dir / "settings_notiffix_xml.diff").write_text(
            make_diff("res/xml/notification_status_bar_settings.xml", orig_nsb, patched_nsb),
            encoding="utf-8",
        )

        target_dex = _next_smali_classes_dir(decoded, "com/android/settings/notiffix")
        notif_smali_dst = target_dex / "com/android/settings/notiffix"
        if notif_smali_dst.exists():
            shutil.rmtree(notif_smali_dst)
        notif_smali_dst.mkdir(parents=True, exist_ok=True)
        for sf in sorted((notif_dir / "smali/com/android/settings/notiffix").glob("*.smali")):
            shutil.copy2(sf, notif_smali_dst / sf.name)
        print(f"[+] Injected NotifFixSettingsFragment into {target_dex.name}/com/android/settings/notiffix")

    unaligned = settings_work / "Settings_unaligned.apk"
    settings_out.parent.mkdir(parents=True, exist_ok=True)
    print(f"[*] Rebuilding & zipaligning Settings.apk -> {settings_out}...")
    run_cmd(["apktool", "b", "--copy-original", str(decoded), "-o", str(unaligned)])
    run_cmd(["zipalign", "-f", "-p", "4", str(unaligned), str(settings_out)])
    print(
        f"[+] Generated Settings.apk ({settings_out.stat().st_size / 1024 / 1024:.2f} MB, SHA-256: {sha256_file(settings_out)})"
    )
