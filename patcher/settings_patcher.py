#!/usr/bin/env python3
"""Settings.apk Patcher: Layers Spoof UI and/or CN Notification Fix UI in one apktool pass."""

from __future__ import annotations

import os
import re
import shutil
import struct
import xml.etree.ElementTree as ET
import zipfile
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


_XML_PROLOG_SKIP_RE = re.compile(
    r"^(?:\ufeff)?(?:\s+|<\?[\s\S]*?\?>|<!--[\s\S]*?-->|<!DOCTYPE[\s\S]*?>)*"
)
_XML_OPEN_TAG_RE = re.compile(r"<([A-Za-z_][\w.:-]*)([^<>]*?)(\s*/?)>", re.DOTALL)
_RES_AUTO_NS_RE = re.compile(
    r'xmlns:([A-Za-z_][\w.-]*)\s*=\s*(["\'])http://schemas\.android\.com/apk/res-auto\2'
)
_ANY_XMLNS_PREFIX_RE = re.compile(r"xmlns:([A-Za-z_][\w.-]*)\s*=")
_SPECIAL_CAT_OPEN_RE = re.compile(
    r'<PreferenceCategory\b[^>]*\bandroid:key=(["\'])special_feature_category\1[^>]*(?<!/)>',
    re.DOTALL,
)
_INVALID_ATTR_REF_RE = re.compile(
    r'(?<=[>"])\?((?:[A-Za-z0-9_.]+:)?(?:color|dimen|drawable|string|bool|integer|style|array|fraction|plurals)/[A-Za-z0-9_.]+)(?=[<"])'
)
_APKTOOL_DUMMY_REF_RE = re.compile(
    r'([@?])android:([a-zA-Z0-9_]+)/APKTOOL_DUMMY(?:VAL)?_0x([0-9a-fA-F]{8})\b'
)
_DUMMY_DECL_TEMPLATES: dict[str, str] = {
    "string": '    <string name="{name}">{name}</string>',
    "bool": '    <bool name="{name}">false</bool>',
    "integer": '    <integer name="{name}">0</integer>',
    "color": '    <color name="{name}">#00000000</color>',
    "dimen": '    <dimen name="{name}">0dp</dimen>',
    "id": '    <item type="id" name="{name}" />',
    "drawable": '    <drawable name="{name}">#00000000</drawable>',
    "style": '    <style name="{name}" />',
    "array": '    <array name="{name}" />',
    "plurals": '    <plurals name="{name}"><item quantity="other">{name}</item></plurals>',
    "attr": '    <attr name="{name}" format="reference|string|color|dimension|boolean|integer|float" />',
}


def sanitize_decoded_resources(decoded: Path) -> dict[str, dict]:
    """Sanitize A17 decoded resources for aapt2 compatibility across ROM bases.

    1. Normalize invalid `?<non-attr>/` refs (e.g. HyperOS Global A17 staged
       `?android:color/system_*`) to `@...`.
    2. Temporarily map unresolved `@android:<type>/APKTOOL_DUMMY_0x...` framework
       IDs to unique local placeholders so `aapt2 link` succeeds even without the
       target ROM's exact `framework-res.apk`; `restore_dummy_resource_ids()` then
       restores the exact original binary `0x01xxxxxx` IDs in-place.
    """
    res_dir = decoded / "res"
    if not res_dir.is_dir():
        return {}
    total_attr_fixed = 0
    attr_files = 0
    dummy_specs: dict[str, dict] = {}
    total_dummy_refs = 0

    for xml_file in sorted(res_dir.rglob("*.xml")):
        orig = xml_file.read_text(encoding="utf-8", errors="ignore")
        if "?" not in orig and "APKTOOL_DUMMY" not in orig:
            continue
        updated = orig
        updated, attr_count = _INVALID_ATTR_REF_RE.subn(r"@\1", updated)
        if attr_count:
            total_attr_fixed += attr_count
            attr_files += 1

        if "APKTOOL_DUMMY" in updated:
            rel_res = xml_file.relative_to(decoded).as_posix()
            is_values = xml_file.parent.name == "values" or xml_file.parent.name.startswith("values-")
            apk_target = "resources.arsc" if is_values else rel_res

            def _sub_dummy(m: re.Match[str]) -> str:
                nonlocal total_dummy_refs
                prefix, rtype, hex_id = m.group(1), m.group(2), m.group(3).lower()
                if rtype not in _DUMMY_DECL_TEMPLATES:
                    raise ValueError(
                        f"Unsupported APKTOOL_DUMMY resource type '{rtype}' (0x{hex_id}) in {rel_res}; "
                        "place the target ROM's framework-res.apk into rom_targets/ to decode it natively"
                    )
                pname = f"__ffp_dummy_{hex_id}"
                orig_dtype = 0x02 if prefix == "?" else 0x01
                spec = dummy_specs.setdefault(
                    pname,
                    {
                        "type": rtype,
                        "orig_id": int(hex_id, 16),
                        "orig_dtype": orig_dtype,
                        "temp_dtype": 0x02 if rtype == "attr" else 0x01,
                        "files": set(),
                    },
                )
                spec["files"].add(apk_target)
                total_dummy_refs += 1
                temp_prefix = "?" if rtype == "attr" else "@"
                return f"{temp_prefix}{rtype}/{pname}"

            updated = _APKTOOL_DUMMY_REF_RE.sub(_sub_dummy, updated)

        if updated != orig:
            xml_file.write_text(updated, encoding="utf-8")

    if total_attr_fixed:
        print(
            f"[+] Sanitized {total_attr_fixed} invalid ?<non-attr>/ resource ref(s) across "
            f"{attr_files} XML file(s) for aapt2 compatibility"
        )
    if dummy_specs:
        values_dir = res_dir / "values"
        values_dir.mkdir(parents=True, exist_ok=True)
        decls = [
            _DUMMY_DECL_TEMPLATES[spec["type"]].format(name=pname)
            for pname, spec in sorted(dummy_specs.items())
        ]
        placeholder_xml = (
            '<?xml version="1.0" encoding="utf-8"?>\n'
            "<resources>\n"
            + "\n".join(decls)
            + "\n</resources>\n"
        )
        (values_dir / "ffp_dummy_placeholders.xml").write_text(placeholder_xml, encoding="utf-8")
        ids_str = ", ".join(f"0x{s['orig_id']:08x}" for s in dummy_specs.values())
        print(
            f"[+] Staged {len(dummy_specs)} placeholder(s) for {total_dummy_refs} unresolved "
            f"framework resource ref(s) ({ids_str}); exact binary IDs will be restored after aapt2 link"
        )
    return dummy_specs


