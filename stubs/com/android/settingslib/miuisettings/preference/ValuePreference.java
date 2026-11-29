package com.android.settingslib.miuisettings.preference;

import android.content.Context;
import android.util.AttributeSet;
import miuix.preference.TextPreference;

public class ValuePreference extends TextPreference {
    public ValuePreference(Context context) { super(context); }
    public ValuePreference(Context context, AttributeSet attrs) { super(context, attrs); }
    public void setValue(String value) {}
    public void setValue(int resId) {}
    public CharSequence getValue() { return null; }
    public void setShowRightArrow(boolean show) {}
}
