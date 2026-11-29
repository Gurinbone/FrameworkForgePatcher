package androidx.preference;

import android.content.Context;

public class TwoStatePreference extends Preference {
    public TwoStatePreference(Context context) { super(context); }
    public TwoStatePreference(Context context, android.util.AttributeSet attrs) { super(context); }
    public void setChecked(boolean checked) {}
    public boolean isChecked() { return false; }
}
