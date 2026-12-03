#!/usr/bin/env python3
"""Native ROM integration patcher for TEESimulator-RS & Bootloader/Verified Boot Props.

Stages a zero-/data/adb `/system_ext` overlay containing:
- `teesim`: TEESimulator-RS daemon (`supervisor`, `daemon`, `inject`, `libTEESimulator.so`,
  patched `tee_classes.dex`, `libcertgen.so`), native inotify bridge `teesim_sync`
  (syncs `/data/system/keybox.xml` & `/data/system/pif.json` from Settings UI to
  `/data/system/teesim/` while locking permissions so `NativeSpoofHook` passes through),
  `init.teesim.rc`, default configs, and SELinux CIL/file_contexts.
- `boot-props`: standalone `resetprop`, `bootprops_spoof.sh`, `init.bootprops.rc`,
  `init.secureboot.rc` override, and SELinux CIL/file_contexts.
"""

from __future__ import annotations

import hashlib
import os
import shutil
import subprocess
from pathlib import Path

from .common import make_diff, sha256_file

# (rel_under_system_ext, uid, gid, mode_str, secontext, is_dir)
TEESIM_FS_ENTRIES: tuple[tuple[str, int, int, str, str, bool], ...] = (
    ("etc/teesim", 0, 0, "0755", "u:object_r:system_file:s0", True),
    ("etc/teesim/supervisor", 0, 2000, "0755", "u:object_r:teesim_exec:s0", False),
    ("etc/teesim/teesim_sync", 0, 2000, "0755", "u:object_r:teesim_exec:s0", False),
    ("etc/teesim/daemon", 0, 2000, "0755", "u:object_r:system_file:s0", False),
    ("etc/teesim/inject", 0, 2000, "0755", "u:object_r:system_file:s0", False),
    ("etc/teesim/tee_classes.dex", 0, 0, "0644", "u:object_r:system_file:s0", False),
    ("etc/teesim/keybox_fetch.dex", 0, 0, "0644", "u:object_r:system_file:s0", False),
    ("etc/teesim/default_target.txt", 0, 0, "0644", "u:object_r:system_file:s0", False),
    ("etc/teesim/default_security_patch.txt", 0, 0, "0644", "u:object_r:system_file:s0", False),
    ("lib64/libcertgen.so", 0, 0, "0644", "u:object_r:system_lib_file:s0", False),
    ("lib64/libTEESimulator.so", 0, 0, "0644", "u:object_r:system_lib_file:s0", False),
    ("etc/init/init.teesim.rc", 0, 0, "0644", "u:object_r:system_file:s0", False),
)

BOOTPROPS_FS_ENTRIES: tuple[tuple[str, int, int, str, str, bool], ...] = (
    ("bin/resetprop", 0, 2000, "0755", "u:object_r:system_file:s0", False),
    ("bin/bootprops_spoof.sh", 0, 2000, "0755", "u:object_r:bootprops_spoof_exec:s0", False),
    ("etc/init/init.bootprops.rc", 0, 0, "0644", "u:object_r:system_file:s0", False),
    ("etc/init/init.secureboot.rc", 0, 0, "0644", "u:object_r:system_file:s0", False),
)

SELINUX_MARKER_TEESIM = "=== FrameworkForge TEESimulator-RS ==="
SELINUX_MARKER_BOOTPROPS = "=== FrameworkForge BootProps ==="


def _is_readable_file(path: Path) -> bool:
    try:
        return path.is_file() and os.access(path, os.R_OK)
    except OSError:
        return False


def _find_stock_system_ext_file(
    rel_path: str,
    system_ext_in: Path | None,
    in_dir: Path,
    kitchen_dirs: list[Path] | None = None,
) -> Path | None:
    candidates: list[Path] = []
    if system_ext_in is not None:
        candidates.append(system_ext_in / rel_path)
    candidates.append(in_dir / "system_ext" / rel_path)
    candidates.append(in_dir / Path(rel_path).name)
    if kitchen_dirs:
        for kdir in kitchen_dirs:
            candidates.append(kdir / "system_ext" / rel_path)
    candidates.append(Path("/system_ext") / rel_path)

    for cand in candidates:
        if _is_readable_file(cand):
            return cand
    return None


