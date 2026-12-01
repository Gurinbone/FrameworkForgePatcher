.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$25;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$25;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfilesManagerDialog$27$com-android-settings-spoof-SpoofSettingsFragment()V

    return-void
.end method
