package android.security.spoof;

import android.app.ActivityThread;
import android.hardware.security.keymint.KeyParameter;
import android.hardware.security.keymint.KeyParameterValue;
import android.hardware.security.keymint.Tag;
import android.os.Build;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Process;
import android.os.ServiceManager;
import android.os.SystemProperties;
import android.security.KeyStore2;
import android.security.KeyStoreException;
import android.security.KeyStoreSecurityLevel;
import android.system.keystore2.KeyDescriptor;
import android.system.keystore2.KeyEntryResponse;
import android.system.keystore2.KeyMetadata;
import android.util.Log;

import org.json.JSONObject;
import org.w3c.dom.Document;
import org.w3c.dom.NodeList;

import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileReader;
import java.io.StringReader;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.security.cert.Certificate;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

/**
 * Native ROM-integrated Framework Spoofing Engine, Play Integrity Fix (PIF),
 * and KeyStore Hardware Attestation Keybox Injection.
 * Operates entirely within framework.jar, eliminating root modules and 3rd party apps.
 */
public final class NativeSpoofHook {
    private static final String TAG = "NativeSpoofHook";
    private static boolean sNativeLoaded = false;

    private static native void nativeSetSpoofProps(String[] keys, String[] values);

    // System Property Keys for Master & Feature Switches
    private static final String PROP_MASTER = "persist.sys.spoof.master";
    private static final String PROP_LEGACY_MASTER = "persist.sys.spoof.pif_master";
    private static final String PROP_PIF_GMS = "persist.sys.spoof.pif_gms";
    private static final String PROP_PIF_VENDING = "persist.sys.spoof.pif_vending";
    private static final String PROP_PHOTOS_SWITCH = "persist.sys.spoof.photos";
    private static final String PROP_SPOOF_SDK_SWITCH = "persist.sys.spoof.spoof_sdk";
    private static final String PROP_SYNC_SEQ = "persist.sys.spoof.sync_seq";

    // KeyboxVault Binder IPC constants (hosted in system_server ActivityManagerService)
    private static final int KBV_TRANSACT_CODE = 0x5f4b4256; // '_KBV'
    private static final String KBV_DESCRIPTOR = "android.security.spoof.IKeyboxVault";
    private static final int KBV_OP_SIGN_ATTESTATION = 1;
    private static final int KBV_OP_GET_CACHED_CHAIN = 2;

    // Granular PIF System Properties (SELinux-safe, works across all app domains)
    private static final String PROP_SPOOF_FP = "persist.sys.spoof.fingerprint";
    private static final String PROP_SPOOF_MODEL = "persist.sys.spoof.model";
    private static final String PROP_SPOOF_BRAND = "persist.sys.spoof.brand";
    private static final String PROP_SPOOF_MANUF = "persist.sys.spoof.manuf";
    private static final String PROP_SPOOF_DEVICE = "persist.sys.spoof.device";
    private static final String PROP_SPOOF_PRODUCT = "persist.sys.spoof.product";
    private static final String PROP_SPOOF_PATCH = "persist.sys.spoof.patch";
    private static final String PROP_SPOOF_SDK = "persist.sys.spoof.sdk";
    private static final String PROP_SPOOF_RELEASE = "persist.sys.spoof.release";
    private static final String PROP_SPOOF_ID = "persist.sys.spoof.id";
    private static final String PROP_SPOOF_INCREMENTAL = "persist.sys.spoof.incremental";
    private static final String PROP_SPOOF_TYPE = "persist.sys.spoof.type";
    private static final String PROP_SPOOF_TAGS = "persist.sys.spoof.tags";

    // Per-App & Game Spoofing Storage & Constants
    private static final String PROP_APP_PREFIX = "persist.sys.spoof.app.";
    private static final String SETTINGS_GLOBAL_APPS_KEY = "sys_spoof_apps_json";
    private static final String APP_SPOOF_FILE_PATH = "/data/system/app_spoof.json";

    public static final int SPOOF_MODE_NONE = 0;
    public static final int SPOOF_MODE_PIF = 1;
    public static final int SPOOF_MODE_CUSTOM = 2;

    private static volatile int sCurrentAppSpoofMode = SPOOF_MODE_NONE;
    private static volatile JSONObject sCurrentAppCustomJson = null;

    private static final String PIF_JSON_PATH = "/data/system/pif.json";
    private static final String PIF_PROP_PATH = "/data/system/pif.prop";
    private static final String PIF_TMP_PATH = "/data/local/tmp/pif.json";
    private static final String KEYBOX_XML_PATH = "/data/system/keybox.xml";
    private static final String KEYBOX_TMP_PATH = "/data/local/tmp/keybox.xml";
    private static final String TRICKY_KEYBOX_PATH = "/data/adb/tricky_store/keybox.xml";

    // Proven certified Pixel 6a Canary seed (overridden dynamically by Settings Fetch / Import PIF)
    private static final String DEFAULT_FP = "google/bluejay_beta/bluejay:CANARY/ZP11.261016.008/16754936:user/release-keys";
    private static final String DEFAULT_MANUF = "Google";
    private static final String DEFAULT_MODEL = "Pixel 6a";
    private static final String DEFAULT_PATCH = "2026-11-05";
    private static final String DEFAULT_SDK = "32";

    // Track current process package name, process name, and user-app fast-path flag
    private static volatile String sCurrentPackageName = null;
    private static volatile String sCurrentProcessName = null;
    private static volatile boolean sGlobalBootPropsActive = false;

    // Process-local set of aliases attested via KeyboxVault (avoids Binder overhead on normal keys)
    private static final Set<String> sAttestedAliases = ConcurrentHashMap.newKeySet();

    // Cached keybox certificates and timestamp
    private static volatile Certificate[] sCachedKeyboxCerts = null;
    private static volatile long sKeyboxLastModified = 0;

    // Cached PIF (file-based & property-based O(1) cache)
    private static volatile JSONObject sCachedPifJson = null;
    private static volatile long sPifLastModified = 0;
    private static volatile JSONObject sCachedPropPifJson = null;
    private static volatile String sCachedPropSyncSeq = null;
    private static volatile String sCachedPropFp = null;

    // ThreadLocal guard to prevent recursive property lookups
    private static final ThreadLocal<Boolean> sInPropLookup = new ThreadLocal<Boolean>() {
        @Override
        protected Boolean initialValue() {
            return Boolean.FALSE;
        }
    };

    private NativeSpoofHook() {}

    /**
     * Checks if the single global master switch is turned ON.
     */
    public static boolean isMasterEnabled() {
        return SystemProperties.getBoolean(PROP_MASTER, true)
                || SystemProperties.getBoolean(PROP_LEGACY_MASTER, false);
    }

    /**
     * PIFork-style Initial SDK spoof switch (default true: ro.board.first_api_level <= 32,
     * while ro.product.first_api_level & Build.VERSION.DEVICE_INITIAL_SDK_INT use the Pixel model's launch SDK).
     * When false, leaves real device first_api_level / DEVICE_INITIAL_SDK_INT untouched.
     */
    public static boolean isSpoofSdkEnabled() {
        return SystemProperties.getBoolean(PROP_SPOOF_SDK_SWITCH, true);
    }

    private static String capInitialSdkToLegacy(String rawSdk) {
        int val = 32;
        if (rawSdk != null && !rawSdk.trim().isEmpty()) {
            try {
                val = Integer.parseInt(rawSdk.trim());
            } catch (NumberFormatException ignored) {
                val = 32;
            }
        }
        if (val <= 0 || val > 32) {
            val = 32;
        }
        return String.valueOf(val);
    }

    /**
     * Determines if the current process is targeted for PIF spoofing.
     */
    private static boolean isTargetProcessForSpoof() {
        if (sCurrentAppSpoofMode == SPOOF_MODE_PIF) {
            // Only virtualize properties for DroidGuard (.unstable) or explicitly added per-app PIF targets,
            // never for com.android.vending or com.google.android.gms main process (matches PIF module).
            String proc = sCurrentProcessName;
            if (proc == null || proc.isEmpty()) {
                proc = ActivityThread.currentProcessName();
            }
            if ("com.android.vending".equals(sCurrentPackageName) && (proc == null || proc.startsWith("com.android.vending"))) {
                return false;
            }
            return true;
        }

        String proc = sCurrentProcessName;
        if (proc == null || proc.isEmpty()) {
            proc = ActivityThread.currentProcessName();
        }
        if (proc != null && ("com.google.android.gms.unstable".equals(proc) || proc.endsWith(".unstable"))) {
            return SystemProperties.getBoolean(PROP_PIF_GMS, true);
        }
        return false;
    }

