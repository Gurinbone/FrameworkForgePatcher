package com.android.settings.spoof;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;
import android.os.ServiceManager;
import android.os.SystemProperties;
import android.provider.Settings;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.Base64;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import androidx.preference.Preference;

import com.android.settings.MiuiSettingsPreferenceFragment;
import com.android.settings.core.OnActivityResultListener;
import com.android.settingslib.miuisettings.preference.CheckBoxPreference;
import com.android.settingslib.miuisettings.preference.ValuePreference;

import miuix.appcompat.app.AlertDialog;

import org.json.JSONArray;
import org.json.JSONObject;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.lang.reflect.Method;
import java.math.BigInteger;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TimeZone;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

/**
 * HyperOS Settings Dashboard for Spoofing & Integrity.
 * Features:
 * - Hardcoded certified Pixel 6a profile by default
 * - Custom PIF and Keybox import/clear
 * - Per-app device profile selection with app icons & search filter
 * - Custom multi-profile device model manager
 */
public class SpoofSettingsFragment extends MiuiSettingsPreferenceFragment implements OnActivityResultListener {

    private static final int REQ_PICK_PIF = 1001;
    private static final int REQ_PICK_KEYBOX = 1002;

    private static final String PROP_MASTER = "persist.sys.spoof.master";
    private static final String PROP_PIF_GMS = "persist.sys.spoof.pif_gms";
    private static final String PROP_PIF_VENDING = "persist.sys.spoof.pif_vending";
    private static final String PROP_PHOTOS_SWITCH = "persist.sys.spoof.photos";
    private static final String PROP_DISABLE_SECURE_WINDOW = "persist.sys.spoof.disable_secure_window";
    private static final String PROP_SPOOF_SDK_SWITCH = "persist.sys.spoof.spoof_sdk";
    private static final String PROP_AUTO_KEYBOX = "persist.sys.spoof.auto_keybox";
    private static final String PROP_KEYBOX_SOURCE = "persist.sys.spoof.keybox_source";
    private static final String PROP_KEYBOX_NAME = "persist.sys.spoof.keybox_name";
    private static final String PROP_KEYBOX_STATUS = "persist.sys.spoof.keybox_status";
    private static final String PROP_KEYBOX_CHECKED = "persist.sys.spoof.keybox_checked";
    private static final String PROP_KEYBOX_SRV_STATUS = "persist.sys.spoof.keybox_srv_status";
    private static final String PROP_KEYBOX_CHECK_REQ = "persist.sys.spoof.keybox_check_req";
    private static final String PROP_TEE_ALL_APPS = "persist.sys.spoof.tee_all_apps";
    private static final String PROP_SYNC_SEQ = "persist.sys.spoof.sync_seq";
    private static final String PROP_KEYBOX_CLEARED = "persist.sys.spoof.keybox_cleared";
    private static final String PROP_APP_PREFIX = "persist.sys.spoof.app.";

    private static final String KEYBOX_MIRROR_HTTPS = "https://evoker.qzz.io";
    private static final String GOOGLE_CRL_URL = "https://android.googleapis.com/attestation/status";
    private static final String KEYBOX_UA = "AlwaysStrong/1.0";

    // KeyboxVault Binder IPC constants (hosted in system_server ActivityManagerService)
    private static final int KBV_TRANSACT_CODE = 0x5f4b4256; // '_KBV'
    private static final String KBV_DESCRIPTOR = "android.security.spoof.IKeyboxVault";
    private static final int KBV_OP_SET_KEYBOX = 3;
    private static final int KBV_OP_CLEAR_KEYBOX = 4;
    private static final int KBV_OP_GET_KEYBOX_INFO = 5;
    private static final int KBV_OP_TRIGGER_KEYBOX_FETCH = 6;
    private static final int KBV_OP_VERIFY_CURRENT_KEYBOX = 7;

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

    private static final String SETTINGS_GLOBAL_APPS_KEY = "sys_spoof_apps_json";
    private static final String SETTINGS_GLOBAL_CUSTOM_PROFILES_KEY = "sys_spoof_custom_profiles_json";

    private static final String PIF_JSON_PATH = "/data/system/pif.json";
    private static final String PIF_TMP_PATH = "/data/local/tmp/pif.json";
    private static final String KEYBOX_XML_PATH = "/data/system/keybox.xml";
    private static final String KEYBOX_TMP_PATH = "/data/local/tmp/keybox.xml";
    private static final String APP_SPOOF_FILE_PATH = "/data/system/app_spoof.json";
    private static final String TEESIM_SYNC_TRIGGER = "/data/system/.spoof_sync";

    private static final String[][] PRESETS = {
        {"none", "Default (No Spoof)"},
        {"pif", "Play Integrity (Active PIF)"},
        {"rog8", "ASUS ROG Phone 8 Pro (120 FPS)"},
        {"mi14pro", "Xiaomi 14 Pro (120 FPS)"},
        {"s24u", "Samsung Galaxy S24 Ultra (Max Graphics)"},
        {"xperia1v", "Sony Xperia 1 V (120 FPS)"},
        {"op12", "OnePlus 12 (High Frame Rate)"},
        {"bs5", "Black Shark 5 Pro (Gaming Mode)"}
    };

    private CheckBoxPreference mMasterPref;
    private CheckBoxPreference mGmsPref;
    private CheckBoxPreference mVendingPref;
    private CheckBoxPreference mPhotosPref;
    private CheckBoxPreference mSecureWindowPref;
    private CheckBoxPreference mSpoofSdkPref;
    private CheckBoxPreference mAutoKeyboxPref;
    private CheckBoxPreference mTeeAllAppsPref;

    private Preference mFetchPifPref;
    private Preference mFetchKeyboxPref;
    private ValuePreference mSelectPifPref;
    private ValuePreference mSelectKeyboxPref;
    private ValuePreference mManageAppsPref;
    private ValuePreference mManageProfilesPref;

    @Override
    public int getMetricsCategory() {
        return 0;
    }

    private static void setPropSafe(String key, String val) {
        try {
            String safe = (val != null) ? val : "";
            if (safe.length() > 90) safe = safe.substring(0, 90);
            SystemProperties.set(key, safe);
        } catch (Throwable t) {
            android.util.Log.e("SpoofSettings", "Failed setting prop " + key + ": " + t.getMessage());
        }
    }

    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        Context context = getContext();
        if (context == null) return;

        int xmlId = getResources().getIdentifier("device_spoof_pif_settings", "xml", context.getPackageName());
        if (xmlId != 0) {
            addPreferencesFromResource(xmlId);
        }

        // Master Switch
        mMasterPref = findPreference(PROP_MASTER);
        if (mMasterPref != null) {
            mMasterPref.setChecked(SystemProperties.getBoolean(PROP_MASTER, true));
            mMasterPref.setOnPreferenceChangeListener((preference, newValue) -> {
                boolean enabled = (Boolean) newValue;
                setPropSafe(PROP_MASTER, enabled ? "true" : "false");
                Toast.makeText(context, "Master spoof switch: " + (enabled ? "Enabled" : "Disabled"), Toast.LENGTH_SHORT).show();
                if (enabled) {
                    if (SystemProperties.get(PROP_PIF_GMS, "").isEmpty()) {
                        setPropSafe(PROP_PIF_GMS, "true");
                    }
                    if (SystemProperties.get(PROP_PIF_VENDING, "").isEmpty()) {
                        setPropSafe(PROP_PIF_VENDING, "true");
                    }
                    if (SystemProperties.get(PROP_PHOTOS_SWITCH, "").isEmpty()) {
                        setPropSafe(PROP_PHOTOS_SWITCH, "true");
                    }
                    if (mSecureWindowPref != null && SystemProperties.get(PROP_DISABLE_SECURE_WINDOW, "").isEmpty()) {
                        setPropSafe(PROP_DISABLE_SECURE_WINDOW, "true");
                    }
                }
                triggerTeesimSync();
                restartConfiguredProcesses();
                updateSummaries();
                return true;
            });
        }

        // Core Features
        mGmsPref = findPreference(PROP_PIF_GMS);
        if (mGmsPref != null) {
            mGmsPref.setChecked(SystemProperties.getBoolean(PROP_PIF_GMS, true));
            mGmsPref.setOnPreferenceChangeListener((preference, newValue) -> {
                boolean enabled = (Boolean) newValue;
                setPropSafe(PROP_PIF_GMS, enabled ? "true" : "false");
                restartGmsProcesses();
                return true;
            });
        }

        mVendingPref = findPreference(PROP_PIF_VENDING);
        if (mVendingPref != null) {
            mVendingPref.setChecked(SystemProperties.getBoolean(PROP_PIF_VENDING, true));
            mVendingPref.setOnPreferenceChangeListener((preference, newValue) -> {
                boolean enabled = (Boolean) newValue;
                setPropSafe(PROP_PIF_VENDING, enabled ? "true" : "false");
                restartGmsProcesses();
                return true;
            });
        }

        mPhotosPref = findPreference(PROP_PHOTOS_SWITCH);
        if (mPhotosPref != null) {
            mPhotosPref.setChecked(SystemProperties.getBoolean(PROP_PHOTOS_SWITCH, true));
            mPhotosPref.setOnPreferenceChangeListener((preference, newValue) -> {
                boolean enabled = (Boolean) newValue;
                setPropSafe(PROP_PHOTOS_SWITCH, enabled ? "true" : "false");
                Toast.makeText(context, "Google Photos: " + (enabled ? "Pixel XL (Unlimited)" : "Disabled"), Toast.LENGTH_SHORT).show();
                try {
                    ActivityManager am = (ActivityManager) context.getSystemService(Context.ACTIVITY_SERVICE);
                    if (am != null) am.killBackgroundProcesses("com.google.android.apps.photos");
                } catch (Throwable ignored) {}
                return true;
            });
        }

        mSecureWindowPref = findPreference(PROP_DISABLE_SECURE_WINDOW);
        if (mSecureWindowPref != null) {
            mSecureWindowPref.setChecked(SystemProperties.getBoolean(PROP_DISABLE_SECURE_WINDOW, true));
            mSecureWindowPref.setOnPreferenceChangeListener((preference, newValue) -> {
                boolean enabled = (Boolean) newValue;
                setPropSafe(PROP_DISABLE_SECURE_WINDOW, enabled ? "true" : "false");
                Toast.makeText(context, "Secure window flag: " + (enabled ? "Disabled (Screenshots allowed)" : "Enforced"), Toast.LENGTH_SHORT).show();
                return true;
            });
        }

        // PIF Profile
        mFetchPifPref = findPreference("fetch_pif_profile");
        if (mFetchPifPref != null) {
            mFetchPifPref.setOnPreferenceClickListener(preference -> {
                fetchLatestPixelBetaPif();
                return true;
            });
        }

        mSelectPifPref = findPreference("select_pif_file");
        if (mSelectPifPref != null) {
            mSelectPifPref.setOnPreferenceClickListener(preference -> {
                launchFilePicker(REQ_PICK_PIF);
                return true;
            });
        }

        Preference clearPifPref = findPreference("clear_pif_file");
        if (clearPifPref != null) {
            clearPifPref.setOnPreferenceClickListener(preference -> {
                clearCustomPifProfile();
                return true;
            });
        }

        mSpoofSdkPref = findPreference(PROP_SPOOF_SDK_SWITCH);
        if (mSpoofSdkPref != null) {
            mSpoofSdkPref.setChecked(SystemProperties.getBoolean(PROP_SPOOF_SDK_SWITCH, true));
            mSpoofSdkPref.setOnPreferenceChangeListener((preference, newValue) -> {
                boolean enabled = (Boolean) newValue;
                setPropSafe(PROP_SPOOF_SDK_SWITCH, enabled ? "true" : "false");
                triggerTeesimSync();
                restartGmsProcesses();
                Toast.makeText(context, "Initial SDK spoof: " + (enabled ? "Enabled (board <= 32, PIFork mode)" : "Disabled (Real device SDK)"), Toast.LENGTH_SHORT).show();
                return true;
            });
        }

        // Hardware Keybox & TEESimulator Target Policy
        mAutoKeyboxPref = findPreference(PROP_AUTO_KEYBOX);
        if (mAutoKeyboxPref != null) {
            mAutoKeyboxPref.setChecked(SystemProperties.getBoolean(PROP_AUTO_KEYBOX, true));
            mAutoKeyboxPref.setOnPreferenceChangeListener((preference, newValue) -> {
                boolean enabled = (Boolean) newValue;
                setPropSafe(PROP_AUTO_KEYBOX, enabled ? "true" : "false");
                if (enabled) {
                    setPropSafe(PROP_KEYBOX_CLEARED, "0");
                    setPropSafe(PROP_KEYBOX_CHECK_REQ, String.valueOf(System.currentTimeMillis()));
                    triggerTeesimSync();
                    final Handler mh = new Handler(Looper.getMainLooper());
                    new Thread(() -> {
                        JSONObject rep = vaultTriggerFetch(false);
                        if (rep != null) {
                            mh.post(this::updateSummaries);
                        }
                    }).start();
                    Toast.makeText(context, "Auto-fetch keybox: Enabled (Boot & daily check)", Toast.LENGTH_SHORT).show();
                } else {
                    Toast.makeText(context, "Auto-fetch keybox: Disabled", Toast.LENGTH_SHORT).show();
                }
                return true;
            });
        }

