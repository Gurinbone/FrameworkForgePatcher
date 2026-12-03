# FrameworkForgePatcher

Modular Android 17 / HyperOS 4 binary patcher supporting **two Play Integrity attestation architectures** — a **Pure-JAR, rootless-ready default** (zero background daemons, zero `init.rc`, zero SELinux CIL, zero `resetprop`) for non-RKP devices, and a one-flag **`--native`** stack (`TEESimulator-RS` + global `resetprop`) required for **modern RKP / StrongBox / KeyMint 3+ devices**:

- **Native Spoof & Play Integrity Fix (`pif`)**: `NativeSpoofHook` (`framework.jar` + `libnativespoof.so`), PIFork-aligned `first_api_level` handling, Play Store fingerprint-only spoofing, rootless Java/JNI Verified Boot & bootloader property spoofing (including isolated processes & `com.google.android.gsf`), KeyStore2 Vault client hooks, Google Photos Pixel XL backup, and per-app device profiles.
- **Rootless In-SystemServer Keybox Vault (`keybox-vault`) — *Default for Non-RKP Devices***: Runs directly inside `system_server` (`services.jar` `classes5.dex`, hooked into `ActivityManagerService.onTransact('_KBV')` & `finishBooting()`). Keeps `/data/system/keybox.xml` locked at `0600 system:system` (private keys never leave `system_server`), generates sterile/resigned X.509 attestation leaf chains, and includes built-in **AlwaysStrong mirror + live Google CRL** validation & boot/daily auto-fetch.
- **Native Attestation & Global BootProps Stack (`teesim`, `boot-props`) — `--native` *(Required for RKP / KeyMint 3+ Devices)***: Enable in one flag via `--native` (aliases `--legacy`, `--legacy-daemon` — switches from `keybox-vault` to native `TEESimulator-RS` `keystore2` injection + global `resetprop` `bootprops_spoof.sh`), or granularly via `--with-teesim` / `--with-boot-props` / `--only`.
- **Complete `FLAG_SECURE` & Capture Bypass (`flag-secure`)**: 12 coordinated hooks across `framework.jar` (`SurfaceView`, `SurfaceControl`, `ScreenCapture`), `services.jar` (`WindowState`, `WindowManagerService`), and `miui-services.jar` (`WindowManagerServiceImpl.notAllowCaptureDisplay` & `onSecureChangedListener`), all aligned to `default=true`. Its Settings UI toggle is **conditionally injected** only when `flag-secure` is enabled.
- **Native Settings Integration (`spoof-ui`, `notif-ui`)**: Injects **Spoofing & integrity** (including **Auto-fetch keybox**, **Fetch keybox**, official 23-model Google Pixel Canary/Beta fetcher, custom `pif.json`/`keybox.xml` import, SDK/TEE toggles, and per-app profile manager) and **CN notification fix** directly into `Settings.apk`.
- **CN HyperOS Notification Fix (`notif-core`, `powerkeeper`)**: Toggleable GMS keep-alive (`Greeze` / `PowerKeeper`), `InternationalPolicyManager` push routing, `WakePathChecker` / `AutoStart` / `JobScheduler` / `FullScreenIntent` bypass, and Recents swipe push-process protection while keeping CN UI (`ro.miui.build.region=cn`) intact.
- **Dual Flashable Export (Default)**: Every build automatically exports **both** a systemless **KernelSU / APatch / Magisk module ZIP** (`FrameworkForge_<mode>[_native]_module.zip`) **and** a 1-tap **TWRP / OrangeFox direct-partition recovery ZIP** (`FrameworkForge_<mode>[_native]_twrp.zip`), alongside conditional `apply_rom_patches.sh` & `rollback_rom_patches.sh` scripts. Use `--no-export`, `--no-module-zip`, or `--no-twrp-zip` to skip either ZIP.

## Device Compatibility: Default (Rootless) vs `--native`

Choose the build mode based on your device's hardware keystore generation (`getprop ro.product.first_api_level` / `ro.vendor.api_level`):

