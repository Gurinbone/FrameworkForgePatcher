.class public Lcom/android/settings/notiffix/NotifFixSettingsFragment;
.super Lcom/android/settings/MiuiSettingsPreferenceFragment;
.source "NotifFixSettingsFragment.java"


# static fields
.field private static final PROP_BYPASS_BG:Ljava/lang/String; = "persist.sys.notiffix.bypass_bg"

.field private static final PROP_ENABLE:Ljava/lang/String; = "persist.sys.notiffix.enable"

.field private static final PROP_KEEP_GMS:Ljava/lang/String; = "persist.sys.notiffix.keep_gms"

.field private static final PROP_SWIPE_PROTECT:Ljava/lang/String; = "persist.sys.notiffix.swipe_protect"


# instance fields
.field private mApplyNowPref:Landroidx/preference/Preference;

.field private mBypassBgPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mKeepGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mStatusPref:Landroidx/preference/Preference;

.field private mSwipeProtectPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/android/settings/MiuiSettingsPreferenceFragment;-><init>()V

    return-void
.end method

.method private applyLiveGreezeState(Landroid/content/Context;Z)Ljava/lang/String;
    .locals 7

    .line 137
    :try_start_0
    const-string v0, "greezer"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 138
    if-nez v0, :cond_0

    .line 139
    const-string p1, "Greeze service unavailable"

    return-object p1

    .line 141
    :cond_0
    const-string v1, "miui.greeze.IGreezeManager$Stub"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 142
    const-string v2, "asInterface"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/os/IBinder;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 143
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 144
    if-nez v0, :cond_1

    .line 145
    const-string p1, "Failed to attach IGreezeManager"

    return-object p1

    .line 147
    :cond_1
    const-string v1, "miui.greeze.IGreezeManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 148
    if-eqz p2, :cond_2

    .line 150
    :try_start_1
    const-string p2, "updateGmsNetStatus"

    new-array v2, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v6

    invoke-virtual {v1, p2, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 151
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 152
    :catchall_0
    move-exception p2

    :goto_0
    nop

    .line 154
    :try_start_2
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string p2, "com.google.android.gms"

    invoke-virtual {p1, p2, v6}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result p1

    .line 155
    const-string p2, "thawUids"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Class;

    const-class v4, [I

    aput-object v4, v2, v6

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-virtual {v1, p2, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 156
    filled-new-array {p1}, [I

    move-result-object p1

    const/16 v1, 0x3e8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "notiffix_wake"

    filled-new-array {p1, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 157
    :catchall_1
    move-exception p1

    :goto_1
    nop

    .line 158
    :try_start_3
    const-string p1, "Cleared GMS freeze & woke Play Services"

    return-object p1

    .line 160
    :cond_2
    const-string p1, "Updated Greeze state to stock mode"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return-object p1

    .line 161
    :catchall_2
    move-exception p1

    .line 162
    const-string p1, "Applied flags (reboot for full Greeze reload)"

    return-object p1
.end method

.method private bindSubSwitch(Landroid/content/Context;Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 93
    if-nez p2, :cond_0

    .line 94
    return-void

    .line 96
    :cond_0
    const/4 v0, 0x1

    invoke-static {p3, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 97
    new-instance v0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;

    invoke-direct {v0, p0, p3, p1, p4}, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;-><init>(Lcom/android/settings/notiffix/NotifFixSettingsFragment;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 108
    return-void
.end method

.method private static setPropSafe(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 168
    :try_start_0
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 170
    :goto_1
    return-void
.end method

.method private updateStatusSummary()V
    .locals 9

    .line 117
    iget-object v0, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mStatusPref:Landroidx/preference/Preference;

    if-nez v0, :cond_0

    .line 118
    return-void

    .line 120
    :cond_0
    const-string v0, "persist.sys.notiffix.enable"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 121
    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const-string v3, "persist.sys.notiffix.keep_gms"

    invoke-static {v3, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    .line 122
    :goto_0
    if-eqz v0, :cond_2

    const-string v4, "persist.sys.notiffix.bypass_bg"

    invoke-static {v4, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v1

    goto :goto_1

    :cond_2
    move v4, v2

    .line 123
    :goto_1
    if-eqz v0, :cond_3

    const-string v5, "persist.sys.notiffix.swipe_protect"

    invoke-static {v5, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    move v1, v2

    .line 124
    :goto_2
    const-string v2, "ro.miui.build.region"

    const-string v5, "cn"

    invoke-static {v2, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 125
    const-string v5, "ro.product.mod_device"

    const-string v6, "unknown"

    invoke-static {v5, v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 126
    iget-object v6, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mStatusPref:Landroidx/preference/Preference;

    .line 127
    const-string v7, "ON"

    const-string v8, "OFF"

    if-eqz v0, :cond_4

    move-object v0, v7

    goto :goto_3

    :cond_4
    move-object v0, v8

    .line 128
    :goto_3
    if-eqz v3, :cond_5

    const-string v3, "Unfrozen"

    goto :goto_4

    :cond_5
    const-string v3, "Stock"

    .line 129
    :goto_4
    if-eqz v4, :cond_6

    const-string v4, "Global"

    goto :goto_5

    :cond_6
    const-string v4, "CN Stock"

    .line 130
    :goto_5
    if-eqz v1, :cond_7

    goto :goto_6

    :cond_7
    move-object v7, v8

    :goto_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Active: "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | GMS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | BG Policy: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | Swipe Keep: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nUI Region stays: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 126
    invoke-virtual {v6, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 133
    return-void
.end method

.method private updateSubStates(Z)V
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mKeepGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mKeepGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    invoke-virtual {v0, p1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setEnabled(Z)V

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mBypassBgPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mBypassBgPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    invoke-virtual {v0, p1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setEnabled(Z)V

    .line 113
    :cond_1
    iget-object v0, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mSwipeProtectPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mSwipeProtectPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    invoke-virtual {v0, p1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setEnabled(Z)V

    .line 114
    :cond_2
    return-void
.end method


# virtual methods
.method synthetic lambda$bindSubSwitch$2$com-android-settings-notiffix-NotifFixSettingsFragment(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 98
    check-cast p5, Ljava/lang/Boolean;

    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    .line 99
    if-eqz p4, :cond_0

    const-string p5, "true"

    goto :goto_0

    :cond_0
    const-string p5, "false"

    :goto_0
    invoke-static {p1, p5}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    const-string p5, "persist.sys.notiffix.keep_gms"

    invoke-virtual {p5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p5, 0x0

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 101
    if-eqz p4, :cond_1

    const-string p1, "persist.sys.notiffix.enable"

    invoke-static {p1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_1

    :cond_1
    move p1, p5

    .line 102
    :goto_1
    invoke-direct {p0, p2, p1}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->applyLiveGreezeState(Landroid/content/Context;Z)Ljava/lang/String;

    .line 104
    :cond_2
    invoke-direct {p0}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->updateStatusSummary()V

    .line 105
    if-eqz p4, :cond_3

    const-string p1, "On"

    goto :goto_2

    :cond_3
    const-string p1, "Off"

    :goto_2
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, ": "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, p5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 106
    return v0
.end method

.method synthetic lambda$onCreate$0$com-android-settings-notiffix-NotifFixSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 3

    .line 58
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 59
    if-eqz p2, :cond_0

    const-string p3, "true"

    goto :goto_0

    :cond_0
    const-string p3, "false"

    :goto_0
    const-string v0, "persist.sys.notiffix.enable"

    invoke-static {v0, p3}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-direct {p0, p2}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->updateSubStates(Z)V

    .line 61
    const/4 p3, 0x0

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    const-string v1, "persist.sys.notiffix.keep_gms"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v0

    goto :goto_1

    :cond_1
    move v1, p3

    :goto_1
    invoke-direct {p0, p1, v1}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->applyLiveGreezeState(Landroid/content/Context;Z)Ljava/lang/String;

    .line 62
    invoke-direct {p0}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->updateStatusSummary()V

    .line 63
    nop

    .line 65
    if-eqz p2, :cond_2

    const-string p2, "enabled"

    goto :goto_2

    :cond_2
    const-string p2, "disabled"

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CN Notification Fix "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " (reboot for full Greeze policy switch)"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 63
    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 67
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 68
    return v0
.end method

.method synthetic lambda$onCreate$1$com-android-settings-notiffix-NotifFixSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;)Z
    .locals 2

    .line 78
    const-string p2, "persist.sys.notiffix.enable"

    const/4 v0, 0x1

    invoke-static {p2, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 79
    const-string p2, "persist.sys.notiffix.keep_gms"

    invoke-static {p2, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    move p2, v1

    .line 80
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->applyLiveGreezeState(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p2

    .line 81
    invoke-direct {p0}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->updateStatusSummary()V

    .line 82
    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 83
    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 37
    invoke-super {p0, p1}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-virtual {p0}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 39
    if-nez p1, :cond_0

    .line 40
    return-void

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "xml"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "cn_notif_fix_settings"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 44
    if-eqz v0, :cond_1

    .line 45
    invoke-virtual {p0, v0}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->addPreferencesFromResource(I)V

    .line 48
    :cond_1
    const-string v0, "persist.sys.notiffix.enable"

    invoke-virtual {p0, v0}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 49
    const-string v1, "persist.sys.notiffix.keep_gms"

    invoke-virtual {p0, v1}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v2, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mKeepGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 50
    const-string v2, "persist.sys.notiffix.bypass_bg"

    invoke-virtual {p0, v2}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v3, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mBypassBgPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 51
    const-string v3, "persist.sys.notiffix.swipe_protect"

    invoke-virtual {p0, v3}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    check-cast v4, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v4, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mSwipeProtectPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 52
    const-string v4, "notiffix_apply_now"

    invoke-virtual {p0, v4}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    iput-object v4, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mApplyNowPref:Landroidx/preference/Preference;

    .line 53
    const-string v4, "notiffix_status"

    invoke-virtual {p0, v4}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    iput-object v4, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mStatusPref:Landroidx/preference/Preference;

    .line 55
    iget-object v4, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    .line 56
    iget-object v4, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    invoke-static {v0, v5}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v4, v6}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 57
    iget-object v4, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v6, Lcom/android/settings/notiffix/NotifFixSettingsFragment$1;

    invoke-direct {v6, p0, p1}, Lcom/android/settings/notiffix/NotifFixSettingsFragment$1;-><init>(Lcom/android/settings/notiffix/NotifFixSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 72
    :cond_2
    iget-object v4, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mKeepGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const-string v6, "GMS / FCM keep-alive"

    invoke-direct {p0, p1, v4, v1, v6}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->bindSubSwitch(Landroid/content/Context;Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    iget-object v1, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mBypassBgPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const-string v4, "Global background push policy"

    invoke-direct {p0, p1, v1, v2, v4}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->bindSubSwitch(Landroid/content/Context;Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    iget-object v1, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mSwipeProtectPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const-string v2, "Recents swipe push protection"

    invoke-direct {p0, p1, v1, v3, v2}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->bindSubSwitch(Landroid/content/Context;Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    iget-object v1, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mApplyNowPref:Landroidx/preference/Preference;

    if-eqz v1, :cond_3

    .line 77
    iget-object v1, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->mApplyNowPref:Landroidx/preference/Preference;

    new-instance v2, Lcom/android/settings/notiffix/NotifFixSettingsFragment$2;

    invoke-direct {v2, p0, p1}, Lcom/android/settings/notiffix/NotifFixSettingsFragment$2;-><init>(Lcom/android/settings/notiffix/NotifFixSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 87
    :cond_3
    invoke-static {v0, v5}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 88
    invoke-direct {p0, p1}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->updateSubStates(Z)V

    .line 89
    invoke-direct {p0}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->updateStatusSummary()V

    .line 90
    return-void
.end method
