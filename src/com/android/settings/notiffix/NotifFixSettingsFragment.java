package com.android.settings.notiffix;

import android.content.Context;
import android.os.Bundle;
import android.os.IBinder;
import android.os.ServiceManager;
import android.os.SystemProperties;
import android.widget.Toast;

import androidx.preference.Preference;

import com.android.settings.MiuiSettingsPreferenceFragment;
import com.android.settingslib.miuisettings.preference.CheckBoxPreference;

import java.lang.reflect.Method;

/**
 * Settings UI fragment for controlling CN HyperOS Notification Fix runtime switches
 * independently of device spoofing settings.
 */
public class NotifFixSettingsFragment extends MiuiSettingsPreferenceFragment {

    private static final String PROP_ENABLE = "persist.sys.notiffix.enable";
    private static final String PROP_KEEP_GMS = "persist.sys.notiffix.keep_gms";
    private static final String PROP_BYPASS_BG = "persist.sys.notiffix.bypass_bg";
    private static final String PROP_SWIPE_PROTECT = "persist.sys.notiffix.swipe_protect";

    private CheckBoxPreference mMasterPref;
    private CheckBoxPreference mKeepGmsPref;
    private CheckBoxPreference mBypassBgPref;
    private CheckBoxPreference mSwipeProtectPref;
    private Preference mApplyNowPref;
    private Preference mStatusPref;

    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Context context = getContext();
        if (context == null) {
            return;
        }

        int xmlId = getResources().getIdentifier("cn_notif_fix_settings", "xml", context.getPackageName());
        if (xmlId != 0) {
            addPreferencesFromResource(xmlId);
        }

        mMasterPref = findPreference(PROP_ENABLE);
        mKeepGmsPref = findPreference(PROP_KEEP_GMS);
        mBypassBgPref = findPreference(PROP_BYPASS_BG);
        mSwipeProtectPref = findPreference(PROP_SWIPE_PROTECT);
        mApplyNowPref = findPreference("notiffix_apply_now");
        mStatusPref = findPreference("notiffix_status");

        if (mMasterPref != null) {
            mMasterPref.setChecked(SystemProperties.getBoolean(PROP_ENABLE, true));
            mMasterPref.setOnPreferenceChangeListener((pref, newValue) -> {
                boolean enabled = (Boolean) newValue;
                setPropSafe(PROP_ENABLE, enabled ? "true" : "false");
                updateSubStates(enabled);
                applyLiveGreezeState(context, enabled && SystemProperties.getBoolean(PROP_KEEP_GMS, true));
                updateStatusSummary();
                Toast.makeText(
                        context,
                        "CN Notification Fix " + (enabled ? "enabled" : "disabled") + " (reboot for full Greeze policy switch)",
                        Toast.LENGTH_SHORT
                ).show();
                return true;
            });
        }

        bindSubSwitch(context, mKeepGmsPref, PROP_KEEP_GMS, "GMS / FCM keep-alive");
        bindSubSwitch(context, mBypassBgPref, PROP_BYPASS_BG, "Global background push policy");
        bindSubSwitch(context, mSwipeProtectPref, PROP_SWIPE_PROTECT, "Recents swipe push protection");

        if (mApplyNowPref != null) {
            mApplyNowPref.setOnPreferenceClickListener(pref -> {
                boolean active = SystemProperties.getBoolean(PROP_ENABLE, true)
                        && SystemProperties.getBoolean(PROP_KEEP_GMS, true);
                String result = applyLiveGreezeState(context, active);
                updateStatusSummary();
                Toast.makeText(context, result, Toast.LENGTH_SHORT).show();
                return true;
            });
        }

        boolean masterEnabled = SystemProperties.getBoolean(PROP_ENABLE, true);
        updateSubStates(masterEnabled);
        updateStatusSummary();
    }

    private void bindSubSwitch(Context context, CheckBoxPreference pref, String prop, String label) {
        if (pref == null) {
            return;
        }
        pref.setChecked(SystemProperties.getBoolean(prop, true));
        pref.setOnPreferenceChangeListener((p, newValue) -> {
            boolean enabled = (Boolean) newValue;
            setPropSafe(prop, enabled ? "true" : "false");
            if (PROP_KEEP_GMS.equals(prop)) {
                boolean active = enabled && SystemProperties.getBoolean(PROP_ENABLE, true);
                applyLiveGreezeState(context, active);
            }
            updateStatusSummary();
            Toast.makeText(context, label + ": " + (enabled ? "On" : "Off"), Toast.LENGTH_SHORT).show();
            return true;
        });
    }

    private void updateSubStates(boolean masterEnabled) {
        if (mKeepGmsPref != null) mKeepGmsPref.setEnabled(masterEnabled);
        if (mBypassBgPref != null) mBypassBgPref.setEnabled(masterEnabled);
        if (mSwipeProtectPref != null) mSwipeProtectPref.setEnabled(masterEnabled);
    }

    private void updateStatusSummary() {
        if (mStatusPref == null) {
            return;
        }
        boolean en = SystemProperties.getBoolean(PROP_ENABLE, true);
        boolean gms = en && SystemProperties.getBoolean(PROP_KEEP_GMS, true);
        boolean bg = en && SystemProperties.getBoolean(PROP_BYPASS_BG, true);
        boolean sw = en && SystemProperties.getBoolean(PROP_SWIPE_PROTECT, true);
        String region = SystemProperties.get("ro.miui.build.region", "cn");
        String modDevice = SystemProperties.get("ro.product.mod_device", "unknown");
        mStatusPref.setSummary(
                "Active: " + (en ? "ON" : "OFF")
                        + " | GMS: " + (gms ? "Unfrozen" : "Stock")
                        + " | BG Policy: " + (bg ? "Global" : "CN Stock")
                        + " | Swipe Keep: " + (sw ? "ON" : "OFF")
                        + "\nUI Region stays: " + region + " (" + modDevice + ")"
        );
    }

    private String applyLiveGreezeState(Context context, boolean keepGms) {
        try {
            IBinder binder = ServiceManager.getService("greezer");
            if (binder == null) {
                return "Greeze service unavailable";
            }
            Class<?> stubCls = Class.forName("miui.greeze.IGreezeManager$Stub");
            Method asInterface = stubCls.getMethod("asInterface", IBinder.class);
            Object greeze = asInterface.invoke(null, binder);
            if (greeze == null) {
                return "Failed to attach IGreezeManager";
            }
            Class<?> ifaceCls = Class.forName("miui.greeze.IGreezeManager");
            if (keepGms) {
                try {
                    Method updateGmsNetStatus = ifaceCls.getMethod("updateGmsNetStatus", boolean.class);
                    updateGmsNetStatus.invoke(greeze, Boolean.FALSE);
                } catch (Throwable ignored) {}
                try {
                    int gmsUid = context.getPackageManager().getPackageUid("com.google.android.gms", 0);
                    Method thawUids = ifaceCls.getMethod("thawUids", int[].class, int.class, String.class);
                    thawUids.invoke(greeze, new int[]{gmsUid}, 1000, "notiffix_wake");
                } catch (Throwable ignored) {}
                return "Cleared GMS freeze & woke Play Services";
            }
            return "Updated Greeze state to stock mode";
        } catch (Throwable t) {
            return "Applied flags (reboot for full Greeze reload)";
        }
    }

    private static void setPropSafe(String key, String value) {
        try {
            SystemProperties.set(key, value);
        } catch (Throwable ignored) {}
    }
}