        mFetchKeyboxPref = findPreference("fetch_keybox");
        if (mFetchKeyboxPref != null) {
            mFetchKeyboxPref.setOnPreferenceClickListener(preference -> {
                fetchAlwaysStrongKeybox();
                return true;
            });
        }

        mSelectKeyboxPref = findPreference("select_keybox_file");
        if (mSelectKeyboxPref != null) {
            mSelectKeyboxPref.setOnPreferenceClickListener(preference -> {
                launchFilePicker(REQ_PICK_KEYBOX);
                return true;
            });
        }

        Preference clearKeyboxPref = findPreference("clear_keybox_file");
        if (clearKeyboxPref != null) {
            clearKeyboxPref.setOnPreferenceClickListener(preference -> {
                removeKeyboxFile();
                return true;
            });
        }

        mTeeAllAppsPref = findPreference(PROP_TEE_ALL_APPS);
        if (mTeeAllAppsPref != null) {
            mTeeAllAppsPref.setChecked(SystemProperties.getBoolean(PROP_TEE_ALL_APPS, true));
            mTeeAllAppsPref.setOnPreferenceChangeListener((preference, newValue) -> {
                boolean enabled = (Boolean) newValue;
                setPropSafe(PROP_TEE_ALL_APPS, enabled ? "true" : "false");
                triggerTeesimSync();
                Toast.makeText(context, "TEE targets: " + (enabled ? "All installed user apps + core" : "Core Google + configured apps only"), Toast.LENGTH_SHORT).show();
                return true;
            });
        }

        // App Spoofing Management
        mManageAppsPref = findPreference("manage_app_spoof");
        if (mManageAppsPref != null) {
            mManageAppsPref.setOnPreferenceClickListener(preference -> {
                showAppManagerDialog();
                return true;
            });
        }

        mManageProfilesPref = findPreference("manage_custom_profiles");
        if (mManageProfilesPref != null) {
            mManageProfilesPref.setOnPreferenceClickListener(preference -> {
                showCustomProfilesManagerDialog();
                return true;
            });
        }

        // Restart Apps
        Preference killPref = findPreference("kill_spoofed_apps");
        if (killPref != null) {
            killPref.setOnPreferenceClickListener(preference -> {
                restartConfiguredProcesses();
                Toast.makeText(context, "Restarted configured applications", Toast.LENGTH_SHORT).show();
                return true;
            });
        }

