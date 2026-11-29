# Native App Spoofing & Play Integrity Fix — Smali Hook Reference Guide

This reference guide documents all framework and Settings.apk modification points for manual auditing or porting across different ROM releases.

---

## 1. `framework.jar` Modifications

### Hook 1: Process Startup Interception (`ActivityThread.smali`)
- **Target File**: `android/app/ActivityThread.smali` (in `classes.dex`)
- **Target Method**: `handleBindApplication(Landroid/app/ActivityThread$AppBindData;)V`
- **Anchor**: Right after `iput-object vX, vY, Landroid/app/ActivityThread;->mBoundApplication:Landroid/app/ActivityThread$AppBindData;`
- **Insertion**:
```smali
    # --- Native Spoof Hook ---
    invoke-static {vX}, Landroid/security/spoof/NativeSpoofHook;->init(Ljava/lang/Object;)V
    # -------------------------
```
- **Rationale**: Executes on application cold boot before any application code, ContentProvider, or Activity can query device identifiers.

---

### Hook 2: Google Photos Feature Spoofing (`ApplicationPackageManager.smali`)
- **Target File**: `android/app/ApplicationPackageManager.smali` (in `classes.dex`)
- **Target Method**: `hasSystemFeature(Ljava/lang/String;I)Z`
- **Insertion**: Immediately after parameter declarations at method entry:
```smali
    # --- Native Spoof SystemFeature Hook ---
    invoke-static {p1, p2}, Landroid/security/spoof/NativeSpoofHook;->hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :cond_stock_has_feature
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    return v0
    :cond_stock_has_feature
    # ---------------------------------------
```
- **Rationale**: Returns `TRUE` for `com.google.android.feature.PIXEL_2016_EXPERIENCE` when queried by `com.google.android.apps.photos`, enabling unlimited original quality backup.

---

### Hook 3: Build & Build$VERSION Field Un-Finalization
- **Target Files**: `android/os/Build.smali` and `android/os/Build$VERSION.smali` (in `classes3.dex`)
- **Action**: Strip `final` access modifier and set static default to `null`:
  - `BRAND`, `BRAND_FOR_ATTESTATION`, `DEVICE`, `DEVICE_FOR_ATTESTATION`
  - `FINGERPRINT`, `HARDWARE`, `ID`, `MANUFACTURER`, `MANUFACTURER_FOR_ATTESTATION`
  - `MODEL`, `MODEL_FOR_ATTESTATION`, `PRODUCT`, `PRODUCT_FOR_ATTESTATION`, `TIME`
  - `RELEASE`, `SECURITY_PATCH`, `DEVICE_INITIAL_SDK_INT`
- **Rationale**: Allows `NativeSpoofHook` to dynamically mutate device properties per-process in memory without bytecode verification faults.

---

### Hook 4: KeyStore Attestation Interception (`AndroidKeyStoreSpi.smali`)
- **Target File**: `android/security/keystore2/AndroidKeyStoreSpi.smali` (in `classes3.dex`)
- **Target Method**: `engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;`
- **Insertion**: Before returning the leaf-and-CA certificate array:
```smali
    # --- Native Spoof KeyStore Intercept ---
    invoke-static {vX}, Landroid/security/spoof/NativeSpoofHook;->interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;
    move-result-object vX
    # ---------------------------------------
```
- **Rationale**: Detects `droidguard` in the stack trace and throws `UnsupportedOperationException`, forcing Google Play Services to fall back to Basic Attestation where certified Beta fingerprints pass `MEETS_DEVICE_INTEGRITY`.

---

### Hook 5: NativeSpoofHook Engine Payload
- **Target File**: Injected as `classes7.dex` into `framework.jar`.
- **Package**: `android.security.spoof.NativeSpoofHook`
- **Features**:
  - Independent Master Switches: `persist.sys.spoof.pif_master`, `persist.sys.spoof.custom_master`, `persist.sys.spoof.photos`
  - Selective app targeting: `persist.sys.spoof.pif_gms`, `persist.sys.spoof.pif_vending`, `persist.sys.spoof.pif_apps`
  - Dynamic PIF loader: `/data/system/pif.json` with hot-reload
  - Custom per-app device spoofing: `/data/system/custom_spoof.json`

---

## 2. `Settings.apk` Modifications

### Hook 1: Additional Settings Menu Entry (`OtherPersonalSettings.smali`)
- **Target File**: `com/android/settings/personal/OtherPersonalSettings.smali` (in `classes3.dex`)
- **Target Method**: `onCreate(Landroid/os/Bundle;)V`
- **Insertion**: Preceding `return-void`:
```smali
    # --- Inject Device Spoofing & Play Integrity Preference ---
    new-instance v0, Landroidx/preference/Preference;
    iget-object v1, p0, Lcom/android/settings/personal/OtherPersonalSettings;->mContext:Landroid/content/Context;
    invoke-direct {v0, v1}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V
    const-string v1, "device_spoof_pif_settings"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setKey(Ljava/lang/String;)V
    const-string v1, "Device Spoofing & Play Integrity"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V
    const-string v1, "Manage Play Integrity Fix, Google Photos unlimited backup, and custom app device models"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
    const-string v1, "com.android.settings.spoof.SpoofSettingsFragment"
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setFragment(Ljava/lang/String;)V
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;
    move-result-object v1
    if-eqz v1, :cond_no_spoof_screen
    invoke-virtual {v1, v0}, Landroidx/preference/PreferenceGroup;->addPreference(Landroidx/preference/Preference;)Z
    :cond_no_spoof_screen
```

### Hook 2: Settings UI Payload (`classes13.dex`)
- **Target File**: Injected as `classes13.dex` into `Settings.apk`.
- **Contents**:
  - `com.android.settings.spoof.SpoofSettingsFragment`: Master switch toggles, PIF GMS/Play Store toggles, banking app picker dialog, `pif.json` importer, and custom per-app device model/brand manager.
  - `androidx.preference.Xd*`: Custom preference UI components.

---

## 3. `services.jar` Modifications (FLAG_SECURE Bypass)

### Hook 1: WindowState Security Interception (`WindowState.smali`)
- **Target File**: `com/android/server/wm/WindowState.smali` (in `classes4.dex`)
- **Target Method**: `isSecureLocked()Z`
- **Insertion**: Checks `persist.sys.spoof.disable_secure_window`:
```smali
    # --- Native Spoof Disable Secure Window Hook ---
    const-string v0, "persist.sys.spoof.disable_secure_window"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :cond_spoof_secure_continue
    const/4 v0, 0x0
    return v0
    :cond_spoof_secure_continue
    # -----------------------------------------------
```

### Hook 2: WindowManagerService Disable Secure Check (`WindowManagerService.smali`)
- **Target File**: `com/android/server/wm/WindowManagerService.smali` (in `classes4.dex`)
- **Target Method**: `getDisableSecureWindows()Z`
- **Insertion**: Checks `persist.sys.spoof.disable_secure_window`:
```smali
    # --- Native Spoof Disable Secure Window Hook ---
    const-string v0, "persist.sys.spoof.disable_secure_window"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :cond_spoof_wms_continue
    const/4 v0, 0x1
    return v0
    :cond_spoof_wms_continue
    # -----------------------------------------------
```
