.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Landroid/os/Handler;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/os/Handler;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$1:Landroid/os/Handler;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$1:Landroid/os/Handler;

    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$2:Landroid/content/Context;

    invoke-virtual {v0, v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$fetchAlwaysStrongKeyboxLegacy$47$com-android-settings-spoof-SpoofSettingsFragment(Landroid/os/Handler;Landroid/content/Context;)V

    return-void
.end method