| Device Category | Hardware Profile | Example Devices | Required Mode for Play Protect Certified (`DEVICE`) | Why |
| :--- | :--- | :--- | :--- | :--- |
| **Non-RKP / Legacy KeyMint** | Launched on **Android <= 12** (`first_api_level <= 32`), Keymaster / KeyMint 1–2, **no RKP**, no StrongBox | POCO F3 (`alioth`), POCO F4 (`munch`), POCO F4 GT (`ingres`), POCO X4 GT (`xaga`), Xiaomi 12 / 12 Pro / 12S / 12T Pro (`cupid`/`zeus`/`diting`), Redmi K40 / K50 series, and other Android <= 12 launch devices | **Default (Pure-JAR Rootless)**<br>`--mode spoof` or `--mode both` | Attestation flows through Java `framework.jar` → `KeyboxVaultService` (`services.jar`) with zero daemons and zero `resetprop`. |
| **Modern RKP / StrongBox / KeyMint 3+** | Launched on **Android 13+** (`first_api_level >= 33` / `ro.vendor.api_level >= 33` or `202404+`), **RKP (Remote Key Provisioning)**, StrongBox, KeyMint 3 / 4 / 5 | POCO F5 / F5 Pro (`marble`/`mondrian`), POCO F6 / F6 Pro (`peridot`/`vermeer`), POCO F7 / F7 Pro / F7 Ultra (`onyx`/`zorn`/`miro`), POCO X6 Pro / X7 Pro (`duchamp`/`rodin`), Xiaomi 13 / 14 / 15 series (`fuxi`/`houji`/`dada`), Redmi K60 / K70 / K80 & Turbo 3 / 4 series, and other Android 13+ launch devices | **`--native`** *(aliases: `--legacy`, `--legacy-daemon`)*<br>`--mode spoof --native` or `--mode both --native` | Play Integrity / DroidGuard enforces modern hardware-backed attestation that talks directly to native `/system/bin/keystore2` (including DB `authorizations`) and checks global system properties outside Java/ART. **Both** `TEESimulator-RS` and global `resetprop` (`bootprops_spoof.sh`) are required together to pass **Certified**; default in-framework mode stays `MEETS_BASIC_INTEGRITY` on these devices. |

## Documentation

- **[Complete Termux Build & Usage Guide](doc/TERMUX_SPOOF_GUIDE.md)** — Beginner-to-advanced Termux setup (`aapt2`, `apktool` heap, `framework-res.apk`), all 9 features, CLI reference, build recipes, installation, health checks, and troubleshooting.
- **[Architecture & Smali Hook Reference](doc/SMALI_HOOKS_GUIDE.md)** — Exact DEX splits, smali hook points, Binder IPC codes, and system properties.
- **Manual Native ROM Integration Guides (EROFS / `.img` Repack)** — [English](doc/ROM_INTEGRATION_GUIDE_eng.md) | [Bahasa Indonesia](doc/ROM_INTEGRATION_GUIDE_bahasa.md) *(also bundled automatically into `--native` TWRP ZIPs)*.

## Screenshots

| Spoofing & Integrity — Top (`spoof-ui`) | Spoofing & Integrity — Keystore & Apps (`spoof-ui`) | CN Notification Fix (`notif-ui`) |
| :---: | :---: | :---: |
| <img src="screenshots/spoof_ui.png" alt="Spoofing &amp; integrity — Master, Play Integrity &amp; Device profile" width="260" /> | <img src="screenshots/spoof_ui_2.png" alt="Spoofing &amp; integrity — Hardware keystore &amp; App spoofing" width="260" /> | <img src="screenshots/notif_ui.png" alt="CN notification fix Settings UI" width="260" /> |

## Structure

```text
FrameworkForgePatcher/
├── patcher.py                  # Unified CLI entry point
├── patcher/
│   ├── __init__.py             # Feature registry & pure-JAR default presets
│   ├── common.py               # Shared DEX/Smali/APK/diff/fs_config utilities
│   ├── spoof_patcher.py        # PIF, KeyboxVault (services.jar), and FLAG_SECURE logic
│   ├── teesim_patcher.py       # Native /system_ext TEESimulator-RS & BootProps integration (--native)
│   ├── notif_patcher.py        # CN notification fix and PowerKeeper logic
│   ├── settings_patcher.py     # Settings.apk UI layering, conditional flag-secure XML filter & zipalign
│   ├── partition_installer.py  # Conditional apply/rollback partition scripts & TWRP/OrangeFox ZIP exporter
│   └── module_exporter.py      # KernelSU/APatch/Magisk ZIP packager
├── spoof/                      # Spoof & KeyboxVault Java/JNI/Smali/DEX/XML/prebuilt assets
├── teesim/                     # Native TEESimulator-RS & BootProps assets (--native)
├── notif/                      # CN notification fix Java/Smali/XML assets
├── doc/                        # Architecture, Smali hooks & Termux guides
├── patches/                    # Generated unified .diff files
├── screenshots/                # Settings UI screenshots
├── rom_targets/                # Stock ROM inputs (untracked)
└── out/                        # Patched outputs (untracked)
```