def _merge_fragment(orig_text: str, fragment_text: str, marker: str) -> str:
    if marker in orig_text:
        return orig_text
    base = orig_text.rstrip("\n")
    frag = fragment_text.strip("\n")
    return f"{base}\n\n{frag}\n"


def _compute_sepolicy_sha256(cil_path: Path, system_ext_root: Path | None) -> str | None:
    mapping_dir = None
    for cand in [
        (system_ext_root / "etc/selinux/mapping") if system_ext_root else None,
        Path("/system_ext/etc/selinux/mapping"),
    ]:
        if cand is not None and cand.is_dir():
            mapping_dir = cand
            break
    if mapping_dir is None:
        return None

    vers = "31.0"
    vers_file = Path("/vendor/etc/selinux/plat_sepolicy_vers.txt")
    if _is_readable_file(vers_file):
        v = vers_file.read_text(encoding="utf-8", errors="ignore").strip()
        if v:
            vers = v

    parts = [cil_path]
    for name in (f"{vers}.cil", f"{vers}.compat.cil"):
        p = mapping_dir / name
        if _is_readable_file(p):
            parts.append(p)

    h = hashlib.sha256()
    for p in parts:
        h.update(p.read_bytes())
    return h.hexdigest() + "\n"


def verify_sepolicy_cil(cil_path: Path, system_ext_root: Path | None = None) -> bool:
    """Validate merged `system_ext_sepolicy.cil` using Android host `/system/bin/secilc` if available."""
    secilc = Path("/system/bin/secilc")
    if not (secilc.is_file() and os.access(secilc, os.X_OK)):
        print("[i] Skipping host secilc check (/system/bin/secilc not present on this host).")
        return False

    vers = "31.0"
    vers_file = Path("/vendor/etc/selinux/plat_sepolicy_vers.txt")
    if _is_readable_file(vers_file):
        v = vers_file.read_text(encoding="utf-8", errors="ignore").strip()
        if v:
            vers = v

    sext_base = system_ext_root if (system_ext_root and (system_ext_root / "etc/selinux/mapping").is_dir()) else Path("/system_ext")

    policy_inputs = [
        Path("/system/etc/selinux/plat_sepolicy.cil"),
        Path(f"/system/etc/selinux/mapping/{vers}.cil"),
        Path(f"/system/etc/selinux/mapping/{vers}.compat.cil"),
        cil_path,
        sext_base / f"etc/selinux/mapping/{vers}.cil",
        sext_base / f"etc/selinux/mapping/{vers}.compat.cil",
        Path("/product/etc/selinux/product_sepolicy.cil"),
        Path(f"/product/etc/selinux/mapping/{vers}.cil"),
        Path("/vendor/etc/selinux/vendor_sepolicy.cil"),
        Path("/vendor/etc/selinux/plat_pub_versioned.cil"),
    ]

    unreadable = [str(p) for p in policy_inputs if not _is_readable_file(p)]
    if unreadable:
        print(f"[i] Skipping host secilc check (cannot read {len(unreadable)} host CIL file(s) without root).")
        return False

    cmd = [str(secilc), "-m", "-M", "true", "-G", "-N", "-c", "30", *[str(p) for p in policy_inputs], "-o", "/dev/null", "-f", "/dev/null"]
    res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    if res.returncode != 0:
        print("[!] SELinux CIL verification FAILED via /system/bin/secilc:")
        if res.stdout.strip():
            print(res.stdout)
        if res.stderr.strip():
            print(res.stderr)
        raise RuntimeError(f"secilc exited with code {res.returncode} — refusing to emit broken SELinux policy")

    print(f"[+] SELinux CIL verified cleanly with /system/bin/secilc (plat_sepolicy_vers={vers})")
    return True


