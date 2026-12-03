#!/usr/bin/env python3
"""FrameworkForgePatcher: Modular HyperOS 4 (Android 17) Spoof, TEESimulator-RS, BootProps & CN Notification Fix CLI."""

from __future__ import annotations

import argparse
import shutil
from pathlib import Path

from patcher import ALL_FEATURES, DEFAULT_BOTH_FEATURES, NOTIF_FEATURES, SPOOF_FEATURES
from patcher.common import register_native_lib_fs_configs, remove_stale_oat
from patcher.module_exporter import (
    DEFAULT_MODULE_AUTHOR,
    DEFAULT_MODULE_ID,
    DEFAULT_MODULE_NAME,
    DEFAULT_MODULE_VERSION,
    export_root_module,
)
from patcher.notif_patcher import patch_miui_services_notif, patch_powerkeeper
from patcher.partition_installer import export_twrp_zip, generate_partition_scripts
from patcher.settings_patcher import patch_settings
from patcher.spoof_patcher import (
    patch_framework,
    patch_miui_services_secure,
    patch_services,
)
from patcher.teesim_patcher import deploy_teesim_to_kitchen, stage_teesim_and_bootprops

ROOT_DIR = Path(__file__).resolve().parent
SPOOF_DIR = ROOT_DIR / "spoof"
NOTIF_DIR = ROOT_DIR / "notif"
TEESIM_DIR = ROOT_DIR / "teesim"
DEFAULT_INPUT_DIR = ROOT_DIR / "rom_targets"
DEFAULT_OUT_DIR = ROOT_DIR / "out"
DEFAULT_PATCHES_DIR = ROOT_DIR / "patches"
DEFAULT_WORK_DIR = ROOT_DIR / "work"
DEFAULT_KITCHENS = [
    ROOT_DIR.parent / "hos_4dash",
    ROOT_DIR.parent / "hos4_dash",
]

FEATURE_DESCRIPTIONS = {
    "pif": "Framework spoofing: Play Integrity (PIF), rootless Java/JNI boot props, KeyStore2 Vault client, Google Photos, per-app spoof, libnativespoof.so",
    "keybox-vault": "Rootless in-SystemServer Keybox Vault in services.jar (non-RKP / KeyMint <= 2, first_api_level <= 32; 0 daemons/init/SELinux)",
    "flag-secure": "Complete FLAG_SECURE & HyperOS capture bypass (SurfaceView, SurfaceControl, ScreenCapture, WMS, MiuiWMS)",
    "spoof-ui": "Settings.apk 'Spoofing & integrity' menu under Additional Settings",
    "teesim": "[Native / --native] Native Hardware Key Attestation daemon (TEESimulator-RS + teesim_sync; required for RKP / StrongBox / KeyMint 3+ devices)",
    "boot-props": "[Native / --native] Global resetprop Bootloader / Verified Boot Props + init.bootprops.rc (required with teesim on RKP / StrongBox / KeyMint 3+ devices)",
    "notif-core": "CN Notification Fix in miui-services.jar (Greeze/Aurogon, WakePath, Jobs, Broadcast/AutoStart, Swipe protect)",
    "powerkeeper": "PowerKeeper.apk GMS & Doze network limit bypass",
    "notif-ui": "Settings.apk 'CN notification fix' menu under Notifications & status bar",
}


def _parse_feature_tokens(values: list[str] | None) -> list[str]:
    tokens: list[str] = []
    if not values:
        return tokens
    for item in values:
        for tok in item.split(","):
            tok = tok.strip().lower()
            if tok:
                tokens.append(tok)
    return tokens


