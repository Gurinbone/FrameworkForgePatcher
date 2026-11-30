# FrameworkForgePatcher

Modular Android 17 / HyperOS 4 binary patcher combining:
- **Native Spoof & Play Integrity Fix (`pif`)**: `NativeSpoofHook` (`framework.jar` + `libnativespoof.so`), KeyStore attestation intercept, Google Photos Pixel XL backup, per-app device profiles.
- **Native Hardware Key Attestation (`teesim`)**: Non-Zygisk, zero-`/data/adb` `TEESimulator-RS` ROM integration in `/system_ext` (`supervisor`, `daemon`, `inject`, `libTEESimulator.so`, patched `tee_classes.dex`, `libcertgen.so`, `init.teesim.rc`, SELinux CIL) plus `teesim_sync` native inotify bridge connecting the built-in Settings Import Keybox/PIF menu (`/data/system/keybox.xml`, `/data/system/pif.json`) to `/data/system/teesim/`.
- **Native Bootloader / Verified Boot Props (`boot-props`)**: Standalone `resetprop` + dual-stage `bootprops_spoof.sh` (`post-fs-data` + `boot_completed`) + `init.bootprops.rc` + `init.secureboot.rc` override (`orange -> locked`) + SELinux CIL.
- **Complete `FLAG_SECURE` & Capture Bypass (`flag-secure`)**: `SurfaceView`, `SurfaceControl`, `ScreenCapture`, `WindowState`, `WindowManagerService`, and HyperOS `WindowManagerServiceImpl`.
- **CN HyperOS Notification Fix (`notif-core`, `powerkeeper`)**: Toggleable GMS keep-alive (`Greeze` / `PowerKeeper`), `InternationalPolicyManager` push routing, `WakePathChecker` / `AutoStart` / `JobScheduler` / `FullScreenIntent` bypass, and Recents swipe push-process protection while keeping CN UI (`ro.miui.build.region=cn`) intact.
- **Native Settings Integration (`spoof-ui`, `notif-ui`)**: Clean preference screens injected into `Settings.apk`.
- **Flashable Module Export & Direct `/system_ext` Installer**: KernelSU / APatch / Magisk systemless ZIP exporter (`--export-module`, `kam.toml`-compatible) and ready-to-apply `/system_ext` overlay with `apply_system_ext.sh` / `rollback_system_ext.sh`.

## Screenshots

| Spoofing & Integrity (`spoof-ui`) | CN Notification Fix (`notif-ui`) |
| :---: | :---: |
| <img src="screenshots/spoof_ui.png" alt="Spoofing &amp; integrity Settings UI" width="320" /> | <img src="screenshots/notif_ui.png" alt="CN notification fix Settings UI" width="320" /> |

## Structure

```text
FrameworkForgePatcher/
├── patcher.py                  # Unified CLI entry point
├── patcher/
│   ├── common.py               # Shared DEX/Smali/APK/diff/fs_config utilities
│   ├── spoof_patcher.py        # PIF, per-app spoof, and FLAG_SECURE logic
│   ├── teesim_patcher.py       # Native /system_ext TEESimulator-RS & BootProps integration
│   ├── notif_patcher.py        # CN notification fix and PowerKeeper logic
│   ├── settings_patcher.py     # Settings.apk UI layering + zipalign
│   └── module_exporter.py      # KernelSU/APatch/Magisk ZIP packager
├── spoof/                      # Spoof JNI/Java/Smali/XML/prebuilt assets
├── teesim/                     # TEESimulator-RS & BootProps binaries, C source, init RCs, SELinux CIL
├── notif/                      # CN notification fix Java/Smali/XML assets
├── doc/                        # Architecture & Smali hook docs
├── patches/                    # Generated unified .diff files
├── screenshots/                # Settings UI screenshots
├── rom_targets/                # Stock ROM inputs (untracked)
└── out/                        # Patched outputs (untracked)
```

## Usage

```bash
# List selectable features
python3 patcher.py --list-features

# Full build (Spoof/TEESimulator-RS/BootProps/FLAG_SECURE + CN Notification Fix) & deploy to ROM kitchen
python3 patcher.py --mode both

# Preset modes
python3 patcher.py --mode spoof
python3 patcher.py --mode notif

# Stage native /system_ext TEESimulator-RS + BootProps integration only (no Zygisk, zero /data/adb)
python3 patcher.py --only teesim,boot-props --system-ext-dir /system_ext --output-dir ./out_teesim

# Select exact features or skip specific ones
python3 patcher.py --only pif,flag-secure,spoof-ui,teesim,boot-props
python3 patcher.py --only notif-core,powerkeeper,notif-ui
python3 patcher.py --mode both --skip powerkeeper
python3 patcher.py --mode spoof --no-flag-secure --no-teesim

# Custom input/output dirs + flashable KernelSU/APatch/Magisk module ZIP
python3 patcher.py --mode both --input-dir /path/to/stock --output-dir /path/to/out --export-module
```

## Credits & References

> Referenced for concepts and hook points during development (no third-party GPL/AGPL source or binaries are redistributed here):

- **Play Integrity Fix [INJECT]** (`chiteroman`, `KOWX712`) — Reference for `pif.json`/`pif.prop` profiles, GMS/Play Store build spoofing, and native property virtualization behavior
- **AlwaysStrong** (`Evokerr`, `JingMatrix`, `Enginex0`, `osm0sis`, `KOWX712`) — Separate module/project referenced for Strong Integrity & keybox attestation flow
- **Obito (XdPreference Inject Module)** — `Settings.apk` XML preference-injection concept
- **Kaorios Toolbox** ([hzzmonetvn/Kaorios-Toolbox](https://github.com/hzzmonetvn/Kaorios-Toolbox)) — Android 17 AOSP `framework.jar` hook-point reference
- **Apktool**, **smali / baksmali**, **zipalign**, and **KernelSU / APatch / Magisk (`kam.toml`)** — Build and module packaging tooling

## License

Licensed under the [FrameworkForgePatcher Non-Commercial Attribution License](LICENSE) — Copyright (c) 2026 **Jefino9488**.

- **Mandatory Credit**: Any use, fork, ROM/port build, or module release using this project must clearly credit **Jefino9488** and link to `https://github.com/Jefino9488/FrameworkForgePatcher`.
- **No Paid Use**: Selling, monetizing, paywalling, or shipping inside paid/VIP ROMs or modules is strictly prohibited.
- **No False Authorship**: Claiming this project, its patches, or derivatives as self-made, or removing copyright/author notices, is not allowed.
