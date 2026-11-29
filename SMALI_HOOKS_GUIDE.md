# CN HyperOS Notification Fix — Smali Hook & Architecture Reference

This standalone pipeline fixes delayed and missing push notifications on CN HyperOS 4 (Android 17) while keeping CN UI (`ro.miui.build.region=cn`, `ro.product.mod_device=xaga`, `miui.os.Build.IS_INTERNATIONAL_BUILD=false`) intact.

## SystemProperties Controls
All fixes are dynamically toggleable via **Settings -> Notifications & status bar -> CN notification fix**:
- `persist.sys.notiffix.enable` (default `true`): Master switch
- `persist.sys.notiffix.keep_gms` (default `true`): Prevents Greeze & PowerKeeper from freezing GMS/FCM (`com.google.android.gms`) or deferring GCM/FCM broadcasts while screen is off
- `persist.sys.notiffix.bypass_bg` (default `true`): Switches Greeze/Aurogon (`PolicyManagerConfig`) to `InternationalPolicyManager` + `ConfigManager.isGlobal=true`, exempts `JobScheduler` jobs, bypasses `WakePathChecker` `0x2718` blocks, grants `FullScreenIntent`, and allows push-capable app service/broadcast restarts
- `persist.sys.notiffix.swipe_protect` (default `true`): Removes UI task card on Recents swipe-up without killing FCM/push-capable background app processes

## Modified Targets
1. `/system_ext/framework/miui-services.jar`:
   - Injected `com/miui/server/notiffix/CnNotifFixHook.smali` into `classes2.dex`
   - `PolicyManagerConfig` (`isCnModel`, `setCnModel`), `DomesticPolicyManager.deferBroadcast`, `InternationalPolicyManager.isPushApp`, `GreezeManagerService` (`triggerGMSLimitAction`, `updateGmsNetStatus`, `isAllowByGoogleFreeze`, `isAllowBroadcast`), `GreezeManagerService$11.run`, `AurogonImmobulusMode.triggerQuickFreezeAction`, `PolicyMaker` (`isGoogleApps`), `WakePathChecker`
   - `JobServiceContextImpl.checkIfCancelJob`, `NotificationManagerServiceImpl.checkFullScreenIntent`, `BroadcastQueueModernStubImpl`, `AutoStartManagerServiceStubImpl`, `ProcessManagerService.isForceStopEnable`, `ProcessSceneCleaner` (`handleSwipeKill`, `killAppForHasOtherTask`)
2. `/system_ext/app/PowerKeeper/PowerKeeper.apk`:
   - `GmsObserver.updateFrameworkGmsNetStatus` & `CloudUpdateHideMode` (`gms_control` default)
3. `/system_ext/priv-app/Settings/Settings.apk`:
   - Added `res/xml/cn_notif_fix_settings.xml`, entry in `res/xml/notification_status_bar_settings.xml`, and `com.android.settings.notiffix.NotifFixSettingsFragment`
