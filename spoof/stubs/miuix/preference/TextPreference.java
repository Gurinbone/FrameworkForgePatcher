package miuix.preference;

import android.content.Context;
import android.util.AttributeSet;
import androidx.preference.Preference;

public class TextPreference extends Preference {
    public TextPreference(Context context) { super(context); }
    public TextPreference(Context context, AttributeSet attrs) { super(context, attrs); }
    public void setText(String text) {}
    public String getText() { return null; }
}
