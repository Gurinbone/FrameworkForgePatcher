package androidx.preference;

import android.content.Context;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;

public abstract class PreferenceFragmentCompat {
    public Context getContext() { return null; }
    // NOTE: AndroidX Fragment.getActivity() returns androidx.fragment.app.FragmentActivity, NOT android.app.Activity.
    // Do NOT declare Activity getActivity() here; use Handler(Looper.getMainLooper()) for UI-thread dispatch.
    public Resources getResources() { return null; }
    public View getView() { return null; }
    public PreferenceManager getPreferenceManager() { return new PreferenceManager(); }
    public PreferenceScreen getPreferenceScreen() { return null; }
    public void setPreferenceScreen(PreferenceScreen preferenceScreen) {}
    public abstract void onCreatePreferences(Bundle savedInstanceState, String rootKey);

    public void onCreate(Bundle savedInstanceState) {}
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) { return null; }
    public void onViewCreated(View view, Bundle savedInstanceState) {}
    public void onStart() {}
    public void onResume() {}
    public void setPreferencesFromResource(int preferencesResId, String key) {}
    public <T extends Preference> T findPreference(CharSequence key) { return null; }
    public void startActivityForResult(android.content.Intent intent, int requestCode) {}
    public void onActivityResult(int requestCode, int resultCode, android.content.Intent data) {}
    public RecyclerView onCreateRecyclerView(LayoutInflater inflater, ViewGroup parent, Bundle savedInstanceState) { return null; }
    public RecyclerView getListView() { return null; }
}
