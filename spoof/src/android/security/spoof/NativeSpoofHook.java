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
import android.system.keystore2.Authorization;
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
import java.security.MessageDigest;
import java.security.cert.Certificate;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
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
    private static final String PROP_PIF_VENDING_BUILD = "persist.sys.spoof.vending_build";
    private static final String PROP_PHOTOS_SWITCH = "persist.sys.spoof.photos";
    private static final String PROP_SPOOF_SDK_SWITCH = "persist.sys.spoof.spoof_sdk";
    private static final String PROP_SYNC_SEQ = "persist.sys.spoof.sync_seq";
    private static final String PROP_VBMETA_DIGEST = "persist.sys.spoof.vbmeta_digest";
    private static final String SENTINEL_VBMETA_DIGEST = "__FFP_VBMETA_DIGEST__";
    private static final String SENTINEL_VBMETA_SIZE = "__FFP_VBMETA_SIZE__";

    // DER-encoded OID 1.3.6.1.4.1.11129.2.1.17 (Android Key Attestation Extension)
    private static final byte[] DER_OID_KEY_ATTESTATION = new byte[] {
            0x06, 0x0a, 0x2b, 0x06, 0x01, 0x04, 0x01, (byte) 0xd6, 0x79, 0x02, 0x01, 0x11
    };

    private static final String sStockFingerprint = Build.FINGERPRINT;

    // KeyboxVault Binder IPC constants (hosted in system_server ActivityManagerService)
    private static final int KBV_TRANSACT_CODE = 0x5f4b4256; // '_KBV'
    private static final String KBV_DESCRIPTOR = "android.security.spoof.IKeyboxVault";
    private static final int KBV_OP_SIGN_ATTESTATION = 1;
    private static final int KBV_OP_GET_CACHED_CHAIN = 2;
    private static final int KBV_STATUS_OK = 0;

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

    // Track current process package name, process name, and user-app fast-path flag
    private static volatile String sCurrentPackageName = null;
    private static volatile String sCurrentProcessName = null;
    private static volatile boolean sGlobalBootPropsActive = false;
    private static volatile boolean sLoggedMissingNative = false;

    // Process-local sets of aliases & keyIds attested via KeyboxVault
    private static final Set<String> sAttestedAliases = ConcurrentHashMap.newKeySet();
    private static final Set<Long> sAttestedKeyIds = ConcurrentHashMap.newKeySet();

    // ThreadLocal guard so nested fallback generateKey() bypasses outer attestation hooks cleanly
    private static final ThreadLocal<Boolean> sInGenerateFallback = new ThreadLocal<Boolean>() {
        @Override
        protected Boolean initialValue() {
            return Boolean.FALSE;
        }
    };

    private static final class VaultSignResult {
        final byte[] leaf;
        final byte[] chain;
        final int osVersion;
        final int osPatchLevel;
        final int vendorBootPatchLevel;
        final int effectiveSecLevel;

        VaultSignResult(byte[] leaf, byte[] chain, int osVersion, int osPatchLevel,
                        int vendorBootPatchLevel, int effectiveSecLevel) {
            this.leaf = leaf;
            this.chain = chain;
            this.osVersion = osVersion;
            this.osPatchLevel = osPatchLevel;
            this.vendorBootPatchLevel = vendorBootPatchLevel;
            this.effectiveSecLevel = effectiveSecLevel;
        }
    }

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
            // Guard: Isolated/sandboxed processes (e.g. DroidGuard sandbox / renderers)
            // Cannot do file I/O or JNI safely under seccomp, but O(1) Java Verified Boot prop
            // spoofing is completely safe and closes isolated-service boot-state leaks.
            if (Process.isIsolated()) {
                if (isMasterEnabled()) {
                    sGlobalBootPropsActive = true;
                }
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

            // 2. Play Integrity Fix (PIF) for Google Play Services:
            //    - DroidGuard (.unstable): full Build + native [PROP-VIRT] PIF + boot security props
            //    - Other GMS processes: keep Build stock, install native boot security props only
            boolean isGms = "com.google.android.gms".equals(packageName)
                    || packageName.startsWith("com.google.android.gms");
            if (isGms) {
                boolean isUnstable = "com.google.android.gms.unstable".equals(processName)
                        || processName.endsWith(".unstable");
                if (isUnstable && SystemProperties.getBoolean(PROP_PIF_GMS, true)) {
                    JSONObject pifJson = loadPifJson();
                    if (pifJson != null && pifJson.length() > 0) {
                        sCurrentAppSpoofMode = SPOOF_MODE_PIF;
                        applyPlayIntegritySpoof(pifJson, true);
                        return;
                    }
                    Log.i(TAG, "PIF profile empty (using stock fingerprint) for: " + processName);
                }
                initNativeBootSecurityPropsOnly();
                return;
            }

            // 2b. Google Services Framework (com.google.android.gsf): native boot security props
            if ("com.google.android.gsf".equals(packageName)
                    || packageName.startsWith("com.google.android.gsf")) {
                initNativeBootSecurityPropsOnly();
                return;
            }

            // 3. Application-Scoped App & Game Spoofing (PIF Profile, Presets, or Custom Profile)
            JSONObject appConfig = getAppSpoofConfig(packageName);
            if (appConfig != null) {
                String mode = appConfig.optString("mode", "");
                if ("pif".equalsIgnoreCase(mode)) {
                    JSONObject pifJson = loadPifJson();
                    if (pifJson != null && pifJson.length() > 0) {
                        sCurrentAppSpoofMode = SPOOF_MODE_PIF;
                        applyPlayIntegritySpoof(pifJson, true);
                        Log.i(TAG, "Per-App Spoof: Applied PIF profile to " + packageName);
                    }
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

            // 4. Play Store PIF Spoofing + Native Boot Security Props:
            //    Default matches PIFork (Build.FINGERPRINT only); when persist.sys.spoof.vending_build=true,
            //    applies full Build.* fields (matching AlwaysStrong -inject).
            boolean isVending = "com.android.vending".equals(packageName)
                    || packageName.startsWith("com.android.vending");
            if (isVending) {
                initNativeBootSecurityPropsOnly();
                if (SystemProperties.getBoolean(PROP_PIF_VENDING, true)) {
                    JSONObject pifJson = loadPifJson();
                    if (pifJson != null && pifJson.length() > 0) {
                        if (SystemProperties.getBoolean(PROP_PIF_VENDING_BUILD, false)) {
                            applyPlayIntegritySpoof(pifJson, false);
                        } else {
                            applyVendingFingerprintSpoof(pifJson);
                        }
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
        if (!"com.google.android.apps.photos".equals(sCurrentPackageName) || name == null) {
            return null;
        }
        try {
            if (!isMasterEnabled()) {
                return null;
            }
            if (SystemProperties.getBoolean(PROP_PHOTOS_SWITCH, true)) {
                if ("com.google.android.apps.photos.NEXUS_PRELOAD".equals(name)
                        || "com.google.android.apps.photos.nexus_preload".equals(name)
                        || "com.google.android.feature.PIXEL_2016_EXPERIENCE".equals(name)
                        || "com.google.android.feature.PIXEL_EXPERIENCE".equals(name)
                        || "com.google.android.feature.GOOGLE_BUILD".equals(name)
                        || "com.google.android.feature.GOOGLE_EXPERIENCE".equals(name)) {
                    return Boolean.TRUE;
                }
                if (name.startsWith("com.google.android.apps.photos.PIXEL_20")
                        || "com.google.android.apps.photos.PIXEL_PRELOAD".equals(name)
                        || name.startsWith("com.google.android.feature.PIXEL_20")) {
                    return Boolean.FALSE;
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
                || "ro.boot.secureboot".equals(key) || "ro.secureboot.devicelock".equals(key)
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
        if ("ro.boot.vbmeta.digest".equals(key)) {
            return SENTINEL_VBMETA_DIGEST;
        }
        if ("ro.boot.vbmeta.size".equals(key)) {
            return SENTINEL_VBMETA_SIZE;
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
        if (c0 == 'r' && key.startsWith("ro.") && key.endsWith(".build.tags")) {
            return "release-keys";
        }
        if (c0 == 'r' && key.startsWith("ro.") && key.endsWith(".build.type")) {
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

    private static String resolveBootPropValue(String matched) {
        if (matched == null) return null;
        if (SENTINEL_VBMETA_DIGEST.equals(matched)) {
            return getSyncedVbmetaDigestLocked();
        }
        if (SENTINEL_VBMETA_SIZE.equals(matched)) {
            String stock = SystemProperties.get("ro.boot.vbmeta.size", "").trim();
            if (stock.isEmpty() || "0".equals(stock)) {
                return "131072";
            }
            return null;
        }
        return matched;
    }

    private static boolean isNonZeroHex64(String s) {
        if (s == null) return false;
        s = s.trim();
        if (s.length() != 64) return false;
        boolean anyNonZero = false;
        for (int i = 0; i < 64; i++) {
            char c = s.charAt(i);
            boolean isHex = (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F');
            if (!isHex) return false;
            if (c != '0') anyNonZero = true;
        }
        return anyNonZero;
    }

    private static String getSyncedVbmetaDigestLocked() {
        // Must be called while sInPropLookup == TRUE to prevent recursion
        String stock = SystemProperties.get("ro.boot.vbmeta.digest", "");
        if (isNonZeroHex64(stock)) {
            return null; // stock digest is already valid non-zero -> pass through untouched
        }
        String synced = SystemProperties.get(PROP_VBMETA_DIGEST, "");
        if (isNonZeroHex64(synced)) {
            return synced.trim();
        }
        String fp = (sStockFingerprint != null && !sStockFingerprint.isEmpty()) ? sStockFingerprint : Build.FINGERPRINT;
        return sha256Hex(("FrameworkForge:vbh:" + fp).getBytes(StandardCharsets.UTF_8));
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
                return isMasterEnabled() ? resolveBootPropValue(bootVal) : null;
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
                return resolveBootPropValue(matchGlobalBootProp(key));
            }

            // 2. PIF Profile Interception (for GMS or apps configured for PIF)
            if (!isTargetProcessForSpoof()) {
                return resolveBootPropValue(matchGlobalBootProp(key));
            }

            JSONObject pifJson = loadPifJson();
            if (pifJson == null || pifJson.length() == 0) {
                return resolveBootPropValue(matchGlobalBootProp(key));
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

            // 7. Security Patch (wildcard *.security_patch matching AlwaysStrong sync_patch.sh / PIFork)
            if (pifJson.has("SECURITY_PATCH") && key.endsWith(".security_patch")) {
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
            return resolveBootPropValue(matchGlobalBootProp(key));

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
            KeyMetadata metadata) throws KeyStoreException {
        if (metadata == null || args == null) {
            return metadata;
        }
        if (Boolean.TRUE.equals(sInGenerateFallback.get())) {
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
            long keyId = extractKeyId(descriptor, metadata.key);
            byte[] origLeaf = metadata.certificate;
            byte[] fallbackPubKey = null;
            String spkiSha256Hex = "";
            if (origLeaf != null && origLeaf.length > 0) {
                fallbackPubKey = extractSpkiFromCert(origLeaf);
                if (fallbackPubKey != null && fallbackPubKey.length > 0) {
                    spkiSha256Hex = sha256Hex(fallbackPubKey);
                }
            }
            VaultSignResult res = callKeyboxVaultSign(
                    alias, keyId, spkiSha256Hex, origLeaf, fallbackPubKey, challenge, args,
                    metadata.keySecurityLevel, attestationKey != null);
            if (res != null && res.leaf != null && res.chain != null) {
                applyVaultResultToMetadata(metadata, alias, keyId, res);
            }
        } catch (Throwable t) {
            Log.w(TAG, "onAfterGenerateKey error: " + t.getMessage());
        }
        return metadata;
    }

    private static void applyVaultResultToMetadata(KeyMetadata metadata, String alias, long keyId, VaultSignResult res) {
        metadata.certificate = res.leaf;
        metadata.certificateChain = res.chain;
        if (res.effectiveSecLevel > 0) {
            metadata.keySecurityLevel = res.effectiveSecLevel;
        }
        patchMetadataAuthorizations(metadata, res.osVersion, res.osPatchLevel, res.vendorBootPatchLevel);
        if (alias != null && !alias.isEmpty()) sAttestedAliases.add(alias);
        if (keyId != 0L) sAttestedKeyIds.add(keyId);
        try {
            if (metadata.key != null) {
                KeyStore2.getInstance().updateSubcomponents(metadata.key, res.leaf, res.chain);
            }
        } catch (Throwable t) {
            Log.w(TAG, "updateSubcomponents fallback to Vault cache: " + t.getMessage());
        }
    }

    public static KeyMetadata onGenerateKeyFailed(
            KeyStoreException origEx,
            KeyStoreSecurityLevel level,
            KeyDescriptor descriptor,
            KeyDescriptor attestationKey,
            Collection<KeyParameter> args,
            int flags,
            byte[] entropy) throws KeyStoreException {
        if (origEx == null || level == null || args == null
                || Process.myUid() < Process.FIRST_APPLICATION_UID
                || Boolean.TRUE.equals(sInGenerateFallback.get())) {
            throw origEx;
        }
        byte[] challenge = extractChallenge(args);
        if (challenge == null || challenge.length == 0) {
            throw origEx;
        }
        try {
            if (!isMasterEnabled()) throw origEx;
            sInGenerateFallback.set(Boolean.TRUE);
            try {
                // Stage 1: If hardware rejected ATTESTATION_ID_* / DEVICE_UNIQUE_ATTESTATION / attestKey,
                // retry keeping ATTESTATION_CHALLENGE so healthy KeyMint 3/4 TEE produces a real leaf
                // (preserving hardware RootOfTrust, KeyMint 4 MODULE_HASH, SKI, KeyUsage -> leaf-resign).
                boolean hasIdOrAttestKey = (attestationKey != null);
                List<KeyParameter> idStripped = new ArrayList<>();
                for (KeyParameter kp : args) {
                    if (kp == null) continue;
                    if (isAttestationIdOrDeviceUniqueTag(kp.tag)) {
                        hasIdOrAttestKey = true;
                    } else {
                        idStripped.add(kp);
                    }
                }
                if (hasIdOrAttestKey) {
                    try {
                        KeyMetadata stage1Meta = level.generateKey(descriptor, null, idStripped, flags, entropy);
                        if (stage1Meta != null && stage1Meta.certificate != null && stage1Meta.certificate.length > 0) {
                            byte[] spki = extractSpkiFromCert(stage1Meta.certificate);
                            String spkiSha256Hex = (spki != null && spki.length > 0) ? sha256Hex(spki) : "";
                            String alias = (descriptor != null && descriptor.alias != null) ? descriptor.alias : "";
                            long keyId = extractKeyId(descriptor, stage1Meta.key);
                            VaultSignResult res = callKeyboxVaultSign(
                                    alias, keyId, spkiSha256Hex, stage1Meta.certificate, spki, challenge, args,
                                    stage1Meta.keySecurityLevel, attestationKey != null);
                            if (res != null && res.leaf != null && res.chain != null) {
                                applyVaultResultToMetadata(stage1Meta, alias, keyId, res);
                                return stage1Meta;
                            }
                        }
                    } catch (Throwable ignored) {
                        // Fall through to Stage 2 synthetic fallback
                    }
                }

                // Stage 2: Full synthetic fallback (broken-TEE devices where challenge attestation fails)
                List<KeyParameter> stripped = new ArrayList<>();
                for (KeyParameter kp : args) {
                    if (kp != null && !isAttestationOnlyTag(kp.tag)) {
                        stripped.add(kp);
                    }
                }
                KeyMetadata fallbackMeta = level.generateKey(descriptor, null, stripped, flags, entropy);
                if (fallbackMeta == null || fallbackMeta.certificate == null) {
                    throw origEx;
                }
                byte[] spki = extractSpkiFromCert(fallbackMeta.certificate);
                if (spki == null) throw origEx;
                String spkiSha256Hex = sha256Hex(spki);
                String alias = (descriptor != null && descriptor.alias != null) ? descriptor.alias : "";
                long keyId = extractKeyId(descriptor, fallbackMeta.key);
                VaultSignResult res = callKeyboxVaultSign(
                        alias, keyId, spkiSha256Hex, null, spki, challenge, args,
                        fallbackMeta.keySecurityLevel, attestationKey != null);
                if (res != null && res.leaf != null && res.chain != null) {
                    applyVaultResultToMetadata(fallbackMeta, alias, keyId, res);
                    return fallbackMeta;
                }
            } finally {
                sInGenerateFallback.set(Boolean.FALSE);
            }
        } catch (KeyStoreException kse) {
            throw kse;
        } catch (Throwable t) {
            Log.w(TAG, "onGenerateKeyFailed fallback error: " + t.getMessage());
        }
        throw origEx;
    }

    public static KeyEntryResponse onAfterGetKeyEntry(KeyDescriptor descriptor, KeyEntryResponse response) {
        if (response == null || response.metadata == null) {
            return response;
        }
        if (Process.myUid() < Process.FIRST_APPLICATION_UID) {
            return response;
        }
        String alias = (descriptor != null && descriptor.alias != null) ? descriptor.alias : "";
        if (alias.isEmpty() && response.metadata.key != null && response.metadata.key.alias != null) {
            alias = response.metadata.key.alias;
        }
        long keyId = extractKeyId(descriptor, response.metadata.key);
        byte[] origCert = response.metadata.certificate;

        boolean known = (!alias.isEmpty() && sAttestedAliases.contains(alias))
                || (keyId != 0L && sAttestedKeyIds.contains(keyId))
                || containsAttestationOid(origCert);
        if (!known) {
            return response;
        }
        try {
            if (!isMasterEnabled()) return response;
            String spkiSha256Hex = "";
            if (origCert != null && origCert.length > 0) {
                byte[] spki = extractSpkiFromCert(origCert);
                if (spki != null && spki.length > 0) {
                    spkiSha256Hex = sha256Hex(spki);
                }
            }
            VaultSignResult cached = callKeyboxVaultCachedChain(
                    alias, keyId, spkiSha256Hex, origCert, response.metadata.keySecurityLevel);
            if (cached != null && cached.leaf != null && cached.chain != null) {
                response.metadata.certificate = cached.leaf;
                response.metadata.certificateChain = cached.chain;
                if (cached.effectiveSecLevel > 0) {
                    response.metadata.keySecurityLevel = cached.effectiveSecLevel;
                }
                patchMetadataAuthorizations(
                        response.metadata, cached.osVersion, cached.osPatchLevel, cached.vendorBootPatchLevel);
            }
        } catch (Throwable ignored) {}
        return response;
    }

    private static boolean isAttestationIdOrDeviceUniqueTag(int tag) {
        return tag == Tag.ATTESTATION_ID_BRAND
                || tag == Tag.ATTESTATION_ID_DEVICE
                || tag == Tag.ATTESTATION_ID_PRODUCT
                || tag == Tag.ATTESTATION_ID_SERIAL
                || tag == Tag.ATTESTATION_ID_IMEI
                || tag == Tag.ATTESTATION_ID_MEID
                || tag == Tag.ATTESTATION_ID_MANUFACTURER
                || tag == Tag.ATTESTATION_ID_MODEL
                || tag == Tag.ATTESTATION_ID_SECOND_IMEI
                || tag == Tag.DEVICE_UNIQUE_ATTESTATION
                || tag == Tag.INCLUDE_UNIQUE_ID;
    }

    private static boolean isAttestationOnlyTag(int tag) {
        return tag == Tag.ATTESTATION_CHALLENGE
                || tag == Tag.ATTESTATION_APPLICATION_ID
                || isAttestationIdOrDeviceUniqueTag(tag);
    }

    private static int mapAttestationIdTagToAsn1(int tag) {
        if (tag == Tag.ATTESTATION_ID_BRAND) return 710;
        if (tag == Tag.ATTESTATION_ID_DEVICE) return 711;
        if (tag == Tag.ATTESTATION_ID_PRODUCT) return 712;
        if (tag == Tag.ATTESTATION_ID_SERIAL) return 713;
        if (tag == Tag.ATTESTATION_ID_IMEI) return 714;
        if (tag == Tag.ATTESTATION_ID_MEID) return 715;
        if (tag == Tag.ATTESTATION_ID_MANUFACTURER) return 716;
        if (tag == Tag.ATTESTATION_ID_MODEL) return 717;
        if (tag == Tag.ATTESTATION_ID_SECOND_IMEI) return 723;
        return -1;
    }

    private static long extractKeyId(KeyDescriptor req, KeyDescriptor metaKey) {
        // Domain.KEY_ID == 4 in android.system.keystore2.Domain
        if (metaKey != null && metaKey.domain == 4 && metaKey.nspace != 0L) {
            return metaKey.nspace;
        }
        if (req != null && req.domain == 4 && req.nspace != 0L) {
            return req.nspace;
        }
        return 0L;
    }

    private static boolean containsAttestationOid(byte[] certDer) {
        if (certDer == null || certDer.length < DER_OID_KEY_ATTESTATION.length) {
            return false;
        }
        int limit = certDer.length - DER_OID_KEY_ATTESTATION.length;
        for (int i = 0; i <= limit; i++) {
            if (certDer[i] != DER_OID_KEY_ATTESTATION[0]) continue;
            boolean match = true;
            for (int j = 1; j < DER_OID_KEY_ATTESTATION.length; j++) {
                if (certDer[i + j] != DER_OID_KEY_ATTESTATION[j]) {
                    match = false;
                    break;
                }
            }
            if (match) return true;
        }
        return false;
    }

    private static void patchMetadataAuthorizations(KeyMetadata metadata, int osVer, int osPatch, int vbPatch) {
        if (metadata == null || metadata.authorizations == null) return;
        for (Authorization auth : metadata.authorizations) {
            if (auth == null || auth.keyParameter == null) continue;
            int tag = auth.keyParameter.tag;
            try {
                if (tag == Tag.OS_VERSION && osVer > 0) {
                    auth.keyParameter.value = KeyParameterValue.integer(osVer);
                } else if (tag == Tag.OS_PATCHLEVEL && osPatch > 0) {
                    auth.keyParameter.value = KeyParameterValue.integer(osPatch);
                } else if ((tag == Tag.VENDOR_PATCHLEVEL || tag == Tag.BOOT_PATCHLEVEL) && vbPatch > 0) {
                    auth.keyParameter.value = KeyParameterValue.integer(vbPatch);
                }
            } catch (Throwable ignored) {}
        }
    }

    private static String sha256Hex(byte[] input) {
        if (input == null || input.length == 0) return "";
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(input);
            char[] hex = new char[digest.length * 2];
            for (int i = 0; i < digest.length; i++) {
                int v = digest[i] & 0xff;
                hex[i * 2] = Character.forDigit(v >>> 4, 16);
                hex[i * 2 + 1] = Character.forDigit(v & 0x0f, 16);
            }
            return new String(hex);
        } catch (Throwable ignored) {
            return "";
        }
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

    private static VaultSignResult callKeyboxVaultSign(
            String alias,
            long keyId,
            String spkiSha256Hex,
            byte[] origLeafDer,
            byte[] fallbackPubKeyDer,
            byte[] challenge,
            Collection<KeyParameter> args,
            int secLevel,
            boolean hasAttestKey) {
        IBinder ams = ServiceManager.getService("activity");
        if (ams == null) return null;

        int algorithm = 3; // EC default
        int keySize = 256;
        int ecCurve = -1; // Derive from keySize if not explicitly provided
        boolean noAuth = false;
        List<Integer> purposes = new ArrayList<>();
        List<Integer> digests = new ArrayList<>();
        List<Integer> paddings = new ArrayList<>();
        List<Integer> blockModes = new ArrayList<>();
        List<Integer> mgfDigests = new ArrayList<>();
        Map<Integer, byte[]> attestIds = new TreeMap<>();
        long rsaPublicExponent = 0L;
        long certNotBefore = Long.MIN_VALUE;
        long certNotAfter = Long.MIN_VALUE;
        byte[] certSerial = null;
        byte[] certSubject = null;
        int extraFlags = 0; // bit0=rollback,1=earlyBoot,2=allowOnBody,3=userPresence,4=confirm,5=unlockedDev,6=callerNonce
        long activeDateTime = Long.MIN_VALUE;
        long origExpireDateTime = Long.MIN_VALUE;
        long usageExpireDateTime = Long.MIN_VALUE;
        int usageCountLimit = -1;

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
                else if (kp.tag == Tag.RSA_PUBLIC_EXPONENT) rsaPublicExponent = kp.value.getLongInteger();
                else if (kp.tag == Tag.RSA_OAEP_MGF_DIGEST) mgfDigests.add(kp.value.getDigest());
                else if (kp.tag == Tag.CERTIFICATE_NOT_BEFORE) certNotBefore = kp.value.getDateTime();
                else if (kp.tag == Tag.CERTIFICATE_NOT_AFTER) certNotAfter = kp.value.getDateTime();
                else if (kp.tag == Tag.CERTIFICATE_SERIAL) certSerial = kp.value.getBlob();
                else if (kp.tag == Tag.CERTIFICATE_SUBJECT) certSubject = kp.value.getBlob();
                else if (kp.tag == Tag.ROLLBACK_RESISTANCE && kp.value.getBoolValue()) extraFlags |= 1;
                else if (kp.tag == Tag.EARLY_BOOT_ONLY && kp.value.getBoolValue()) extraFlags |= 2;
                else if (kp.tag == Tag.ALLOW_WHILE_ON_BODY && kp.value.getBoolValue()) extraFlags |= 4;
                else if (kp.tag == Tag.TRUSTED_USER_PRESENCE_REQUIRED && kp.value.getBoolValue()) extraFlags |= 8;
                else if (kp.tag == Tag.TRUSTED_CONFIRMATION_REQUIRED && kp.value.getBoolValue()) extraFlags |= 16;
                else if (kp.tag == Tag.UNLOCKED_DEVICE_REQUIRED && kp.value.getBoolValue()) extraFlags |= 32;
                else if (kp.tag == Tag.CALLER_NONCE && kp.value.getBoolValue()) extraFlags |= 64;
                else if (kp.tag == Tag.ACTIVE_DATETIME) activeDateTime = kp.value.getDateTime();
                else if (kp.tag == Tag.ORIGINATION_EXPIRE_DATETIME) origExpireDateTime = kp.value.getDateTime();
                else if (kp.tag == Tag.USAGE_EXPIRE_DATETIME) usageExpireDateTime = kp.value.getDateTime();
                else if (kp.tag == Tag.USAGE_COUNT_LIMIT) usageCountLimit = kp.value.getInteger();
                else {
                    int asn1Id = mapAttestationIdTagToAsn1(kp.tag);
                    if (asn1Id > 0) {
                        byte[] blob = kp.value.getBlob();
                        if (blob != null && blob.length > 0) {
                            attestIds.put(asn1Id, blob);
                        }
                    }
                }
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
            // Extended v2.1 fields
            data.writeLong(keyId);
            data.writeString(spkiSha256Hex != null ? spkiSha256Hex : "");
            data.writeInt(attestIds.size());
            for (Map.Entry<Integer, byte[]> e : attestIds.entrySet()) {
                data.writeInt(e.getKey());
                data.writeByteArray(e.getValue());
            }
            data.writeInt(hasAttestKey ? 1 : 0);
            // Extended v2.1.3 sterile-leaf metadata (backwards compatible)
            data.writeLong(rsaPublicExponent);
            data.writeIntArray(toIntArray(mgfDigests));
            data.writeLong(certNotBefore);
            data.writeLong(certNotAfter);
            data.writeByteArray(certSerial);
            data.writeByteArray(certSubject);
            data.writeInt(extraFlags);
            data.writeLong(activeDateTime);
            data.writeLong(origExpireDateTime);
            data.writeLong(usageExpireDateTime);
            data.writeInt(usageCountLimit);

            if (!ams.transact(KBV_TRANSACT_CODE, data, reply, 0)) {
                return null;
            }
            reply.readException();
            int status = reply.readInt();
            if (status == KBV_STATUS_OK) {
                byte[] leaf = reply.createByteArray();
                byte[] chain = reply.createByteArray();
                int osVer = (reply.dataAvail() > 0) ? reply.readInt() : 0;
                int osPatch = (reply.dataAvail() > 0) ? reply.readInt() : 0;
                int vbPatch = (reply.dataAvail() > 0) ? reply.readInt() : 0;
                int effSecLvl = (reply.dataAvail() > 0) ? reply.readInt() : secLevel;
                if (leaf != null && chain != null) {
                    return new VaultSignResult(leaf, chain, osVer, osPatch, vbPatch, effSecLvl);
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

    private static VaultSignResult callKeyboxVaultCachedChain(
            String alias, long keyId, String spkiSha256Hex, byte[] origLeafDer, int secLevel) {
        IBinder ams = ServiceManager.getService("activity");
        if (ams == null) return null;
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(KBV_DESCRIPTOR);
            data.writeInt(KBV_OP_GET_CACHED_CHAIN);
            data.writeString(alias != null ? alias : "");
            data.writeLong(keyId);
            data.writeString(spkiSha256Hex != null ? spkiSha256Hex : "");
            data.writeByteArray(origLeafDer);
            data.writeInt(secLevel);
            if (!ams.transact(KBV_TRANSACT_CODE, data, reply, 0)) return null;
            reply.readException();
            if (reply.readInt() == KBV_STATUS_OK) {
                byte[] leaf = reply.createByteArray();
                byte[] chain = reply.createByteArray();
                int osVer = (reply.dataAvail() > 0) ? reply.readInt() : 0;
                int osPatch = (reply.dataAvail() > 0) ? reply.readInt() : 0;
                int vbPatch = (reply.dataAvail() > 0) ? reply.readInt() : 0;
                int effSecLvl = (reply.dataAvail() > 0) ? reply.readInt() : secLevel;
                if (leaf != null && chain != null) {
                    return new VaultSignResult(leaf, chain, osVer, osPatch, vbPatch, effSecLvl);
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
    private static Certificate[] parseVaultChain(byte[] leafDer, byte[] caChainConcatDer) {
        try {
            CertificateFactory cf = CertificateFactory.getInstance("X.509");
            List<Certificate> list = new ArrayList<>();
            Certificate leaf = cf.generateCertificate(new ByteArrayInputStream(leafDer));
            if (leaf == null) return null;
            list.add(leaf);
            if (caChainConcatDer != null && caChainConcatDer.length > 0) {
                Collection<? extends Certificate> rest =
                        cf.generateCertificates(new ByteArrayInputStream(caChainConcatDer));
                if (rest != null) {
                    list.addAll(rest);
                }
            }
            return list.isEmpty() ? null : list.toArray(new Certificate[0]);
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static Certificate[] interceptCertificateChain(Certificate[] chain) {
        try {
            String pkg = sCurrentPackageName;
            boolean isGms = pkg != null && pkg.startsWith("com.google.android.gms");
            boolean isIntegrityTarget = isGms
                    || (pkg != null && (pkg.startsWith("com.android.vending") || pkg.startsWith("com.google.android.gsf")))
                    || Process.isIsolated();
            if (!isIntegrityTarget) {
                return chain;
            }
            if (!isMasterEnabled()) {
                return chain;
            }

            // Safety net: if an attested leaf arrives un-patched (including Domain.GRANT / isolated), resolve via Vault
            if (chain != null && chain.length > 0 && chain[0] != null) {
                try {
                    byte[] leafDer = chain[0].getEncoded();
                    if (containsAttestationOid(leafDer)) {
                        byte[] spki = extractSpkiFromCert(leafDer);
                        String spkiHex = (spki != null && spki.length > 0) ? sha256Hex(spki) : "";
                        VaultSignResult res = callKeyboxVaultCachedChain("", 0L, spkiHex, leafDer, 1);
                        if (res != null && res.leaf != null && res.chain != null) {
                            Certificate[] rebuilt = parseVaultChain(res.leaf, res.chain);
                            if (rebuilt != null && rebuilt.length >= 2) {
                                return rebuilt;
                            }
                        }
                    }
                } catch (Throwable ignored) {}
            }

            if (!isGms) {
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
                // 1. If a world-readable legacy keybox.xml exists, supply its certificate chain
                Certificate[] keyboxCerts = getKeyboxCertificates();
                if (keyboxCerts != null && keyboxCerts.length > 0) {
                    Log.i(TAG, "DroidGuard key attestation: supplying legacy keybox certificate chain ("
                            + keyboxCerts.length + " certs).");
                    return keyboxCerts;
                }

                // 2. Otherwise pass through KeyStore chain (already signed by KeyboxVaultService or hardware TEE).
                // If persist.sys.spoof.keystore_bypass=true, blocks hardware attestation for software fallback.
                boolean bypass = SystemProperties.getBoolean("persist.sys.spoof.keystore_bypass", false);
                if (bypass) {
                    Log.w(TAG, "DroidGuard key attestation: blocking hardware attestation to force software fallback.");
                    throw new UnsupportedOperationException();
                } else {
                    Log.i(TAG, "DroidGuard key attestation: passing through KeyStore chain (KeyboxVault / hardware TEE).");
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
        setField(Build.class, "HARDWARE", "marlin");
        setField(Build.class, "ID", "NJH47F");
        setField(Build.class, "TYPE", "user");
        setField(Build.class, "TAGS", "release-keys");
        setField(Build.class, "FINGERPRINT", "google/marlin/marlin:7.1.2/NJH47F/4146048:user/release-keys");
        setIntField(Build.VERSION.class, "DEVICE_INITIAL_SDK_INT", 25);
        try {
            JSONObject obj = new JSONObject();
            obj.put("BRAND", "google");
            obj.put("MANUFACTURER", "Google");
            obj.put("DEVICE", "marlin");
            obj.put("PRODUCT", "marlin");
            obj.put("MODEL", "Pixel XL");
            obj.put("FINGERPRINT", "google/marlin/marlin:7.1.2/NJH47F/4146048:user/release-keys");
            sCurrentAppCustomJson = obj;
            sCurrentAppSpoofMode = SPOOF_MODE_CUSTOM;
        } catch (Throwable ignored) {}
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
                    // Keep Build.*_FOR_ATTESTATION untouched so KeyMint hardware ID attestation
                    // does not reject mismatched Pixel IDs or mix Pixel model with real OEM IMEI/Serial.
                    setField(Build.class, key, val);
                }
            } catch (Throwable ignored) {}
        }

        if (spoofProps) {
            initNativePropertyHooks(pifJson, true);
        }
    }

    private static void appendBootSecurityProps(List<String> kList, List<String> vList) {
        kList.add("ro.boot.veritymode"); vList.add("enforcing");
        kList.add("vendor.boot.veritymode"); vList.add("enforcing");
        kList.add("ro.boot.veritymode.managed"); vList.add("yes");
        kList.add("ro.boot.verifiedbootstate"); vList.add("green");
        kList.add("vendor.boot.verifiedbootstate"); vList.add("green");
        kList.add("ro.boot.flash.locked"); vList.add("1");
        kList.add("ro.boot.secureboot"); vList.add("1");
        kList.add("ro.secureboot.devicelock"); vList.add("1");
        kList.add("ro.secureboot.lockstate"); vList.add("locked");
        kList.add("ro.boot.vbmeta.device_state"); vList.add("locked");
        kList.add("vendor.boot.vbmeta.device_state"); vList.add("locked");
        kList.add("ro.boot.vbmeta.hash_alg"); vList.add("sha256");
        kList.add("ro.boot.vbmeta.avb_version"); vList.add("1.0");
        kList.add("ro.boot.vbmeta.invalidate_on_error"); vList.add("yes");
        try {
            sInPropLookup.set(Boolean.TRUE);
            String vbDigest = getSyncedVbmetaDigestLocked();
            if (vbDigest != null && !vbDigest.isEmpty()) {
                kList.add("ro.boot.vbmeta.digest"); vList.add(vbDigest);
            }
            String stockVbSize = SystemProperties.get("ro.boot.vbmeta.size", "").trim();
            if ("0".equals(stockVbSize)) {
                kList.add("ro.boot.vbmeta.size"); vList.add("131072");
            }
        } catch (Throwable ignored) {
        } finally {
            sInPropLookup.set(Boolean.FALSE);
        }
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
        kList.add("ro.system.build.tags"); vList.add("release-keys");
        kList.add("ro.system.build.type"); vList.add("user");
        kList.add("ro.vendor.build.tags"); vList.add("release-keys");
        kList.add("ro.vendor.build.type"); vList.add("user");
        kList.add("ro.product.build.tags"); vList.add("release-keys");
        kList.add("ro.product.build.type"); vList.add("user");
        kList.add("ro.system_ext.build.tags"); vList.add("release-keys");
        kList.add("ro.system_ext.build.type"); vList.add("user");
        kList.add("ro.odm.build.tags"); vList.add("release-keys");
        kList.add("ro.odm.build.type"); vList.add("user");
        kList.add("ro.bootimage.build.tags"); vList.add("release-keys");
        kList.add("ro.bootimage.build.type"); vList.add("user");
    }

    private static boolean ensureNativeLibLoaded() {
        if (sNativeLoaded) return true;
        File soFile = new File("/system/lib64/libnativespoof.so");
        if (!soFile.exists()) {
            if (!sLoggedMissingNative) {
                sLoggedMissingNative = true;
                Log.w(TAG, "libnativespoof.so missing at " + soFile.getAbsolutePath()
                        + " (native [PROP-VIRT] disabled for " + sCurrentProcessName + ")");
            }
            return false;
        }
        System.load(soFile.getAbsolutePath());
        sNativeLoaded = true;
        return true;
    }

    private static void initNativeBootSecurityPropsOnly() {
        try {
            if (!ensureNativeLibLoaded()) {
                return;
            }
            List<String> kList = new ArrayList<>();
            List<String> vList = new ArrayList<>();
            appendBootSecurityProps(kList, vList);
            if (!kList.isEmpty()) {
                nativeSetSpoofProps(
                        kList.toArray(new String[0]),
                        vList.toArray(new String[0]));
            }
        } catch (Throwable t) {
            Log.w(TAG, "Native boot security prop hook unavailable: " + t.getMessage());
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
            if (!ensureNativeLibLoaded()) {
                return;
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
            if (!patch.isEmpty()) {
                kList.add("ro.build.version.security_patch"); vList.add(patch);
                kList.add("ro.vendor.build.security_patch"); vList.add(patch);
                kList.add("ro.system.build.security_patch"); vList.add(patch);
                kList.add("ro.bootimage.build.security_patch"); vList.add(patch);
                kList.add("ro.product.build.security_patch"); vList.add(patch);
                kList.add("ro.odm.build.security_patch"); vList.add(patch);
                kList.add("ro.system_ext.build.security_patch"); vList.add(patch);
                kList.add("ro.build.version.real_security_patch"); vList.add(patch);
            }

            if (isSpoofSdkEnabled()) {
                String sdk = json.optString("DEVICE_INITIAL_SDK_INT", "").trim();
                if (!sdk.isEmpty()) {
                    String cappedBoardSdk = capInitialSdkToLegacy(sdk);
                    kList.add("ro.board.first_api_level"); vList.add(cappedBoardSdk);
                    kList.add("ro.product.first_api_level"); vList.add(sdk);
                }
            }

            if (includeBootSecurity) {
                appendBootSecurityProps(kList, vList);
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
     * Returns null when no profile has been fetched or imported (keeps real stock device fingerprint).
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

            // No profile fetched or imported -> leave stock device fingerprint untouched
            return null;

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