## Quick Start & Build Instructions

Place your stock ROM binaries inside `rom_targets/`:
- **Spoof preset without `flag-secure`**: `framework.jar`, `services.jar`, `Settings.apk`
- **Spoof preset with `flag-secure`** *(default)*: `framework.jar`, `services.jar`, `miui-services.jar`, `Settings.apk`
- **CN Notification Fix preset**: `miui-services.jar`, `PowerKeeper.apk`, `Settings.apk`

```bash
# List all 9 selectable features
python3 patcher.py --list-features

# Default full Pure-JAR rootless build (auto-exports BOTH module.zip and twrp.zip + apply/rollback scripts)
python3 patcher.py --mode both --no-deploy

# Pure-JAR Spoofing + KeyboxVault + FLAG_SECURE + Settings UI (exports module.zip + twrp.zip)
python3 patcher.py --mode spoof --no-deploy

# Pure-JAR Spoofing WITHOUT flag-secure (omits 'Disable secure window flag' from Settings.apk & skips miui-services.jar)
python3 patcher.py --mode spoof --no-flag-secure --no-deploy

# CN Notification Fix only (exports module.zip + twrp.zip)
python3 patcher.py --mode notif --no-deploy

# Modern RKP / StrongBox / KeyMint 3+ devices (first_api_level >= 33, e.g. POCO F5/F6/F7, Xiaomi 13/14/15, Redmi K60/K70/K80):
# REQUIRED for Certified — enables native TEESimulator-RS + global resetprop boot-props (auto-disables keybox-vault)
python3 patcher.py --mode spoof --native --no-deploy
python3 patcher.py --mode both --native --no-deploy
# Note: --legacy and --legacy-daemon remain supported as aliases for --native

# Hybrid: keep Pure-JAR keybox-vault and add global resetprop boot-props only
python3 patcher.py --mode spoof --with-boot-props --no-deploy

# Instant repack of existing out/ artifacts into both ZIPs (~15s), or skip one ZIP
python3 patcher.py --mode spoof --pack-only
python3 patcher.py --mode spoof --no-deploy --no-twrp-zip    # Module ZIP only
python3 patcher.py --mode spoof --no-deploy --no-module-zip  # TWRP ZIP only
python3 patcher.py --mode spoof --no-deploy --no-export      # Raw files + apply_rom_patches.sh only
```

> Building on Android in **Termux**? Follow the mandatory Termux setup (`aapt2` replacement, `apktool` 2 GB heap, `framework-res.apk`) in [doc/TERMUX_SPOOF_GUIDE.md](doc/TERMUX_SPOOF_GUIDE.md) before running `patcher.py`.

## Credits & References

> Referenced for concepts and hook points during development (no third-party GPL/AGPL source or binaries are redistributed here):

- **Play Integrity Fix [INJECT]** (`chiteroman`, `KOWX712`) — Reference for `pif.json`/`pif.prop` profiles, GMS/Play Store build spoofing, and native property virtualization behavior
- **AlwaysStrong** (`Evokerr`, `JingMatrix`, `Enginex0`, `osm0sis`, `KOWX712`) — Reference for Strong Integrity, keybox mirror fetching, Google CRL verification, and attestation flow
- **Obito (XdPreference Inject Module)** — `Settings.apk` XML preference-injection concept
- **Kaorios Toolbox** ([hzzmonetvn/Kaorios-Toolbox](https://github.com/hzzmonetvn/Kaorios-Toolbox)) — Android 17 AOSP `framework.jar` hook-point reference
- **Apktool**, **smali / baksmali**, **zipalign**, and **KernelSU / APatch / Magisk (`kam.toml`)** — Build and module packaging tooling

## License

Licensed under the [FrameworkForgePatcher Non-Commercial Attribution License](LICENSE) — Copyright (c) 2026 **Jefino9488**.

- **Mandatory Credit**: Any use, fork, ROM/port build, or module release using this project must clearly credit **Jefino9488** and link to `https://github.com/Jefino9488/FrameworkForgePatcher`.
- **No Paid Use**: Selling, monetizing, paywalling, or shipping inside paid/VIP ROMs or modules is strictly prohibited.
- **No False Authorship**: Claiming this project, its patches, or derivatives as self-made, or removing copyright/author notices, is not allowed.
