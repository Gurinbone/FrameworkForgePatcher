package com.android.settingslib.miuisettings.preference;

import android.content.Context;
import android.util.AttributeSet;

public class Preference extends androidx.preference.Preference {
    public Preference(Context context) { super(context); }
    public Preference(Context context, AttributeSet attrs) { super(context, attrs); }
    public void setShowRightArrow(boolean show) {}
}
