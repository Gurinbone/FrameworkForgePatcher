.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$34;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    return-void
.end method


# virtual methods
.method public final onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$34;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    invoke-virtual {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$2$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