def restore_dummy_resource_ids(apk_path: Path, dummy_specs: dict[str, dict]) -> int:
    """Restore exact original framework resource IDs in compiled binary XML / resources.arsc."""
    if not dummy_specs:
        return 0

    dump_out = run_cmd(["aapt2", "dump", "resources", str(apk_path)])
    temp_ids: dict[str, int] = {}
    for m in re.finditer(
        r"resource 0x([0-9a-fA-F]{8}) [a-zA-Z0-9_]+/(__ffp_dummy_[0-9a-fA-F]{8})\b",
        dump_out,
    ):
        temp_ids[m.group(2)] = int(m.group(1), 16)

    missing = [p for p in dummy_specs if p not in temp_ids]
    if missing:
        raise RuntimeError(f"Could not resolve compiled placeholder ID(s) in {apk_path.name}: {', '.join(missing)}")

    target_entries: dict[str, list[tuple[str, bytes, bytes]]] = {}
    for pname, spec in dummy_specs.items():
        old_val = struct.pack("<HBBI", 8, 0, spec["temp_dtype"], temp_ids[pname])
        new_val = struct.pack("<HBBI", 8, 0, spec["orig_dtype"], spec["orig_id"])
        for entry_name in spec["files"]:
            target_entries.setdefault(entry_name, []).append((pname, old_val, new_val))

    tmp_apk = apk_path.with_suffix(".restored.apk")
    restored_counts: dict[str, int] = {p: 0 for p in dummy_specs}
    with zipfile.ZipFile(apk_path, "r") as zin, zipfile.ZipFile(tmp_apk, "w") as zout:
        for info in zin.infolist():
            data = zin.read(info.filename)
            if info.filename in target_entries:
                for pname, old_val, new_val in target_entries[info.filename]:
                    cnt = data.count(old_val)
                    if cnt:
                        data = data.replace(old_val, new_val)
                        restored_counts[pname] += cnt
            new_info = zipfile.ZipInfo(info.filename, date_time=info.date_time)
            new_info.compress_type = info.compress_type
            new_info.external_attr = info.external_attr
            zout.writestr(new_info, data, compress_type=info.compress_type)

    unrestored = [p for p, cnt in restored_counts.items() if cnt == 0]
    if unrestored:
        tmp_apk.unlink(missing_ok=True)
        raise RuntimeError(f"Failed to restore binary Res_value for placeholder(s): {', '.join(unrestored)}")

    tmp_apk.replace(apk_path)
    total = sum(restored_counts.values())
    print(f"[+] Restored {total} exact original framework resource ID(s) in compiled {apk_path.name}")
    return total


def _find_root_open_tag(xml_content: str) -> re.Match[str]:
    prolog_m = _XML_PROLOG_SKIP_RE.match(xml_content)
    start = prolog_m.end() if prolog_m else 0
    root_m = _XML_OPEN_TAG_RE.match(xml_content, start)
    if not root_m:
        raise ValueError("Could not locate XML root element opening tag")
    if root_m.group(3).strip() == "/":
        raise ValueError(f"Root element <{root_m.group(1)} ... /> is self-closing and cannot host children")
    return root_m