    /**
     * Primary entry point invoked from ActivityThread.handleBindApplication(AppBindData).
     */
    public static void init(Object appBindData) {
        try {
            // Guard: Do not spoof or touch isolated/sandboxed processes (e.g. browser renderers)
            if (Process.isIsolated()) {
                return;
            }

            // MASTER SWITCH CHECK: If master is OFF, absolutely nothing is spoofed!
            if (!isMasterEnabled()) {
                return;
            }

            String packageName = extractPackageName(appBindData);
            if (packageName == null || packageName.isEmpty()) {
                packageName = ActivityThread.currentPackageName();
            }
            if (packageName == null || packageName.isEmpty()) {
                packageName = ActivityThread.currentProcessName();
            }
            if (packageName == null) {
                return;
            }

            sCurrentPackageName = packageName;
            String processName = extractProcessName(appBindData);
            if (processName == null || processName.isEmpty()) {
                processName = ActivityThread.currentProcessName();
            }
            if (processName == null || processName.isEmpty()) {
                processName = packageName;
            }
            sCurrentProcessName = processName;

            // Guard: Never touch core system framework, Settings, SystemUI, or Launchers
            if ("android".equals(packageName)
                    || "system".equals(packageName)
                    || packageName.startsWith("com.android.settings")
                    || packageName.startsWith("com.android.systemui")
                    || packageName.startsWith("com.miui.home")
                    || packageName.startsWith("com.android.launcher")
                    || packageName.startsWith("com.google.android.inputmethod")) {
                return;
            }

            // Enable O(1) rootless Java bootloader-prop spoofing for all regular user apps
            if (Process.myUid() >= Process.FIRST_APPLICATION_UID) {
                sGlobalBootPropsActive = true;
            }

            // Guard Play Store: Google Play Store (com.android.vending)
            // In PlayIntegrityFix INJECT, spoofVendingBuild=true spoofs Build fields ONLY (not props).
            if ("com.android.vending".equals(packageName) || packageName.startsWith("com.android.vending")) {
                if (!SystemProperties.getBoolean(PROP_PIF_VENDING, true)) {
                    return;
                }
            }

            // 1. Google Photos Unlimited Backup Spoofing
            if ("com.google.android.apps.photos".equals(packageName)) {
                if (SystemProperties.getBoolean(PROP_PHOTOS_SWITCH, true)) {
                    applyGooglePhotosSpoof();
                }
                return;
            }

            // 2. Play Integrity Fix (PIF) Spoofing for Google Play Services DroidGuard (.unstable ONLY)
            // Main GMS process (com.google.android.gms) must stay untouched stock, matching PIF module.
            boolean isGms = "com.google.android.gms".equals(packageName)
                    || packageName.startsWith("com.google.android.gms");
            if (isGms) {
                boolean isUnstable = "com.google.android.gms.unstable".equals(processName)
                        || processName.endsWith(".unstable");
                if (isUnstable && SystemProperties.getBoolean(PROP_PIF_GMS, true)) {
                    sCurrentAppSpoofMode = SPOOF_MODE_PIF;
                    JSONObject pifJson = loadPifJson();
                    if (pifJson != null && pifJson.length() > 0) {
                        applyPlayIntegritySpoof(pifJson, true);
                    }
                }
                return;
            }

            // 3. Application-Scoped App & Game Spoofing (PIF Profile, Presets, or Custom Profile)
            JSONObject appConfig = getAppSpoofConfig(packageName);
            if (appConfig != null) {
                String mode = appConfig.optString("mode", "");
                if ("pif".equalsIgnoreCase(mode)) {
                    sCurrentAppSpoofMode = SPOOF_MODE_PIF;
                    JSONObject pifJson = loadPifJson();
                    if (pifJson != null && pifJson.length() > 0) {
                        applyPlayIntegritySpoof(pifJson, true);
                    }
                    Log.i(TAG, "Per-App Spoof: Applied PIF profile to " + packageName);
                    return;
                } else if ("custom".equalsIgnoreCase(mode) || "preset".equalsIgnoreCase(mode)) {
                    if ("preset".equalsIgnoreCase(mode)) {
                        String presetKey = appConfig.optString("preset", "");
                        JSONObject presetObj = getPresetProfile(presetKey);
                        if (presetObj != null) appConfig = presetObj;
                    }
                    sCurrentAppSpoofMode = SPOOF_MODE_CUSTOM;
                    sCurrentAppCustomJson = appConfig;
                    applyCustomDeviceSpoof(appConfig);
                    Log.i(TAG, "Per-App Spoof: Applied Custom profile (" + appConfig.optString("MODEL") + ") to " + packageName);
                    return;
                }
            }

            // 4. Play Store PIF Fingerprint-only Spoofing (matches PIFork EntryPointVending / spoofVendingFinger=1:
            //    ONLY Build.FINGERPRINT is spoofed; MODEL/DEVICE/PRODUCT/RELEASE/SDK & props remain untouched stock)
            boolean isVending = "com.android.vending".equals(packageName)
                    || packageName.startsWith("com.android.vending");
            if (isVending) {
                if (SystemProperties.getBoolean(PROP_PIF_VENDING, true)) {
                    JSONObject pifJson = loadPifJson();
                    if (pifJson != null && pifJson.length() > 0) {
                        applyVendingFingerprintSpoof(pifJson);
                    }
                }
                return;
            }

        } catch (Throwable t) {
            Log.e(TAG, "Error in init()", t);
        }
    }

