package androidx.preference;

import android.content.Context;

public class Preference {
    public interface OnPreferenceChangeListener {
        boolean onPreferenceChange(Preference preference, Object newValue);
    }
    public interface OnPreferenceClickListener {
        boolean onPreferenceClick(Preference preference);
    }
    public Preference(Context context) {}
    public Preference(Context context, android.util.AttributeSet attrs) {}
    public void setKey(String key) {}
    public String getKey() { return ""; }
    public void setTitle(CharSequence title) {}
    public void setSummary(CharSequence summary) {}
    public void setDefaultValue(Object defaultValue) {}
    public void setFragment(String fragment) {}
    public void setIcon(android.graphics.drawable.Drawable icon) {}
    public void setDependency(String dependencyKey) {}
    public void setSelectable(boolean selectable) {}
    public void setVisible(boolean visible) {}
    public boolean isVisible() { return true; }
    public void setEnabled(boolean enabled) {}
    public boolean isEnabled() { return true; }
    public void setOnPreferenceChangeListener(OnPreferenceChangeListener listener) {}
    public void setOnPreferenceClickListener(OnPreferenceClickListener listener) {}
}
