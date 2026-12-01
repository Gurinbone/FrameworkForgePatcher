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
    ("etc/teesim/libTEESimulator.so", 0, 0, "0644", "u:object_r:system_lib_file:s0", False),
    ("etc/teesim/tee_classes.dex", 0, 0, "0644", "u:object_r:system_file:s0", False),
    ("etc/teesim/keybox_fetch.dex", 0, 0, "0644", "u:object_r:system_file:s0", False),
    ("etc/teesim/default_target.txt", 0, 0, "0644", "u:object_r:system_file:s0", False),
    ("etc/teesim/default_security_patch.txt", 0, 0, "0644", "u:object_r:system_file:s0", False),
    ("lib64/libcertgen.so", 0, 0, "0644", "u:object_r:system_lib_file:s0", False),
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


def _build_apply_script(enable_teesim: bool, enable_boot_props: bool, has_merged_selinux: bool) -> str:
    backup_list = []
    if enable_boot_props:
        backup_list.append("etc/init/init.secureboot.rc")
    backup_list.extend([
        "etc/selinux/system_ext_file_contexts",
        "etc/selinux/system_ext_sepolicy.cil",
        "etc/selinux/system_ext_sepolicy_and_mapping.sha256",
    ])

    entries = list(TEESIM_FS_ENTRIES if enable_teesim else ()) + list(BOOTPROPS_FS_ENTRIES if enable_boot_props else ())
    copy_lines: list[str] = []
    perm_lines: list[str] = []
    chcon_lines: list[str] = []

    for rel, uid, gid, mode, secontext, is_dir in entries:
        if is_dir:
            copy_lines.append(f'mkdir -p "$DST/{rel}"')
        else:
            copy_lines.append(f'mkdir -p "$(dirname "$DST/{rel}")" && cp -f "$SRC/{rel}" "$DST/{rel}"')
        perm_lines.append(f'chown {uid}:{gid} "$DST/{rel}" && chmod {mode} "$DST/{rel}"')
        if secontext in ("u:object_r:teesim_exec:s0", "u:object_r:bootprops_spoof_exec:s0"):
            chcon_lines.append(
                f'chcon {secontext} "$DST/{rel}" 2>/dev/null || chcon u:object_r:system_file:s0 "$DST/{rel}" 2>/dev/null || true'
            )
        else:
            chcon_lines.append(f'chcon {secontext} "$DST/{rel}" 2>/dev/null || true')

    if has_merged_selinux:
        for rel, ctx in [
            ("etc/selinux/system_ext_file_contexts", "u:object_r:file_contexts_file:s0"),
            ("etc/selinux/system_ext_sepolicy.cil", "u:object_r:sepolicy_file:s0"),
            ("etc/selinux/system_ext_sepolicy_and_mapping.sha256", "u:object_r:sepolicy_file:s0"),
        ]:
            copy_lines.append(f'[ -f "$SRC/{rel}" ] && cp -f "$SRC/{rel}" "$DST/{rel}"')
            perm_lines.append(f'[ -f "$DST/{rel}" ] && chown 0:0 "$DST/{rel}" && chmod 0644 "$DST/{rel}"')
            chcon_lines.append(f'[ -f "$DST/{rel}" ] && chcon {ctx} "$DST/{rel}" 2>/dev/null || true')
    else:
        # Runtime idempotent merge from staged fragments (when built offline without stock SELinux)
        merge_markers = []
        if enable_teesim:
            merge_markers.append(SELINUX_MARKER_TEESIM)
        if enable_boot_props:
            merge_markers.append(SELINUX_MARKER_BOOTPROPS)
        first_marker = merge_markers[0] if merge_markers else SELINUX_MARKER_TEESIM
        copy_lines.extend([
            f'if [ -f "$SRC/etc/selinux/frameworkforge_file_contexts.fragment" ] && [ -f "$DST/etc/selinux/system_ext_file_contexts" ]; then',
            f'    grep -qF "{first_marker}" "$DST/etc/selinux/system_ext_file_contexts" || {{ printf "\\n" >> "$DST/etc/selinux/system_ext_file_contexts"; cat "$SRC/etc/selinux/frameworkforge_file_contexts.fragment" >> "$DST/etc/selinux/system_ext_file_contexts"; }}',
            'fi',
            f'if [ -f "$SRC/etc/selinux/frameworkforge_sepolicy.cil.fragment" ] && [ -f "$DST/etc/selinux/system_ext_sepolicy.cil" ]; then',
            f'    grep -qF "{first_marker}" "$DST/etc/selinux/system_ext_sepolicy.cil" || {{ printf "\\n" >> "$DST/etc/selinux/system_ext_sepolicy.cil"; cat "$SRC/etc/selinux/frameworkforge_sepolicy.cil.fragment" >> "$DST/etc/selinux/system_ext_sepolicy.cil"; }}',
            'fi',
        ])
        for rel, ctx in [
            ("etc/selinux/system_ext_file_contexts", "u:object_r:file_contexts_file:s0"),
            ("etc/selinux/system_ext_sepolicy.cil", "u:object_r:sepolicy_file:s0"),
        ]:
            perm_lines.append(f'[ -f "$DST/{rel}" ] && chown 0:0 "$DST/{rel}" && chmod 0644 "$DST/{rel}"')
            chcon_lines.append(f'[ -f "$DST/{rel}" ] && chcon {ctx} "$DST/{rel}" 2>/dev/null || true')

    backup_block = "\n".join(f"    {item} \\" for item in backup_list)
    if backup_block.endswith(" \\"):
        backup_block = backup_block[:-2]

    teesim_data_block = ""
    if enable_teesim:
        teesim_data_block = """
# Siapkan direktori /data/system/teesim & migrasi opsional keybox ke menu Settings
if [ -d /data/system ]; then
    mkdir -p /data/system/teesim/logs /data/system/teesim/persistent_keys
    chown 0:0 /data/system/teesim /data/system/teesim/logs /data/system/teesim/persistent_keys
    chmod 0755 /data/system/teesim /data/system/teesim/logs
    chmod 0700 /data/system/teesim/persistent_keys

    if [ ! -s /data/system/keybox.xml ] && [ -s /data/adb/tricky_store/keybox.xml ]; then
        cp -f /data/adb/tricky_store/keybox.xml /data/system/keybox.xml
        chown 1000:1000 /data/system/keybox.xml
        chmod 0640 /data/system/keybox.xml
        chcon u:object_r:system_data_file:s0 /data/system/keybox.xml 2>/dev/null || true
        rm -f /data/local/tmp/keybox.xml
        cp -f /data/system/keybox.xml /data/system/teesim/keybox.xml
        chown 0:0 /data/system/teesim/keybox.xml
        chmod 0600 /data/system/teesim/keybox.xml
        echo "      -> keybox dimigrasikan ke /data/system/keybox.xml & /data/system/teesim/keybox.xml"
    fi

    [ ! -s /data/system/teesim/target.txt ] && [ -f "$SRC/etc/teesim/default_target.txt" ] && \
        cp -f "$SRC/etc/teesim/default_target.txt" /data/system/teesim/target.txt && chmod 0644 /data/system/teesim/target.txt
    [ ! -s /data/system/teesim/security_patch.txt ] && [ -f "$SRC/etc/teesim/default_security_patch.txt" ] && \
        cp -f "$SRC/etc/teesim/default_security_patch.txt" /data/system/teesim/security_patch.txt && chmod 0644 /data/system/teesim/security_patch.txt

    for binf in boot_hash.bin boot_key.bin hbk; do
        if [ ! -f "/data/system/teesim/$binf" ] && [ -f "/data/adb/tricky_store/$binf" ]; then
            cp -f "/data/adb/tricky_store/$binf" "/data/system/teesim/$binf"
            chmod 0600 "/data/system/teesim/$binf"
        fi
    done
    if [ -d /data/adb/tricky_store/persistent_keys ]; then
        cp -af /data/adb/tricky_store/persistent_keys/. /data/system/teesim/persistent_keys/ 2>/dev/null || true
    fi
fi

if [ -d /data/adb/modules/tricky_store ]; then
    touch /data/adb/modules/tricky_store/disable
    echo "      -> /data/adb/modules/tricky_store ditandai disable (mencegah double-inject)."
fi
"""

    secilc_block = ""
    if has_merged_selinux:
        secilc_block = """
if [ -x /system/bin/secilc ] && [ -f /system/etc/selinux/plat_sepolicy.cil ] && [ -f /vendor/etc/selinux/vendor_sepolicy.cil ]; then
    echo "[*] Uji kompilasi SELinux CIL (pre-flight secilc)..."
    /system/bin/secilc -m -M true -G -N -c 30 \\
      /system/etc/selinux/plat_sepolicy.cil \\
      /system/etc/selinux/mapping/31.0.cil \\
      /system/etc/selinux/mapping/31.0.compat.cil \\
      "$SRC/etc/selinux/system_ext_sepolicy.cil" \\
      "$DST/etc/selinux/mapping/31.0.cil" \\
      "$DST/etc/selinux/mapping/31.0.compat.cil" \\
      /product/etc/selinux/product_sepolicy.cil \\
      /product/etc/selinux/mapping/31.0.cil \\
      /vendor/etc/selinux/vendor_sepolicy.cil \\
      /vendor/etc/selinux/plat_pub_versioned.cil \\
      -o /dev/null -f /dev/null
    echo "    -> secilc OK"
fi
"""

    features_str = "+".join(
        ([f for f, en in (("teesim", enable_teesim), ("boot-props", enable_boot_props)) if en])
    )
    copy_str = "\n".join(copy_lines)
    perm_str = "\n".join(perm_lines)
    chcon_str = "\n".join(chcon_lines)

    return f"""#!/system/bin/sh
# FrameworkForge Native /system_ext Installer [{features_str}]
# Usage:
#   Recovery (TWRP/OrangeFox): sh apply_system_ext.sh /system_ext
#   Android root shell:        su -c "sh apply_system_ext.sh"
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="$SCRIPT_DIR/system_ext"
DST="${{1:-/system_ext}}"
BK="$SCRIPT_DIR/backup_original"

[ -d "$SRC" ] || {{ echo "[ERR] Missing staged overlay: $SRC"; exit 1; }}
[ -d "$DST/etc" ] || {{ echo "[ERR] Target $DST/etc not found (is system_ext mounted?)"; exit 1; }}
{secilc_block}
echo "[*] Backing up original replaced files to $BK ..."
mkdir -p "$BK/etc/init" "$BK/etc/selinux"
for rel in \\
{backup_block if backup_block else "    ''"}
do
    [ -n "$rel" ] || continue
    if [ -f "$DST/$rel" ] && [ ! -f "$BK/$rel" ]; then
        cp -f "$DST/$rel" "$BK/$rel"
        echo "    -> backed up $rel"
    fi
done

if ! touch "$DST/.rw_probe" 2>/dev/null; then
    [ -e /dev/block/mapper/system_ext_a ] && blockdev --setrw /dev/block/mapper/system_ext_a 2>/dev/null || true
    mount -o rw,remount "$DST" 2>/dev/null || {{ echo "[ERR] Failed remounting $DST as RW"; exit 1; }}
    touch "$DST/.rw_probe" 2>/dev/null || {{ echo "[ERR] $DST is still Read-Only"; exit 1; }}
fi
rm -f "$DST/.rw_probe"

echo "[*] Copying staged files to $DST ..."
{copy_str}

echo "[*] Applying ownership and permissions..."
{perm_str}

if command -v chcon >/dev/null 2>&1; then
    echo "[*] Applying SELinux file contexts..."
{chr(10).join('    ' + ln for ln in chcon_str.splitlines())}
fi
{teesim_data_block}
sync
echo "[+] Integration [{features_str}] installed to $DST. Reboot to activate."
"""