    /**
     * System feature hook invoked from ApplicationPackageManager.hasSystemFeature(String, int).
     */
    public static Boolean hasSystemFeature(String name, int version) {
        if (!"com.google.android.apps.photos".equals(sCurrentPackageName)) {
            return null;
        }
        try {
            if (!isMasterEnabled()) {
                return null;
            }
            if (SystemProperties.getBoolean(PROP_PHOTOS_SWITCH, true)) {
                if ("com.google.android.feature.PIXEL_2016_EXPERIENCE".equals(name)
                        || "com.google.android.feature.PIXEL_EXPERIENCE".equals(name)) {
                    return Boolean.TRUE;
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    /**
     * Intercepts SystemProperties.get(key) / get(key, def) in framework.jar.
     * Returns null when normal property access should continue.
     */
    public static String onGetProperty(String key) {
        if (sCurrentAppSpoofMode == SPOOF_MODE_NONE && !sGlobalBootPropsActive) {
            return null;
        }
        return onGetProperty(key, null);
    }

    /**
     * Ultra-fast O(1) rootless bootloader & Verified Boot property spoof for Java apps.
     * Exits in 2 checks for >99.9% of non-matching keys without touching JNI or allocating.
     */
    private static String matchGlobalBootProp(String key) {
        if (key == null || key.length() < 9) return null;
        char c0 = key.charAt(0);
        if (c0 != 'r' && c0 != 'v' && c0 != 's' && c0 != 'i') return null;

        if ("ro.boot.verifiedbootstate".equals(key) || "vendor.boot.verifiedbootstate".equals(key)
                || "ro.boot.realmebootstate".equals(key)) {
            return "green";
        }
        if ("ro.boot.vbmeta.device_state".equals(key) || "vendor.boot.vbmeta.device_state".equals(key)
                || "ro.secureboot.lockstate".equals(key)) {
            return "locked";
        }
        if ("ro.boot.flash.locked".equals(key) || "ro.boot.realme.lockstate".equals(key)
                || "ro.secure".equals(key) || "ro.adb.secure".equals(key)) {
            return "1";
        }
        if ("ro.boot.veritymode".equals(key) || "vendor.boot.veritymode".equals(key)
                || "ro.boot.selinux".equals(key)) {
            return "enforcing";
        }
        if ("ro.boot.veritymode.managed".equals(key) || "ro.boot.vbmeta.invalidate_on_error".equals(key)) {
            return "yes";
        }
        if ("ro.boot.vbmeta.hash_alg".equals(key)) {
            return "sha256";
        }
        if ("ro.boot.vbmeta.avb_version".equals(key)) {
            return "1.0";
        }
        if ("ro.crypto.state".equals(key)) {
            return "encrypted";
        }
        if ("ro.debuggable".equals(key) || "ro.force.debuggable".equals(key)
                || "sys.oem_unlock_allowed".equals(key) || "service.adb.root".equals(key)
                || "ro.is_ever_orange".equals(key) || "ro.boot.warranty_bit".equals(key)
                || "ro.vendor.boot.warranty_bit".equals(key) || "ro.vendor.warranty_bit".equals(key)
                || "ro.warranty_bit".equals(key)) {
            return "0";
        }
        if ("ro.build.tags".equals(key)) {
            return "release-keys";
        }
        if ("ro.build.type".equals(key)) {
            return "user";
        }
        if ("init.svc.adbd".equals(key)) {
            return "stopped";
        }
        if ("sys.usb.state".equals(key)) {
            return "mtp";
        }
        return null;
    }

    public static String onGetProperty(String key, String def) {
        int mode = sCurrentAppSpoofMode;
        if (mode == SPOOF_MODE_NONE) {
            if (!sGlobalBootPropsActive) return null;
            String bootVal = matchGlobalBootProp(key);
            if (bootVal == null) return null;
            if (Boolean.TRUE.equals(sInPropLookup.get())) return null;
            try {
                sInPropLookup.set(Boolean.TRUE);
                return isMasterEnabled() ? bootVal : null;
            } catch (Throwable ignored) {
                return null;
            } finally {
                sInPropLookup.set(Boolean.FALSE);
            }
        }
        if (key == null || key.startsWith("persist.sys.spoof.")) {
            return null;
        }
        if (Boolean.TRUE.equals(sInPropLookup.get())) {
            return null;
        }

        try {
            sInPropLookup.set(Boolean.TRUE);

            if (!isMasterEnabled()) {
                return null;
            }

            // 1. Per-App Custom Device Interception (Games / High-FPS Profiles)
            if (mode == SPOOF_MODE_CUSTOM && sCurrentAppCustomJson != null) {
                if (sCurrentAppCustomJson.has("MODEL") && ("ro.product.model".equals(key) || "ro.product.vendor.model".equals(key)
                        || "ro.product.system.model".equals(key) || "ro.product.product.model".equals(key)
                        || "ro.product.system_ext.model".equals(key) || "ro.product.odm.model".equals(key))) {
                    return sCurrentAppCustomJson.optString("MODEL", def);
                }
                if (sCurrentAppCustomJson.has("MANUFACTURER") && ("ro.product.manufacturer".equals(key) || "ro.product.vendor.manufacturer".equals(key)
                        || "ro.product.system.manufacturer".equals(key))) {
                    return sCurrentAppCustomJson.optString("MANUFACTURER", def);
                }
                if (sCurrentAppCustomJson.has("BRAND") && ("ro.product.brand".equals(key) || "ro.product.vendor.brand".equals(key)
                        || "ro.product.system.brand".equals(key) || "ro.product.product.brand".equals(key)
                        || "ro.product.system_ext.brand".equals(key) || "ro.product.odm.brand".equals(key))) {
                    return sCurrentAppCustomJson.optString("BRAND", def);
                }
                if (sCurrentAppCustomJson.has("DEVICE") && ("ro.product.device".equals(key) || "ro.product.vendor.device".equals(key)
                        || "ro.product.system.device".equals(key) || "ro.product.product.device".equals(key)
                        || "ro.product.system_ext.device".equals(key) || "ro.product.odm.device".equals(key))) {
                    return sCurrentAppCustomJson.optString("DEVICE", def);
                }
                if (sCurrentAppCustomJson.has("PRODUCT") && ("ro.product.name".equals(key) || "ro.product.vendor.name".equals(key)
                        || "ro.product.system.name".equals(key) || "ro.product.product.name".equals(key)
                        || "ro.product.system_ext.name".equals(key) || "ro.product.odm.name".equals(key))) {
                    return sCurrentAppCustomJson.optString("PRODUCT", def);
                }
                if (sCurrentAppCustomJson.has("FINGERPRINT") && ("ro.build.fingerprint".equals(key) || "ro.bootimage.build.fingerprint".equals(key)
                        || "ro.system.build.fingerprint".equals(key) || "ro.vendor.build.fingerprint".equals(key))) {
                    return sCurrentAppCustomJson.optString("FINGERPRINT", def);
                }
                return matchGlobalBootProp(key);
            }

            // 2. PIF Profile Interception (for GMS or apps configured for PIF)
            if (!isTargetProcessForSpoof()) {
                return matchGlobalBootProp(key);
            }

            JSONObject pifJson = loadPifJson();
            if (pifJson == null || pifJson.length() == 0) {
                return matchGlobalBootProp(key);
            }

            // 1. Fingerprint (matches PlayIntegrityFix [PROP-VIRT] exact target set)
            if (pifJson.has("FINGERPRINT") && "ro.build.fingerprint".equals(key)) {
                return pifJson.optString("FINGERPRINT", def);
            }

            // 2. Brand
            if (pifJson.has("BRAND") && "ro.product.brand".equals(key)) {
                return pifJson.optString("BRAND", def);
            }

            // 3. Model
            if (pifJson.has("MODEL") && "ro.product.model".equals(key)) {
                return pifJson.optString("MODEL", def);
            }

            // 4. Device
            if (pifJson.has("DEVICE") && "ro.product.device".equals(key)) {
                return pifJson.optString("DEVICE", def);
            }

            // 5. Product / Name
            if (pifJson.has("PRODUCT") && "ro.product.name".equals(key)) {
                return pifJson.optString("PRODUCT", def);
            }

            // 6. Build ID
            if (pifJson.has("ID") && "ro.build.id".equals(key)) {
                return pifJson.optString("ID", def);
            }

            // 7. Security Patch
            if (pifJson.has("SECURITY_PATCH") && "ro.build.version.security_patch".equals(key)) {
                return pifJson.optString("SECURITY_PATCH", def);
            }

            // 8. First API Level (PIFork migrate.sh mode:
            //    ON:  ro.board.first_api_level <= 32, ro.product.first_api_level = model launch SDK,
            //         ro.board.api_level untouched (stock device).
            //    OFF: untouched real device SDK.)
            if (isSpoofSdkEnabled() && pifJson.has("DEVICE_INITIAL_SDK_INT")) {
                if ("ro.board.first_api_level".equals(key)) {
                    return capInitialSdkToLegacy(pifJson.optString("DEVICE_INITIAL_SDK_INT", "32"));
                }
                if ("ro.product.first_api_level".equals(key)) {
                    return pifJson.optString("DEVICE_INITIAL_SDK_INT", "32");
                }
            }

            // 10. Boot State & Integrity
            return matchGlobalBootProp(key);

        } catch (Throwable ignored) {
        } finally {
            sInPropLookup.set(Boolean.FALSE);
        }
        return null;
    }

    /**
     * Intercepts SystemProperties.getInt(key, def).
     */
    public static Integer onGetIntProperty(String key, int def) {
        if (sCurrentAppSpoofMode == SPOOF_MODE_NONE && !sGlobalBootPropsActive) {
            return null;
        }
        String val = onGetProperty(key, null);
        if (val != null) {
            try {
                return Integer.parseInt(val);
            } catch (NumberFormatException ignored) {}
        }
        return null;
    }

    /**
     * Intercepts SystemProperties.getBoolean(key, def).
     */
    public static Boolean onGetBooleanProperty(String key, boolean def) {
        if (sCurrentAppSpoofMode == SPOOF_MODE_NONE && !sGlobalBootPropsActive) {
            return null;
        }
        String val = onGetProperty(key, null);
        if (val != null) {
            if ("1".equals(val) || "true".equalsIgnoreCase(val)) return Boolean.TRUE;
            if ("0".equals(val) || "false".equalsIgnoreCase(val)) return Boolean.FALSE;
        }
        return null;
    }

    // =========================================================================
    // IN-FRAMEWORK KEYSTORE2 / KEYBOX VAULT ATTESTATION HOOKS (ROOTLESS!)
    // =========================================================================

    /**
     * Hooked right before return in KeyStoreSecurityLevel.generateKey().
     * Sends the TEE-generated leaf certificate to system_server's KeyboxVaultService over Binder
     * (private keybox.xml NEVER leaves system_server!), receives the signed leaf + keybox CA chain,
     * replaces metadata fields, and persists into keystore2 via updateSubcomponents().
     */
    public static KeyMetadata onAfterGenerateKey(
            KeyStoreSecurityLevel level,
            KeyDescriptor descriptor,
            KeyDescriptor attestationKey,
            Collection<KeyParameter> args,
            KeyMetadata metadata) {
        if (metadata == null || attestationKey != null || args == null) {
            return metadata;
        }
        if (Process.myUid() < Process.FIRST_APPLICATION_UID) {
            return metadata;
        }
        byte[] challenge = extractChallenge(args);
        if (challenge == null || challenge.length == 0) {
            return metadata;
        }
        try {
            if (!isMasterEnabled()) return metadata;
            String alias = (descriptor != null && descriptor.alias != null) ? descriptor.alias : "";
            byte[] origLeaf = metadata.certificate;
            byte[] fallbackPubKey = null;
            if (origLeaf != null && origLeaf.length > 0) {
                fallbackPubKey = extractSpkiFromCert(origLeaf);
            }
            byte[][] signed = callKeyboxVaultSign(alias, origLeaf, fallbackPubKey, challenge, args, metadata.keySecurityLevel);
            if (signed != null && signed.length == 2 && signed[0] != null && signed[1] != null) {
                metadata.certificate = signed[0];
                metadata.certificateChain = signed[1];
                if (!alias.isEmpty()) sAttestedAliases.add(alias);
                try {
                    if (metadata.key != null) {
                        KeyStore2.getInstance().updateSubcomponents(metadata.key, signed[0], signed[1]);
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "updateSubcomponents fallback to Vault cache: " + t.getMessage());
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "onAfterGenerateKey error: " + t.getMessage());
        }
        return metadata;
    }

    /**
     * Broken-TEE fallback hooked in catch(KeyStoreException) of KeyStoreSecurityLevel.generateKey().
     * If hardware TEE refuses generateKey with ATTESTATION_CHALLENGE, retries without challenge to
     * generate a hardware keypair, then asks KeyboxVaultService to build & sign a full KeyMint v300
     * attestation leaf certificate for that keypair.
     */
    public static KeyMetadata onGenerateKeyFailed(
            KeyStoreException origEx,
            KeyStoreSecurityLevel level,
            KeyDescriptor descriptor,
            KeyDescriptor attestationKey,
            Collection<KeyParameter> args,
            int flags,
            byte[] entropy) throws KeyStoreException {
        if (origEx == null || level == null || attestationKey != null || args == null
                || Process.myUid() < Process.FIRST_APPLICATION_UID) {
            throw origEx;
        }
        byte[] challenge = extractChallenge(args);
        if (challenge == null || challenge.length == 0) {
            throw origEx;
        }
        try {
            if (!isMasterEnabled()) throw origEx;
            List<KeyParameter> stripped = new ArrayList<>();
            for (KeyParameter kp : args) {
                if (kp != null && kp.tag != Tag.ATTESTATION_CHALLENGE) {
                    stripped.add(kp);
                }
            }
            KeyMetadata fallbackMeta = level.generateKey(descriptor, null, stripped, flags, entropy);
            if (fallbackMeta == null || fallbackMeta.certificate == null) {
                throw origEx;
            }
            byte[] spki = extractSpkiFromCert(fallbackMeta.certificate);
            if (spki == null) throw origEx;
            String alias = (descriptor != null && descriptor.alias != null) ? descriptor.alias : "";
            byte[][] signed = callKeyboxVaultSign(alias, null, spki, challenge, args, fallbackMeta.keySecurityLevel);
            if (signed != null && signed.length == 2 && signed[0] != null && signed[1] != null) {
                fallbackMeta.certificate = signed[0];
                fallbackMeta.certificateChain = signed[1];
                if (!alias.isEmpty()) sAttestedAliases.add(alias);
                try {
                    if (fallbackMeta.key != null) {
                        KeyStore2.getInstance().updateSubcomponents(fallbackMeta.key, signed[0], signed[1]);
                    }
                } catch (Throwable ignored) {}
                return fallbackMeta;
            }
        } catch (KeyStoreException kse) {
            throw kse;
        } catch (Throwable t) {
            Log.w(TAG, "onGenerateKeyFailed fallback error: " + t.getMessage());
        }
        throw origEx;
    }

    /**
     * Backup hook on KeyStore2.getKeyEntry() in case updateSubcomponents() could not persist.
     * Zero Binder overhead for all non-attested keys (guarded by sAttestedAliases).
     */
    public static KeyEntryResponse onAfterGetKeyEntry(KeyDescriptor descriptor, KeyEntryResponse response) {
        if (response == null || response.metadata == null || descriptor == null || descriptor.alias == null) {
            return response;
        }
        if (Process.myUid() < Process.FIRST_APPLICATION_UID || !sAttestedAliases.contains(descriptor.alias)) {
            return response;
        }
        try {
            if (!isMasterEnabled()) return response;
            byte[][] cached = callKeyboxVaultCachedChain(descriptor.alias);
            if (cached != null && cached.length == 2 && cached[0] != null && cached[1] != null) {
                response.metadata.certificate = cached[0];
                response.metadata.certificateChain = cached[1];
            }
        } catch (Throwable ignored) {}
        return response;
    }

    private static byte[] extractChallenge(Collection<KeyParameter> args) {
        for (KeyParameter kp : args) {
            if (kp != null && kp.tag == Tag.ATTESTATION_CHALLENGE && kp.value != null) {
                try {
                    return kp.value.getBlob();
                } catch (Throwable ignored) {}
            }
        }
        return null;
    }

    private static byte[] extractSpkiFromCert(byte[] certDer) {
        try {
            CertificateFactory cf = CertificateFactory.getInstance("X.509");
            X509Certificate cert = (X509Certificate) cf.generateCertificate(new ByteArrayInputStream(certDer));
            return (cert != null && cert.getPublicKey() != null) ? cert.getPublicKey().getEncoded() : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static byte[][] callKeyboxVaultSign(
            String alias,
            byte[] origLeafDer,
            byte[] fallbackPubKeyDer,
            byte[] challenge,
            Collection<KeyParameter> args,
            int secLevel) {
        IBinder ams = ServiceManager.getService("activity");
        if (ams == null) return null;

        int algorithm = 3; // EC default
        int keySize = 256;
        int ecCurve = 1; // P-256
        boolean noAuth = false;
        List<Integer> purposes = new ArrayList<>();
        List<Integer> digests = new ArrayList<>();
        List<Integer> paddings = new ArrayList<>();
        List<Integer> blockModes = new ArrayList<>();

        for (KeyParameter kp : args) {
            if (kp == null || kp.value == null) continue;
            try {
                if (kp.tag == Tag.ALGORITHM) algorithm = kp.value.getAlgorithm();
                else if (kp.tag == Tag.KEY_SIZE) keySize = kp.value.getInteger();
                else if (kp.tag == Tag.EC_CURVE) ecCurve = kp.value.getEcCurve();
                else if (kp.tag == Tag.NO_AUTH_REQUIRED) noAuth = kp.value.getBoolValue();
                else if (kp.tag == Tag.PURPOSE) purposes.add(kp.value.getKeyPurpose());
                else if (kp.tag == Tag.DIGEST) digests.add(kp.value.getDigest());
                else if (kp.tag == Tag.PADDING) paddings.add(kp.value.getPaddingMode());
                else if (kp.tag == Tag.BLOCK_MODE) blockModes.add(kp.value.getBlockMode());
            } catch (Throwable ignored) {}
        }

        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(KBV_DESCRIPTOR);
            data.writeInt(KBV_OP_SIGN_ATTESTATION);
            data.writeString(alias);
            data.writeByteArray(origLeafDer);
            data.writeByteArray(fallbackPubKeyDer);
            data.writeByteArray(challenge);
            data.writeInt(algorithm);
            data.writeInt(keySize);
            data.writeInt(ecCurve);
            data.writeIntArray(toIntArray(purposes));
            data.writeIntArray(toIntArray(digests));
            data.writeIntArray(toIntArray(paddings));
            data.writeIntArray(toIntArray(blockModes));
            data.writeInt(noAuth ? 1 : 0);
            data.writeInt(secLevel);

            if (!ams.transact(KBV_TRANSACT_CODE, data, reply, 0)) {
                return null;
            }
            reply.readException();
            int status = reply.readInt();
            if (status == 0) {
                byte[] leaf = reply.createByteArray();
                byte[] chain = reply.createByteArray();
                if (leaf != null && chain != null) {
                    return new byte[][] { leaf, chain };
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "callKeyboxVaultSign transact failed: " + t.getMessage());
        } finally {
            data.recycle();
            reply.recycle();
        }
        return null;
    }

    private static byte[][] callKeyboxVaultCachedChain(String alias) {
        IBinder ams = ServiceManager.getService("activity");
        if (ams == null) return null;
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(KBV_DESCRIPTOR);
            data.writeInt(KBV_OP_GET_CACHED_CHAIN);
            data.writeString(alias);
            if (!ams.transact(KBV_TRANSACT_CODE, data, reply, 0)) return null;
            reply.readException();
            if (reply.readInt() == 0) {
                byte[] leaf = reply.createByteArray();
                byte[] chain = reply.createByteArray();
                if (leaf != null && chain != null) {
                    return new byte[][] { leaf, chain };
                }
            }
        } catch (Throwable ignored) {
        } finally {
            data.recycle();
            reply.recycle();
        }
        return null;
    }

    private static int[] toIntArray(List<Integer> list) {
        int[] arr = new int[list.size()];
        for (int i = 0; i < list.size(); i++) arr[i] = list.get(i);
        return arr;
    }

    /**
     * KeyStore certificate chain interceptor invoked from AndroidKeyStoreSpi.engineGetCertificateChain.
     * When master is active:
     * - If keybox.xml is provided, returns genuine hardware keybox certificates (custom Strong Integrity).
     * - If keybox.xml is empty: DOES NOT SPOOF KEYBOX! Passes through genuine device physical hardware TEE certs.
     */
    public static Certificate[] interceptCertificateChain(Certificate[] chain) {
        try {
            if (!isMasterEnabled()) {
                return chain;
            }

            StackTraceElement[] stack = Thread.currentThread().getStackTrace();
            boolean isDroidGuard = false;
            for (StackTraceElement element : stack) {
                String className = element.getClassName();
                if (className != null && className.toLowerCase(Locale.US).contains("droidguard")) {
                    isDroidGuard = true;
                    break;
                }
            }

            if (isDroidGuard) {
                // 1. If custom keybox.xml exists, supply its certificate chain
                Certificate[] keyboxCerts = getKeyboxCertificates();
                if (keyboxCerts != null && keyboxCerts.length > 0) {
                    Log.i(TAG, "DroidGuard key attestation: supplying custom keybox certificate chain ("
                            + keyboxCerts.length + " certs) for Strong Integrity.");
                    return keyboxCerts;
                }

                // 2. If keybox is empty:
                // Default false: passes through genuine hardware TEE certs (matches PIF spoofProvider=false).
                // If persist.sys.spoof.keystore_bypass=true, blocks hardware attestation for software fallback.
                boolean bypass = SystemProperties.getBoolean("persist.sys.spoof.keystore_bypass", false);
                if (bypass) {
                    Log.w(TAG, "DroidGuard key attestation: No custom keybox.xml found. Blocking hardware attestation to force fallback to Device Integrity.");
                    throw new UnsupportedOperationException();
                } else {
                    Log.i(TAG, "DroidGuard key attestation: Keybox is empty. Passing through genuine hardware TEE certs.");
                    return chain;
                }
            }
        } catch (UnsupportedOperationException e) {
            throw e;
        } catch (Throwable ignored) {}
        return chain;
    }

    /**
     * Parses keybox.xml (from /data/local/tmp/keybox.xml, /data/system/keybox.xml or /data/adb/tricky_store/keybox.xml).
     */
    private static Certificate[] getKeyboxCertificates() {
        try {
            File f = new File(KEYBOX_TMP_PATH);
            if (!f.exists() || !f.canRead()) {
                f = new File(KEYBOX_XML_PATH);
            }
            if (!f.exists() || !f.canRead()) {
                f = new File(TRICKY_KEYBOX_PATH);
            }
            if (!f.exists() || !f.canRead()) {
                sCachedKeyboxCerts = null;
                sKeyboxLastModified = 0;
                return null;
            }

            long lastMod = f.lastModified();
            if (sCachedKeyboxCerts != null && lastMod == sKeyboxLastModified) {
                return sCachedKeyboxCerts;
            }

            DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
            DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
            Document doc = dBuilder.parse(f);
            doc.getDocumentElement().normalize();

            NodeList certList = doc.getElementsByTagName("Certificate");
            if (certList.getLength() == 0) {
                sCachedKeyboxCerts = null;
                return null;
            }

            CertificateFactory certFactory = CertificateFactory.getInstance("X.509");
            List<Certificate> certs = new ArrayList<>();

            for (int i = 0; i < certList.getLength(); i++) {
                String pem = certList.item(i).getTextContent().trim();
                if (pem.contains("-----BEGIN CERTIFICATE-----")) {
                    ByteArrayInputStream bais = new ByteArrayInputStream(pem.getBytes(StandardCharsets.UTF_8));
                    Certificate cert = certFactory.generateCertificate(bais);
                    certs.add(cert);
                }
            }

            if (!certs.isEmpty()) {
                sCachedKeyboxCerts = certs.toArray(new Certificate[0]);
                sKeyboxLastModified = lastMod;
                Log.i(TAG, "Successfully loaded " + sCachedKeyboxCerts.length + " certs from " + f.getAbsolutePath());
                return sCachedKeyboxCerts;
            }
        } catch (Throwable t) {
            Log.e(TAG, "Failed parsing keybox.xml: " + t.getMessage());
        }
        sCachedKeyboxCerts = null;
        return null;
    }

    /**
     * Applies Pixel XL profile to Google Photos.
     */
    private static void applyGooglePhotosSpoof() {
        Log.i(TAG, "Applying Pixel XL profile for Google Photos unlimited backup");
        setField(Build.class, "BRAND", "google");
        setField(Build.class, "MANUFACTURER", "Google");
        setField(Build.class, "DEVICE", "marlin");
        setField(Build.class, "PRODUCT", "marlin");
        setField(Build.class, "MODEL", "Pixel XL");
        setField(Build.class, "FINGERPRINT", "google/marlin/marlin:7.1.2/NJH47F/4146048:user/release-keys");
        setIntField(Build.VERSION.class, "DEVICE_INITIAL_SDK_INT", 25);
    }

    /**
     * Resolves high-FPS gaming presets.
     */
    public static JSONObject getPresetProfile(String presetKey) {
        if (presetKey == null || presetKey.isEmpty()) return null;
        try {
            JSONObject obj = new JSONObject();
            obj.put("mode", "custom");
            obj.put("preset", presetKey);
            String k = presetKey.toLowerCase(Locale.US);
            if ("rog8".equals(k) || "rog".equals(k)) {
                obj.put("MANUFACTURER", "asus");
                obj.put("BRAND", "asus");
                obj.put("MODEL", "ASUS_AI2401_A");
                obj.put("DEVICE", "AI2401_A");
                obj.put("PRODUCT", "WW_AI2401_A");
                return obj;
            } else if ("mi14pro".equals(k) || "xiaomi".equals(k)) {
                obj.put("MANUFACTURER", "Xiaomi");
                obj.put("BRAND", "Xiaomi");
                obj.put("MODEL", "23116PN5BC");
                obj.put("DEVICE", "houji");
                obj.put("PRODUCT", "houji");
                return obj;
            } else if ("s24u".equals(k) || "samsung".equals(k)) {
                obj.put("MANUFACTURER", "samsung");
                obj.put("BRAND", "samsung");
                obj.put("MODEL", "SM-S928B");
                obj.put("DEVICE", "e3q");
                obj.put("PRODUCT", "e3qxxx");
                return obj;
            } else if ("xperia1v".equals(k) || "sony".equals(k)) {
                obj.put("MANUFACTURER", "Sony");
                obj.put("BRAND", "Sony");
                obj.put("MODEL", "XQ-DQ72");
                obj.put("DEVICE", "pdx234");
                obj.put("PRODUCT", "pdx234");
                return obj;
            } else if ("op12".equals(k) || "oneplus".equals(k)) {
                obj.put("MANUFACTURER", "OnePlus");
                obj.put("BRAND", "OnePlus");
                obj.put("MODEL", "CPH2581");
                obj.put("DEVICE", "OP594DL1");
                obj.put("PRODUCT", "CPH2581");
                return obj;
            } else if ("bs5".equals(k) || "blackshark".equals(k)) {
                obj.put("MANUFACTURER", "blackshark");
                obj.put("BRAND", "blackshark");
                obj.put("MODEL", "SHARK KTUS-H0");
                obj.put("DEVICE", "kaiser");
                obj.put("PRODUCT", "kaiser");
                return obj;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static boolean isPackageInCsv(String csv, String pkg) {
        if (csv == null || csv.isEmpty() || pkg == null || pkg.isEmpty()) return false;
        String[] parts = csv.split(",");
        for (String p : parts) {
            if (pkg.equalsIgnoreCase(p.trim())) {
                return true;
            }
        }
        return false;
    }

    /**
     * Retrieves per-app spoof configuration for the given package name.
     */
    public static JSONObject getAppSpoofConfig(String packageName) {
        if (packageName == null || packageName.isEmpty()) return null;
        try {
            // Layer 1: Check system property persist.sys.spoof.app.<pkg>
            String propVal = SystemProperties.get(PROP_APP_PREFIX + packageName, "");
            if (!propVal.isEmpty()) {
                if ("pif".equalsIgnoreCase(propVal)) {
                    JSONObject obj = new JSONObject();
                    obj.put("mode", "pif");
                    return obj;
                }
                JSONObject preset = getPresetProfile(propVal);
                if (preset != null) {
                    return preset;
                }
                if (propVal.contains("|")) {
                    String[] parts = propVal.split("\\|");
                    JSONObject custom = new JSONObject();
                    custom.put("mode", "custom");
                    if (parts.length > 0 && !parts[0].isEmpty()) custom.put("MANUFACTURER", parts[0]);
                    if (parts.length > 1 && !parts[1].isEmpty()) custom.put("MODEL", parts[1]);
                    if (parts.length > 2 && !parts[2].isEmpty()) custom.put("DEVICE", parts[2]);
                    if (parts.length > 3 && !parts[3].isEmpty()) custom.put("BRAND", parts[3]);
                    if (parts.length > 4 && !parts[4].isEmpty()) custom.put("PRODUCT", parts[4]);
                    return custom;
                }
            }

            // Layer 2: File /data/system/app_spoof.json
            File f = new File(APP_SPOOF_FILE_PATH);
            if (f.exists() && f.canRead()) {
                String content = readFileToString(f);
                if (content != null && !content.trim().isEmpty()) {
                    JSONObject all = new JSONObject(content);
                    if (all.has(packageName)) {
                        JSONObject entry = all.optJSONObject(packageName);
                        if (entry != null) {
                            String m = entry.optString("mode", "");
                            if ("preset".equalsIgnoreCase(m)) {
                                String pKey = entry.optString("preset", "");
                                JSONObject resolved = getPresetProfile(pKey);
                                if (resolved != null) return resolved;
                            }
                            return entry;
                        }
                    }
                }
            }
        } catch (Throwable t) {
            Log.e(TAG, "Error looking up app spoof config for " + packageName, t);
        }
        return null;
    }

    /**
     * Applies custom device identity fields to android.os.Build for game/app spoofing.
     */
    private static void applyCustomDeviceSpoof(JSONObject customJson) {
        if (customJson == null) return;
        try {
            String model = customJson.optString("MODEL", "");
            String manuf = customJson.optString("MANUFACTURER", "");
            String brand = customJson.optString("BRAND", manuf);
            String device = customJson.optString("DEVICE", "");
            String product = customJson.optString("PRODUCT", device);
            String fp = customJson.optString("FINGERPRINT", "");

            if (!model.isEmpty()) {
                setField(Build.class, "MODEL", model);
                setField(Build.class, "MODEL_FOR_ATTESTATION", model);
            }
            if (!manuf.isEmpty()) {
                setField(Build.class, "MANUFACTURER", manuf);
                setField(Build.class, "MANUFACTURER_FOR_ATTESTATION", manuf);
            }
            if (!brand.isEmpty()) {
                setField(Build.class, "BRAND", brand);
                setField(Build.class, "BRAND_FOR_ATTESTATION", brand);
            }
            if (!device.isEmpty()) {
                setField(Build.class, "DEVICE", device);
                setField(Build.class, "DEVICE_FOR_ATTESTATION", device);
            }
            if (!product.isEmpty()) {
                setField(Build.class, "PRODUCT", product);
                setField(Build.class, "PRODUCT_FOR_ATTESTATION", product);
            }
            if (!fp.isEmpty()) {
                setField(Build.class, "FINGERPRINT", fp);
            }
            initNativePropertyHooks(customJson, false);
        } catch (Throwable ignored) {}
    }

    /**
     * Applies PIFork-style fingerprint-only spoofing for com.android.vending (Play Store).
     * Matches EntryPointVending.java (spoofVendingFinger=1, spoofBuild=0, spoofProps=0):
     * only Build.FINGERPRINT is spoofed so Play Store avoids a banned ROM fingerprint,
     * while MODEL/DEVICE/PRODUCT/RELEASE/SECURITY_PATCH/DEVICE_INITIAL_SDK_INT remain stock.
     */
    private static void applyVendingFingerprintSpoof(JSONObject pifJson) {
        if (pifJson == null || pifJson.length() == 0) {
            return;
        }
        String fp = pifJson.optString("FINGERPRINT", "");
        if (!fp.isEmpty()) {
            Log.i(TAG, "Applying PIF (VendingFingerprintOnly) for: " + sCurrentProcessName + " fp=" + fp);
            setField(Build.class, "FINGERPRINT", fp);
        }
    }

    /**
     * Applies certified Play Integrity fingerprint from loaded PIF profile.
     * @param spoofProps true for GMS .unstable (runs [PROP-VIRT]), false for Build-only.
     */
    private static void applyPlayIntegritySpoof(JSONObject pifJson, boolean spoofProps) {
        if (pifJson == null || pifJson.length() == 0) {
            return;
        }

        boolean spoofSdk = isSpoofSdkEnabled();
        String rawSdk = pifJson.optString("DEVICE_INITIAL_SDK_INT", "").trim();
        String boardApi = spoofSdk ? capInitialSdkToLegacy(rawSdk) : "stock";
        String productApi = spoofSdk ? (rawSdk.isEmpty() ? "32" : rawSdk) : "stock";
        Log.i(TAG, "Applying PIF (" + (spoofProps ? "Build+Props" : "BuildOnly") + ") for: "
                + sCurrentProcessName
                + " fp=" + pifJson.optString("FINGERPRINT", "")
                + " model=" + pifJson.optString("MODEL", "")
                + " patch=" + pifJson.optString("SECURITY_PATCH", "")
                + " spoofSdk=" + spoofSdk
                + " boardApi=" + boardApi
                + " productApi=" + productApi);

        Iterator<String> keys = pifJson.keys();
        while (keys.hasNext()) {
            String key = keys.next();
            try {
                String val = pifJson.optString(key, "");
                if (val.isEmpty()) continue;

                if ("DEVICE_INITIAL_SDK_INT".equals(key)) {
                    if (spoofSdk) {
                        try {
                            setIntField(Build.VERSION.class, key, Integer.parseInt(val.trim()));
                        } catch (NumberFormatException ignored) {}
                    }
                } else if ("SECURITY_PATCH".equals(key) || "RELEASE".equals(key)
                        || "INCREMENTAL".equals(key) || "SDK_INT".equals(key)) {
                    setField(Build.VERSION.class, key, val);
                    if ("RELEASE".equals(key)) {
                        setField(Build.VERSION.class, "RELEASE_OR_CODENAME", val);
                        setField(Build.VERSION.class, "RELEASE_OR_PREVIEW_DISPLAY", val);
                    }
                } else {
                    setField(Build.class, key, val);
                    if ("MODEL".equals(key)) {
                        setField(Build.class, "MODEL_FOR_ATTESTATION", val);
                    } else if ("MANUFACTURER".equals(key)) {
                        setField(Build.class, "MANUFACTURER_FOR_ATTESTATION", val);
                    } else if ("BRAND".equals(key)) {
                        setField(Build.class, "BRAND_FOR_ATTESTATION", val);
                    } else if ("DEVICE".equals(key)) {
                        setField(Build.class, "DEVICE_FOR_ATTESTATION", val);
                    } else if ("PRODUCT".equals(key)) {
                        setField(Build.class, "PRODUCT_FOR_ATTESTATION", val);
                    } else if ("TYPE".equals(key)) {
                        setField(Build.class, "TYPE", val);
                    } else if ("TAGS".equals(key)) {
                        setField(Build.class, "TAGS", val);
                    }
                }
            } catch (Throwable ignored) {}
        }

        if (spoofProps) {
            initNativePropertyHooks(pifJson, true);
        }
    }

    /**
     * Loads /system/lib64/libnativespoof.so and privately remaps /dev/__properties__/*
     * areas ([PROP-VIRT]) so native C/C++ code (e.g. DroidGuard) sees the exact same
     * spoofed properties as PlayIntegrityFix without touching global system properties.
     */
    private static void initNativePropertyHooks(JSONObject json, boolean includeBootSecurity) {
        if (json == null) return;
        try {
            if (!sNativeLoaded) {
                File soFile = new File("/system/lib64/libnativespoof.so");
                if (!soFile.exists()) {
                    return;
                }
                System.load(soFile.getAbsolutePath());
                sNativeLoaded = true;
            }

            List<String> kList = new ArrayList<>();
            List<String> vList = new ArrayList<>();

            String fp = json.optString("FINGERPRINT", "");
            if (!fp.isEmpty()) { kList.add("ro.build.fingerprint"); vList.add(fp); }

            String brand = json.optString("BRAND", "");
            if (!brand.isEmpty()) { kList.add("ro.product.brand"); vList.add(brand); }

            String model = json.optString("MODEL", "");
            if (!model.isEmpty()) { kList.add("ro.product.model"); vList.add(model); }

            String device = json.optString("DEVICE", "");
            if (!device.isEmpty()) { kList.add("ro.product.device"); vList.add(device); }

            String product = json.optString("PRODUCT", "");
            if (!product.isEmpty()) { kList.add("ro.product.name"); vList.add(product); }

            String id = json.optString("ID", "");
            if (!id.isEmpty()) { kList.add("ro.build.id"); vList.add(id); }

            String patch = json.optString("SECURITY_PATCH", "");
            if (!patch.isEmpty()) { kList.add("ro.build.version.security_patch"); vList.add(patch); }

            if (isSpoofSdkEnabled()) {
                String sdk = json.optString("DEVICE_INITIAL_SDK_INT", "").trim();
                if (!sdk.isEmpty()) {
                    String cappedBoardSdk = capInitialSdkToLegacy(sdk);
                    kList.add("ro.board.first_api_level"); vList.add(cappedBoardSdk);
                    kList.add("ro.product.first_api_level"); vList.add(sdk);
                }
            }

            if (includeBootSecurity) {
                kList.add("ro.boot.veritymode"); vList.add("enforcing");
                kList.add("vendor.boot.veritymode"); vList.add("enforcing");
                kList.add("ro.boot.verifiedbootstate"); vList.add("green");
                kList.add("vendor.boot.verifiedbootstate"); vList.add("green");
                kList.add("ro.boot.flash.locked"); vList.add("1");
                kList.add("ro.secureboot.lockstate"); vList.add("locked");
                kList.add("ro.boot.vbmeta.device_state"); vList.add("locked");
                kList.add("vendor.boot.vbmeta.device_state"); vList.add("locked");
                kList.add("ro.boot.vbmeta.hash_alg"); vList.add("sha256");
                kList.add("ro.boot.vbmeta.avb_version"); vList.add("1.0");
                kList.add("ro.boot.selinux"); vList.add("enforcing");
                kList.add("ro.crypto.state"); vList.add("encrypted");
                kList.add("sys.oem_unlock_allowed"); vList.add("0");
                kList.add("sys.usb.state"); vList.add("mtp");
                kList.add("init.svc.adbd"); vList.add("stopped");
                kList.add("ro.debuggable"); vList.add("0");
                kList.add("ro.force.debuggable"); vList.add("0");
                kList.add("ro.secure"); vList.add("1");
                kList.add("ro.adb.secure"); vList.add("1");
                kList.add("ro.build.tags"); vList.add("release-keys");
                kList.add("ro.build.type"); vList.add("user");
            }

            if (!kList.isEmpty()) {
                nativeSetSpoofProps(
                        kList.toArray(new String[0]),
                        vList.toArray(new String[0]));
            }
        } catch (Throwable t) {
            Log.w(TAG, "Native property hook unavailable: " + t.getMessage());
        }
    }

    /**
     * Enriches a PIF profile by parsing standard Android fingerprint syntax if fields are missing:
     * brand/product/device:release/id/incremental:type/tags
     */
    public static JSONObject enrichPifJson(JSONObject obj) {
        if (obj == null) return null;
        try {
            String fp = obj.optString("FINGERPRINT", "");
            if (!fp.isEmpty()) {
                String[] colons = fp.split(":");
                if (colons.length >= 3) {
                    String[] p1 = colons[0].split("/");
                    String[] p2 = colons[1].split("/");
                    String[] p3 = colons[2].split("/");
                    if (p1.length >= 3) {
                        if (!obj.has("BRAND") || obj.optString("BRAND").isEmpty()) obj.put("BRAND", p1[0]);
                        if (!obj.has("PRODUCT") || obj.optString("PRODUCT").isEmpty()) obj.put("PRODUCT", p1[1]);
                        if (!obj.has("DEVICE") || obj.optString("DEVICE").isEmpty()) obj.put("DEVICE", p1[2]);
                    }
                    if (p2.length >= 3) {
                        if (!obj.has("RELEASE") || obj.optString("RELEASE").isEmpty()) obj.put("RELEASE", p2[0]);
                        if (!obj.has("ID") || obj.optString("ID").isEmpty()) obj.put("ID", p2[1]);
                        if (!obj.has("INCREMENTAL") || obj.optString("INCREMENTAL").isEmpty()) obj.put("INCREMENTAL", p2[2]);
                    }
                    if (p3.length >= 2) {
                        if (!obj.has("TYPE") || obj.optString("TYPE").isEmpty()) obj.put("TYPE", p3[0]);
                        if (!obj.has("TAGS") || obj.optString("TAGS").isEmpty()) obj.put("TAGS", p3[1]);
                    }
                }
            }

            // Automatic device to model & initial SDK mapping
            String dev = obj.optString("DEVICE", "");
            if (dev.isEmpty()) {
                String prod = obj.optString("PRODUCT", "");
                if (prod.endsWith("_beta")) dev = prod.substring(0, prod.length() - 5);
                else dev = prod;
            }

            if (!dev.isEmpty()) {
                if (!obj.has("MODEL") || obj.optString("MODEL").isEmpty()) {
                    if ("bluejay".equals(dev)) obj.put("MODEL", "Pixel 6a");
                    else if ("panther".equals(dev)) obj.put("MODEL", "Pixel 7");
                    else if ("cheetah".equals(dev)) obj.put("MODEL", "Pixel 7 Pro");
                    else if ("lynx".equals(dev)) obj.put("MODEL", "Pixel 7a");
                    else if ("felix".equals(dev)) obj.put("MODEL", "Pixel Fold");
                    else if ("tangorpro".equals(dev)) obj.put("MODEL", "Pixel Tablet");
                    else if ("shiba".equals(dev)) obj.put("MODEL", "Pixel 8");
                    else if ("husky".equals(dev)) obj.put("MODEL", "Pixel 8 Pro");
                    else if ("akita".equals(dev)) obj.put("MODEL", "Pixel 8a");
                    else if ("tokay".equals(dev)) obj.put("MODEL", "Pixel 9");
                    else if ("caiman".equals(dev)) obj.put("MODEL", "Pixel 9 Pro");
                    else if ("komodo".equals(dev)) obj.put("MODEL", "Pixel 9 Pro XL");
                    else if ("comet".equals(dev)) obj.put("MODEL", "Pixel 9 Pro Fold");
                    else if ("tegu".equals(dev)) obj.put("MODEL", "Pixel 9a");
                    else if ("frankel".equals(dev)) obj.put("MODEL", "Pixel 10");
                    else if ("blazer".equals(dev)) obj.put("MODEL", "Pixel 10 Pro");
                    else if ("mustang".equals(dev)) obj.put("MODEL", "Pixel 10 Pro XL");
                    else if ("rango".equals(dev)) obj.put("MODEL", "Pixel 10 Pro Fold");
                    else if ("stallion".equals(dev)) obj.put("MODEL", "Pixel 10a");
                    else if ("cubs".equals(dev)) obj.put("MODEL", "Pixel 11");
                    else if ("grizzly".equals(dev)) obj.put("MODEL", "Pixel 11 Pro");
                    else if ("kodiak".equals(dev)) obj.put("MODEL", "Pixel 11 Pro XL");
                    else if ("yogi".equals(dev)) obj.put("MODEL", "Pixel 11 Pro Fold");
                }
                if (!obj.has("DEVICE_INITIAL_SDK_INT") || obj.optString("DEVICE_INITIAL_SDK_INT").isEmpty()) {
                    if ("bluejay".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "32");
                    else if ("panther".equals(dev) || "cheetah".equals(dev) || "lynx".equals(dev) || "felix".equals(dev) || "tangorpro".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "33");
                    else if ("shiba".equals(dev) || "husky".equals(dev) || "akita".equals(dev) || "tokay".equals(dev) || "caiman".equals(dev) || "komodo".equals(dev) || "comet".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "34");
                    else if ("tegu".equals(dev) || "stallion".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "35");
                    else if ("frankel".equals(dev) || "blazer".equals(dev) || "mustang".equals(dev) || "rango".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "36");
                    else if ("cubs".equals(dev) || "grizzly".equals(dev) || "kodiak".equals(dev) || "yogi".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "37");
                    else obj.put("DEVICE_INITIAL_SDK_INT", "32");
                }
            } else {
                if (!obj.has("DEVICE_INITIAL_SDK_INT") || obj.optString("DEVICE_INITIAL_SDK_INT").isEmpty()) {
                    obj.put("DEVICE_INITIAL_SDK_INT", "32");
                }
            }

            if (!obj.has("MANUFACTURER") || obj.optString("MANUFACTURER").isEmpty()) {
                String brand = obj.optString("BRAND", "Google");
                obj.put("MANUFACTURER", Character.toUpperCase(brand.charAt(0)) + (brand.length() > 1 ? brand.substring(1) : ""));
            }
            if (!obj.has("TYPE") || obj.optString("TYPE").isEmpty()) {
                obj.put("TYPE", "user");
            }
            if (!obj.has("TAGS") || obj.optString("TAGS").isEmpty()) {
                obj.put("TAGS", "release-keys");
            }
        } catch (Throwable ignored) {}
        return obj;
    }

    /**
     * Normalizes heterogeneous PIF formats (lowercase keys, build.prop prefixes, aliases).
     */
    public static JSONObject normalizePif(JSONObject raw) {
        if (raw == null) return null;
        try {
            JSONObject norm = new JSONObject();
            Iterator<String> it = raw.keys();
            while (it.hasNext()) {
                String k = it.next();
                String v = raw.optString(k, "").trim();
                if ((v.startsWith("\"") && v.endsWith("\"")) || (v.startsWith("'") && v.endsWith("'"))) {
                    v = v.substring(1, v.length() - 1).trim();
                }
                String upper = k.toUpperCase(Locale.US).trim();
                if (upper.startsWith("RO.")) upper = upper.substring(3);
                if (upper.startsWith("PRODUCT.")) upper = upper.substring(8);
                if (upper.startsWith("BUILD.")) upper = upper.substring(6);
                if (upper.startsWith("VERSION.")) upper = upper.substring(8);

                if ("FP".equals(upper) || "FINGERPRINT".equals(upper)) {
                    norm.put("FINGERPRINT", v);
                } else if ("MANUFACTURER".equals(upper) || "MANUF".equals(upper)) {
                    norm.put("MANUFACTURER", v);
                } else if ("MODEL".equals(upper)) {
                    norm.put("MODEL", v);
                } else if ("BRAND".equals(upper)) {
                    norm.put("BRAND", v);
                } else if ("PRODUCT".equals(upper) || "NAME".equals(upper)) {
                    norm.put("PRODUCT", v);
                } else if ("DEVICE".equals(upper)) {
                    norm.put("DEVICE", v);
                } else if ("RELEASE".equals(upper) || "RELEASE_OR_CODENAME".equals(upper)) {
                    norm.put("RELEASE", v);
                } else if ("ID".equals(upper) || "DISPLAY_ID".equals(upper)) {
                    norm.put("ID", v);
                } else if ("INCREMENTAL".equals(upper)) {
                    norm.put("INCREMENTAL", v);
                } else if ("TYPE".equals(upper)) {
                    norm.put("TYPE", v);
                } else if ("TAGS".equals(upper)) {
                    norm.put("TAGS", v);
                } else if ("SECURITY_PATCH".equals(upper) || "PATCH".equals(upper)) {
                    norm.put("SECURITY_PATCH", v);
                } else if ("DEVICE_INITIAL_SDK_INT".equals(upper) || "FIRST_API_LEVEL".equals(upper)
                        || "API_LEVEL".equals(upper) || "SDK_INT".equals(upper)) {
                    norm.put("DEVICE_INITIAL_SDK_INT", v);
                }
            }
            return enrichPifJson(norm);
        } catch (Throwable t) {
            return raw;
        }
    }

    /**
     * Loads PIF properties using a multi-layer strategy:
     * 1. Granular System Properties (persist.sys.spoof.*): Zero SELinux restrictions, readable by all apps.
     * 2. /data/local/tmp/pif.json (SELinux allows gmscore_app shell_data_file).
     * 3. /data/system/pif.json / pif.prop.
     * 4. Default seed: Proven Pixel 6a configuration.
     */
    private static JSONObject loadPifJson() {
        try {
            // Layer 1: Check granular system properties (O(1) cached by sync_seq + fp)
            String propFp = SystemProperties.get(PROP_SPOOF_FP, "");
            if ("disabled".equalsIgnoreCase(propFp)) {
                return null;
            }
            if (!propFp.isEmpty()) {
                String seq = SystemProperties.get(PROP_SYNC_SEQ, "");
                JSONObject cachedProp = sCachedPropPifJson;
                if (cachedProp != null && propFp.equals(sCachedPropFp) && seq.equals(sCachedPropSyncSeq)) {
                    return cachedProp;
                }
                JSONObject obj = new JSONObject();
                obj.put("FINGERPRINT", propFp);
                String model = SystemProperties.get(PROP_SPOOF_MODEL, "");
                if (!model.isEmpty()) obj.put("MODEL", model);
                String manuf = SystemProperties.get(PROP_SPOOF_MANUF, "");
                if (!manuf.isEmpty()) obj.put("MANUFACTURER", manuf);
                String brand = SystemProperties.get(PROP_SPOOF_BRAND, "");
                if (!brand.isEmpty()) obj.put("BRAND", brand);
                String device = SystemProperties.get(PROP_SPOOF_DEVICE, "");
                if (!device.isEmpty()) obj.put("DEVICE", device);
                String product = SystemProperties.get(PROP_SPOOF_PRODUCT, "");
                if (!product.isEmpty()) obj.put("PRODUCT", product);
                String patch = SystemProperties.get(PROP_SPOOF_PATCH, "");
                if (!patch.isEmpty()) obj.put("SECURITY_PATCH", patch);
                String sdk = SystemProperties.get(PROP_SPOOF_SDK, "");
                if (!sdk.isEmpty()) obj.put("DEVICE_INITIAL_SDK_INT", sdk);
                String release = SystemProperties.get(PROP_SPOOF_RELEASE, "");
                if (!release.isEmpty()) obj.put("RELEASE", release);
                String id = SystemProperties.get(PROP_SPOOF_ID, "");
                if (!id.isEmpty()) obj.put("ID", id);
                String inc = SystemProperties.get(PROP_SPOOF_INCREMENTAL, "");
                if (!inc.isEmpty()) obj.put("INCREMENTAL", inc);
                String type = SystemProperties.get(PROP_SPOOF_TYPE, "");
                if (!type.isEmpty()) obj.put("TYPE", type);
                String tags = SystemProperties.get(PROP_SPOOF_TAGS, "");
                if (!tags.isEmpty()) obj.put("TAGS", tags);
                JSONObject enriched = enrichPifJson(obj);
                sCachedPropPifJson = enriched;
                sCachedPropFp = propFp;
                sCachedPropSyncSeq = seq;
                return enriched;
            }

            // Layer 2: /data/local/tmp/pif.json
            File fTmp = new File(PIF_TMP_PATH);
            if (fTmp.exists() && fTmp.canRead()) {
                long lastMod = fTmp.lastModified();
                if (sCachedPifJson != null && lastMod == sPifLastModified) {
                    return sCachedPifJson;
                }
                String content = readFileToString(fTmp);
                if (content != null && !content.trim().isEmpty()) {
                    JSONObject parsed = parseJsonOrProp(content);
                    if (parsed != null && parsed.length() > 0) {
                        parsed = enrichPifJson(parsed);
                        sCachedPifJson = parsed;
                        sPifLastModified = lastMod;
                        return parsed;
                    }
                }
            }

            // Layer 3: /data/system/pif.json
            File fJson = new File(PIF_JSON_PATH);
            if (fJson.exists() && fJson.canRead()) {
                long lastMod = fJson.lastModified();
                if (sCachedPifJson != null && lastMod == sPifLastModified) {
                    return sCachedPifJson;
                }
                String content = readFileToString(fJson);
                if (content != null && !content.trim().isEmpty()) {
                    JSONObject parsed = parseJsonOrProp(content);
                    if (parsed != null && parsed.length() > 0) {
                        parsed = enrichPifJson(parsed);
                        sCachedPifJson = parsed;
                        sPifLastModified = lastMod;
                        return parsed;
                    }
                }
            }

            // Layer 4: /data/system/pif.prop
            File fProp = new File(PIF_PROP_PATH);
            if (fProp.exists() && fProp.canRead()) {
                String content = readFileToString(fProp);
                if (content != null && !content.trim().isEmpty()) {
                    JSONObject parsed = parsePropString(content);
                    if (parsed != null && parsed.length() > 0) {
                        return enrichPifJson(parsed);
                    }
                }
            }

            // Layer 5: Fallback default seed (Hardcoded Pixel 6a profile passing Play Integrity)
            JSONObject defaultSeed = new JSONObject();
            defaultSeed.put("FINGERPRINT", DEFAULT_FP);
            defaultSeed.put("MANUFACTURER", DEFAULT_MANUF);
            defaultSeed.put("MODEL", DEFAULT_MODEL);
            defaultSeed.put("SECURITY_PATCH", DEFAULT_PATCH);
            defaultSeed.put("DEVICE_INITIAL_SDK_INT", DEFAULT_SDK);
            return enrichPifJson(defaultSeed);

        } catch (Throwable t) {
            Log.e(TAG, "Error in loadPifJson()", t);
        }
        return null;
    }

    private static JSONObject parseJsonOrProp(String content) {
        if (content == null) return null;
        content = content.trim();
        if (!content.startsWith("{") && !content.contains("=") && content.contains(":")) {
            JSONObject obj = new JSONObject();
            try {
                obj.put("FINGERPRINT", content);
                return enrichPifJson(obj);
            } catch (Throwable ignored) {}
        }
        if (content.startsWith("{")) {
            try {
                JSONObject raw = new JSONObject(content);
                return normalizePif(raw);
            } catch (Throwable ignored) {}
        }
        JSONObject parsed = parsePropString(content);
        return normalizePif(parsed);
    }

    private static JSONObject parsePropString(String propContent) {
        try {
            JSONObject obj = new JSONObject();
            BufferedReader reader = new BufferedReader(new StringReader(propContent));
            String line;
            while ((line = reader.readLine()) != null) {
                line = line.trim();
                if (line.isEmpty() || line.startsWith("#")) continue;
                int eq = line.indexOf('=');
                if (eq > 0) {
                    String key = line.substring(0, eq).trim();
                    String val = line.substring(eq + 1).trim();
                    if ((val.startsWith("\"") && val.endsWith("\"")) || (val.startsWith("'") && val.endsWith("'"))) {
                        val = val.substring(1, val.length() - 1);
                    }
                    obj.put(key, val);
                }
            }
            return obj.length() > 0 ? obj : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void setField(Class<?> clazz, String fieldName, String value) {
        try {
            Field field = clazz.getDeclaredField(fieldName);
            field.setAccessible(true);
            field.set(null, value);
        } catch (Throwable ignored) {}
    }

    private static void setIntField(Class<?> clazz, String fieldName, int value) {
        try {
            Field field = clazz.getDeclaredField(fieldName);
            field.setAccessible(true);
            field.setInt(null, value);
        } catch (Throwable ignored) {}
    }

    private static String readFileToString(File f) {
        StringBuilder sb = new StringBuilder();
        try (BufferedReader br = new BufferedReader(new FileReader(f))) {
            String line;
            while ((line = br.readLine()) != null) {
                sb.append(line).append("\n");
            }
            return sb.toString().trim();
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String extractProcessName(Object appBindData) {
        if (appBindData == null) return null;
        try {
            Field procField = appBindData.getClass().getDeclaredField("processName");
            procField.setAccessible(true);
            Object val = procField.get(appBindData);
            if (val instanceof String) {
                return (String) val;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static String extractPackageName(Object appBindData) {
        if (appBindData == null) return null;
        try {
            Field appInfoField = appBindData.getClass().getDeclaredField("appInfo");
            appInfoField.setAccessible(true);
            Object appInfo = appInfoField.get(appBindData);
            if (appInfo instanceof android.content.pm.ApplicationInfo) {
                return ((android.content.pm.ApplicationInfo) appInfo).packageName;
            }
        } catch (Throwable ignored) {}
        return null;
    }
}