def parse_args():
    parser = argparse.ArgumentParser(
        description="FrameworkForgePatcher: Selectable HyperOS 4 Spoof, TEESimulator-RS, BootProps, FLAG_SECURE & CN Notification Fix Pipeline"
    )
    parser.add_argument(
        "--mode",
        choices=["both", "spoof", "notif"],
        default="both",
        help="Preset bundle to build: 'both' (default), 'spoof', or 'notif'",
    )
    parser.add_argument("--spoof-only", action="store_true", help="Alias for --mode spoof")
    parser.add_argument("--notif-only", action="store_true", help="Alias for --mode notif")
    parser.add_argument(
        "--only",
        "--features",
        dest="only",
        action="append",
        help="Comma-separated exact features to apply (choices: " + ", ".join(ALL_FEATURES) + ")",
    )
    parser.add_argument(
        "--skip",
        "--disable",
        dest="skip",
        action="append",
        help="Comma-separated features to exclude from the selected mode",
    )
    parser.add_argument("--list-features", action="store_true", help="List all selectable features and exit")
    parser.add_argument("--no-pif", action="store_true", help="Disable 'pif' feature")
    parser.add_argument("--no-keybox-vault", action="store_true", help="Disable 'keybox-vault' in services.jar")
    parser.add_argument("--no-flag-secure", action="store_true", help="Disable 'flag-secure' feature")
    parser.add_argument("--no-spoof-ui", action="store_true", help="Disable 'spoof-ui' in Settings.apk")
    parser.add_argument(
        "--native",
        "--legacy",
        "--legacy-daemon",
        dest="native",
        action="store_true",
        help="Switch from rootless 'keybox-vault' to native stack ('teesim' + 'boot-props'); required for RKP / StrongBox / KeyMint 3+ devices (first_api_level >= 33) (aliases: --legacy, --legacy-daemon)",
    )
    parser.add_argument("--with-teesim", action="store_true", help="Opt-in native 'teesim' (TEESimulator-RS daemon)")
    parser.add_argument("--with-boot-props", action="store_true", help="Opt-in global 'boot-props' (resetprop + init.bootprops.rc)")
    parser.add_argument("--no-teesim", action="store_true", help="Disable 'teesim' (TEESimulator-RS) integration")
    parser.add_argument("--no-boot-props", action="store_true", help="Disable 'boot-props' (Verified Boot / Bootloader props)")
    parser.add_argument("--no-notif-core", action="store_true", help="Disable 'notif-core' in miui-services.jar")
    parser.add_argument("--no-powerkeeper", action="store_true", help="Disable 'powerkeeper' patch")
    parser.add_argument("--no-notif-ui", action="store_true", help="Disable 'notif-ui' in Settings.apk")
    parser.add_argument("--input-dir", type=Path, help="Directory with stock framework.jar, services.jar, miui-services.jar, PowerKeeper.apk, Settings.apk")
    parser.add_argument("--system-ext-dir", type=Path, help="Optional path to stock /system_ext root (for merging SELinux CIL/file_contexts & init.secureboot.rc)")
    parser.add_argument("--skip-secilc", action="store_true", help="Skip /system/bin/secilc SELinux CIL verification check")
    parser.add_argument("--output-dir", type=Path, help="Output directory (skips ROM kitchen deploy unless --deploy is passed)")
    parser.add_argument("--kitchen-dir", type=Path, action="append", help="Override target ROM kitchen directory (repeatable)")
    parser.add_argument("--no-deploy", action="store_true", help="Skip deploying to ROM kitchen directories")
    parser.add_argument("--deploy", action="store_true", help="Force deploy to ROM kitchen directories even with --output-dir")
    parser.add_argument("--export-module", action="store_true", help="Export flashable KernelSU/APatch/Magisk module ZIP (enabled by default)")
    parser.add_argument("--export-twrp", action="store_true", help="Export flashable TWRP/OrangeFox recovery ZIP (enabled by default)")
    parser.add_argument("--no-export", action="store_true", help="Skip exporting both module ZIP and TWRP ZIP")
    parser.add_argument("--no-module-zip", action="store_true", help="Skip exporting KernelSU/APatch/Magisk module ZIP")
    parser.add_argument("--no-twrp-zip", action="store_true", help="Skip exporting TWRP/OrangeFox recovery ZIP")
    parser.add_argument("--pack-only", action="store_true", help="Package existing files in output dir into ZIPs without rebuilding")
    parser.add_argument("--module-zip", type=Path, help="Exact output path for exported module ZIP")
    parser.add_argument("--twrp-zip", type=Path, help="Exact output path for exported TWRP/OrangeFox recovery ZIP")
    parser.add_argument("--module-id", default=DEFAULT_MODULE_ID, help="Module ID in module.prop / kam.toml")
    parser.add_argument("--module-name", default=DEFAULT_MODULE_NAME, help="Display name in module.prop / kam.toml")
    parser.add_argument("--module-version", default=DEFAULT_MODULE_VERSION, help="Module version string")
    parser.add_argument("--module-author", default=DEFAULT_MODULE_AUTHOR, help="Module author string")

    args = parser.parse_args()
    if args.spoof_only and args.notif_only:
        parser.error("Cannot specify both --spoof-only and --notif-only")
    if args.spoof_only:
        args.mode = "spoof"
    elif args.notif_only:
        args.mode = "notif"
    return args, parser


