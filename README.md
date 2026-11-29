# FrameworkForgePatcher

Modular Android 17 / HyperOS 4 binary patcher combining:
- **Native Spoof & Play Integrity Fix (`pif`)**: `NativeSpoofHook` (`framework.jar` + `libnativespoof.so`), KeyStore attestation intercept, Google Photos Pixel XL backup, per-app device profiles.
- **Complete `FLAG_SECURE` & Capture Bypass (`flag-secure`)**: `SurfaceView`, `SurfaceControl`, `ScreenCapture`, `WindowState`, `WindowManagerService`, and HyperOS `WindowManagerServiceImpl`.
- **CN HyperOS Notification Fix (`notif-core`, `powerkeeper`)**: Toggleable GMS keep-alive (`Greeze` / `PowerKeeper`), `InternationalPolicyManager` push routing, `WakePathChecker` / `AutoStart` / `JobScheduler` / `FullScreenIntent` bypass, and Recents swipe push-process protection while keeping CN UI (`ro.miui.build.region=cn`) intact.
- **Native Settings Integration (`spoof-ui`, `notif-ui`)**: Clean preference screens injected into `Settings.apk`.
- **Flashable Module Export**: KernelSU / APatch / Magisk systemless ZIP exporter (`--export-module`, `kam.toml`-compatible).

## Structure

```text
FrameworkForgePatcher/
├── patcher.py                  # Unified CLI entry point
├── patcher/
│   ├── common.py               # Shared DEX/Smali/APK/diff/fs_config utilities
│   ├── spoof_patcher.py        # PIF, per-app spoof, and FLAG_SECURE logic
│   ├── notif_patcher.py        # CN notification fix and PowerKeeper logic
│   ├── settings_patcher.py     # Settings.apk UI layering + zipalign
│   └── module_exporter.py      # KernelSU/APatch/Magisk ZIP packager
├── spoof/                      # Spoof JNI/Java/Smali/XML/prebuilt assets
├── notif/                      # CN notification fix Java/Smali/XML assets
├── patches/                    # Generated unified .diff files
├── rom_targets/                # Stock ROM inputs (untracked)
└── out/                        # Patched outputs (untracked)
```

## Usage

```bash
# List selectable features
python3 patcher.py --list-features

# Full build (both Spoof/FLAG_SECURE + CN Notification Fix) & deploy to ROM kitchen
python3 patcher.py --mode both

# Preset modes
python3 patcher.py --mode spoof
python3 patcher.py --mode notif

# Select exact features or skip specific ones
python3 patcher.py --only pif,flag-secure,spoof-ui
python3 patcher.py --only notif-core,powerkeeper,notif-ui
python3 patcher.py --mode both --skip powerkeeper
python3 patcher.py --mode spoof --no-flag-secure

# Custom input/output dirs + flashable KernelSU/APatch/Magisk module ZIP
python3 patcher.py --mode both --input-dir /path/to/stock --output-dir /path/to/out --export-module
```

## License & Credits

Licensed under the [FrameworkForgePatcher Non-Commercial Attribution License](LICENSE) — Copyright (c) 2026 **Jefino9488**.

- **Mandatory Credit**: Any use, fork, ROM/port build, or module release using this project must clearly credit **Jefino9488** and link to `https://github.com/FrameworksForge/FrameworkForgePatcher`.
- **No Paid Use**: Selling, monetizing, paywalling, or shipping inside paid/VIP ROMs or modules is strictly prohibited.
- **No False Authorship**: Claiming this project, its patches, or derivatives as self-made, or removing copyright/author notices, is not allowed.
