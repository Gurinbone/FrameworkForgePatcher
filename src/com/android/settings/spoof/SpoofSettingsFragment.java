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
import android.os.SystemProperties;
import android.provider.Settings;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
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

import org.json.JSONObject;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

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
    private static final String PROP_APP_PREFIX = "persist.sys.spoof.app.";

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

    private static final String DEFAULT_FP = "google/bluejay_beta/bluejay:CANARY/ZP11.261016.008/16754936:user/release-keys";
    private static final String DEFAULT_MODEL = "Pixel 6a";
    private static final String DEFAULT_MANUF = "Google";
    private static final String DEFAULT_PATCH = "2026-11-05";
    private static final String DEFAULT_SDK = "32";

    private static final String[][] PRESETS = {
        {"none", "Default (No Spoof)"},
        {"pif", "Play Integrity (Pixel 6a)"},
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
            SystemProperties.set(key, val);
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
                    if (SystemProperties.get(PROP_DISABLE_SECURE_WINDOW, "").isEmpty()) {
                        setPropSafe(PROP_DISABLE_SECURE_WINDOW, "true");
                    }
                }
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

        // Hardware Keybox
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
    }

    @Override
    public void onResume() {
        super.onResume();
        syncPreferenceStates();
        updateSummaries();
    }

    private void updateSummaries() {
        if (mSelectPifPref != null) {
            mSelectPifPref.setValue(loadPifValueString());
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
                String m = SystemProperties.get(PROP_SPOOF_MODEL, "");
                return (m.isEmpty() ? DEFAULT_MODEL : m) + " (Custom)";
            }

            File fTmp = new File(PIF_TMP_PATH);
            File fSys = new File(PIF_JSON_PATH);
            File f = fTmp.exists() ? fTmp : (fSys.exists() ? fSys : null);
            if (f != null && f.canRead()) {
                String c = readFileToString(f);
                JSONObject obj = parseJsonOrProp(c);
                if (obj != null && obj.length() > 0) {
                    String model = obj.optString("MODEL", "");
                    if (!model.isEmpty()) return model + " (Custom)";
                }
            }
        } catch (Throwable ignored) {}
        return DEFAULT_MODEL + " (Default)";
    }

    private String loadKeyboxValueString() {
        try {
            File f = new File(KEYBOX_TMP_PATH);
            if (!f.exists() || !f.canRead()) f = new File(KEYBOX_XML_PATH);
            if (f.exists() && f.canRead()) {
                DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
                DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
                Document doc = dBuilder.parse(f);
                doc.getDocumentElement().normalize();

                NodeList certList = doc.getElementsByTagName("Certificate");
                int certCount = certList.getLength();

                String deviceId = "Custom";
                NodeList keyboxList = doc.getElementsByTagName("Keybox");
                if (keyboxList.getLength() > 0) {
                    Element kb = (Element) keyboxList.item(0);
                    String id = kb.getAttribute("DeviceID");
                    if (id != null && !id.isEmpty()) deviceId = id;
                }

                if (certCount > 0) {
                    return deviceId + " (" + certCount + " certs)";
                }
            }
        } catch (Throwable ignored) {}
        return "Device Hardware TEE";
    }

    private void clearCustomPifProfile() {
        Context context = getContext();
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

        restartGmsProcesses();
        updateSummaries();
        Toast.makeText(context, "Reverted to default Pixel 6a profile", Toast.LENGTH_SHORT).show();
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

            // Remove assignments from apps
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
                        changed = true;
                    }
                }
                if (changed) {
                    Settings.Global.putString(context.getContentResolver(), SETTINGS_GLOBAL_APPS_KEY, allApps.toString());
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
            updateSummaries();
        } catch (Throwable ignored) {}
    }

    private String getProfileDisplayName(JSONObject appObj, Map<String, CustomDeviceProfile> customMap) {
        if (appObj == null) return "Default (No Spoof)";
        String mode = appObj.optString("mode", "");
        if ("pif".equalsIgnoreCase(mode)) {
            return "Play Integrity (Pixel 6a)";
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
                    app.assignedProfileName = "Play Integrity (Pixel 6a)";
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

    private void removeKeyboxFile() {
        Context context = getContext();
        new File(KEYBOX_XML_PATH).delete();
        new File(KEYBOX_TMP_PATH).delete();
        restartGmsProcesses();
        updateSummaries();
        Toast.makeText(context, "Custom keybox removed. Using device hardware TEE.", Toast.LENGTH_SHORT).show();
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
                }
                if (!obj.has("DEVICE_INITIAL_SDK_INT") || obj.optString("DEVICE_INITIAL_SDK_INT").isEmpty()) {
                    if ("bluejay".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "32");
                    else if ("panther".equals(dev) || "cheetah".equals(dev) || "lynx".equals(dev) || "felix".equals(dev) || "tangorpro".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "33");
                    else if ("shiba".equals(dev) || "husky".equals(dev) || "akita".equals(dev) || "tokay".equals(dev) || "caiman".equals(dev) || "komodo".equals(dev) || "comet".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "34");
                    else if ("tegu".equals(dev) || "stallion".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "35");
                    else if ("frankel".equals(dev) || "blazer".equals(dev) || "mustang".equals(dev) || "rango".equals(dev)) obj.put("DEVICE_INITIAL_SDK_INT", "36");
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

            String fp = obj.optString("FINGERPRINT", DEFAULT_FP);
            String model = obj.optString("MODEL", DEFAULT_MODEL);
            String manuf = obj.optString("MANUFACTURER", DEFAULT_MANUF);
            String brand = obj.optString("BRAND", "google");
            String device = obj.optString("DEVICE", "bluejay");
            String product = obj.optString("PRODUCT", "bluejay_beta");
            String patch = obj.optString("SECURITY_PATCH", DEFAULT_PATCH);
            String sdk = obj.optString("DEVICE_INITIAL_SDK_INT", DEFAULT_SDK);
            String release = obj.optString("RELEASE", "");
            String id = obj.optString("ID", "");
            String inc = obj.optString("INCREMENTAL", "");
            String type = obj.optString("TYPE", "user");
            String tags = obj.optString("TAGS", "release-keys");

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

            File targetSystem = new File(PIF_JSON_PATH);
            writeStringToFile(targetSystem, obj.toString(2));
            targetSystem.setReadable(true, false);

            File targetTmp = new File(PIF_TMP_PATH);
            writeStringToFile(targetTmp, obj.toString(2));
            targetTmp.setReadable(true, false);

            restartGmsProcesses();
            updateSummaries();

            Toast.makeText(context, "Profile loaded: " + model, Toast.LENGTH_SHORT).show();

        } catch (Throwable t) {
            Toast.makeText(context, "Failed saving profile: " + t.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    private void saveKeyboxContent(String xmlContent) {
        Context context = getContext();
        try {
            DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
            DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
            Document doc = dBuilder.parse(new ByteArrayInputStream(xmlContent.getBytes(StandardCharsets.UTF_8)));
            doc.getDocumentElement().normalize();

            NodeList certs = doc.getElementsByTagName("Certificate");
            if (certs.getLength() == 0) {
                Toast.makeText(context, "No <Certificate> elements found in XML", Toast.LENGTH_LONG).show();
                return;
            }

            File targetSystem = new File(KEYBOX_XML_PATH);
            writeStringToFile(targetSystem, xmlContent);
            targetSystem.setReadable(true, false);

            File targetTmp = new File(KEYBOX_TMP_PATH);
            writeStringToFile(targetTmp, xmlContent);
            targetTmp.setReadable(true, false);

            restartGmsProcesses();
            updateSummaries();
            Toast.makeText(context, "Keybox imported (" + certs.getLength() + " certs)", Toast.LENGTH_SHORT).show();

        } catch (Throwable t) {
            Toast.makeText(context, "Failed parsing keybox XML: " + t.getMessage(), Toast.LENGTH_LONG).show();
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
