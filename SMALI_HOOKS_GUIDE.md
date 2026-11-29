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

## 2. Complete `FLAG_SECURE` Bypass (`flag-secure`)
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

## 3. CN Notification Fix (`notif-core`, `powerkeeper`)
Controlled via `persist.sys.notiffix.{enable,keep_gms,bypass_bg,swipe_protect}` (default `true`):
- **`miui-services.jar`**:
  - Injects `com/miui/server/notiffix/CnNotifFixHook.smali` into `classes2.dex`
  - `PolicyManagerConfig`, `DomesticPolicyManager`, `InternationalPolicyManager`, `GreezeManagerService`, `GreezeManagerService$11`, `AurogonImmobulusMode`, `PolicyMaker`, `WakePathChecker`
  - `JobServiceContextImpl`, `NotificationManagerServiceImpl`, `BroadcastQueueModernStubImpl`, `AutoStartManagerServiceStubImpl`, `ProcessManagerService`, `ProcessSceneCleaner`
- **`PowerKeeper.apk`**: `GmsObserver.updateFrameworkGmsNetStatus` & `CloudUpdateHideMode`

## 4. Native Settings UI (`spoof-ui`, `notif-ui`)
- **Settings -> Additional settings -> Spoofing & integrity** (`SpoofSettingsFragment`, `smali_classes13`)
- **Settings -> Notifications & status bar -> CN notification fix** (`NotifFixSettingsFragment`, `smali_classes14`)
