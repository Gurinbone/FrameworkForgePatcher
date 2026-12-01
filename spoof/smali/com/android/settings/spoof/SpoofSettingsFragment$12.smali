.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

.field public final synthetic f$4:Landroid/os/Handler;

.field public final synthetic f$5:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;ZLjava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/os/Handler;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-boolean p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$1:Z

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$3:Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

    iput-object p5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$4:Landroid/os/Handler;

    iput-object p6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$5:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-boolean v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$1:Z

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$3:Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$4:Landroid/os/Handler;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$12;->f$5:Landroid/content/Context;

    invoke-virtual/range {v0 .. v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$applySelectedFetchedDevice$38$com-android-settings-spoof-SpoofSettingsFragment(ZLjava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/os/Handler;Landroid/content/Context;)V

    return-void
.end method