def resolve_selected_features(args, parser) -> set[str]:
    if args.only:
        raw = _parse_feature_tokens(args.only)
        invalid = [t for t in raw if t not in ALL_FEATURES]
        if invalid:
            parser.error(f"Unknown feature(s) in --only: {', '.join(invalid)}")
        selected = set(raw)
    else:
        if args.mode == "both":
            selected = set(DEFAULT_BOTH_FEATURES)
        elif args.mode == "spoof":
            selected = set(SPOOF_FEATURES)
        else:
            selected = set(NOTIF_FEATURES)

    if args.native:
        selected.add("teesim")
        selected.add("boot-props")
        selected.discard("keybox-vault")
    if args.with_teesim:
        selected.add("teesim")
    if args.with_boot_props:
        selected.add("boot-props")

    skip_tokens = _parse_feature_tokens(args.skip)
    invalid_skip = [t for t in skip_tokens if t not in ALL_FEATURES]
    if invalid_skip:
        parser.error(f"Unknown feature(s) in --skip: {', '.join(invalid_skip)}")
    selected -= set(skip_tokens)

    flag_map = {
        "pif": args.no_pif,
        "keybox-vault": args.no_keybox_vault,
        "flag-secure": args.no_flag_secure,
        "spoof-ui": args.no_spoof_ui,
        "teesim": args.no_teesim,
        "boot-props": args.no_boot_props,
        "notif-core": args.no_notif_core,
        "powerkeeper": args.no_powerkeeper,
        "notif-ui": args.no_notif_ui,
    }
    for feat, disabled in flag_map.items():
        if disabled:
            selected.discard(feat)

    if not selected and not args.pack_only:
        parser.error("No features remain selected to apply.")
    return selected