def stage_teesim_and_bootprops(
    teesim_dir: Path,
    in_dir: Path,
    out_dir: Path,
    patches_dir: Path,
    system_ext_in: Path | None = None,
    kitchen_dirs: list[Path] | None = None,
    enable_teesim: bool = True,
    enable_boot_props: bool = True,
    skip_secilc: bool = False,
) -> tuple[Path, bool]:
    """Stage `/system_ext` integration files, merge SELinux CIL/contexts, and verify with `secilc`.

    Returns `(sext_out, has_merged_selinux)`.
    """
    if not enable_teesim and not enable_boot_props:
        return out_dir / "system_ext", False

    print("\n" + "=" * 65)
    print(f">>> STAGING SYSTEM_EXT INTEGRATION (teesim={enable_teesim}, boot_props={enable_boot_props})")
    print("=" * 65)

    sext_out = out_dir / "system_ext"
    if sext_out.exists():
        shutil.rmtree(sext_out)
    sext_out.mkdir(parents=True, exist_ok=True)

    # 1. Stage TEESimulator-RS files
    if enable_teesim:
        teesim_map = [
            (teesim_dir / "prebuilt/supervisor", sext_out / "etc/teesim/supervisor", 0o755),
            (teesim_dir / "prebuilt/teesim_sync", sext_out / "etc/teesim/teesim_sync", 0o755),
            (teesim_dir / "scripts/daemon", sext_out / "etc/teesim/daemon", 0o755),
            (teesim_dir / "prebuilt/inject", sext_out / "etc/teesim/inject", 0o755),
            (teesim_dir / "prebuilt/tee_classes.dex", sext_out / "etc/teesim/tee_classes.dex", 0o644),
            (teesim_dir / "prebuilt/keybox_fetch.dex", sext_out / "etc/teesim/keybox_fetch.dex", 0o644),
            (teesim_dir / "config/default_target.txt", sext_out / "etc/teesim/default_target.txt", 0o644),
            (teesim_dir / "config/default_security_patch.txt", sext_out / "etc/teesim/default_security_patch.txt", 0o644),
            (teesim_dir / "prebuilt/libcertgen.so", sext_out / "lib64/libcertgen.so", 0o644),
            (teesim_dir / "prebuilt/libTEESimulator.so", sext_out / "lib64/libTEESimulator.so", 0o644),
            (teesim_dir / "init/init.teesim.rc", sext_out / "etc/init/init.teesim.rc", 0o644),
        ]
        for src, dst, mode in teesim_map:
            if not src.is_file():
                raise FileNotFoundError(f"Missing TEESimulator asset: {src}")
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, dst)
            os.chmod(dst, mode)
        print(
            f"[+] Staged TEESimulator-RS stack (tee_classes.dex SHA-256: "
            f"{sha256_file(sext_out / 'etc/teesim/tee_classes.dex')[:16]}...)"
        )

    # 2. Stage Bootloader / Verified Boot Props files
    if enable_boot_props:
        bp_map = [
            (teesim_dir / "prebuilt/resetprop", sext_out / "bin/resetprop", 0o755),
            (teesim_dir / "scripts/bootprops_spoof.sh", sext_out / "bin/bootprops_spoof.sh", 0o755),
            (teesim_dir / "init/init.bootprops.rc", sext_out / "etc/init/init.bootprops.rc", 0o644),
            (teesim_dir / "init/init.secureboot.rc", sext_out / "etc/init/init.secureboot.rc", 0o644),
        ]
        for src, dst, mode in bp_map:
            if not src.is_file():
                raise FileNotFoundError(f"Missing BootProps asset: {src}")
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, dst)
            os.chmod(dst, mode)

        orig_sb = _find_stock_system_ext_file("etc/init/init.secureboot.rc", system_ext_in, in_dir, kitchen_dirs)
        if orig_sb is not None:
            orig_sb_txt = orig_sb.read_text(encoding="utf-8", errors="ignore")
            new_sb_txt = (sext_out / "etc/init/init.secureboot.rc").read_text(encoding="utf-8")
            (patches_dir / "init_secureboot.diff").write_text(
                make_diff("system_ext/etc/init/init.secureboot.rc", orig_sb_txt, new_sb_txt),
                encoding="utf-8",
            )
        print("[+] Staged Bootloader / Verified Boot Props stack (resetprop + bootprops_spoof.sh + init RCs)")

    # 3. Merge SELinux file_contexts & sepolicy.cil
    selinux_out = sext_out / "etc/selinux"
    selinux_out.mkdir(parents=True, exist_ok=True)

    fc_fragments: list[tuple[str, str, str]] = []
    cil_fragments: list[tuple[str, str, str]] = []
    if enable_teesim:
        fc_fragments.append(("teesim", SELINUX_MARKER_TEESIM, (teesim_dir / "selinux/teesim_file_contexts").read_text(encoding="utf-8")))
        cil_fragments.append(("teesim", SELINUX_MARKER_TEESIM, (teesim_dir / "selinux/teesim_sepolicy.cil").read_text(encoding="utf-8")))
    if enable_boot_props:
        fc_fragments.append(("bootprops", SELINUX_MARKER_BOOTPROPS, (teesim_dir / "selinux/bootprops_file_contexts").read_text(encoding="utf-8")))
        cil_fragments.append(("bootprops", SELINUX_MARKER_BOOTPROPS, (teesim_dir / "selinux/bootprops_sepolicy.cil").read_text(encoding="utf-8")))

    orig_fc = _find_stock_system_ext_file("etc/selinux/system_ext_file_contexts", system_ext_in, in_dir, kitchen_dirs)
    orig_cil = _find_stock_system_ext_file("etc/selinux/system_ext_sepolicy.cil", system_ext_in, in_dir, kitchen_dirs)

    has_merged_selinux = False
    if orig_fc is not None and orig_cil is not None:
        orig_fc_txt = orig_fc.read_text(encoding="utf-8")
        patched_fc = orig_fc_txt
        for _, marker, frag in fc_fragments:
            patched_fc = _merge_fragment(patched_fc, frag, marker)
        (selinux_out / "system_ext_file_contexts").write_text(patched_fc, encoding="utf-8")
        (patches_dir / "system_ext_file_contexts.diff").write_text(
            make_diff("system_ext/etc/selinux/system_ext_file_contexts", orig_fc_txt, patched_fc),
            encoding="utf-8",
        )

        orig_cil_txt = orig_cil.read_text(encoding="utf-8")
        patched_cil = orig_cil_txt
        for _, marker, frag in cil_fragments:
            patched_cil = _merge_fragment(patched_cil, frag, marker)
        out_cil = selinux_out / "system_ext_sepolicy.cil"
        out_cil.write_text(patched_cil, encoding="utf-8")
        (patches_dir / "system_ext_sepolicy.diff").write_text(
            make_diff("system_ext/etc/selinux/system_ext_sepolicy.cil", orig_cil_txt, patched_cil),
            encoding="utf-8",
        )

        sext_src_root = orig_cil.parent.parent.parent
        new_sha = _compute_sepolicy_sha256(out_cil, sext_src_root)
        if new_sha:
            (selinux_out / "system_ext_sepolicy_and_mapping.sha256").write_text(new_sha, encoding="utf-8")

        has_merged_selinux = True
        print(f"[+] Merged SELinux policy from {orig_cil.parent}")

        if not skip_secilc:
            verify_sepolicy_cil(out_cil, sext_src_root)
    else:
        print("[!] Stock system_ext SELinux files not found; writing per-feature CIL/file_contexts fragments.")
        for fkey, _, frag in fc_fragments:
            (selinux_out / f"{fkey}_file_contexts.fragment").write_text(frag.strip() + "\n", encoding="utf-8")
        for fkey, _, frag in cil_fragments:
            (selinux_out / f"{fkey}_sepolicy.cil.fragment").write_text(frag.strip() + "\n", encoding="utf-8")

    print(f"[+] Staged native /system_ext overlay -> {sext_out}")
    return sext_out, has_merged_selinux


