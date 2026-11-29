.class public final synthetic Lcom/android/settings/notiffix/NotifFixSettingsFragment$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/notiffix/NotifFixSettingsFragment;"
    method = "lambda$onCreate$0"
    proto = "(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/android/settings/notiffix/NotifFixSettingsFragment;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/notiffix/NotifFixSettingsFragment;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$1;->f$0:Lcom/android/settings/notiffix/NotifFixSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$1;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$1;->f$0:Lcom/android/settings/notiffix/NotifFixSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/notiffix/NotifFixSettingsFragment$1;->f$1:Landroid/content/Context;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/settings/notiffix/NotifFixSettingsFragment;->lambda$onCreate$0$com-android-settings-notiffix-NotifFixSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