        syncPreferenceStates();
        updateSummaries();
    }

    private void syncPreferenceStates() {
        if (mMasterPref != null) {
            mMasterPref.setChecked(SystemProperties.getBoolean(PROP_MASTER, true));
        }
        if (mGmsPref != null) {
            mGmsPref.setChecked(SystemProperties.getBoolean(PROP_PIF_GMS, true));
        }
        if (mVendingPref != null) {
            mVendingPref.setChecked(SystemProperties.getBoolean(PROP_PIF_VENDING, true));
        }
        if (mPhotosPref != null) {
            mPhotosPref.setChecked(SystemProperties.getBoolean(PROP_PHOTOS_SWITCH, true));
        }
        if (mSecureWindowPref != null) {
            mSecureWindowPref.setChecked(SystemProperties.getBoolean(PROP_DISABLE_SECURE_WINDOW, true));
        }
        if (mSpoofSdkPref != null) {
            mSpoofSdkPref.setChecked(SystemProperties.getBoolean(PROP_SPOOF_SDK_SWITCH, true));
        }
        if (mAutoKeyboxPref != null) {
            mAutoKeyboxPref.setChecked(SystemProperties.getBoolean(PROP_AUTO_KEYBOX, true));
        }
        if (mTeeAllAppsPref != null) {
            mTeeAllAppsPref.setChecked(SystemProperties.getBoolean(PROP_TEE_ALL_APPS, true));
        }
    }

    @Override
    public void onResume() {
        super.onResume();
        syncPreferenceStates();
        updateSummaries();
    }

    private void updateSummaries() {
        if (mSelectPifPref != null) {
            String pifVal = loadPifValueString();
            mSelectPifPref.setValue(pifVal);
            if ("None (Stock)".equals(pifVal) || "Disabled".equals(pifVal)) {
                mSelectPifPref.setSummary("Using stock device fingerprint — fetch above or tap to import .json/.prop");
            } else {
                String patch = SystemProperties.get(PROP_SPOOF_PATCH, "").trim();
                if (!patch.isEmpty()) {
                    mSelectPifPref.setSummary("Patch " + patch + " · Tap to import custom .json or .prop file");
                } else {
                    mSelectPifPref.setSummary("Tap to import custom .json or .prop file");
                }
            }
        }
        if (mSelectKeyboxPref != null) {
            mSelectKeyboxPref.setValue(loadKeyboxValueString());
        }
        if (mManageAppsPref != null) {
            int count = getConfiguredAppCount();
            mManageAppsPref.setValue(count == 0 ? "None" : (count + " apps configured"));
        }
        if (mManageProfilesPref != null) {
            int count = loadCustomProfiles().size();
            mManageProfilesPref.setValue(count == 0 ? "None" : (count + " saved"));
        }
    }

    private int getConfiguredAppCount() {
        Context context = getContext();
        if (context == null) return 0;
        try {
            String jsonStr = Settings.Global.getString(context.getContentResolver(), SETTINGS_GLOBAL_APPS_KEY);
            if (jsonStr != null && !jsonStr.trim().isEmpty()) {
                JSONObject obj = new JSONObject(jsonStr);
                return obj.length();
            }
        } catch (Throwable ignored) {}
        return 0;
    }

    private String loadPifValueString() {
        try {
            String fp = SystemProperties.get(PROP_SPOOF_FP, "");
            if ("disabled".equalsIgnoreCase(fp)) {
                return "Disabled";
            }
            if (!fp.isEmpty()) {
                String m = SystemProperties.get(PROP_SPOOF_MODEL, "").trim();
                return m.isEmpty() ? "Custom" : m;
            }

            File fApp = getSettingsDataFile("pif.json");
            File fTmp = new File(PIF_TMP_PATH);
            File fSys = new File(PIF_JSON_PATH);
            File f = (fApp != null && fApp.exists()) ? fApp : (fTmp.exists() ? fTmp : (fSys.exists() ? fSys : null));
            if (f != null && f.canRead()) {
                String c = readFileToString(f);
                JSONObject obj = parseJsonOrProp(c);
                if (obj != null && obj.length() > 0 && !obj.optString("FINGERPRINT", "").trim().isEmpty()) {
                    String model = obj.optString("MODEL", "").trim();
                    return model.isEmpty() ? "Custom" : model;
                }
            }
        } catch (Throwable ignored) {}
        return "None (Stock)";
    }

    private String loadKeyboxValueString() {
        try {
            if ("1".equals(SystemProperties.get(PROP_KEYBOX_CLEARED, "0"))) {
                return "Device Hardware TEE";
            }
            // Primary: query system_server KeyboxVault (no direct file read needed; keybox stays 0600)
            JSONObject vaultInfo = vaultGetKeyboxInfo();
            if (vaultInfo != null) {
                if (!vaultInfo.optBoolean("present", false)) {
                    return "Device Hardware TEE";
                }
                int certs = vaultInfo.optInt("certs", 0);
                String label = vaultInfo.optString("name", "Custom").trim();
                if (label.isEmpty()) label = "Custom";
                String st = vaultInfo.optString("status", "").trim().toLowerCase(Locale.US);
                if (certs > 0) {
                    return label + " (" + certs + " certs" + formatKeyboxStatusBadge(st) + ")";
                }
                return "Device Hardware TEE";
            }

            // Legacy fallback (when running without services.jar KeyboxVault)
            File f = getSettingsDataFile("keybox.xml");
            if (f == null || !f.exists() || !f.canRead()) f = new File(KEYBOX_TMP_PATH);
            if (!f.exists() || !f.canRead()) f = new File(KEYBOX_XML_PATH);
            if (f.exists() && f.canRead()) {
                DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
                DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
                Document doc = dBuilder.parse(f);
                doc.getDocumentElement().normalize();

                NodeList certList = doc.getElementsByTagName("Certificate");
                int certCount = certList.getLength();

                String label = SystemProperties.get(PROP_KEYBOX_NAME, "").trim();
                if (label.isEmpty()) {
                    label = "Custom";
                    NodeList keyboxList = doc.getElementsByTagName("Keybox");
                    if (keyboxList.getLength() > 0) {
                        Element kb = (Element) keyboxList.item(0);
                        String id = kb.getAttribute("DeviceID");
                        if (id != null && !id.isEmpty()) label = id;
                    }
                }

                if (certCount > 0) {
                    String st = SystemProperties.get(PROP_KEYBOX_STATUS, "").trim().toLowerCase(Locale.US);
                    return label + " (" + certCount + " certs" + formatKeyboxStatusBadge(st) + ")";
                }
            }
        } catch (Throwable ignored) {}
        return "Device Hardware TEE";
    }

    private static String formatKeyboxStatusBadge(String st) {
        if ("valid".equals(st)) return " \u2022 Valid";
        if ("revoked".equals(st)) return " \u2022 Revoked";
        if ("expired".equals(st)) return " \u2022 Expired";
        if ("invalid".equals(st)) return " \u2022 Invalid";
        return "";
    }

    private void clearCustomPifProfile() {
        Context context = getContext();
        File fApp = getSettingsDataFile("pif.json");
        if (fApp != null) fApp.delete();
        new File(PIF_JSON_PATH).delete();
        new File(PIF_TMP_PATH).delete();

        setPropSafe(PROP_SPOOF_FP, "");
        setPropSafe(PROP_SPOOF_MODEL, "");
        setPropSafe(PROP_SPOOF_BRAND, "");
        setPropSafe(PROP_SPOOF_MANUF, "");
        setPropSafe(PROP_SPOOF_DEVICE, "");
        setPropSafe(PROP_SPOOF_PRODUCT, "");
        setPropSafe(PROP_SPOOF_PATCH, "");
        setPropSafe(PROP_SPOOF_SDK, "");
        setPropSafe(PROP_SPOOF_RELEASE, "");
        setPropSafe(PROP_SPOOF_ID, "");
        setPropSafe(PROP_SPOOF_INCREMENTAL, "");
        setPropSafe(PROP_SPOOF_TYPE, "");
        setPropSafe(PROP_SPOOF_TAGS, "");

        triggerTeesimSync();
        restartGmsProcesses();
        updateSummaries();
        Toast.makeText(context, "Profile cleared — using stock device fingerprint", Toast.LENGTH_SHORT).show();
    }

    // ==========================================
    // PER-APP DEVICE SPOOFING MANAGER
    // ==========================================

    public static class AppItem {
        public final String packageName;
        public final String label;
        public final Drawable icon;
        public String assignedProfileName;

        public AppItem(String packageName, String label, Drawable icon, String assignedProfileName) {
            this.packageName = packageName;
            this.label = label;
            this.icon = icon;
            this.assignedProfileName = assignedProfileName;
        }
    }

    public static class CustomDeviceProfile {
        public String id;
        public String name;
        public String manufacturer;
        public String model;
        public String brand;
        public String device;
        public String product;

        public CustomDeviceProfile(String id, String name, String manufacturer, String model, String brand, String device, String product) {
            this.id = id;
            this.name = name;
            this.manufacturer = manufacturer;
            this.model = model;
            this.brand = brand;
            this.device = device;
            this.product = product;
        }

        public JSONObject toJson() {
            try {
                JSONObject obj = new JSONObject();
                obj.put("id", id);
                obj.put("name", name);
                obj.put("MANUFACTURER", manufacturer);
                obj.put("MODEL", model);
                obj.put("BRAND", brand);
                obj.put("DEVICE", device);
                obj.put("PRODUCT", product);
                return obj;
            } catch (Throwable ignored) {
                return new JSONObject();
            }
        }

        public static CustomDeviceProfile fromJson(JSONObject obj) {
            if (obj == null) return null;
            String id = obj.optString("id", String.valueOf(System.currentTimeMillis()));
            String name = obj.optString("name", "Custom Profile");
            String manuf = obj.optString("MANUFACTURER", "asus");
            String model = obj.optString("MODEL", "ASUS_AI2401_A");
            String brand = obj.optString("BRAND", manuf);
            String device = obj.optString("DEVICE", "AI2401_A");
            String product = obj.optString("PRODUCT", "WW_AI2401_A");
            return new CustomDeviceProfile(id, name, manuf, model, brand, device, product);
        }
    }

    private List<CustomDeviceProfile> loadCustomProfiles() {
        List<CustomDeviceProfile> list = new ArrayList<>();
        Context context = getContext();
        if (context == null) return list;
        try {
            String jsonStr = Settings.Global.getString(context.getContentResolver(), SETTINGS_GLOBAL_CUSTOM_PROFILES_KEY);
            if (jsonStr != null && !jsonStr.trim().isEmpty()) {
                JSONObject all = new JSONObject(jsonStr);
                Iterator<String> keys = all.keys();
                while (keys.hasNext()) {
                    String k = keys.next();
                    JSONObject pObj = all.optJSONObject(k);
                    if (pObj != null) {
                        CustomDeviceProfile cdp = CustomDeviceProfile.fromJson(pObj);
                        if (cdp != null) list.add(cdp);
                    }
                }
            }
        } catch (Throwable ignored) {}
        Collections.sort(list, (a, b) -> a.name.compareToIgnoreCase(b.name));
        return list;
    }

    private void saveCustomProfile(CustomDeviceProfile profile) {
        Context context = getContext();
        if (context == null || profile == null) return;
        try {
            JSONObject all;
            String jsonStr = Settings.Global.getString(context.getContentResolver(), SETTINGS_GLOBAL_CUSTOM_PROFILES_KEY);
            if (jsonStr != null && !jsonStr.trim().isEmpty()) {
                all = new JSONObject(jsonStr);
            } else {
                all = new JSONObject();
            }
            all.put(profile.id, profile.toJson());
            Settings.Global.putString(context.getContentResolver(), SETTINGS_GLOBAL_CUSTOM_PROFILES_KEY, all.toString());

            // Propagate edits to apps already assigned to this custom profile
            String appsJson = Settings.Global.getString(context.getContentResolver(), SETTINGS_GLOBAL_APPS_KEY);
            if (appsJson != null && !appsJson.trim().isEmpty()) {
                JSONObject allApps = new JSONObject(appsJson);
                boolean changed = false;
                Iterator<String> it = allApps.keys();
                while (it.hasNext()) {
                    String pkg = it.next();
                    JSONObject appObj = allApps.optJSONObject(pkg);
                    if (appObj != null && profile.id.equals(appObj.optString("profile_id", ""))) {
                        JSONObject updated = profile.toJson();
                        updated.put("mode", "custom");
                        updated.put("profile_id", profile.id);
                        allApps.put(pkg, updated);
                        setPropSafe(PROP_APP_PREFIX + pkg, profile.manufacturer + "|" + profile.model + "|" + profile.device + "|" + profile.brand + "|" + profile.product);
                        changed = true;
                    }
                }
                if (changed) {
                    Settings.Global.putString(context.getContentResolver(), SETTINGS_GLOBAL_APPS_KEY, allApps.toString());
                    writeAppSpoofFile(allApps);
                    triggerTeesimSync();
                }
            }
            updateSummaries();
        } catch (Throwable ignored) {}
    }

    private void deleteCustomProfile(String profileId) {
        Context context = getContext();
        if (context == null || profileId == null) return;
        try {
            String jsonStr = Settings.Global.getString(context.getContentResolver(), SETTINGS_GLOBAL_CUSTOM_PROFILES_KEY);
            if (jsonStr != null && !jsonStr.trim().isEmpty()) {
                JSONObject all = new JSONObject(jsonStr);
                all.remove(profileId);
                Settings.Global.putString(context.getContentResolver(), SETTINGS_GLOBAL_CUSTOM_PROFILES_KEY, all.toString());
            }

            // Remove assignments from apps AND clear persist.sys.spoof.app.<pkg>
            String appsJson = Settings.Global.getString(context.getContentResolver(), SETTINGS_GLOBAL_APPS_KEY);
            if (appsJson != null && !appsJson.trim().isEmpty()) {
                JSONObject allApps = new JSONObject(appsJson);
                boolean changed = false;
                Iterator<String> it = allApps.keys();
                while (it.hasNext()) {
                    String pkg = it.next();
                    JSONObject appObj = allApps.optJSONObject(pkg);
                    if (appObj != null && profileId.equals(appObj.optString("profile_id", ""))) {
                        it.remove();
                        setPropSafe(PROP_APP_PREFIX + pkg, "");
                        changed = true;
                    }
                }
                if (changed) {
                    Settings.Global.putString(context.getContentResolver(), SETTINGS_GLOBAL_APPS_KEY, allApps.toString());
                    writeAppSpoofFile(allApps);
                    triggerTeesimSync();
                }
            }
            updateSummaries();
            restartConfiguredProcesses();
        } catch (Throwable ignored) {}
    }

    private JSONObject loadAppConfigs() {
        Context context = getContext();
        if (context == null) return new JSONObject();
        try {
            String jsonStr = Settings.Global.getString(context.getContentResolver(), SETTINGS_GLOBAL_APPS_KEY);
            if (jsonStr != null && !jsonStr.trim().isEmpty()) {
                return new JSONObject(jsonStr);
            }
        } catch (Throwable ignored) {}
        return new JSONObject();
    }

    private void saveAppConfig(String pkg, String mode, String presetOrId, CustomDeviceProfile custom) {
        Context context = getContext();
        if (context == null || pkg == null) return;
        try {
            JSONObject all = loadAppConfigs();
            if ("none".equalsIgnoreCase(mode)) {
                all.remove(pkg);
                setPropSafe(PROP_APP_PREFIX + pkg, "");
            } else if ("pif".equalsIgnoreCase(mode)) {
                JSONObject obj = new JSONObject();
                obj.put("mode", "pif");
                all.put(pkg, obj);
                setPropSafe(PROP_APP_PREFIX + pkg, "pif");
            } else if ("preset".equalsIgnoreCase(mode)) {
                JSONObject obj = new JSONObject();
                obj.put("mode", "preset");
                obj.put("preset", presetOrId);
                all.put(pkg, obj);
                setPropSafe(PROP_APP_PREFIX + pkg, presetOrId);
            } else if ("custom".equalsIgnoreCase(mode) && custom != null) {
                JSONObject obj = custom.toJson();
                obj.put("mode", "custom");
                obj.put("profile_id", custom.id);
                all.put(pkg, obj);
                setPropSafe(PROP_APP_PREFIX + pkg, custom.manufacturer + "|" + custom.model + "|" + custom.device + "|" + custom.brand + "|" + custom.product);
            }
            Settings.Global.putString(context.getContentResolver(), SETTINGS_GLOBAL_APPS_KEY, all.toString());
            writeAppSpoofFile(all);
            triggerTeesimSync();
            updateSummaries();
        } catch (Throwable ignored) {}
    }

    private String getProfileDisplayName(JSONObject appObj, Map<String, CustomDeviceProfile> customMap) {
        if (appObj == null) return "Default (No Spoof)";
        String mode = appObj.optString("mode", "");
        if ("pif".equalsIgnoreCase(mode)) {
            return "Play Integrity (Active PIF)";
        }
        if ("preset".equalsIgnoreCase(mode)) {
            String pr = appObj.optString("preset", "");
            for (String[] pair : PRESETS) {
                if (pair[0].equalsIgnoreCase(pr)) return pair[1];
            }
            return pr.toUpperCase(Locale.US);
        }
        if ("custom".equalsIgnoreCase(mode)) {
            String id = appObj.optString("profile_id", "");
            if (customMap.containsKey(id)) {
                return "Custom: " + customMap.get(id).name;
            }
            String name = appObj.optString("name", "");
            if (!name.isEmpty()) return "Custom: " + name;
            String model = appObj.optString("MODEL", "");
            return model.isEmpty() ? "Custom Device" : ("Custom: " + model);
        }
        return "Default (No Spoof)";
    }

    private void showAppManagerDialog() {
        Context context = getContext();
        if (context == null) return;

        PackageManager pm = context.getPackageManager();
        List<CustomDeviceProfile> customProfiles = loadCustomProfiles();
        Map<String, CustomDeviceProfile> customMap = new HashMap<>();
        for (CustomDeviceProfile cp : customProfiles) {
            customMap.put(cp.id, cp);
        }

        JSONObject appConfigs = loadAppConfigs();

        // Query launchable applications
        Intent mainIntent = new Intent(Intent.ACTION_MAIN, null);
        mainIntent.addCategory(Intent.CATEGORY_LAUNCHER);
        List<ResolveInfo> launchables = pm.queryIntentActivities(mainIntent, 0);

        Set<String> packageSet = new HashSet<>();
        List<AppItem> allApps = new ArrayList<>();

        for (ResolveInfo ri : launchables) {
            if (ri.activityInfo != null && !packageSet.contains(ri.activityInfo.packageName)) {
                packageSet.add(ri.activityInfo.packageName);
                CharSequence label = ri.loadLabel(pm);
                Drawable icon = ri.loadIcon(pm);
                JSONObject cfg = appConfigs.optJSONObject(ri.activityInfo.packageName);
                String assigned = getProfileDisplayName(cfg, customMap);
                allApps.add(new AppItem(ri.activityInfo.packageName, label != null ? label.toString() : ri.activityInfo.packageName, icon, assigned));
            }
        }

        // Add any non-launcher apps that have a profile configured
        Iterator<String> keys = appConfigs.keys();
        while (keys.hasNext()) {
            String pkg = keys.next();
            if (!packageSet.contains(pkg)) {
                try {
                    ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
                    CharSequence label = ai.loadLabel(pm);
                    Drawable icon = ai.loadIcon(pm);
                    JSONObject cfg = appConfigs.optJSONObject(pkg);
                    String assigned = getProfileDisplayName(cfg, customMap);
                    allApps.add(new AppItem(pkg, label != null ? label.toString() : pkg, icon, assigned));
                    packageSet.add(pkg);
                } catch (Throwable ignored) {}
            }
        }

        Collections.sort(allApps, (a, b) -> a.label.compareToIgnoreCase(b.label));

        // Create Dialog UI with Search Bar and ListView
        LinearLayout container = new LinearLayout(context);
        container.setOrientation(LinearLayout.VERTICAL);
        int pad = (int) (16 * getResources().getDisplayMetrics().density);
        container.setPadding(pad, pad / 2, pad, pad / 2);

        final EditText searchBox = new EditText(context);
        searchBox.setHint("Search applications...");
        searchBox.setSingleLine(true);
        container.addView(searchBox);

        final ListView listView = new ListView(context);
        listView.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, (int) (400 * getResources().getDisplayMetrics().density)));
        listView.setDividerHeight(1);
        listView.setVerticalScrollBarEnabled(true);
        listView.setFastScrollEnabled(true);
        listView.setNestedScrollingEnabled(true);
        listView.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent event) {
                int action = event.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_MOVE) {
                    v.getParent().requestDisallowInterceptTouchEvent(true);
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                    v.getParent().requestDisallowInterceptTouchEvent(false);
                }
                return false;
            }
        });
        container.addView(listView);

        final List<AppItem> displayedApps = new ArrayList<>(allApps);

        final BaseAdapter adapter = new BaseAdapter() {
            @Override
            public int getCount() {
                return displayedApps.size();
            }

            @Override
            public Object getItem(int position) {
                return displayedApps.get(position);
            }

            @Override
            public long getItemId(int position) {
                return position;
            }

            @Override
            public View getView(int position, View convertView, ViewGroup parent) {
                LinearLayout row;
                ImageView iconView;
                TextView titleView;
                TextView subtitleView;

                if (convertView == null) {
                    row = new LinearLayout(context);
                    row.setOrientation(LinearLayout.HORIZONTAL);
                    row.setGravity(Gravity.CENTER_VERTICAL);
                    row.setPadding(pad / 2, pad / 2, pad / 2, pad / 2);

                    iconView = new ImageView(context);
                    int iconSize = (int) (42 * getResources().getDisplayMetrics().density);
                    LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(iconSize, iconSize);
                    iconLp.setMargins(0, 0, pad, 0);
                    iconView.setLayoutParams(iconLp);

                    LinearLayout textCol = new LinearLayout(context);
                    textCol.setOrientation(LinearLayout.VERTICAL);
                    textCol.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

                    titleView = new TextView(context);
                    titleView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
                    titleView.setTypeface(null, Typeface.BOLD);

                    subtitleView = new TextView(context);
                    subtitleView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
                    subtitleView.setTextColor(Color.GRAY);

                    textCol.addView(titleView);
                    textCol.addView(subtitleView);

                    row.addView(iconView);
                    row.addView(textCol);

                    row.setTag(new Object[] {iconView, titleView, subtitleView});
                } else {
                    row = (LinearLayout) convertView;
                    Object[] tag = (Object[]) row.getTag();
                    iconView = (ImageView) tag[0];
                    titleView = (TextView) tag[1];
                    subtitleView = (TextView) tag[2];
                }

                AppItem item = displayedApps.get(position);
                iconView.setImageDrawable(item.icon);
                titleView.setText(item.label);

                boolean isSpoofed = !item.assignedProfileName.startsWith("Default");
                if (isSpoofed) {
                    subtitleView.setText(item.packageName + " • " + item.assignedProfileName);
                    subtitleView.setTextColor(Color.parseColor("#007AFF")); // MIUI blue
                } else {
                    subtitleView.setText(item.packageName);
                    subtitleView.setTextColor(Color.GRAY);
                }

                return row;
            }
        };

        listView.setAdapter(adapter);

        // Filter Logic
        searchBox.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {}

            @Override
            public void onTextChanged(CharSequence s, int start, int before, int count) {
                String query = s.toString().toLowerCase(Locale.US).trim();
                displayedApps.clear();
                for (AppItem item : allApps) {
                    if (query.isEmpty() || item.label.toLowerCase(Locale.US).contains(query)
                            || item.packageName.toLowerCase(Locale.US).contains(query)) {
                        displayedApps.add(item);
                    }
                }
                adapter.notifyDataSetChanged();
            }

            @Override
            public void afterTextChanged(Editable s) {}
        });

        // App Item Click -> Profile Chooser
        listView.setOnItemClickListener((parent, view, position, id) -> {
            AppItem selectedApp = displayedApps.get(position);
            showProfileChooserDialog(selectedApp, customProfiles, () -> {
                adapter.notifyDataSetChanged();
            });
        });

        new AlertDialog.Builder(context)
            .setTitle("Application Device Profiles")
            .setView(container)
            .setPositiveButton("Done", (dialog, which) -> {
                restartConfiguredProcesses();
                updateSummaries();
            })
            .show();
    }

    private void showProfileChooserDialog(AppItem app, List<CustomDeviceProfile> customProfiles, Runnable onUpdated) {
        Context context = getContext();
        if (context == null) return;

        List<String> options = new ArrayList<>();
        List<Runnable> actions = new ArrayList<>();

        for (String[] preset : PRESETS) {
            options.add(preset[1]);
            String key = preset[0];
            actions.add(() -> {
                if ("none".equals(key)) {
                    saveAppConfig(app.packageName, "none", null, null);
                    app.assignedProfileName = "Default (No Spoof)";
                } else if ("pif".equals(key)) {
                    saveAppConfig(app.packageName, "pif", null, null);
                    app.assignedProfileName = "Play Integrity (Active PIF)";
                } else {
                    saveAppConfig(app.packageName, "preset", key, null);
                    app.assignedProfileName = preset[1];
                }
            });
        }

        // Add custom profiles
        for (CustomDeviceProfile cdp : customProfiles) {
            options.add("Custom: " + cdp.name + " (" + cdp.model + ")");
            actions.add(() -> {
                saveAppConfig(app.packageName, "custom", cdp.id, cdp);
                app.assignedProfileName = "Custom: " + cdp.name;
            });
        }

        options.add("Create new custom profile...");
        actions.add(() -> {
            showEditCustomProfileDialog(null);
        });

        CharSequence[] items = options.toArray(new CharSequence[0]);

        new AlertDialog.Builder(context)
            .setTitle(app.label)
            .setItems(items, (dialog, which) -> {
                if (which >= 0 && which < actions.size()) {
                    actions.get(which).run();
                    Toast.makeText(context, "Set " + app.label + " to " + app.assignedProfileName, Toast.LENGTH_SHORT).show();
                    if (onUpdated != null) onUpdated.run();
                }
            })
            .setNegativeButton("Cancel", null)
            .show();
    }

    // ==========================================
    // CUSTOM DEVICE PROFILES MANAGER
    // ==========================================

    private void showCustomProfilesManagerDialog() {
        Context context = getContext();
        if (context == null) return;

        List<CustomDeviceProfile> list = loadCustomProfiles();
        List<String> displayItems = new ArrayList<>();
        List<Runnable> itemActions = new ArrayList<>();

        displayItems.add("Add new device profile");
        itemActions.add(() -> {
            showEditCustomProfileDialog(null);
        });

        for (CustomDeviceProfile p : list) {
            displayItems.add(p.name + "\n" + p.manufacturer + " • " + p.model);
            itemActions.add(() -> {
                showCustomProfileActionsDialog(p);
            });
        }

        CharSequence[] items = displayItems.toArray(new CharSequence[0]);

        new AlertDialog.Builder(context)
            .setTitle("Custom Device Profiles")
            .setItems(items, (dialog, which) -> {
                if (which >= 0 && which < itemActions.size()) {
                    itemActions.get(which).run();
                }
            })
            .setNegativeButton("Close", null)
            .show();
    }

    private void showCustomProfileActionsDialog(CustomDeviceProfile profile) {
        Context context = getContext();
        if (context == null) return;

        CharSequence[] actions = new CharSequence[] {"Edit Profile", "Delete Profile", "Add another profile"};
        new AlertDialog.Builder(context)
            .setTitle(profile.name)
            .setItems(actions, (dialog, which) -> {
                if (which == 0) {
                    showEditCustomProfileDialog(profile);
                } else if (which == 1) {
                    deleteCustomProfile(profile.id);
                    Toast.makeText(context, "Deleted profile " + profile.name, Toast.LENGTH_SHORT).show();
                    showCustomProfilesManagerDialog();
                } else if (which == 2) {
                    showEditCustomProfileDialog(null);
                }
            })
            .setNegativeButton("Cancel", (dialog, which) -> {
                showCustomProfilesManagerDialog();
            })
            .show();
    }

    private void showEditCustomProfileDialog(CustomDeviceProfile existing) {
        Context context = getContext();
        if (context == null) return;

        LinearLayout container = new LinearLayout(context);
        container.setOrientation(LinearLayout.VERTICAL);
        int pad = (int) (18 * getResources().getDisplayMetrics().density);
        container.setPadding(pad, pad / 2, pad, pad / 2);

        final EditText nameInput = createLabeledInput(context, container, "Profile Name", existing != null ? existing.name : "");
        final EditText manufInput = createLabeledInput(context, container, "Manufacturer (ro.product.manufacturer)", existing != null ? existing.manufacturer : "asus");
        final EditText modelInput = createLabeledInput(context, container, "Model (ro.product.model)", existing != null ? existing.model : "ASUS_AI2401_A");
        final EditText brandInput = createLabeledInput(context, container, "Brand (ro.product.brand)", existing != null ? existing.brand : "asus");
        final EditText deviceInput = createLabeledInput(context, container, "Device (ro.product.device)", existing != null ? existing.device : "AI2401_A");
        final EditText productInput = createLabeledInput(context, container, "Product (ro.product.name)", existing != null ? existing.product : "WW_AI2401_A");

        new AlertDialog.Builder(context)
            .setTitle(existing != null ? "Edit Profile" : "New Device Profile")
            .setView(container)
            .setPositiveButton("Save", (dialog, which) -> {
                String name = nameInput.getText().toString().trim();
                String manuf = manufInput.getText().toString().trim();
                String model = modelInput.getText().toString().trim();
                String brand = brandInput.getText().toString().trim();
                String dev = deviceInput.getText().toString().trim();
                String prod = productInput.getText().toString().trim();

                if (TextUtils.isEmpty(name)) name = model;
                if (TextUtils.isEmpty(name)) {
                    Toast.makeText(context, "Model or profile name cannot be empty", Toast.LENGTH_SHORT).show();
                    return;
                }

                String id = existing != null ? existing.id : ("custom_" + System.currentTimeMillis());
                CustomDeviceProfile cdp = new CustomDeviceProfile(id, name, manuf, model, brand, dev, prod);
                saveCustomProfile(cdp);
                Toast.makeText(context, "Saved profile: " + name, Toast.LENGTH_SHORT).show();
                showCustomProfilesManagerDialog();
            })
            .setNegativeButton("Cancel", (dialog, which) -> {
                showCustomProfilesManagerDialog();
            })
            .show();
    }

    private EditText createLabeledInput(Context context, LinearLayout parent, String labelText, String initialValue) {
        TextView label = new TextView(context);
        label.setText(labelText);
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        label.setTextColor(Color.GRAY);
        label.setPadding(0, (int) (8 * getResources().getDisplayMetrics().density), 0, 0);
        parent.addView(label);

        EditText input = new EditText(context);
        input.setText(initialValue);
        input.setSingleLine(true);
        parent.addView(input);
        return input;
    }

    // ==========================================
    // KEYBOX & FILE PICKERS
    // ==========================================

    private File getSettingsDataFile(String name) {
        Context context = getContext();
        if (context == null) return null;
        try {
            File dir = context.getFilesDir();
            if (dir != null) {
                if (!dir.exists()) dir.mkdirs();
                return new File(dir, name);
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private void removeKeyboxFile() {
        Context context = getContext();
        boolean clearedInVault = vaultClearKeybox();
        File fApp = getSettingsDataFile("keybox.xml");
        if (fApp != null) fApp.delete();
        if (!clearedInVault) {
            new File(KEYBOX_XML_PATH).delete();
            new File(KEYBOX_TMP_PATH).delete();
            setPropSafe(PROP_KEYBOX_CLEARED, "1");
            setPropSafe(PROP_KEYBOX_NAME, "");
            setPropSafe(PROP_KEYBOX_SOURCE, "");
            setPropSafe(PROP_KEYBOX_STATUS, "none");
        }
        triggerTeesimSync();
        restartGmsProcesses();
        updateSummaries();
        if (context != null) {
            Toast.makeText(context, "Custom keybox removed. Using device hardware TEE.", Toast.LENGTH_SHORT).show();
        }
    }

    private void triggerTeesimSync() {
        String ts = String.valueOf(System.currentTimeMillis());
        setPropSafe(PROP_SYNC_SEQ, ts);
        try {
            File fApp = getSettingsDataFile(".spoof_sync");
            if (fApp != null) writeStringToFile(fApp, ts);
        } catch (Throwable ignored) {}
        try {
            writeStringToFile(new File(TEESIM_SYNC_TRIGGER), ts);
        } catch (Throwable ignored) {}
    }

    private void writeAppSpoofFile(JSONObject allApps) {
        try {
            File appFile = getSettingsDataFile("app_spoof.json");
            File sysFile = new File(APP_SPOOF_FILE_PATH);
            if (allApps == null || allApps.length() == 0) {
                if (appFile != null) appFile.delete();
                sysFile.delete();
            } else {
                String data = allApps.toString(2);
                if (appFile != null) writeStringToFile(appFile, data);
                writeStringToFile(sysFile, data);
            }
        } catch (Throwable ignored) {}
    }

    // ==========================================
    // AUTO-FETCH OFFICIAL PIXEL CANARY / BETA PIF PROFILE (WITH PICKER)
    // ==========================================

    private static final class FetchedPixelDevice {
        final String model;
        final String codename;
        final String betaOtaUrl;

        FetchedPixelDevice(String model, String codename, String betaOtaUrl) {
            this.model = model;
            this.codename = codename;
            this.betaOtaUrl = betaOtaUrl;
        }
    }

    private void fetchLatestPixelBetaPif() {
        final Context context = getContext();
        if (context == null) return;
        final Context appCtx = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        final Handler mainHandler = new Handler(Looper.getMainLooper());

        if (mFetchPifPref != null) {
            mFetchPifPref.setEnabled(false);
        }
        Toast.makeText(appCtx, "Fetching official Google Pixel profiles...", Toast.LENGTH_SHORT).show();

        new Thread(() -> {
            String errorMsg = null;
            List<FetchedPixelDevice> devices = new ArrayList<>();
            String flashApiKey = null;
            String canaryName = null;
            String canaryPatch = null;
            String betaLabel = null;

            try {
                // 1. Discover latest Android version & all official Pixel devices from developer.android.com
                String versionsHtml = httpGetText("https://developer.android.com/about/versions", null, null);
                int maxVer = 17;
                if (versionsHtml != null) {
                    Matcher vm = Pattern.compile("/about/versions/(\\d+)").matcher(versionsHtml);
                    int best = 0;
                    while (vm.find()) {
                        try {
                            int v = Integer.parseInt(vm.group(1));
                            if (v > best && v < 50) best = v;
                        } catch (Throwable ignored) {}
                    }
                    if (best >= 15) maxVer = best;
                }

                List<String> candidates = new ArrayList<>();
                for (int v = maxVer; v >= maxVer - 1 && v >= 15; v--) {
                    for (int q = 4; q >= 1; q--) {
                        candidates.add("https://developer.android.com/about/versions/" + v + "/qpr" + q + "/download-ota.md.txt");
                    }
                    candidates.add("https://developer.android.com/about/versions/" + v + "/download-ota.md.txt");
                    for (int q = 3; q >= 1; q--) {
                        candidates.add("https://developer.android.com/about/versions/" + v + "/qpr" + q + "/download-ota");
                    }
                    candidates.add("https://developer.android.com/about/versions/" + v + "/download-ota");
                }

                Pattern zipPat = Pattern.compile("https://dl\\.google\\.com/developers/android/[^\\s\"'<>()]+/([a-z0-9_]+)_beta-ota-([a-z0-9.]+)-[0-9a-f]+\\.zip");
                Set<String> seenCode = new HashSet<>();

                for (String pageUrl : candidates) {
                    String page = httpGetText(pageUrl, null, null);
                    if (page == null || page.isEmpty()) continue;

                    String[] lines = page.split("\\r?\\n");
                    for (String line : lines) {
                        Matcher zm = zipPat.matcher(line);
                        if (zm.find()) {
                            String url = zm.group(0);
                            String code = zm.group(1);
                            String buildIdLower = zm.group(2);
                            if (seenCode.add(code)) {
                                String modelName = null;
                                if (line.trim().startsWith("|")) {
                                    String[] cols = line.trim().split("\\|");
                                    if (cols.length >= 2) {
                                        String cand = cols[1].trim();
                                        if (!cand.isEmpty() && cand.length() <= 40 && !cand.contains("<")) {
                                            modelName = cand;
                                        }
                                    }
                                }
                                if (modelName == null || modelName.isEmpty()) {
                                    modelName = codenameToFriendlyModel(code);
                                }
                                if (betaLabel == null && buildIdLower != null) {
                                    betaLabel = buildIdLower.toUpperCase(Locale.US);
                                }
                                devices.add(new FetchedPixelDevice(modelName, code, url));
                            }
                        }
                    }
                    if (!devices.isEmpty()) break;
                }

                // 2. Discover Google official Flashstation API key & latest Android Canary build (recommended for Play Integrity)
                String flashHtml = httpGetText("https://flash.android.com", null, null);
                if (flashHtml != null) {
                    Matcher km = Pattern.compile("AIza[0-9A-Za-z_-]{35}").matcher(flashHtml);
                    if (km.find()) {
                        flashApiKey = km.group();
                        String probeCode = devices.isEmpty() ? "bluejay" : devices.get(0).codename;
                        String buildsJson = httpGetText(
                                "https://content-flashstation-pa.googleapis.com/v1/builds?product=" + probeCode + "_beta&key=" + flashApiKey,
                                null,
                                "https://flash.android.com/");
                        if (buildsJson != null && !buildsJson.isEmpty()) {
                            JSONObject root = new JSONObject(buildsJson);
                            JSONArray arr = root.optJSONArray("flashstationBuild");
                            if (arr != null) {
                                for (int i = arr.length() - 1; i >= 0; i--) {
                                    JSONObject b = arr.optJSONObject(i);
                                    if (b == null) continue;
                                    JSONObject pm = b.optJSONObject("previewMetadata");
                                    if (pm != null && pm.optBoolean("canary", false)) {
                                        canaryName = b.optString("releaseCandidateName", "");
                                        canaryPatch = parseCanaryPatchFromMetaId(pm.optString("id", ""));
                                        break;
                                    }
                                }
                            }
                        }
                    }
                }

                if (devices.isEmpty()) {
                    throw new Exception("No Pixel devices found on developer.android.com");
                }
            } catch (Throwable t) {
                errorMsg = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
            }

            final List<FetchedPixelDevice> finalDevices = devices;
            final String finalApiKey = flashApiKey;
            final String finalCanaryName = canaryName;
            final String finalCanaryPatch = canaryPatch;
            final String finalBetaLabel = betaLabel;
            final String finalErr = errorMsg;

            mainHandler.post(() -> {
                if (mFetchPifPref != null) {
                    mFetchPifPref.setEnabled(true);
                }
                if (finalErr != null || finalDevices.isEmpty()) {
                    Toast.makeText(appCtx, "Fetch failed: " + (finalErr != null ? finalErr : "No devices"), Toast.LENGTH_LONG).show();
                    return;
                }
                Context uiCtx = getContext();
                if (uiCtx == null) return;

                if (finalApiKey != null && finalCanaryName != null && !finalCanaryName.isEmpty()) {
                    String canaryTitle = "Android Canary (Recommended)\n" + finalCanaryName
                            + (finalCanaryPatch != null ? (" • Patch " + finalCanaryPatch) : "");
                    String betaTitle = "Android Beta (QPR)\n" + (finalBetaLabel != null ? finalBetaLabel : "Latest Beta OTA");
                    CharSequence[] chItems = new CharSequence[] { canaryTitle, betaTitle };
                    new AlertDialog.Builder(uiCtx)
                        .setTitle("Select Release Channel")
                        .setItems(chItems, (dialog, which) -> {
                            boolean useCanary = (which == 0);
                            showFetchedPixelDevicePicker(uiCtx, appCtx, mainHandler, finalDevices, useCanary, finalApiKey);
                        })
                        .setNegativeButton("Cancel", null)
                        .show();
                } else {
                    showFetchedPixelDevicePicker(uiCtx, appCtx, mainHandler, finalDevices, false, null);
                }
            });
        }).start();
    }

    private void showFetchedPixelDevicePicker(
            Context uiCtx,
            Context appCtx,
            Handler mainHandler,
            List<FetchedPixelDevice> devices,
            boolean useCanary,
            String flashApiKey) {
        CharSequence[] items = new CharSequence[devices.size()];
        for (int i = 0; i < devices.size(); i++) {
            FetchedPixelDevice d = devices.get(i);
            items[i] = d.model + " (" + d.codename + ")";
        }

        String title = useCanary ? "Select Pixel Device (Canary)" : "Select Pixel Device (Beta)";
        new AlertDialog.Builder(uiCtx)
            .setTitle(title)
            .setItems(items, (dialog, which) -> {
                if (which >= 0 && which < devices.size()) {
                    applySelectedFetchedDevice(appCtx, mainHandler, devices.get(which), useCanary, flashApiKey);
                }
            })
            .setNegativeButton("Cancel", null)
            .show();
    }

    private void applySelectedFetchedDevice(
            Context appCtx,
            Handler mainHandler,
            FetchedPixelDevice device,
            boolean useCanary,
            String flashApiKey) {
        if (mFetchPifPref != null) {
            mFetchPifPref.setEnabled(false);
        }
        Toast.makeText(appCtx, "Downloading " + device.model + (useCanary ? " (Canary)" : " (Beta)") + " metadata...", Toast.LENGTH_SHORT).show();

        new Thread(() -> {
            String errorMsg = null;
            JSONObject fetchedObj = null;
            try {
                if (useCanary && flashApiKey != null) {
                    String buildsJson = httpGetText(
                            "https://content-flashstation-pa.googleapis.com/v1/builds?product=" + device.codename + "_beta&key=" + flashApiKey,
                            null,
                            "https://flash.android.com/");
                    if (buildsJson == null || buildsJson.isEmpty()) {
                        throw new Exception("Unable to query Canary build for " + device.codename);
                    }
                    JSONObject root = new JSONObject(buildsJson);
                    JSONArray arr = root.optJSONArray("flashstationBuild");
                    JSONObject chosen = null;
                    if (arr != null) {
                        for (int i = arr.length() - 1; i >= 0; i--) {
                            JSONObject b = arr.optJSONObject(i);
                            if (b == null) continue;
                            JSONObject pm = b.optJSONObject("previewMetadata");
                            if (pm != null && pm.optBoolean("canary", false)) {
                                chosen = b;
                                break;
                            }
                        }
                    }
                    if (chosen == null) {
                        throw new Exception("No Canary build available for " + device.model);
                    }
                    String rcName = chosen.optString("releaseCandidateName", "");
                    String buildId = chosen.optString("buildId", "");
                    JSONObject pm = chosen.optJSONObject("previewMetadata");
                    String patchLevel = parseCanaryPatchFromMetaId(pm != null ? pm.optString("id", "") : "");
                    if (rcName.isEmpty() || buildId.isEmpty()) {
                        throw new Exception("Incomplete Canary build metadata");
                    }

                    String fp = "google/" + device.codename + "_beta/" + device.codename
                            + ":CANARY/" + rcName + "/" + buildId + ":user/release-keys";
                    JSONObject obj = new JSONObject();
                    obj.put("FINGERPRINT", fp);
                    obj.put("MODEL", device.model);
                    obj.put("DEVICE", device.codename);
                    obj.put("PRODUCT", device.codename + "_beta");
                    if (patchLevel != null && !patchLevel.isEmpty()) {
                        obj.put("SECURITY_PATCH", patchLevel);
                    }
                    fetchedObj = enrichPifJson(obj);
                } else {
                    String otaHeader = httpGetText(device.betaOtaUrl, "bytes=0-16383", null);
                    if (otaHeader == null || !otaHeader.contains("post-build=")) {
                        throw new Exception("Unable to read OTA metadata header for " + device.model);
                    }
                    String postBuild = extractOtaField(otaHeader, "post-build");
                    String patchLevel = extractOtaField(otaHeader, "post-security-patch-level");
                    String preDevice = extractOtaField(otaHeader, "pre-device");
                    if (postBuild == null || postBuild.isEmpty()) {
                        throw new Exception("Missing post-build fingerprint in OTA metadata");
                    }

                    JSONObject obj = new JSONObject();
                    obj.put("FINGERPRINT", postBuild);
                    obj.put("MODEL", device.model);
                    if (patchLevel != null && !patchLevel.isEmpty()) {
                        obj.put("SECURITY_PATCH", patchLevel);
                    }
                    if (preDevice != null && !preDevice.isEmpty()) {
                        obj.put("DEVICE", preDevice);
                    }
                    fetchedObj = enrichPifJson(obj);
                }
            } catch (Throwable t) {
                errorMsg = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
            }

            final JSONObject finalObj = fetchedObj;
            final String finalErr = errorMsg;
            mainHandler.post(() -> {
                if (mFetchPifPref != null) {
                    mFetchPifPref.setEnabled(true);
                }
                if (finalObj != null) {
                    try {
                        savePifContent(finalObj.toString(2));
                        String id = finalObj.optString("ID", "");
                        String patch = finalObj.optString("SECURITY_PATCH", "");
                        String model = finalObj.optString("MODEL", device.model);
                        Toast.makeText(appCtx, "Applied " + model + " (" + id + " / " + patch + ")", Toast.LENGTH_LONG).show();
                    } catch (Throwable e) {
                        Toast.makeText(appCtx, "Save failed: " + e.getMessage(), Toast.LENGTH_LONG).show();
                    }
                } else {
                    Toast.makeText(appCtx, "Fetch failed: " + finalErr, Toast.LENGTH_LONG).show();
                }
            });
        }).start();
    }

    private static String parseCanaryPatchFromMetaId(String metaId) {
        if (metaId == null) return null;
        Matcher m = Pattern.compile("(20\\d{2})(0[1-9]|1[0-2])").matcher(metaId);
        if (m.find()) {
            return m.group(1) + "-" + m.group(2) + "-05";
        }
        return null;
    }

    private static String codenameToFriendlyModel(String dev) {
        if ("bluejay".equals(dev)) return "Pixel 6a";
        if ("panther".equals(dev)) return "Pixel 7";
        if ("cheetah".equals(dev)) return "Pixel 7 Pro";
        if ("lynx".equals(dev)) return "Pixel 7a";
        if ("felix".equals(dev)) return "Pixel Fold";
        if ("tangorpro".equals(dev)) return "Pixel Tablet";
        if ("shiba".equals(dev)) return "Pixel 8";
        if ("husky".equals(dev)) return "Pixel 8 Pro";
        if ("akita".equals(dev)) return "Pixel 8a";
        if ("tokay".equals(dev)) return "Pixel 9";
        if ("caiman".equals(dev)) return "Pixel 9 Pro";
        if ("komodo".equals(dev)) return "Pixel 9 Pro XL";
        if ("comet".equals(dev)) return "Pixel 9 Pro Fold";
        if ("tegu".equals(dev)) return "Pixel 9a";
        if ("frankel".equals(dev)) return "Pixel 10";
        if ("blazer".equals(dev)) return "Pixel 10 Pro";
        if ("mustang".equals(dev)) return "Pixel 10 Pro XL";
        if ("rango".equals(dev)) return "Pixel 10 Pro Fold";
        if ("stallion".equals(dev)) return "Pixel 10a";
        if ("cubs".equals(dev)) return "Pixel 11";
        if ("grizzly".equals(dev)) return "Pixel 11 Pro";
        if ("kodiak".equals(dev)) return "Pixel 11 Pro XL";
        if ("yogi".equals(dev)) return "Pixel 11 Pro Fold";
        return "Pixel (" + dev + ")";
    }

    private static String extractOtaField(String text, String key) {
        if (text == null || key == null) return null;
        Matcher m = Pattern.compile("(?:^|[\\r\\n])" + Pattern.quote(key) + "=([^\\r\\n\\x00]+)").matcher(text);
        return m.find() ? m.group(1).trim() : null;
    }

    private static String httpGetText(String urlStr, String rangeHeader, String refererHeader) {
        HttpURLConnection conn = null;
        try {
            URL url = new URL(urlStr);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(10000);
            conn.setReadTimeout(12000);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 17) AppleWebKit/537.36");
            if (refererHeader != null && !refererHeader.isEmpty()) {
                conn.setRequestProperty("Referer", refererHeader);
            }
            if (rangeHeader != null && !rangeHeader.isEmpty()) {
                conn.setRequestProperty("Range", rangeHeader);
            }
            int code = conn.getResponseCode();
            if (code != 200 && code != 206) {
                return null;
            }
            StringBuilder sb = new StringBuilder();
            try (InputStream is = conn.getInputStream()) {
                byte[] buf = new byte[4096];
                int total = 0;
                int maxBytes = (rangeHeader != null) ? 24576 : 1048576;
                int n;
                while ((n = is.read(buf)) != -1) {
                    sb.append(new String(buf, 0, n, StandardCharsets.ISO_8859_1));
                    total += n;
                    if (total >= maxBytes) break;
                }
            }
            return sb.toString();
        } catch (Throwable ignored) {
            return null;
        } finally {
            if (conn != null) conn.disconnect();
        }
    }

    private void launchFilePicker(int requestCode) {
        Context context = getContext();
        try {
            Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            intent.addCategory(Intent.CATEGORY_OPENABLE);
            intent.setType("*/*");
            startActivityForResult(intent, requestCode);
        } catch (Throwable t) {
            try {
                Intent fallback = new Intent(Intent.ACTION_GET_CONTENT);
                fallback.addCategory(Intent.CATEGORY_OPENABLE);
                fallback.setType("*/*");
                startActivityForResult(fallback, requestCode);
            } catch (Throwable t2) {
                Toast.makeText(context, "Cannot open file manager: " + t2.getMessage(), Toast.LENGTH_SHORT).show();
            }
        }
    }

    @Override
    public void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != Activity.RESULT_OK || data == null || data.getData() == null) {
            return;
        }

        Uri uri = data.getData();
        Context context = getContext();
        if (context == null) return;

        try {
            String content = readUriToString(context, uri);
            if (content == null || content.trim().isEmpty()) {
                Toast.makeText(context, "Selected file is empty", Toast.LENGTH_SHORT).show();
                return;
            }

            boolean isXml = content.contains("<AndroidAttestation") || content.contains("<Keybox");
            if (isXml || requestCode == REQ_PICK_KEYBOX) {
                if (isXml) {
                    saveKeyboxContent(content);
                } else {
                    Toast.makeText(context, "File does not contain valid Keybox XML", Toast.LENGTH_LONG).show();
                }
            } else {
                savePifContent(content);
            }

        } catch (Throwable t) {
            Toast.makeText(context, "Error importing file: " + t.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private JSONObject enrichPifJson(JSONObject obj) {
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

    private JSONObject normalizePif(JSONObject raw) {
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

    private void savePifContent(String content) {
        Context context = getContext();
        try {
            JSONObject obj = parseJsonOrProp(content);
            if (obj == null || obj.length() == 0) {
                Toast.makeText(context, "Invalid JSON or PROP format", Toast.LENGTH_LONG).show();
                return;
            }
            obj = enrichPifJson(obj);

            String fp = obj.optString("FINGERPRINT", "").trim();
            if (fp.isEmpty()) {
                Toast.makeText(context, "Invalid profile: missing FINGERPRINT", Toast.LENGTH_LONG).show();
                return;
            }
            String model = obj.optString("MODEL", "").trim();
            String manuf = obj.optString("MANUFACTURER", "").trim();
            String brand = obj.optString("BRAND", "").trim();
            String device = obj.optString("DEVICE", "").trim();
            String product = obj.optString("PRODUCT", "").trim();
            String romPatch = SystemProperties.get("ro.build.version.security_patch", "").trim();
            String patch = obj.optString("SECURITY_PATCH", "").trim();
            if (patch.isEmpty()) patch = romPatch;
            if (!patch.isEmpty() && (!obj.has("SECURITY_PATCH") || obj.optString("SECURITY_PATCH").isEmpty())) {
                obj.put("SECURITY_PATCH", patch);
            }
            String sdk = obj.optString("DEVICE_INITIAL_SDK_INT", "").trim();
            String release = obj.optString("RELEASE", "").trim();
            String id = obj.optString("ID", "").trim();
            String inc = obj.optString("INCREMENTAL", "").trim();
            String type = obj.optString("TYPE", "user").trim();
            String tags = obj.optString("TAGS", "release-keys").trim();

            setPropSafe(PROP_SPOOF_FP, fp);
            setPropSafe(PROP_SPOOF_MODEL, model);
            setPropSafe(PROP_SPOOF_MANUF, manuf);
            setPropSafe(PROP_SPOOF_BRAND, brand);
            setPropSafe(PROP_SPOOF_DEVICE, device);
            setPropSafe(PROP_SPOOF_PRODUCT, product);
            setPropSafe(PROP_SPOOF_PATCH, patch);
            setPropSafe(PROP_SPOOF_SDK, sdk);
            setPropSafe(PROP_SPOOF_RELEASE, release);
            setPropSafe(PROP_SPOOF_ID, id);
            setPropSafe(PROP_SPOOF_INCREMENTAL, inc);
            setPropSafe(PROP_SPOOF_TYPE, type);
            setPropSafe(PROP_SPOOF_TAGS, tags);

            String jsonData = obj.toString(2);
            File targetApp = getSettingsDataFile("pif.json");
            if (targetApp != null) writeStringToFile(targetApp, jsonData);

            File targetSystem = new File(PIF_JSON_PATH);
            writeStringToFile(targetSystem, jsonData);
            targetSystem.setReadable(true, false);

            File targetTmp = new File(PIF_TMP_PATH);
            writeStringToFile(targetTmp, jsonData);
            targetTmp.setReadable(true, false);

            triggerTeesimSync();
            restartGmsProcesses();
            updateSummaries();

            if (context != null) {
                Toast.makeText(context, "Profile loaded: " + (model.isEmpty() ? "Custom" : model), Toast.LENGTH_SHORT).show();
            }

        } catch (Throwable t) {
            if (context != null) {
                Toast.makeText(context, "Failed saving profile: " + t.getMessage(), Toast.LENGTH_SHORT).show();
            }
        }
    }

    private void saveKeyboxContent(String xmlContent) {
        saveKeyboxContent(xmlContent, "custom", null, null, true);
    }

    private boolean saveKeyboxContent(String xmlContent, String source, String displayName,
                                      String preVerifiedStatus, boolean runAsyncCrlCheck) {
        Context context = getContext();
        try {
            // Primary: persist directly into system_server KeyboxVault (0600 system:system, rootless!)
            JSONObject vaultResp = vaultSetKeybox(xmlContent, source, displayName, preVerifiedStatus);
            if (vaultResp != null) {
                if (vaultResp.has("vaultError")) {
                    if (context != null) {
                        Toast.makeText(context, vaultResp.optString("vaultError"), Toast.LENGTH_LONG).show();
                    }
                    return false;
                }
                // Remove any redundant copy in app files dir so private key only lives in 0600 vault
                File fApp = getSettingsDataFile("keybox.xml");
                if (fApp != null) fApp.delete();

                restartGmsProcesses();
                updateSummaries();

                int certs = vaultResp.optInt("certs", 0);
                boolean expired = vaultResp.optBoolean("expired", false);
                String expiry = vaultResp.optString("expiry", "");
                String kbName = vaultResp.optString("name", "Custom");

                if (runAsyncCrlCheck && context != null) {
                    if (expired) {
                        Toast.makeText(context, "Keybox imported (" + certs
                                + " certs) — WARNING: Certificate expired (" + expiry + ")", Toast.LENGTH_LONG).show();
                    } else {
                        Toast.makeText(context, "Keybox imported (" + certs
                                + " certs). Checking Google CRL...", Toast.LENGTH_SHORT).show();
                        verifyKeyboxVaultCrlAsync(kbName);
                    }
                }
                return true;
            }

            // Legacy fallback (without services.jar KeyboxVault)
            byte[] xmlBytes = xmlContent.getBytes(StandardCharsets.UTF_8);
            KeyboxValidation localVal = validateKeyboxXml(xmlBytes, null);
            if (!localVal.structureOk || localVal.certCount == 0) {
                if (context != null) {
                    String err = localVal.error.isEmpty() ? "Invalid Keybox XML (missing ECDSA key or certs)" : localVal.error;
                    Toast.makeText(context, err, Toast.LENGTH_LONG).show();
                }
                return false;
            }

            setPropSafe(PROP_KEYBOX_CLEARED, "0");
            if (source != null && !source.isEmpty()) {
                setPropSafe(PROP_KEYBOX_SOURCE, source);
            }
            String kbName = (displayName != null && !displayName.trim().isEmpty())
                    ? displayName.trim()
                    : (localVal.deviceId.isEmpty() ? "Custom" : localVal.deviceId);
            setPropSafe(PROP_KEYBOX_NAME, kbName);
            if (preVerifiedStatus != null && !preVerifiedStatus.isEmpty()) {
                setPropSafe(PROP_KEYBOX_STATUS, preVerifiedStatus);
                setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
            } else {
                setPropSafe(PROP_KEYBOX_STATUS, localVal.expired || localVal.notYetValid ? "expired" : "unverified");
            }

            File targetApp = getSettingsDataFile("keybox.xml");
            if (targetApp != null) writeStringToFile(targetApp, xmlContent);

            File targetSystem = new File(KEYBOX_XML_PATH);
            writeStringToFile(targetSystem, xmlContent);
            targetSystem.setReadable(true, false);

            File targetTmp = new File(KEYBOX_TMP_PATH);
            writeStringToFile(targetTmp, xmlContent);
            targetTmp.setReadable(true, false);

            triggerTeesimSync();
            restartGmsProcesses();
            updateSummaries();

            if (runAsyncCrlCheck && context != null) {
                if (localVal.expired || localVal.notYetValid) {
                    Toast.makeText(context, "Keybox imported (" + localVal.certCount
                            + " certs) — WARNING: Certificate expired (" + localVal.earliestExpiry + ")", Toast.LENGTH_LONG).show();
                } else {
                    Toast.makeText(context, "Keybox imported (" + localVal.certCount
                            + " certs). Checking Google CRL...", Toast.LENGTH_SHORT).show();
                    verifyKeyboxCrlAsync(xmlBytes, kbName);
                }
            }
            return true;

        } catch (Throwable t) {
            if (context != null) {
                Toast.makeText(context, "Failed parsing keybox XML: " + t.getMessage(), Toast.LENGTH_LONG).show();
            }
            return false;
        }
    }

    // ==========================================
    // ALWAYSSTRONG KEYBOX FETCHER & CRYPTO/CRL VALIDATOR
    // ==========================================

    private static final class KeyboxValidation {
        boolean structureOk;
        boolean hasEcKey;
        boolean expired;
        boolean notYetValid;
        boolean crlChecked;
        boolean revoked;
        int certCount;
        String deviceId = "";
        String earliestExpiry = "";
        String revokedDetail = "";
        String error = "";

        boolean isValidForUse() {
            return structureOk && hasEcKey && certCount > 0 && !expired && !notYetValid && !revoked;
        }

        String statusCode() {
            if (!structureOk || !hasEcKey || certCount == 0) return "invalid";
            if (revoked) return "revoked";
            if (expired || notYetValid) return "expired";
            return crlChecked ? "valid" : "unverified";
        }
    }

    private void verifyKeyboxCrlAsync(final byte[] xmlBytes, final String kbName) {
        final Context context = getContext();
        if (context == null) return;
        final Context appCtx = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        final Handler mainHandler = new Handler(Looper.getMainLooper());
        new Thread(() -> {
            Map<String, String> crl = fetchGoogleCrlMap(12000);
            if (crl == null) return;
            final KeyboxValidation val = validateKeyboxXml(xmlBytes, crl);
            setPropSafe(PROP_KEYBOX_STATUS, val.statusCode());
            setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
            mainHandler.post(() -> {
                updateSummaries();
                if (val.revoked) {
                    Toast.makeText(appCtx, "WARNING: " + kbName + " is REVOKED in Google CRL (" + val.revokedDetail + ")", Toast.LENGTH_LONG).show();
                } else if (val.expired) {
                    Toast.makeText(appCtx, "WARNING: " + kbName + " expired (" + val.earliestExpiry + ")", Toast.LENGTH_LONG).show();
                } else if (val.isValidForUse()) {
                    Toast.makeText(appCtx, kbName + " verified VALID (Google CRL: 0 revoked, exp " + val.earliestExpiry + ")", Toast.LENGTH_SHORT).show();
                }
            });
        }).start();
    }

    // ==========================================
    // KEYBOX VAULT BINDER CLIENT (system_server services.jar)
    // ==========================================

    private static JSONObject vaultGetKeyboxInfo() {
        IBinder ams = ServiceManager.getService("activity");
        if (ams == null) return null;
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(KBV_DESCRIPTOR);
            data.writeInt(KBV_OP_GET_KEYBOX_INFO);
            if (!ams.transact(KBV_TRANSACT_CODE, data, reply, 0)) return null;
            reply.readException();
            if (reply.readInt() == 0) {
                String json = reply.readString();
                if (json != null && !json.isEmpty()) return new JSONObject(json);
            }
        } catch (Throwable ignored) {
        } finally {
            data.recycle();
            reply.recycle();
        }
        return null;
    }

    private static JSONObject vaultSetKeybox(String xmlContent, String source, String displayName, String preStatus) {
        IBinder ams = ServiceManager.getService("activity");
        if (ams == null) return null;
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(KBV_DESCRIPTOR);
            data.writeInt(KBV_OP_SET_KEYBOX);
            data.writeString(xmlContent);
            data.writeString(source != null ? source : "custom");
            data.writeString(displayName != null ? displayName : "");
            data.writeString(preStatus != null ? preStatus : "");
            if (!ams.transact(KBV_TRANSACT_CODE, data, reply, 0)) return null;
            reply.readException();
            int rc = reply.readInt();
            String payload = reply.readString();
            if (rc == 0 && payload != null && !payload.isEmpty()) {
                return new JSONObject(payload);
            }
            JSONObject err = new JSONObject();
            err.put("vaultError", payload != null ? payload : "Invalid keybox XML");
            return err;
        } catch (Throwable ignored) {
        } finally {
            data.recycle();
            reply.recycle();
        }
        return null;
    }

    private static boolean vaultClearKeybox() {
        IBinder ams = ServiceManager.getService("activity");
        if (ams == null) return false;
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(KBV_DESCRIPTOR);
            data.writeInt(KBV_OP_CLEAR_KEYBOX);
            if (!ams.transact(KBV_TRANSACT_CODE, data, reply, 0)) return false;
            reply.readException();
            return reply.readInt() == 0;
        } catch (Throwable ignored) {
            return false;
        } finally {
            data.recycle();
            reply.recycle();
        }
    }

    private static JSONObject vaultTriggerFetch(boolean manualForce) {
        IBinder ams = ServiceManager.getService("activity");
        if (ams == null) return null;
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(KBV_DESCRIPTOR);
            data.writeInt(KBV_OP_TRIGGER_KEYBOX_FETCH);
            data.writeInt(manualForce ? 1 : 0);
            if (!ams.transact(KBV_TRANSACT_CODE, data, reply, 0)) return null;
            reply.readException();
            if (reply.readInt() == 0) {
                String json = reply.readString();
                if (json != null && !json.isEmpty()) return new JSONObject(json);
            }
        } catch (Throwable ignored) {
        } finally {
            data.recycle();
            reply.recycle();
        }
        return null;
    }

    private static JSONObject vaultVerifyCurrent() {
        IBinder ams = ServiceManager.getService("activity");
        if (ams == null) return null;
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(KBV_DESCRIPTOR);
            data.writeInt(KBV_OP_VERIFY_CURRENT_KEYBOX);
            if (!ams.transact(KBV_TRANSACT_CODE, data, reply, 0)) return null;
            reply.readException();
            if (reply.readInt() == 0) {
                String json = reply.readString();
                if (json != null && !json.isEmpty()) return new JSONObject(json);
            }
        } catch (Throwable ignored) {
        } finally {
            data.recycle();
            reply.recycle();
        }
        return null;
    }

    private void verifyKeyboxVaultCrlAsync(final String kbName) {
        final Context context = getContext();
        if (context == null) return;
        final Context appCtx = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        final Handler mainHandler = new Handler(Looper.getMainLooper());
        new Thread(() -> {
            final JSONObject rep = vaultVerifyCurrent();
            if (rep == null) return;
            mainHandler.post(() -> {
                updateSummaries();
                boolean revoked = rep.optBoolean("revoked", false);
                String status = rep.optString("status", "");
                String expiry = rep.optString("expiry", "");
                if (revoked) {
                    Toast.makeText(appCtx, "WARNING: " + kbName + " is REVOKED in Google CRL (" + rep.optString("revokedDetail") + ")", Toast.LENGTH_LONG).show();
                } else if ("expired".equals(status)) {
                    Toast.makeText(appCtx, "WARNING: " + kbName + " expired (" + expiry + ")", Toast.LENGTH_LONG).show();
                } else if (rep.optBoolean("valid", false)) {
                    Toast.makeText(appCtx, kbName + " verified VALID (Google CRL: 0 revoked, exp " + expiry + ")", Toast.LENGTH_SHORT).show();
                }
            });
        }).start();
    }

    private void fetchAlwaysStrongKeybox() {
        final Context context = getContext();
        if (context == null) return;
        final Context appCtx = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        final Handler mainHandler = new Handler(Looper.getMainLooper());

        if (mFetchKeyboxPref != null) {
            mFetchKeyboxPref.setEnabled(false);
        }
        Toast.makeText(appCtx, "Fetching & verifying keybox (AlwaysStrong + Google CRL)...", Toast.LENGTH_SHORT).show();

        new Thread(() -> {
            // Primary: delegate single-source-of-truth fetch + X.509/CRL validation to system_server KeyboxVault
            final JSONObject vaultReport = vaultTriggerFetch(true);
            if (vaultReport != null) {
                mainHandler.post(() -> {
                    if (mFetchKeyboxPref != null) mFetchKeyboxPref.setEnabled(true);
                    updateSummaries();
                    String result = vaultReport.optString("result", "error");
                    if ("offline".equals(result) || "error".equals(result)) {
                        String err = vaultReport.optString("error", "Network or validation error");
                        Toast.makeText(appCtx, "Fetch keybox failed: " + err, Toast.LENGTH_LONG).show();
                        return;
                    }
                    String fName = vaultReport.optString("name", "keybox");
                    String fUpdated = vaultReport.optString("updatedAt", "");
                    String fSrv = vaultReport.optString("serverStatus", "");
                    int certs = vaultReport.optInt("certs", 0);
                    boolean hasEc = vaultReport.optBoolean("hasEc", true);
                    String expiry = vaultReport.optString("expiry", "");
                    boolean crlChecked = vaultReport.optBoolean("crlChecked", false);
                    boolean revoked = vaultReport.optBoolean("revoked", false);
                    String revokedDetail = vaultReport.optString("revokedDetail", "");
                    String status = vaultReport.optString("status", "");

                    StringBuilder report = new StringBuilder();
                    report.append("Keybox: ").append(fName);
                    if (!fUpdated.isEmpty()) report.append(" (").append(fUpdated).append(")");
                    if (!fSrv.isEmpty()) report.append("\nMirror status: ").append(fSrv);
                    report.append("\nCertificates: ").append(certs).append(" X.509 certs (ECDSA ")
                            .append(hasEc ? "OK" : "MISSING").append(")");
                    if (!expiry.isEmpty()) report.append("\nValid until: ").append(expiry).append(" (UTC)");
                    if (crlChecked) {
                        report.append("\nGoogle CRL: ").append(revoked ? ("REVOKED — " + revokedDetail) : "0 revoked (Clean)");
                    } else {
                        report.append("\nGoogle CRL: Offline (local X.509 check only)");
                    }

                    String title;
                    if ("rejected".equals(result)) {
                        title = "Keybox Rejected (" + status.toUpperCase(Locale.US) + ")";
                        String err = vaultReport.optString("error", "");
                        if (!err.isEmpty()) report.append("\nError: ").append(err);
                        report.append("\n\nExisting keybox was preserved and NOT overwritten.");
                    } else if ("up_to_date".equals(result)) {
                        title = "Keybox Up to Date & Valid";
                        report.append("\n\nActive keybox already matches the latest verified mirror keybox.");
                    } else {
                        title = "Keybox Updated & Verified";
                        report.append("\n\nStored securely in SystemServer KeyboxVault (0600) and restarted GMS/Play Store.");
                    }

                    Context uiCtx = getContext();
                    if (uiCtx != null) {
                        new AlertDialog.Builder(uiCtx)
                                .setTitle(title)
                                .setMessage(report.toString())
                                .setPositiveButton("OK", null)
                                .show();
                    } else {
                        Toast.makeText(appCtx, title + ": " + fName, Toast.LENGTH_LONG).show();
                    }
                });
                return;
            }

            // Legacy fallback when services.jar KeyboxVault is not installed
            fetchAlwaysStrongKeyboxLegacy(appCtx, mainHandler);
        }).start();
    }

    private void fetchAlwaysStrongKeyboxLegacy(final Context appCtx, final Handler mainHandler) {
        new Thread(() -> {
            String errorMsg = null;
            String remoteName = "";
            String updatedAt = "";
            String serverStatus = "";
            String downloadedXml = null;
            boolean alreadySame = false;
            KeyboxValidation fetchedVal = null;

            try {
                // 1. Fetch mirror metadata (/meta.json) and live verdict indicator (/status)
                JSONObject meta = null;
                byte[] metaBytes = httpGetBytesSimple(KEYBOX_MIRROR_HTTPS + "/meta.json", 12000);
                if (metaBytes != null && metaBytes.length > 0) {
                    try {
                        meta = new JSONObject(new String(metaBytes, StandardCharsets.UTF_8));
                    } catch (Throwable ignored) {}
                }

                byte[] statusBytes = httpGetBytesSimple(KEYBOX_MIRROR_HTTPS + "/status", 10000);
                if (statusBytes != null && statusBytes.length > 0) {
                    String s = new String(statusBytes, StandardCharsets.UTF_8).replace("\r", "").replace("\n", "").trim();
                    if (!s.isEmpty() && s.length() <= 64 && !s.contains("<") && !s.contains("{")) {
                        serverStatus = s;
                        setPropSafe(PROP_KEYBOX_SRV_STATUS, s);
                    }
                }

                // 2. Fetch Base64-encoded keybox payload (/key)
                byte[] rawB64 = httpGetBytesSimple(KEYBOX_MIRROR_HTTPS + "/key", 25000);
                if (rawB64 == null || rawB64.length == 0) {
                    errorMsg = "Could not download keybox from AlwaysStrong mirror (check internet connection).";
                } else {
                    String cleanedB64 = new String(rawB64, StandardCharsets.UTF_8).replaceAll("\\s+", "");
                    byte[] xmlBytes = Base64.decode(cleanedB64, Base64.DEFAULT);
                    if (xmlBytes == null || xmlBytes.length < 100) {
                        errorMsg = "Decoded keybox payload is empty or corrupted.";
                    } else {
                        String downloadedHash = sha256HexBytes(xmlBytes);
                        if (meta != null) {
                            String expectedHash = meta.optString("sha256_xml", "").trim().toLowerCase(Locale.US);
                            remoteName = meta.optString("filename", "").trim();
                            if (remoteName.toLowerCase(Locale.US).endsWith(".xml")) {
                                remoteName = remoteName.substring(0, remoteName.length() - 4);
                            }
                            updatedAt = meta.optString("updated_at", "").trim();
                            if (updatedAt.length() >= 10) updatedAt = updatedAt.substring(0, 10);

                            if (!expectedHash.isEmpty() && !expectedHash.equals(downloadedHash)) {
                                errorMsg = "Keybox SHA-256 checksum mismatch against mirror metadata.";
                            }
                        }

                        if (errorMsg == null) {
                            // 3. Verify X.509 certificates, expiry dates, and Google's live Attestation CRL
                            Map<String, String> crl = fetchGoogleCrlMap(15000);
                            fetchedVal = validateKeyboxXml(xmlBytes, crl);
                            if (remoteName.isEmpty()) {
                                remoteName = fetchedVal.deviceId.isEmpty() ? "evoker-keybox" : fetchedVal.deviceId;
                            }

                            byte[] currentBytes = readCurrentKeyboxBytes();
                            if (currentBytes != null && currentBytes.length > 0
                                    && downloadedHash.equals(sha256HexBytes(currentBytes))) {
                                alreadySame = true;
                            }
                            downloadedXml = new String(xmlBytes, StandardCharsets.UTF_8);
                        }
                    }
                }
            } catch (Throwable t) {
                errorMsg = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
            }

            final String fError = errorMsg;
            final String fName = remoteName;
            final String fUpdated = updatedAt;
            final String fSrvStatus = serverStatus;
            final String fXml = downloadedXml;
            final boolean fAlreadySame = alreadySame;
            final KeyboxValidation fVal = fetchedVal;

            mainHandler.post(() -> {
                if (mFetchKeyboxPref != null) {
                    mFetchKeyboxPref.setEnabled(true);
                }

                Context uiCtx = getContext();
                if (fError != null || fVal == null || fXml == null) {
                    Toast.makeText(appCtx, "Fetch keybox failed: " + (fError != null ? fError : "Unknown error"), Toast.LENGTH_LONG).show();
                    return;
                }

                StringBuilder report = new StringBuilder();
                report.append("Keybox: ").append(fName);
                if (!fUpdated.isEmpty()) report.append(" (").append(fUpdated).append(")");
                if (!fSrvStatus.isEmpty()) report.append("\nMirror status: ").append(fSrvStatus);
                report.append("\nCertificates: ").append(fVal.certCount).append(" X.509 certs (ECDSA ")
                        .append(fVal.hasEcKey ? "OK" : "MISSING").append(")");
                if (!fVal.earliestExpiry.isEmpty()) {
                    report.append("\nValid until: ").append(fVal.earliestExpiry).append(" (UTC)");
                }
                if (fVal.crlChecked) {
                    report.append("\nGoogle CRL: ").append(fVal.revoked ? ("REVOKED — " + fVal.revokedDetail) : "0 revoked (Clean)");
                } else {
                    report.append("\nGoogle CRL: Offline (local X.509 check only)");
                }

                if (!fVal.isValidForUse()) {
                    if (!fVal.error.isEmpty()) report.append("\nError: ").append(fVal.error);
                    report.append("\n\nExisting keybox was preserved and NOT overwritten.");
                    if (uiCtx != null) {
                        new AlertDialog.Builder(uiCtx)
                                .setTitle("Keybox Rejected (" + fVal.statusCode().toUpperCase(Locale.US) + ")")
                                .setMessage(report.toString())
                                .setPositiveButton("OK", null)
                                .show();
                    } else {
                        Toast.makeText(appCtx, "Fetched keybox rejected: " + fVal.statusCode(), Toast.LENGTH_LONG).show();
                    }
                    return;
                }

                String title;
                if (fAlreadySame && !"1".equals(SystemProperties.get(PROP_KEYBOX_CLEARED, "0"))) {
                    setPropSafe(PROP_KEYBOX_NAME, fName);
                    setPropSafe(PROP_KEYBOX_SOURCE, "auto");
                    setPropSafe(PROP_KEYBOX_STATUS, fVal.statusCode());
                    setPropSafe(PROP_KEYBOX_CHECKED, String.valueOf(System.currentTimeMillis() / 1000L));
                    triggerTeesimSync();
                    updateSummaries();
                    title = "Keybox Up to Date & Valid";
                    report.append("\n\nActive keybox already matches the latest verified mirror keybox.");
                } else {
                    boolean saved = saveKeyboxContent(fXml, "auto", fName, fVal.statusCode(), false);
                    title = saved ? "Keybox Updated & Verified" : "Failed Saving Keybox";
                    if (saved) {
                        report.append("\n\nSynced to TEESimulator-RS and restarted GMS/Play Store.");
                    }
                }

                if (uiCtx != null) {
                    new AlertDialog.Builder(uiCtx)
                            .setTitle(title)
                            .setMessage(report.toString())
                            .setPositiveButton("OK", null)
                            .show();
                } else {
                    Toast.makeText(appCtx, title + ": " + fName, Toast.LENGTH_LONG).show();
                }
            });
        }).start();
    }

    private byte[] readCurrentKeyboxBytes() {
        File[] candidates = {
            getSettingsDataFile("keybox.xml"),
            new File(KEYBOX_XML_PATH),
            new File(KEYBOX_TMP_PATH)
        };
        for (File f : candidates) {
            if (f != null && f.isFile() && f.length() > 0 && f.canRead()) {
                try (java.io.FileInputStream fis = new java.io.FileInputStream(f);
                     ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
                    byte[] buf = new byte[4096];
                    int n;
                    while ((n = fis.read(buf)) != -1) baos.write(buf, 0, n);
                    return baos.toByteArray();
                } catch (Throwable ignored) {}
            }
        }
        return null;
    }

    private static KeyboxValidation validateKeyboxXml(byte[] xmlBytes, Map<String, String> crlEntries) {
        KeyboxValidation res = new KeyboxValidation();
        res.crlChecked = (crlEntries != null);
        try {
            String head = new String(xmlBytes, 0, Math.min(xmlBytes.length, 4096), StandardCharsets.UTF_8);
            if (!head.contains("Keybox") && !head.contains("AndroidAttestation")) {
                res.error = "Missing <Keybox> element";
                return res;
            }
            DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
            DocumentBuilder db = dbf.newDocumentBuilder();
            Document doc = db.parse(new ByteArrayInputStream(xmlBytes));
            doc.getDocumentElement().normalize();

            NodeList kbList = doc.getElementsByTagName("Keybox");
            if (kbList.getLength() == 0) {
                res.error = "No <Keybox> tag found";
                return res;
            }
            Element kbEl = (Element) kbList.item(0);
            String devId = kbEl.getAttribute("DeviceID");
            res.deviceId = (devId != null) ? devId.trim() : "";

            NodeList keyNodes = doc.getElementsByTagName("Key");
            for (int i = 0; i < keyNodes.getLength(); i++) {
                Element keyEl = (Element) keyNodes.item(i);
                String alg = keyEl.getAttribute("algorithm");
                NodeList pks = keyEl.getElementsByTagName("PrivateKey");
                NodeList certs = keyEl.getElementsByTagName("Certificate");
                boolean hasPk = pks.getLength() > 0 && pks.item(0).getTextContent().contains("PRIVATE KEY");
                if (hasPk && certs.getLength() > 0 && "ecdsa".equalsIgnoreCase(alg)) {
                    res.hasEcKey = true;
                }
            }

            NodeList certNodes = doc.getElementsByTagName("Certificate");
            CertificateFactory cf = CertificateFactory.getInstance("X.509");
            Date now = new Date();
            Date earliestNotAfter = null;

            for (int i = 0; i < certNodes.getLength(); i++) {
                String pem = certNodes.item(i).getTextContent().trim();
                if (!pem.contains("-----BEGIN CERTIFICATE-----")) continue;
                X509Certificate cert = (X509Certificate) cf.generateCertificate(
                        new ByteArrayInputStream(pem.getBytes(StandardCharsets.UTF_8)));
                res.certCount++;

                Date notBefore = cert.getNotBefore();
                Date notAfter = cert.getNotAfter();
                if (notAfter != null) {
                    if (earliestNotAfter == null || notAfter.before(earliestNotAfter)) {
                        earliestNotAfter = notAfter;
                    }
                    if (now.after(notAfter)) res.expired = true;
                }
                if (notBefore != null && now.before(notBefore)) res.notYetValid = true;

                if (crlEntries != null && !res.revoked) {
                    BigInteger serial = cert.getSerialNumber();
                    String hex = serial.toString(16).toLowerCase(Locale.US);
                    String status = crlEntries.get(hex);
                    if (status == null && (hex.length() % 2 == 1)) {
                        status = crlEntries.get("0" + hex);
                    }
                    if (status != null) {
                        res.revoked = true;
                        res.revokedDetail = status + " (" + hex + ")";
                    }
                }
            }

            if (earliestNotAfter != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd", Locale.US);
                sdf.setTimeZone(TimeZone.getTimeZone("UTC"));
                res.earliestExpiry = sdf.format(earliestNotAfter);
            }

            res.structureOk = (res.certCount > 0 && res.hasEcKey);
            if (!res.hasEcKey) res.error = "Missing ECDSA private key or certificate chain";
        } catch (Throwable t) {
            res.structureOk = false;
            res.error = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
        }
        return res;
    }

    private static Map<String, String> fetchGoogleCrlMap(int timeoutMs) {
        byte[] data = httpGetBytesSimple(GOOGLE_CRL_URL, timeoutMs);
        if (data == null || data.length == 0) return null;
        try {
            JSONObject root = new JSONObject(new String(data, StandardCharsets.UTF_8));
            JSONObject entries = root.optJSONObject("entries");
            if (entries == null) return null;
            Map<String, String> map = new HashMap<>();
            Iterator<String> it = entries.keys();
            while (it.hasNext()) {
                String serial = it.next();
                JSONObject info = entries.optJSONObject(serial);
                String st = (info != null) ? info.optString("status", "REVOKED") : "REVOKED";
                String reason = (info != null) ? info.optString("reason", "") : "";
                String norm = serial.trim().toLowerCase(Locale.US);
                String detail = reason.isEmpty() ? st : (st + ":" + reason);
                map.put(norm, detail);
                String stripped = norm.replaceFirst("^0+(?!$)", "");
                if (!stripped.equals(norm)) map.put(stripped, detail);
            }
            return map;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static byte[] httpGetBytesSimple(String urlStr, int timeoutMs) {
        HttpURLConnection conn = null;
        try {
            URL url = new URL(urlStr);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(timeoutMs);
            conn.setReadTimeout(timeoutMs);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("User-Agent", KEYBOX_UA);
            conn.setRequestProperty("Accept", "*/*");
            conn.setRequestProperty("Cache-Control", "no-cache");
            if (conn.getResponseCode() != 200) return null;
            try (InputStream is = conn.getInputStream();
                 ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
                byte[] buf = new byte[8192];
                int total = 0;
                int n;
                while ((n = is.read(buf)) != -1) {
                    baos.write(buf, 0, n);
                    total += n;
                    if (total > 4 * 1024 * 1024) break;
                }
                return baos.toByteArray();
            }
        } catch (Throwable ignored) {
            return null;
        } finally {
            if (conn != null) conn.disconnect();
        }
    }

    private static String sha256HexBytes(byte[] data) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] dig = md.digest(data);
            StringBuilder sb = new StringBuilder(dig.length * 2);
            for (byte b : dig) {
                sb.append(Character.forDigit((b >> 4) & 0xF, 16));
                sb.append(Character.forDigit(b & 0xF, 16));
            }
            return sb.toString();
        } catch (Throwable ignored) {
            return "";
        }
    }

    private String readUriToString(Context context, Uri uri) {
        StringBuilder sb = new StringBuilder();
        try (InputStream is = context.getContentResolver().openInputStream(uri);
             BufferedReader reader = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line).append("\n");
            }
            return sb.toString().trim();
        } catch (Throwable t) {
            try {
                if (uri.getPath() != null) {
                    File f = new File(uri.getPath());
                    if (f.exists() && f.canRead()) {
                        return readFileToString(f);
                    }
                }
            } catch (Throwable ignored) {}
            return null;
        }
    }

    private void restartGmsProcesses() {
        Context context = getContext();
        if (context == null) return;
        try {
            ActivityManager am = (ActivityManager) context.getSystemService(Context.ACTIVITY_SERVICE);
            if (am != null) {
                try {
                    Method m = am.getClass().getMethod("forceStopPackage", String.class);
                    m.invoke(am, "com.google.android.gms");
                    m.invoke(am, "com.android.vending");
                } catch (Throwable ignored) {
                    am.killBackgroundProcesses("com.google.android.gms");
                    am.killBackgroundProcesses("com.android.vending");
                }
            }
        } catch (Throwable ignored) {}
    }

    private void restartConfiguredProcesses() {
        Context context = getContext();
        if (context == null) return;
        try {
            ActivityManager am = (ActivityManager) context.getSystemService(Context.ACTIVITY_SERVICE);
            if (am == null) return;

            List<String> pkgsToKill = new ArrayList<>();
            pkgsToKill.add("com.google.android.gms");
            pkgsToKill.add("com.android.vending");
            pkgsToKill.add("com.google.android.apps.photos");

            JSONObject appConfigs = loadAppConfigs();
            Iterator<String> keys = appConfigs.keys();
            while (keys.hasNext()) {
                String pkg = keys.next().trim();
                if (!pkg.isEmpty()) pkgsToKill.add(pkg);
            }

            for (String pkg : pkgsToKill) {
                try {
                    Method m = am.getClass().getMethod("forceStopPackage", String.class);
                    m.invoke(am, pkg);
                } catch (Throwable ignored) {
                    am.killBackgroundProcesses(pkg);
                }
            }
        } catch (Throwable ignored) {}
    }

    private JSONObject parseJsonOrProp(String content) {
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

    private static void writeStringToFile(File f, String data) {
        try {
            File parent = f.getParentFile();
            if (parent != null && !parent.exists()) parent.mkdirs();
            try (FileWriter fw = new FileWriter(f)) {
                fw.write(data);
            }
            f.setReadable(true, false);
        } catch (Throwable ignored) {}
    }
}
