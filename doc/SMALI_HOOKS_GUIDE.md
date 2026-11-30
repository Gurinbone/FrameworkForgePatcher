# FrameworkForgePatcher — Architecture & Smali Hook Reference

Unified, modular HyperOS 4 (Android 17) patcher for CN-based ROMs:
- Keeps CN UI (`ro.miui.build.region=cn`, `ro.product.mod_device=xaga`, `miui.os.Build.IS_INTERNATIONAL_BUILD=false`) intact.
- Features are individually selectable via `patcher.py --only / --skip`.

---

## 1. Spoof & Play Integrity (`pif`)
- **`framework.jar`**:
  - `classes.dex`: `ActivityThread.handleBindApplication` -> `NativeSpoofHook.init(Object)`; `ApplicationPackageManager.hasSystemFeature` -> `NativeSpoofHook.hasSystemFeature`
  - `classes3.dex`: Un-finalizes `Build` & `Build$VERSION` fields; hooks `SystemProperties` & `AndroidKeyStoreSpi.engineGetCertificateChain`
  - `classes7.dex`: Injected `NativeSpoofHook` engine payload (`persist.sys.spoof.master`, `pif_gms`, `pif_vending`, `photos`, `/data/system/pif.json`, `/data/system/keybox.xml`)
- **Native library**: `/system/lib64/libnativespoof.so`

## 2. Native Hardware Key Attestation (`teesim`)
Zero-`/data/adb`, non-Zygisk ROM integration in `/system_ext`:
- **`/system_ext/etc/teesim/`**: `supervisor`, `daemon`, `inject`, `libTEESimulator.so`, patched `tee_classes.dex` (`/data/system/teesim` & `/system_ext/lib64/libcertgen.so`), `teesim_sync`, `default_target.txt`, `default_security_patch.txt`
- **`/system_ext/lib64/libcertgen.so`**: Native Rust certificate chain generator
- **`/system_ext/etc/init/init.teesim.rc`**: Native `init` service (`teesim_sync` + `teesim`, domain `u:r:teesim:s0`)
- **Settings UI bridge (`teesim_sync`)**: Inotify daemon watching `/data/system/keybox.xml` & `/data/system/pif.json` written by `SpoofSettingsFragment`:
  - Syncs `keybox.xml` -> `/data/system/teesim/keybox.xml` (`0600 root:root`) and `SECURITY_PATCH` -> `/data/system/teesim/security_patch.txt`
  - Locks `/data/system/keybox.xml` to `0640 system:system` and removes `/data/local/tmp/keybox.xml` so Settings UI retains full read/write visibility while `NativeSpoofHook` in GMS sees `canRead() == false` and cleanly passes hardware attestation through to `TEESimulator-RS`
- **SELinux**: Merged into `/system_ext/etc/selinux/{system_ext_sepolicy.cil,system_ext_file_contexts}` and verified via `/system/bin/secilc`

## 3. Native Bootloader / Verified Boot Props (`boot-props`)
- **`/system_ext/bin/resetprop`** + **`/system_ext/bin/bootprops_spoof.sh`**: Dual-stage `post-fs-data` (`exec_start`) and `sys.boot_completed=1` override for `ro.boot.verifiedbootstate=green`, `ro.boot.vbmeta.device_state=locked`, `ro.boot.flash.locked=1`, `ro.secureboot.lockstate=locked`, `ro.boot.veritymode=enforcing`, `ro.boot.vbmeta.size`, `ro.boot.vbmeta.digest`, `release-keys`/`user`, and `persist.log.tag.TEESimulator=S`
- **`/system_ext/etc/init/init.bootprops.rc`** & **`/system_ext/etc/init/init.secureboot.rc`** (`orange -> locked` at `on init`)

## 4. Complete `FLAG_SECURE` Bypass (`flag-secure`)
Gated by `persist.sys.spoof.disable_secure_window`:
- **`framework.jar`**:
  - `classes4.dex`: `SurfaceView.setSecure(Z)`, `SurfaceControl$Builder.setSecure(Z)`, `SurfaceControl$Transaction.setSecure(sc, Z)` -> force `false`
  - `classes5.dex`: `ScreenCaptureInternal$CaptureArgs$Builder.setSecureContentPolicy(I)`, `ScreenCapture$ScreenCaptureParams$Builder.setSecureContentPolicy(I)` -> force `1` (`SECURE_CONTENT_POLICY_CAPTURE`)
- **`services.jar`** (`classes4.dex`):
  - `WindowState.isSecureLocked()Z` (`false`), `WindowState.setSecureLocked(Z)` (`false`)
  - `WindowManagerService.getDisableSecureWindows()Z` (`true`), `WindowManagerService.getCaptureArgs(...)` (`miCaptureErrorCode = 0`)
- **`miui-services.jar`** (`classes.dex`):
  - `WindowManagerServiceImpl.lambda$notAllowCaptureDisplay$14()` -> return `false`
  - `WindowManagerServiceImpl.onSecureChangedListener()` -> force `hasSecure = false`

## 5. CN Notification Fix (`notif-core`, `powerkeeper`)
Controlled via `persist.sys.notiffix.{enable,keep_gms,bypass_bg,swipe_protect}` (default `true`):
- **`miui-services.jar`**:
  - Injects `com/miui/server/notiffix/CnNotifFixHook.smali` into `classes2.dex`
  - `PolicyManagerConfig`, `DomesticPolicyManager`, `InternationalPolicyManager`, `GreezeManagerService`, `GreezeManagerService$11`, `AurogonImmobulusMode`, `PolicyMaker`, `WakePathChecker`
  - `JobServiceContextImpl`, `NotificationManagerServiceImpl`, `BroadcastQueueModernStubImpl`, `AutoStartManagerServiceStubImpl`, `ProcessManagerService`, `ProcessSceneCleaner`
- **`PowerKeeper.apk`**: `GmsObserver.updateFrameworkGmsNetStatus` & `CloudUpdateHideMode`

## 6. Native Settings UI (`spoof-ui`, `notif-ui`)
- **Settings -> Additional settings -> Spoofing & integrity** (`SpoofSettingsFragment`, `smali_classes13`)
- **Settings -> Notifications & status bar -> CN notification fix** (`NotifFixSettingsFragment`, `smali_classes14`)