def generate_combined_guide(guide_path: Path):
    content = """# FrameworkForgePatcher — Architecture & Smali Hook Reference

Unified, modular HyperOS 4 (Android 17) patcher for CN-based ROMs with two attestation modes:
- **Default Pure-JAR Rootless Architecture (`keybox-vault`)**: Zero background daemons, zero `init.rc`, zero SELinux CIL, and zero `resetprop` — embeddable directly in `/system` & `/system_ext` without root or flashable as a root module. Achieves **Play Protect Certified** on **non-RKP / KeyMint <= 2 devices** (`first_api_level <= 32`, e.g. POCO F4 GT / `ingres`).
- **Native Attestation & Global BootProps Stack (`--native`, aliases `--legacy` / `--legacy-daemon`)**: Switches from `keybox-vault` to native `TEESimulator-RS` (`keystore2` process injection) + global `resetprop` (`bootprops_spoof.sh`). **Required for Play Protect Certified on modern RKP / StrongBox / KeyMint 3+ devices** (`first_api_level >= 33` / `ro.vendor.api_level >= 33`, e.g. POCO F7 / `onyx` and newer Android 13+ launch devices).
- Keeps CN UI (`ro.miui.build.region=cn`, `ro.product.mod_device=xaga`, `miui.os.Build.IS_INTERNATIONAL_BUILD=false`) intact.
- Features are individually selectable via `patcher.py --native / --only / --skip / --with-teesim / --with-boot-props`.

---

## 1. Spoof & Play Integrity (`pif`)
- **`framework.jar`**:
  - `classes.dex`:
    - `ActivityThread.handleBindApplication` -> `NativeSpoofHook.init(Object)`
    - `ApplicationPackageManager.hasSystemFeature` -> `NativeSpoofHook.hasSystemFeature`
  - `classes3.dex`:
    - Un-finalizes `Build` & `Build$VERSION` fields
    - `SystemProperties.native_get*` -> `NativeSpoofHook.onGetProperty(...)` (O(1) fast-path + rootless Java-layer Verified Boot / bootloader & partition `build.tags`/`build.type` prop spoofing, including isolated processes)
    - `AndroidKeyStoreSpi.engineGetCertificateChain`, `KeyStoreSecurityLevel.generateKey`, `KeyStore2.getKeyEntry` -> routes hardware key attestation to `KeyboxVaultService` via Binder IPC (`updateSubcomponents` persists the signed chain; passes through cleanly to `TEESimulator-RS` when built with `--native`)
  - `classes7.dex`: Strictly isolated `android/security/spoof/*` payload (`NativeSpoofHook`, default stock/`None` profile until fetched/imported, PIFork-aligned SDK capping, Play Store fingerprint-only spoof, Google Photos Pixel XL backup, per-app profiles, `/data/system/pif.json`)
- **Native library**: `/system/lib64/libnativespoof.so` (per-process `[PROP-VIRT]` native property virtualization in `com.google.android.gms*`, `com.android.vending*`, and `com.google.android.gsf*`)

## 2. Rootless In-SystemServer Keybox Vault (`keybox-vault`) — *Default (Non-RKP / KeyMint <= 2)*
Zero-daemon hardware attestation vault running directly inside `system_server`:
- **`services.jar`**:
  - `classes.dex`:
    - `ActivityManagerService.onTransact` -> intercepts transaction code `'_KBV'` (`0x5F4B4256`) and delegates to `KeyboxVaultService.handleTransact(...)`
    - `ActivityManagerService.finishBooting` -> triggers `KeyboxVaultService.onBootCompleted(ams)` for boot & 24-hour scheduled CRL validation and auto-fetch
  - `classes5.dex`: Strictly isolated `com/android/server/spoof/*` payload (`KeyboxVaultService` — `0600 system:system` `/data/system/keybox.xml` storage, SEC1 EC / PKCS#8 RSA parser, sterile & resigned X.509 attestation leaf builder with KeyMint 4/5 `softwareEnforced` Tag 724 `MODULE_HASH` & `Domain.GRANT` SPKI cache, AlwaysStrong mirror `evoker.qzz.io` + live Google CRL `https://android.googleapis.com/attestation/status` validator)
- **Binder IPC operations (`'_KBV'`)**:
  - `OP_SIGN_ATTESTATION` (1), `OP_GET_CACHED_CHAIN` (2), `OP_SET_KEYBOX` (3, UID 1000 only), `OP_CLEAR_KEYBOX` (4, UID 1000 only), `OP_GET_KEYBOX_INFO` (5, UID 1000 only), `OP_TRIGGER_KEYBOX_FETCH` (6, UID 1000 only), `OP_VERIFY_CURRENT_KEYBOX` (7, UID 1000 only)
- **Control properties**: `persist.sys.spoof.master`, `persist.sys.spoof.auto_keybox`, `persist.sys.spoof.tee_all_apps`, `persist.sys.spoof.keybox_{cleared,source,name,status,checked,srv_status}`, `persist.sys.spoof.patch`
- **Hardware limitation**: Because `KeyboxVaultService` operates purely at the Java/ART layer (`framework.jar` + `system_server`), it cannot intercept direct native C++ Binder calls to `/system/bin/keystore2` or modify `KeyMetadata.authorizations` in `keystore2`'s database. Devices with **RKP / StrongBox / KeyMint 3+ (`first_api_level >= 33`)** require `--native`.

## 3. Complete `FLAG_SECURE` Bypass (`flag-secure`)
Gated by `persist.sys.spoof.disable_secure_window` (default `true`, aligned with Settings UI; UI toggle is **only injected into `Settings.apk` when `flag-secure` is enabled**):
- **`framework.jar`**:
  - `classes4.dex`: `SurfaceView.setSecure(Z)`, `SurfaceControl$Builder.setSecure(Z)`, `SurfaceControl$Builder.setFlags(I)` (strips `SurfaceControl.SECURE` `0x80`), `SurfaceControl$Transaction.setSecure(sc, Z)` -> force non-secure
  - `classes5.dex`: `ScreenCaptureInternal$CaptureArgs$Builder.setSecureContentPolicy(I)`, `ScreenCapture$ScreenCaptureParams$Builder.setSecureContentPolicy(I)` -> force `1` (`SECURE_CONTENT_POLICY_CAPTURE`)
- **`services.jar`** (`classes4.dex`):
  - `WindowState.isSecureLocked()Z` (`false`), `WindowState.setSecureLocked(Z)` (`false`)
  - `WindowManagerService.getDisableSecureWindows()Z` (`true`), `WindowManagerService.getCaptureArgs(...)` (`miCaptureErrorCode = 0`)
- **`miui-services.jar`** (`classes.dex`):
  - `WindowManagerServiceImpl.notAllowCaptureDisplay(RootWindowContainer, I)Z` -> return `false`
  - `WindowManagerServiceImpl.onSecureChangedListener(WindowState, Z)V` -> force `hasSecure = false`

## 4. CN Notification Fix (`notif-core`, `powerkeeper`)
Controlled via `persist.sys.notiffix.{enable,keep_gms,bypass_bg,swipe_protect}` (default `true`):
- **`miui-services.jar`**:
  - Injects `com/miui/server/notiffix/CnNotifFixHook.smali` into `classes2.dex`
  - `PolicyManagerConfig`, `DomesticPolicyManager`, `InternationalPolicyManager`, `GreezeManagerService`, `GreezeManagerService$11`, `AurogonImmobulusMode`, `PolicyMaker`, `WakePathChecker`
  - `JobServiceContextImpl`, `NotificationManagerServiceImpl`, `BroadcastQueueModernStubImpl`, `AutoStartManagerServiceStubImpl`, `ProcessManagerService`, `ProcessSceneCleaner`
- **`PowerKeeper.apk`**: `GmsObserver.updateFrameworkGmsNetStatus` & `CloudUpdateHideMode`

## 5. Native Settings UI (`spoof-ui`, `notif-ui`)
- **Settings -> Additional settings -> Spoofing & integrity** (`SpoofSettingsFragment`, `smali_classes13`):
  - Master & core feature switches (`Disable secure window flag` conditionally filtered in `settings_patcher.py`)
  - Device profile: Official 23-model Pixel Canary/Beta fetcher, custom `.json`/`.prop` importer, initial SDK (`<= 32`) toggle
  - Hardware keystore: **Auto-fetch keybox** toggle, **Fetch keybox** (AlwaysStrong mirror + Google CRL), custom `keybox.xml` importer, clear keybox, TEE auto-target toggle — works seamlessly with both `KeyboxVaultService` (default) and `teesim_sync` (`--native`)
  - App spoofing: Per-app profile assignments & custom profile editor
- **Settings -> Notifications & status bar -> CN notification fix** (`NotifFixSettingsFragment`, `smali_classes14`)

## 6. Native Attestation & Global BootProps Stack (`teesim`, `boot-props`) — `--native` *(Required for RKP / KeyMint 3+)*
Enable in one flag via `--native` (aliases: `--legacy`, `--legacy-daemon` — switches from `keybox-vault` to `teesim` + `boot-props` and exports `FrameworkForge_<mode>_native_{module,twrp}.zip`), or granularly via `--with-teesim`, `--with-boot-props`, or `--only`:
- **`teesim` (`TEESimulator-RS` + `teesim_sync`)**: Native `/system_ext/etc/teesim/` daemon stack (`supervisor`, `daemon`, `inject`, `libTEESimulator.so`, `tee_classes.dex`, `libcertgen.so`, `teesim_sync`, `init.teesim.rc`, SELinux CIL) that intercepts `/system/bin/keystore2` directly at the native Binder layer — required alongside `boot-props` for **Play Protect Certified** on **RKP / StrongBox / KeyMint 3+ devices (`first_api_level >= 33`)**.
- **`boot-props`**: Standalone `/system_ext/bin/resetprop` + dual-stage `bootprops_spoof.sh` (`post-fs-data` & `sys.boot_completed=1`) + `init.bootprops.rc` / `init.secureboot.rc` (`orange -> locked`, partition `build.tags`/`build.type`, `--delete` error props) for global native/C-level property spoofing across every process.
"""
    guide_path.parent.mkdir(parents=True, exist_ok=True)
    guide_path.write_text(content, encoding="utf-8")
    print(f"[+] Updated {guide_path}")


