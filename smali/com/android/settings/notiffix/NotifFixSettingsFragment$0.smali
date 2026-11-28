.class public final synthetic Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/notiffix/NotifFixSettingsFragment;"
    method = "lambda$bindSubSwitch$2"
    proto = "(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Landroidx/preference/Preference;Ljava/lang/Object;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/android/settings/notiffix/NotifFixSettingsFragment;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/notiffix/NotifFixSettingsFragment;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;->f$0:Lcom/android/settings/notiffix/NotifFixSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;->f$0:Lcom/android/settings/notiffix/NotifFixSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;->f$2:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$0;->f$3:Ljava/lang/String;

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->lambda$bindSubSwitch$2$com-android-settings-notiffix-NotifFixSettingsFragment(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
