package androidx.preference;

import android.content.Context;
import android.util.AttributeSet;

public class DropDownPreference extends Preference {
    public DropDownPreference(Context context, AttributeSet attrs) {
        super(context, attrs);
    }
    public DropDownPreference(Context context) {
        super(context);
    }
    public void setEntries(CharSequence[] entries) {}
    public void setEntryValues(CharSequence[] entryValues) {}
    public void setValue(String value) {}
    public String getValue() { return null; }
    public CharSequence getEntry() { return null; }
}
