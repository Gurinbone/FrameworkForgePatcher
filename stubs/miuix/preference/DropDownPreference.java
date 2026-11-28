package miuix.preference;

import android.content.Context;
import android.util.AttributeSet;
import androidx.preference.Preference;

public class DropDownPreference extends Preference {
    public DropDownPreference(Context context) { super(context); }
    public DropDownPreference(Context context, AttributeSet attrs) { super(context, attrs); }
    public void setEntries(CharSequence[] entries) {}
    public void setEntryValues(CharSequence[] values) {}
    public void setValue(String value) {}
    public String getValue() { return null; }
    public CharSequence[] getEntries() { return null; }
    public CharSequence[] getEntryValues() { return null; }
}