def deploy_teesim_to_kitchen(
    out_dir: Path,
    target_dir: Path,
    teesim_dir: Path,
    enable_teesim: bool,
    enable_boot_props: bool,
):
    """Deploy staged `/system_ext` files to a ROM kitchen and register fs_config & file_contexts."""
    sext_src = out_dir / "system_ext"
    sext_dst = target_dir / "system_ext"
    if not sext_src.is_dir() or not sext_dst.is_dir():
        return

    entries = list(TEESIM_FS_ENTRIES if enable_teesim else ()) + list(BOOTPROPS_FS_ENTRIES if enable_boot_props else ())
    copied = 0
    for rel, _, _, mode_str, _, is_dir in entries:
        src = sext_src / rel
        dst = sext_dst / rel
        if is_dir:
            dst.mkdir(parents=True, exist_ok=True)
        elif src.is_file():
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, dst)
            os.chmod(dst, int(mode_str, 8))
            copied += 1

    if enable_teesim:
        # Symlink /system_ext/etc/teesim/libTEESimulator.so -> /system_ext/lib64/libTEESimulator.so
        # so keystore2's Bionic linker permits dlopen() via /system_ext/lib64
        lib_link = sext_dst / "etc/teesim/libTEESimulator.so"
        lib_link.parent.mkdir(parents=True, exist_ok=True)
        if lib_link.exists() or lib_link.is_symlink():
            lib_link.unlink()
        os.symlink("/system_ext/lib64/libTEESimulator.so", lib_link)

    # Merge SELinux directly into kitchen's own system_ext/etc/selinux files so we never overwrite
    # kitchen-specific edits from another ROM source.
    k_fc = sext_dst / "etc/selinux/system_ext_file_contexts"
    k_cil = sext_dst / "etc/selinux/system_ext_sepolicy.cil"
    if k_fc.is_file() and k_cil.is_file():
        fc_txt = k_fc.read_text(encoding="utf-8")
        cil_txt = k_cil.read_text(encoding="utf-8")
        if enable_teesim:
            fc_txt = _merge_fragment(fc_txt, (teesim_dir / "selinux/teesim_file_contexts").read_text(encoding="utf-8"), SELINUX_MARKER_TEESIM)
            cil_txt = _merge_fragment(cil_txt, (teesim_dir / "selinux/teesim_sepolicy.cil").read_text(encoding="utf-8"), SELINUX_MARKER_TEESIM)
        if enable_boot_props:
            fc_txt = _merge_fragment(fc_txt, (teesim_dir / "selinux/bootprops_file_contexts").read_text(encoding="utf-8"), SELINUX_MARKER_BOOTPROPS)
            cil_txt = _merge_fragment(cil_txt, (teesim_dir / "selinux/bootprops_sepolicy.cil").read_text(encoding="utf-8"), SELINUX_MARKER_BOOTPROPS)
        k_fc.write_text(fc_txt, encoding="utf-8")
        k_cil.write_text(cil_txt, encoding="utf-8")
        new_sha = _compute_sepolicy_sha256(k_cil, sext_dst)
        if new_sha:
            (sext_dst / "etc/selinux/system_ext_sepolicy_and_mapping.sha256").write_text(new_sha, encoding="utf-8")
        print(f"[+] Updated kitchen SELinux policy in {sext_dst / 'etc/selinux'}")

    # Register added files in kitchen config/system_ext_fs_config & config/system_ext_file_contexts
    fs_cfg = target_dir / "config/system_ext_fs_config"
    if fs_cfg.is_file():
        txt = fs_cfg.read_text(encoding="utf-8")
        existing_keys = {ln.split(" ", 1)[0].strip() for ln in txt.splitlines() if ln.strip()}
        add_fs = []
        for rel, uid, gid, mode_str, _, _ in entries:
            key = f"system_ext/{rel}"
            if key not in existing_keys:
                add_fs.append(f"{key} {uid} {gid} {mode_str}")
        if enable_teesim:
            link_key = "system_ext/etc/teesim/libTEESimulator.so"
            if link_key not in existing_keys:
                add_fs.append(f"{link_key} 0 0 0644 /system_ext/lib64/libTEESimulator.so")
        if add_fs:
            fs_cfg.write_text(txt.rstrip("\n") + "\n" + "\n".join(add_fs) + "\n", encoding="utf-8")
            print(f"[+] Registered {len(add_fs)} entries in {fs_cfg}")

    fc_cfg = target_dir / "config/system_ext_file_contexts"
    if fc_cfg.is_file():
        txt = fc_cfg.read_text(encoding="utf-8")
        existing_fc = {ln.split(" ", 1)[0].strip() for ln in txt.splitlines() if ln.strip()}
        add_fc = []
        for rel, _, _, _, secontext, _ in entries:
            escaped = f"/system_ext/{rel}".replace(".", r"\.")
            if escaped not in existing_fc:
                add_fc.append(f"{escaped} {secontext}")
        if enable_teesim:
            link_fc = r"/system_ext/etc/teesim/libTEESimulator\.so"
            if link_fc not in existing_fc:
                add_fc.append(f"{link_fc} u:object_r:system_file:s0")
        if add_fc:
            fc_cfg.write_text(txt.rstrip("\n") + "\n" + "\n".join(add_fc) + "\n", encoding="utf-8")
            print(f"[+] Registered {len(add_fc)} entries in {fc_cfg}")

    print(f"[+] Deployed {copied} TEESimulator/BootProps files to {sext_dst}")