def _build_rollback_script(enable_teesim: bool, enable_boot_props: bool, has_merged_selinux: bool) -> str:
    rm_lines = []
    if enable_teesim:
        rm_lines.extend([
            'rm -rf "$DST/etc/teesim"',
            'rm -f "$DST/lib64/libcertgen.so" "$DST/etc/init/init.teesim.rc"',
        ])
    if enable_boot_props:
        rm_lines.append('rm -f "$DST/bin/resetprop" "$DST/bin/bootprops_spoof.sh" "$DST/etc/init/init.bootprops.rc"')

    restore_items = []
    if enable_boot_props:
        restore_items.append("etc/init/init.secureboot.rc")
    restore_items.extend([
        "etc/selinux/system_ext_file_contexts",
        "etc/selinux/system_ext_sepolicy.cil",
        "etc/selinux/system_ext_sepolicy_and_mapping.sha256",
    ])

    restore_block = "\n".join(f"    {item} \\" for item in restore_items)
    if restore_block.endswith(" \\"):
        restore_block = restore_block[:-2]

    return f"""#!/system/bin/sh
# FrameworkForge Native /system_ext Rollback
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DST="${{1:-/system_ext}}"
BK="$SCRIPT_DIR/backup_original"

if ! touch "$DST/.rw_probe" 2>/dev/null; then
    [ -e /dev/block/mapper/system_ext_a ] && blockdev --setrw /dev/block/mapper/system_ext_a 2>/dev/null || true
    mount -o rw,remount "$DST" 2>/dev/null || {{ echo "[ERR] Failed mounting $DST as RW"; exit 1; }}
fi
rm -f "$DST/.rw_probe"

{chr(10).join(rm_lines)}

for rel in \\
{restore_block if restore_block else "    ''"}
do
    [ -n "$rel" ] || continue
    if [ -f "$BK/$rel" ]; then
        cp -f "$BK/$rel" "$DST/$rel"
        chown 0:0 "$DST/$rel"
        chmod 0644 "$DST/$rel"
        echo "Restored: $rel"
    fi
done

if command -v chcon >/dev/null 2>&1; then
    [ -f "$DST/etc/init/init.secureboot.rc" ] && chcon u:object_r:system_file:s0 "$DST/etc/init/init.secureboot.rc" 2>/dev/null || true
    [ -f "$DST/etc/selinux/system_ext_file_contexts" ] && chcon u:object_r:file_contexts_file:s0 "$DST/etc/selinux/system_ext_file_contexts" 2>/dev/null || true
    [ -f "$DST/etc/selinux/system_ext_sepolicy.cil" ] && chcon u:object_r:sepolicy_file:s0 "$DST/etc/selinux/system_ext_sepolicy.cil" 2>/dev/null || true
    [ -f "$DST/etc/selinux/system_ext_sepolicy_and_mapping.sha256" ] && chcon u:object_r:sepolicy_file:s0 "$DST/etc/selinux/system_ext_sepolicy_and_mapping.sha256" 2>/dev/null || true
fi

rm -f /data/adb/modules/tricky_store/disable 2>/dev/null || true
sync
echo "[+] Rollback complete. Reboot to restore original state."
"""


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
) -> Path:
    """Stage `/system_ext` integration files, merge SELinux CIL/contexts, and verify with `secilc`."""
    if not enable_teesim and not enable_boot_props:
        return out_dir / "system_ext"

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
            (teesim_dir / "prebuilt/libTEESimulator.so", sext_out / "etc/teesim/libTEESimulator.so", 0o644),
            (teesim_dir / "prebuilt/tee_classes.dex", sext_out / "etc/teesim/tee_classes.dex", 0o644),
            (teesim_dir / "prebuilt/keybox_fetch.dex", sext_out / "etc/teesim/keybox_fetch.dex", 0o644),
            (teesim_dir / "config/default_target.txt", sext_out / "etc/teesim/default_target.txt", 0o644),
            (teesim_dir / "config/default_security_patch.txt", sext_out / "etc/teesim/default_security_patch.txt", 0o644),
            (teesim_dir / "prebuilt/libcertgen.so", sext_out / "lib64/libcertgen.so", 0o644),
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

    fc_fragments: list[tuple[str, str]] = []
    cil_fragments: list[tuple[str, str]] = []
    if enable_teesim:
        fc_fragments.append((SELINUX_MARKER_TEESIM, (teesim_dir / "selinux/teesim_file_contexts").read_text(encoding="utf-8")))
        cil_fragments.append((SELINUX_MARKER_TEESIM, (teesim_dir / "selinux/teesim_sepolicy.cil").read_text(encoding="utf-8")))
    if enable_boot_props:
        fc_fragments.append((SELINUX_MARKER_BOOTPROPS, (teesim_dir / "selinux/bootprops_file_contexts").read_text(encoding="utf-8")))
        cil_fragments.append((SELINUX_MARKER_BOOTPROPS, (teesim_dir / "selinux/bootprops_sepolicy.cil").read_text(encoding="utf-8")))

    orig_fc = _find_stock_system_ext_file("etc/selinux/system_ext_file_contexts", system_ext_in, in_dir, kitchen_dirs)
    orig_cil = _find_stock_system_ext_file("etc/selinux/system_ext_sepolicy.cil", system_ext_in, in_dir, kitchen_dirs)

    has_merged_selinux = False
    if orig_fc is not None and orig_cil is not None:
        orig_fc_txt = orig_fc.read_text(encoding="utf-8")
        patched_fc = orig_fc_txt
        for marker, frag in fc_fragments:
            patched_fc = _merge_fragment(patched_fc, frag, marker)
        (selinux_out / "system_ext_file_contexts").write_text(patched_fc, encoding="utf-8")
        (patches_dir / "system_ext_file_contexts.diff").write_text(
            make_diff("system_ext/etc/selinux/system_ext_file_contexts", orig_fc_txt, patched_fc),
            encoding="utf-8",
        )

        orig_cil_txt = orig_cil.read_text(encoding="utf-8")
        patched_cil = orig_cil_txt
        for marker, frag in cil_fragments:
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
        print("[!] Stock system_ext SELinux files not found; writing standalone CIL/file_contexts fragments.")
        (selinux_out / "frameworkforge_file_contexts.fragment").write_text(
            "\n".join(frag.strip() for _, frag in fc_fragments) + "\n",
            encoding="utf-8",
        )
        (selinux_out / "frameworkforge_sepolicy.cil.fragment").write_text(
            "\n".join(frag.strip() for _, frag in cil_fragments) + "\n",
            encoding="utf-8",
        )

    # 4. Write ready-to-run apply & rollback scripts into out_dir
    apply_sh = out_dir / "apply_system_ext.sh"
    apply_sh.write_text(_build_apply_script(enable_teesim, enable_boot_props, has_merged_selinux), encoding="utf-8")
    os.chmod(apply_sh, 0o755)

    rollback_sh = out_dir / "rollback_system_ext.sh"
    rollback_sh.write_text(_build_rollback_script(enable_teesim, enable_boot_props, has_merged_selinux), encoding="utf-8")
    os.chmod(rollback_sh, 0o755)

    print(f"[+] Staged native /system_ext overlay -> {sext_out}")
    print(f"[+] Generated installer/rollback      -> {apply_sh.name}, {rollback_sh.name}")
    return sext_out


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
        if add_fc:
            fc_cfg.write_text(txt.rstrip("\n") + "\n" + "\n".join(add_fc) + "\n", encoding="utf-8")
            print(f"[+] Registered {len(add_fc)} entries in {fc_cfg}")

    print(f"[+] Deployed {copied} TEESimulator/BootProps files to {sext_dst}")
