package com.android.settings;

import androidx.preference.PreferenceFragmentCompat;
import android.os.Bundle;

public abstract class SettingsPreferenceFragment extends PreferenceFragmentCompat {
    public abstract int getMetricsCategory();
    public void addPreferencesFromResource(int preferencesResId) {}
    @Override
    public void onCreatePreferences(Bundle savedInstanceState, String rootKey) {}
}
