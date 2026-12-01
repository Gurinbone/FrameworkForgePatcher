# FrameworkForgePatcher

Modular Android 17 / HyperOS 4 binary patcher with a **Pure-JAR, rootless-ready v2.0 architecture** (zero background daemons, zero `init.rc`, zero SELinux CIL, zero `resetprop` by default — works both embedded directly into `/system` & `/system_ext` **without root** and as a flashable **KernelSU / APatch / Magisk** module):

- **Native Spoof & Play Integrity Fix (`pif`)**: `NativeSpoofHook` (`framework.jar` + `libnativespoof.so`), PIFork-aligned `first_api_level` handling, Play Store fingerprint-only spoofing, rootless Java/JNI Verified Boot & bootloader property spoofing, KeyStore2 Vault client hooks, Google Photos Pixel XL backup, and per-app device profiles.
- **Rootless In-SystemServer Keybox Vault (`keybox-vault`)**: Runs directly inside `system_server` (`services.jar` `classes5.dex`, hooked into `ActivityManagerService.onTransact('_KBV')` & `finishBooting()`). Keeps `/data/system/keybox.xml` locked at `0600 system:system` (private keys never leave `system_server`), generates X.509 attestation leaf chains (`buildSyntheticLeaf` / `resignLeafHack`), and includes built-in **AlwaysStrong mirror + live Google CRL** validation & boot/daily auto-fetch.
- **Complete `FLAG_SECURE` & Capture Bypass (`flag-secure`)**: 12 coordinated hooks across `framework.jar` (`SurfaceView`, `SurfaceControl`, `ScreenCapture`), `services.jar` (`WindowState`, `WindowManagerService`), and `miui-services.jar` (`WindowManagerServiceImpl.notAllowCaptureDisplay` & `onSecureChangedListener`), all aligned to `default=true`. Its Settings UI toggle is **conditionally injected** only when `flag-secure` is enabled.
- **Native Settings Integration (`spoof-ui`, `notif-ui`)**: Injects **Spoofing & integrity** (including **Auto-fetch keybox**, **Fetch keybox**, official 23-model Google Pixel Canary/Beta fetcher, custom `pif.json`/`keybox.xml` import, SDK/TEE toggles, and per-app profile manager) and **CN notification fix** directly into `Settings.apk`.
- **CN HyperOS Notification Fix (`notif-core`, `powerkeeper`)**: Toggleable GMS keep-alive (`Greeze` / `PowerKeeper`), `InternationalPolicyManager` push routing, `WakePathChecker` / `AutoStart` / `JobScheduler` / `FullScreenIntent` bypass, and Recents swipe push-process protection while keeping CN UI (`ro.miui.build.region=cn`) intact.
- **Optional Legacy / Global Stacks (`teesim`, `boot-props`)**: Detached from default presets to keep builds rootless and daemon-free, but still selectable in one flag via `--legacy` (alias `--legacy-daemon`, switches from `keybox-vault` to `teesim` + `boot-props`) or granularly via `--with-teesim` / `--with-boot-props` / `--only`.
- **Dual Flashable Export (Default)**: Every build automatically exports **both** a systemless **KernelSU / APatch / Magisk module ZIP** (`FrameworkForge_<mode>_module.zip`) **and** a 1-tap **TWRP / OrangeFox direct-partition recovery ZIP** (`FrameworkForge_<mode>_twrp.zip`), alongside conditional `apply_rom_patches.sh` & `rollback_rom_patches.sh` scripts. Use `--no-export`, `--no-module-zip`, or `--no-twrp-zip` to skip either ZIP.

## Documentation

- **[Complete Termux Build & Usage Guide](doc/TERMUX_SPOOF_GUIDE.md)** — Beginner-to-advanced Termux setup (`aapt2`, `apktool` heap, `framework-res.apk`), all 9 features, CLI reference, build recipes, installation, health checks, and troubleshooting.
- **[Architecture & Smali Hook Reference](doc/SMALI_HOOKS_GUIDE.md)** — Exact DEX splits, smali hook points, Binder IPC codes, and system properties.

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
│   ├── teesim_patcher.py       # Optional legacy /system_ext TEESimulator-RS & BootProps integration
│   ├── notif_patcher.py        # CN notification fix and PowerKeeper logic
│   ├── settings_patcher.py     # Settings.apk UI layering, conditional flag-secure XML filter & zipalign
│   ├── partition_installer.py  # Conditional apply/rollback partition scripts & TWRP/OrangeFox ZIP exporter
│   └── module_exporter.py      # KernelSU/APatch/Magisk ZIP packager
├── spoof/                      # Spoof & KeyboxVault Java/JNI/Smali/DEX/XML/prebuilt assets
├── teesim/                     # Optional legacy TEESimulator-RS & BootProps assets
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

# Switch to legacy daemon stack (teesim + boot-props, auto-disables keybox-vault)
python3 patcher.py --mode spoof --legacy --no-deploy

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
