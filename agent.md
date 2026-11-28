# Native Spoof & Play Integrity Fix (PIF) Integration

## Overview
This project integrates app spoofing (e.g., Google Photos unlimited backup, high-refresh-rate game unlocks) and Play Integrity Fix (PIF) directly into the native HyperOS / AOSP ROM framework (`framework.jar`, `services.jar`) and `Settings.apk`.
The goal is to eliminate any dependency on third-party daemon apps (like Kaori Toolbox) or root modules (Magisk, KernelSU, Zygisk).

---

## Workspace Structure
- `references/`: Reference repositories
  - `Kaorios-Toolbox`: Spoofing logic, target packages, system property mappings
  - `PlayIntegrityFix`: Play Integrity attestation spoofing mechanics and build fingerprint injection
  - `XdPreference`: Xiaomi/AOSP-style modern Settings preference components and UI patterns
- `rom_targets/`: Target ROM binaries copied from `/home/jefino9488/MIO-KITCHEN/hos4_new/`
  - `framework.jar` (50MB)
  - `services.jar` (39MB)
  - `Settings.apk` (116MB)
- `agent.md`: Project guidelines, architectural decisions, and roadmap tracking.

---

## Architecture Decisions (Finalized via /grill-me + User Feedback)
1. **Persistence & Configuration Storage**:
   - `Settings.System` and System Properties (`persist.sys.spoof.*`).
   - Zero IPC latency on cold boot; supports per-app profile assignment.
2. **Independent Master Switches**:
   - **Play Integrity Master Switch** (`persist.sys.spoof.pif_master`): Completely disables PIF when OFF; stock ROM identity & KeyStore attestation restored 100%.
   - **Custom App / Game Spoofing Master Switch** (`persist.sys.spoof.custom_master`): Controls per-app custom model/brand spoofing independently.
   - **Google Photos Master Switch** (`persist.sys.spoof.photos`): Operates independently to spoof Pixel XL for unlimited backup.
3. **PIF Fingerprints & App Targeting**:
   - Hybrid approach: Built-in certified Google Beta profile out-of-the-box (`kodiak_beta` Android 17).
   - Selectable App Targeting: PIF is NOT applied globally. Users choose targeted apps (GMS, Play Store, or custom apps via picker).
   - Dynamic Import / Hot-Reload: "Import pif.json" button in Settings updates fingerprints on-the-fly without rebooting.
   - KeyStore Hook: `AndroidKeyStoreSpi.engineGetCertificateChain` throws `UnsupportedOperationException` when called by `droidguard` (only if PIF master switch is ON).
4. **Settings UI Placement**:
   - Integrated inside **Additional Settings** (`OtherSpecialFeatureSettings`).
5. **Build & Patch Pipeline**:
   - Automated Python patch pipeline producing `framework.jar` and `Settings.apk` directly.
   - Generates and saves unified `.diff` patch files and `SMALI_HOOKS_GUIDE.md` for manual reproduction and auditing.
   - Untouched DEX splits verified byte-for-byte.

---

## Task Tracking
- [x] **Step 1: Environment & Workspace Setup**
- [x] **Step 2: Analysis & Understanding**
- [x] **Step 3: Interactive Alignment (/grill-me)**
- [x] **Step 4: Step-by-Step Implementation Plan (/plan)**
- [x] **Execution & Verification**
  - [x] Phase 1: Framework Native Spoof Engine (`NativeSpoofHook.smali`, hooks in `ActivityThread`, `ApplicationPackageManager`, `Build`, `AndroidKeyStoreSpi`)
  - [x] Phase 2: Settings.apk Preferences & UI (`SpoofSettingsFragment`, `XdPreference`, Additional Settings entry)
  - [x] Phase 3: Python Build Pipeline (`build_native_spoof.py`, diff generation, `SMALI_HOOKS_GUIDE.md`)
  - [x] Phase 4: Bytecode Verification & Hash Assertions
  - [x] Phase 5: Walkthrough & Delivery
- [x] Phase 6: Deployed to ROM Kitchen (`hos4_new/`) with verified stock backup
- [x] Phase 7: Option B Implementation (`apktool b --copy-original`, `XdPreference` XML components, `device_spoof_pif_settings.xml`, live on-device testing)

---

## Output Artifacts & Deliverables
- Patched Framework JAR: `native-spoof-pif/out/framework.jar` (50MB)
- Patched Settings APK: `native-spoof-pif/out/Settings.apk` (116MB, Option B with `XdPreference` and `--copy-original`)
- Deployed Framework: `hos4_new/system/system/framework/framework.jar`
- Deployed Settings: `hos4_new/system_ext/priv-app/Settings/Settings.apk`
- Stock Backup Folder: `hos4_new/stock_backup_native_spoof/`
  - `framework.jar` (Stock SHA-256: `9d520b08136268adcfa6825c4496a5a4434a7e68546584ce98fc87116aaedc97`)
  - `Settings.apk` (Stock SHA-256: `c696d9f4bdb1e2b7dfccad6bb8295cead16d0b3e5bc3b4bf68e2193d60752ef3`)
  - `sha256.txt`

- Unified Smali & XML Patches:
  - `native-spoof-pif/patches/framework_hooks.diff`
  - `native-spoof-pif/patches/settings_xml.diff`
- Reference Manual Guide: `native-spoof-pif/SMALI_HOOKS_GUIDE.md`
- Standalone Automated Pipeline: `native-spoof-pif/build_native_spoof.py`
