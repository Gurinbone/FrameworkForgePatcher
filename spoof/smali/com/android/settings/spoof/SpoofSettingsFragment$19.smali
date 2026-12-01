.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

.field public final synthetic f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;->f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;->f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    invoke-virtual {v0, v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showProfileChooserDialog$24$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method
