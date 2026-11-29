package androidx.preference;

import android.content.Context;

public class Preference {
    public interface OnPreferenceChangeListener {
        boolean onPreferenceChange(Preference preference, Object newValue);
    }

    public interface OnPreferenceClickListener {
        boolean onPreferenceClick(Preference preference);
    }

    public Context getContext() { return null; }
    public void setSummary(CharSequence summary) {}
    public void setEnabled(boolean enabled) {}
    public void setOnPreferenceChangeListener(OnPreferenceChangeListener listener) {}
    public void setOnPreferenceClickListener(OnPreferenceClickListener listener) {}
}