def main():
    args, parser = parse_args()

    if args.list_features:
        print("Selectable features:")
        for feat in ALL_FEATURES:
            print(f"  {feat:14s} - {FEATURE_DESCRIPTIONS[feat]}")
        return

    selected = resolve_selected_features(args, parser)
    in_dir = args.input_dir.resolve() if args.input_dir is not None else DEFAULT_INPUT_DIR
    out_dir = args.output_dir.resolve() if args.output_dir is not None else DEFAULT_OUT_DIR
    system_ext_in = args.system_ext_dir.resolve() if args.system_ext_dir is not None else None
    patches_dir = (out_dir / "patches") if args.output_dir is not None else DEFAULT_PATCHES_DIR
    work_dir = DEFAULT_WORK_DIR
    kitchen_dirs = [p.resolve() for p in args.kitchen_dir] if args.kitchen_dir else DEFAULT_KITCHENS
    do_deploy = not args.no_deploy and (args.output_dir is None or args.deploy) and not args.pack_only

    out_dir.mkdir(parents=True, exist_ok=True)
    if not args.pack_only:
        patches_dir.mkdir(parents=True, exist_ok=True)
        work_dir.mkdir(parents=True, exist_ok=True)

    ordered_sel = [f for f in ALL_FEATURES if f in selected]
    scope_label = ",".join(ordered_sel) if ordered_sel else args.mode

    print("=" * 65)
    print(f"FRAMEWORKFORGE PATCHER [FEATURES: {scope_label}]")
    print("=" * 65)
    print(f"[*] Input dir : {in_dir}")
    print(f"[*] Output dir: {out_dir}")

    enable_pif = "pif" in selected
    enable_keybox_vault = "keybox-vault" in selected
    enable_secure = "flag-secure" in selected
    enable_spoof_ui = "spoof-ui" in selected
    enable_teesim = "teesim" in selected
    enable_boot_props = "boot-props" in selected
    enable_notif_core = "notif-core" in selected
    enable_pk = "powerkeeper" in selected
    enable_notif_ui = "notif-ui" in selected

    # Clean obsolete legacy script names and stale legacy overlay when not selected
    for obsolete in ("apply_system_ext.sh", "rollback_system_ext.sh"):
        obs_p = out_dir / obsolete
        if obs_p.is_file():
            obs_p.unlink()
    if not (enable_teesim or enable_boot_props):
        stale_sext = out_dir / "system_ext"
        if stale_sext.exists():
            shutil.rmtree(stale_sext)
            print(f"[i] Removed stale legacy overlay directory: {stale_sext}")

    built_artifacts: set[str] = set()
    has_merged_selinux = False
    if args.pack_only:
        feature_artifacts = {
            "pif": ("framework.jar", "libnativespoof.so"),
            "keybox-vault": ("services.jar",),
            "flag-secure": ("framework.jar", "services.jar", "miui-services.jar"),
            "spoof-ui": ("Settings.apk",),
            "teesim": ("teesim",),
            "boot-props": ("boot-props",),
            "notif-core": ("miui-services.jar",),
            "powerkeeper": ("PowerKeeper.apk",),
            "notif-ui": ("Settings.apk",),
        }
        wanted = {fname for feat in selected for fname in feature_artifacts.get(feat, ())}
        for fname in sorted(wanted):
            if (
                (out_dir / fname).is_file()
                or (fname == "libnativespoof.so" and (SPOOF_DIR / "prebuilt/libnativespoof.so").is_file())
                or (fname == "teesim" and ((out_dir / "system_ext/etc/teesim/tee_classes.dex").is_file() or (TEESIM_DIR / "prebuilt/tee_classes.dex").is_file()))
                or (fname == "boot-props" and ((out_dir / "system_ext/bin/bootprops_spoof.sh").is_file() or (TEESIM_DIR / "scripts/bootprops_spoof.sh").is_file()))
            ):
                built_artifacts.add(fname)
        if enable_teesim or enable_boot_props:
            _, has_merged_selinux = stage_teesim_and_bootprops(
                teesim_dir=TEESIM_DIR,
                in_dir=in_dir,
                out_dir=out_dir,
                patches_dir=patches_dir,
                system_ext_in=system_ext_in,
                kitchen_dirs=kitchen_dirs,
                enable_teesim=enable_teesim,
                enable_boot_props=enable_boot_props,
                skip_secilc=args.skip_secilc,
            )
    else:
        # 1. framework.jar & libnativespoof.so
        if enable_pif or enable_secure:
            patch_framework(
                fw_in=in_dir / "framework.jar",
                fw_out=out_dir / "framework.jar",
                spoof_dir=SPOOF_DIR,
                patches_dir=patches_dir,
                work_dir=work_dir,
                enable_pif=enable_pif,
                enable_flag_secure=enable_secure,
            )
            built_artifacts.add("framework.jar")

        if enable_pif:
            so_src = SPOOF_DIR / "prebuilt/libnativespoof.so"
            if not so_src.is_file():
                so_src = DEFAULT_OUT_DIR / "libnativespoof.so"
            if not so_src.is_file():
                raise FileNotFoundError(f"libnativespoof.so not found at {SPOOF_DIR / 'prebuilt/libnativespoof.so'}")
            shutil.copy2(so_src, out_dir / "libnativespoof.so")
            built_artifacts.add("libnativespoof.so")
            print(f"[+] Staged libnativespoof.so -> {out_dir / 'libnativespoof.so'}")

        # 2. services.jar (In-SystemServer KeyboxVault and/or FLAG_SECURE bypass)
        if enable_keybox_vault or enable_secure:
            patch_services(
                srv_in=in_dir / "services.jar",
                srv_out=out_dir / "services.jar",
                patches_dir=patches_dir,
                work_dir=work_dir,
                enable_flag_secure=enable_secure,
                enable_keybox_vault=enable_keybox_vault,
                spoof_dir=SPOOF_DIR,
            )
            built_artifacts.add("services.jar")

        # 3. miui-services.jar (notif-core and/or flag-secure capture bypass)
        ms_out = out_dir / "miui-services.jar"
        if enable_notif_core:
            patch_miui_services_notif(
                miui_in=in_dir / "miui-services.jar",
                miui_out=ms_out,
                notif_dir=NOTIF_DIR,
                patches_dir=patches_dir,
                work_dir=work_dir,
            )
            built_artifacts.add("miui-services.jar")

        if enable_secure:
            ms_src = ms_out if ("miui-services.jar" in built_artifacts and ms_out.is_file()) else (in_dir / "miui-services.jar")
            if ms_src.is_file():
                patch_miui_services_secure(
                    miui_in=ms_src,
                    miui_out=ms_out,
                    patches_dir=patches_dir,
                    work_dir=work_dir,
                )
                built_artifacts.add("miui-services.jar")

        # 4. PowerKeeper.apk
        if enable_pk:
            patch_powerkeeper(
                pk_in=in_dir / "PowerKeeper.apk",
                pk_out=out_dir / "PowerKeeper.apk",
                patches_dir=patches_dir,
                work_dir=work_dir,
            )
            built_artifacts.add("PowerKeeper.apk")

        # 5. Settings.apk
        if enable_spoof_ui or enable_notif_ui:
            patch_settings(
                settings_in=in_dir / "Settings.apk",
                settings_out=out_dir / "Settings.apk",
                spoof_dir=SPOOF_DIR,
                notif_dir=NOTIF_DIR,
                patches_dir=patches_dir,
                work_dir=work_dir,
                include_spoof_ui=enable_spoof_ui,
                include_notif_ui=enable_notif_ui,
                include_flag_secure=enable_secure,
            )
            built_artifacts.add("Settings.apk")

        # 6. Native /system_ext integration: TEESimulator-RS & BootProps (--native)
        if enable_teesim or enable_boot_props:
            _, has_merged_selinux = stage_teesim_and_bootprops(
                teesim_dir=TEESIM_DIR,
                in_dir=in_dir,
                out_dir=out_dir,
                patches_dir=patches_dir,
                system_ext_in=system_ext_in,
                kitchen_dirs=kitchen_dirs,
                enable_teesim=enable_teesim,
                enable_boot_props=enable_boot_props,
                skip_secilc=args.skip_secilc,
            )
            if enable_teesim:
                built_artifacts.add("teesim")
            if enable_boot_props:
                built_artifacts.add("boot-props")

        if args.output_dir is None:
            generate_combined_guide(ROOT_DIR / "doc" / "SMALI_HOOKS_GUIDE.md")

    # 6b. Generate conditional direct-partition installer & rollback scripts
    apply_sh = rollback_sh = None
    if built_artifacts:
        apply_sh, rollback_sh = generate_partition_scripts(
            out_dir=out_dir,
            built_artifacts=built_artifacts,
            label=scope_label,
            enable_keybox_vault=enable_keybox_vault,
            enable_teesim="teesim" in built_artifacts,
            enable_boot_props="boot-props" in built_artifacts,
            has_merged_selinux=has_merged_selinux,
        )
        print(f"[+] Generated partition scripts -> {apply_sh.name}, {rollback_sh.name}")

    # 7. Deploy to kitchen directories
    if do_deploy:
        deploy_map = {
            "framework.jar": "system/system/framework/framework.jar",
            "services.jar": "system/system/framework/services.jar",
            "libnativespoof.so": "system/system/lib64/libnativespoof.so",
            "miui-services.jar": "system_ext/framework/miui-services.jar",
            "PowerKeeper.apk": "system_ext/app/PowerKeeper/PowerKeeper.apk",
            "Settings.apk": "system_ext/priv-app/Settings/Settings.apk",
        }
        for target_dir in kitchen_dirs:
            if not target_dir.exists():
                continue
            for fname, rel_dst in deploy_map.items():
                if fname not in built_artifacts:
                    continue
                src_fp = out_dir / fname
                dst_fp = target_dir / rel_dst
                if src_fp.is_file() and dst_fp.parent.exists():
                    shutil.copy2(src_fp, dst_fp)
                    print(f"[+] Deployed to {dst_fp}")
            if "libnativespoof.so" in built_artifacts:
                register_native_lib_fs_configs(target_dir)
            if "teesim" in built_artifacts or "boot-props" in built_artifacts:
                deploy_teesim_to_kitchen(
                    out_dir=out_dir,
                    target_dir=target_dir,
                    teesim_dir=TEESIM_DIR,
                    enable_teesim="teesim" in built_artifacts,
                    enable_boot_props="boot-props" in built_artifacts,
                )
            if built_artifacts & {"services.jar", "miui-services.jar", "PowerKeeper.apk", "Settings.apk"}:
                remove_stale_oat(target_dir, built_artifacts=built_artifacts)

    # 8. Export flashable ZIPs (BOTH module ZIP and TWRP ZIP enabled by default)
    do_export_module = (not args.no_export and not args.no_module_zip) or args.export_module or (args.module_zip is not None)
    do_export_twrp = (not args.no_export and not args.no_twrp_zip) or args.export_twrp or (args.twrp_zip is not None)

    zip_tag = "custom" if args.only else args.mode
    if args.native and not args.only:
        zip_tag = f"{zip_tag}_native"

    exported_module_zip = None
    if do_export_module:
        default_mod_name = f"FrameworkForge_{zip_tag}_module.zip"
        mod_zip = args.module_zip.resolve() if args.module_zip is not None else (out_dir / default_mod_name)
        exported_module_zip = export_root_module(
            source_dir=out_dir,
            output_zip=mod_zip,
            include_artifacts=built_artifacts,
            label=scope_label,
            module_id=args.module_id,
            module_name=args.module_name,
            version=args.module_version,
            author=args.module_author,
            lib_fallback_dir=SPOOF_DIR / "prebuilt",
            teesim_fallback_dir=TEESIM_DIR,
            enable_pif=enable_pif,
            enable_keybox_vault=enable_keybox_vault,
            enable_flag_secure=enable_secure,
            enable_notif_core=enable_notif_core or enable_pk,
        )
        print(f"[+] Exported KernelSU/APatch/Magisk module: {exported_module_zip} ({exported_module_zip.stat().st_size / 1024 / 1024:.2f} MB)")

    exported_twrp_zip = None
    if do_export_twrp:
        default_twrp_name = f"FrameworkForge_{zip_tag}_twrp.zip"
        twrp_zip = args.twrp_zip.resolve() if args.twrp_zip is not None else (out_dir / default_twrp_name)
        exported_twrp_zip = export_twrp_zip(
            source_dir=out_dir,
            output_zip=twrp_zip,
            built_artifacts=built_artifacts,
            label=scope_label,
            version=args.module_version,
            enable_keybox_vault=enable_keybox_vault,
            enable_teesim="teesim" in built_artifacts,
            enable_boot_props="boot-props" in built_artifacts,
            has_merged_selinux=has_merged_selinux,
            lib_fallback_dir=SPOOF_DIR / "prebuilt",
        )
        print(f"[+] Exported TWRP/OrangeFox recovery ZIP : {exported_twrp_zip} ({exported_twrp_zip.stat().st_size / 1024 / 1024:.2f} MB)")

    if work_dir.exists():
        shutil.rmtree(work_dir)

    print("\n" + "=" * 65)
    print(f">>> COMPLETED 100% SUCCESSFULLY! [{scope_label}]")
    if not args.pack_only:
        for fname in sorted(built_artifacts):
            if fname in ("teesim", "boot-props"):
                continue
            print(f">>> {fname:18s}: {out_dir / fname}")
        if "teesim" in built_artifacts or "boot-props" in built_artifacts:
            print(f">>> {'system_ext/':18s}: {out_dir / 'system_ext'}")
    if apply_sh is not None:
        print(f">>> {'apply script':18s}: {apply_sh}")
        print(f">>> {'rollback script':18s}: {rollback_sh}")
    if exported_module_zip is not None:
        print(f">>> Module ZIP (Root) : {exported_module_zip}")
    if exported_twrp_zip is not None:
        print(f">>> TWRP ZIP (Direct) : {exported_twrp_zip}")
    print("=" * 65)


if __name__ == "__main__":
    main()