def _ensure_res_auto_prefix(xml_content: str) -> tuple[str, str]:
    root_m = _find_root_open_tag(xml_content)
    root_attrs = root_m.group(2)
    ns_m = _RES_AUTO_NS_RE.search(root_attrs)
    if ns_m:
        return xml_content, ns_m.group(1)

    used_prefixes = set(_ANY_XMLNS_PREFIX_RE.findall(root_attrs))
    chosen = next((cand for cand in ("app", "settings", "resauto") if cand not in used_prefixes), None)
    if chosen is None:
        idx = 1
        while f"ffp{idx}" in used_prefixes:
            idx += 1
        chosen = f"ffp{idx}"

    insert_at = root_m.end(2)
    decl = f' xmlns:{chosen}="http://schemas.android.com/apk/res-auto"'
    updated = xml_content[:insert_at] + decl + xml_content[insert_at:]
    return updated, chosen


def _find_element_end_by_key(xml_content: str, key: str) -> int | None:
    tag_re = re.compile(
        rf'<([A-Za-z_][\w.:-]*)\b[^>]*\bandroid:key=(["\']){re.escape(key)}\2[^>]*>',
        re.DOTALL,
    )
    m = tag_re.search(xml_content)
    if not m:
        return None
    if m.group(0).rstrip().endswith("/>"):
        return m.end()
    close_tag = f"</{m.group(1)}>"
    close_idx = xml_content.find(close_tag, m.end())
    if close_idx == -1:
        raise ValueError(f"Could not find closing {close_tag} for android:key=\"{key}\"")
    return close_idx + len(close_tag)


def patch_other_personal_settings_xml(xml_content: str) -> str:
    if "device_spoof_pif_settings" in xml_content:
        return xml_content
    xml_content, res_auto_prefix = _ensure_res_auto_prefix(xml_content)
    cat_m = _SPECIAL_CAT_OPEN_RE.search(xml_content)
    if cat_m:
        insert_pos = cat_m.end()
    else:
        insert_pos = _find_root_open_tag(xml_content).end()
    entry = (
        '\n        <com.android.settingslib.miuisettings.preference.Preference '
        'android:title="Spoofing &amp; integrity" '
        'android:key="device_spoof_pif_settings" '
        'android:summary="Manage device profiles, Play Integrity certification, and app spoofing" '
        'android:fragment="com.android.settings.spoof.SpoofSettingsFragment" '
        f'{res_auto_prefix}:showRightArrow="true" />'
    )
    patched = xml_content[:insert_pos] + entry + xml_content[insert_pos:]
    ET.fromstring(patched)
    return patched


def patch_notification_status_bar_xml(xml_content: str) -> str:
    if "cn_notif_fix_settings" in xml_content:
        return xml_content
    insert_pos = None
    for anchor_key in ("ai_notification_settings", "notification_style_settings", "notification_managing"):
        insert_pos = _find_element_end_by_key(xml_content, anchor_key)
        if insert_pos is not None:
            break
    if insert_pos is None:
        insert_pos = _find_root_open_tag(xml_content).end()
    entry = (
        '\n        <Preference android:title="CN notification fix" '
        'android:key="cn_notif_fix_settings" '
        'android:summary="Keep GMS/FCM push active and bypass CN background restrictions" '
        'android:fragment="com.android.settings.notiffix.NotifFixSettingsFragment" />'
    )
    patched = xml_content[:insert_pos] + entry + xml_content[insert_pos:]
    ET.fromstring(patched)
    return patched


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

    fw_args: list[str] = []
    target_fw_res = settings_in.parent / "framework-res.apk"
    if target_fw_res.is_file():
        fw_dir = settings_work / "fw"
        fw_dir.mkdir(parents=True, exist_ok=True)
        print(f"[*] Installing target ROM framework-res.apk into isolated apktool dir...")
        run_cmd(["apktool", "if", str(target_fw_res), "-p", str(fw_dir)])
        fw_args = ["-p", str(fw_dir)]

    decoded = settings_work / "decoded"
    print(f"[*] Decoding {settings_in} with apktool...")
    run_cmd(["apktool", "d", "-f", *fw_args, str(settings_in), "-o", str(decoded)])
    dummy_specs = sanitize_decoded_resources(decoded)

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
    run_cmd(["apktool", "b", "--copy-original", *fw_args, str(decoded), "-o", str(unaligned)])
    if dummy_specs:
        restore_dummy_resource_ids(unaligned, dummy_specs)
    run_cmd(["zipalign", "-f", "-p", "4", str(unaligned), str(settings_out)])
    print(
        f"[+] Generated Settings.apk ({settings_out.stat().st_size / 1024 / 1024:.2f} MB, SHA-256: {sha256_file(settings_out)})"
    )
