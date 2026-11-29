package androidx.preference;

import android.content.Context;

public abstract class PreferenceGroup extends Preference {
    public PreferenceGroup(Context context) { super(context); }
    public boolean addPreference(Preference preference) { return true; }
    public boolean removePreference(Preference preference) { return true; }
    public void removeAll() {}
    public int getPreferenceCount() { return 0; }
    public Preference getPreference(int index) { return null; }
}
