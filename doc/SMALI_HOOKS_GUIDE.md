# FrameworkForgePatcher — Architecture & Smali Hook Reference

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
- **`teesim` (`TEESimulator-RS` + `teesim_sync`)**: Native `/system_ext/etc/teesim/` daemon stack (`supervisor`, `daemon`, `inject`, `tee_classes.dex`, `teesim_sync`, `/system_ext/lib64/{libTEESimulator.so,libcertgen.so}` with `/system_ext/etc/teesim/libTEESimulator.so` symlink, `init.teesim.rc`, SELinux CIL) that intercepts `/system/bin/keystore2` directly at the native Binder layer — required alongside `boot-props` for **Play Protect Certified** on **RKP / StrongBox / KeyMint 3+ devices (`first_api_level >= 33`)**.
- **`boot-props`**: Standalone `/system_ext/bin/resetprop` + dual-stage `bootprops_spoof.sh` (`post-fs-data` & `sys.boot_completed=1`) + `init.bootprops.rc` / `init.secureboot.rc` (`orange -> locked`, partition `build.tags`/`build.type`, `--delete` error props) for global native/C-level property spoofing across every process.
