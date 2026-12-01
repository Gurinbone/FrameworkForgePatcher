#!/usr/bin/env python3
"""Shared utilities for FrameworkForgePatcher (DEX/Smali/APK/Diff/Config ops)."""

from __future__ import annotations

import difflib
import hashlib
import os
import re
import shutil
import subprocess
import zipfile
from pathlib import Path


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


def make_diff(rel_path: str, orig: str, patched: str) -> str:
    return "".join(
        difflib.unified_diff(
            orig.splitlines(True),
            patched.splitlines(True),
            fromfile=f"a/{rel_path}",
            tofile=f"b/{rel_path}",
        )
    )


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


def inject_after_prologue(
    content: str,
    method_sig: str,
    hook_smali: str,
    desc: str,
    min_locals: int | None = None,
) -> str:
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
    if min_locals is not None and int(loc_m.group(1)) < min_locals:
        body = body[: loc_m.start(1)] + str(min_locals) + body[loc_m.end(1) :]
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
    out_archive.parent.mkdir(parents=True, exist_ok=True)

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


def sanitize_smali_dir(smali_root: Path):
    for root_dir, _, smali_files in os.walk(smali_root):
        for s_file in smali_files:
            if not s_file.endswith(".smali"):
                continue
            fp = Path(root_dir) / s_file
            txt = fp.read_text(encoding="utf-8")
            changed = False
            if r"\u002d" in txt:
                txt = txt.replace(r"\u002d", "-")
                changed = True

            def _fix_const_high16(m):
                arg = m.group(2)
                if arg.startswith(("0x", "-0x")) or "x" in arg:
                    return m.group(0)
                try:
                    return f"const/high16 {m.group(1)}, 0x{int(arg):04x}0000"
                except ValueError:
                    return m.group(0)

            new_txt = re.sub(r"const/high16\s+([vp]\d+),\s*([^\s]+)", _fix_const_high16, txt)
            if new_txt != txt:
                txt = new_txt
                changed = True
            if changed:
                fp.write_text(txt, encoding="utf-8")


def register_native_lib_fs_configs(target_dir: Path):
    fs_cfg = target_dir / "config/system_fs_config"
    if fs_cfg.exists():
        txt = fs_cfg.read_text(encoding="utf-8")
        if "system/system/lib64/libnativespoof.so" not in txt:
            fs_cfg.write_text(
                txt.rstrip("\n") + "\nsystem/system/lib64/libnativespoof.so 0 0 0644\n",
                encoding="utf-8",
            )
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


def _prune_fs_and_fc_configs(fs_cfg: Path, fc_cfg: Path, removed_rel_paths: list[str], fc_prefix_strip: str = ""):
    if not removed_rel_paths:
        return
    removed_set = set(removed_rel_paths)
    if fs_cfg.exists():
        kept = [
            ln
            for ln in fs_cfg.read_text(encoding="utf-8").splitlines(keepends=True)
            if ln.split(" ", 1)[0].strip() not in removed_set
        ]
        fs_cfg.write_text("".join(kept), encoding="utf-8")

    if fc_cfg.exists():
        fc_targets = set()
        for r in removed_rel_paths:
            fc_targets.add(f"/{r}".replace(".", r"\."))
            if fc_prefix_strip and r.startswith(fc_prefix_strip):
                stripped = r[len(fc_prefix_strip):]
                fc_targets.add(f"/{stripped}".replace(".", r"\."))
        kept_fc = [
            ln
            for ln in fc_cfg.read_text(encoding="utf-8").splitlines(keepends=True)
            if ln.split(" ", 1)[0].strip() not in fc_targets
        ]
        fc_cfg.write_text("".join(kept_fc), encoding="utf-8")


def remove_stale_oat(target_dir: Path, built_artifacts: set[str] | None = None):
    """Remove stale .odex/.vdex/.art for modified JARs/APKs and sync kitchen fs configs."""
    want_all = built_artifacts is None
    sys_candidates: list[str] = []
    sext_candidates: list[str] = []

    if want_all or "services.jar" in built_artifacts:
        sys_candidates.extend([
            "system/system/framework/oat/arm64/services.odex",
            "system/system/framework/oat/arm64/services.odex.fsv_meta",
            "system/system/framework/oat/arm64/services.vdex",
            "system/system/framework/oat/arm64/services.vdex.fsv_meta",
            "system/system/framework/oat/arm64/services.art",
            "system/system/framework/oat/arm64/services.art.fsv_meta",
        ])

    if want_all or "miui-services.jar" in built_artifacts:
        sext_candidates.extend([
            "system_ext/framework/oat/arm64/miui-services.odex",
            "system_ext/framework/oat/arm64/miui-services.odex.fsv_meta",
            "system_ext/framework/oat/arm64/miui-services.vdex",
            "system_ext/framework/oat/arm64/miui-services.vdex.fsv_meta",
            "system_ext/framework/oat/arm64/miui-services.art",
            "system_ext/framework/oat/arm64/miui-services.art.fsv_meta",
        ])

    if want_all or "PowerKeeper.apk" in built_artifacts:
        sext_candidates.extend([
            "system_ext/app/PowerKeeper/oat/arm64/PowerKeeper.odex",
            "system_ext/app/PowerKeeper/oat/arm64/PowerKeeper.vdex",
            "system_ext/app/PowerKeeper/oat/arm64",
            "system_ext/app/PowerKeeper/oat",
        ])

    if want_all or "Settings.apk" in built_artifacts:
        sext_candidates.extend([
            "system_ext/priv-app/Settings/oat/arm64/Settings.odex",
            "system_ext/priv-app/Settings/oat/arm64/Settings.vdex",
            "system_ext/priv-app/Settings/oat/arm64",
            "system_ext/priv-app/Settings/oat",
        ])

    def _delete_paths(candidates: list[str]) -> list[str]:
        removed = []
        for rel in candidates:
            p = target_dir / rel
            if p.is_file():
                p.unlink()
                removed.append(rel)
            elif p.is_dir():
                try:
                    p.rmdir()
                    removed.append(rel)
                except OSError:
                    pass
        return removed

    removed_sys = _delete_paths(sys_candidates)
    removed_sext = _delete_paths(sext_candidates)

    _prune_fs_and_fc_configs(
        target_dir / "config/system_fs_config",
        target_dir / "config/system_file_contexts",
        removed_sys,
        fc_prefix_strip="system/",
    )
    _prune_fs_and_fc_configs(
        target_dir / "config/system_ext_fs_config",
        target_dir / "config/system_ext_file_contexts",
        removed_sext,
    )

    total = len(removed_sys) + len(removed_sext)
    if total:
        print(f"[+] Cleaned stale oat entries from {target_dir.name}: {total}")
