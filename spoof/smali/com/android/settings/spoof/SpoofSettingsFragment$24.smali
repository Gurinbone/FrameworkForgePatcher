.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lorg/json/JSONObject;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$3:Landroid/content/Context;

    iput-object p5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$3:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$4:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$applySelectedFetchedDevice$38$com-android-settings-spoof-SpoofSettingsFragment(Lorg/json/JSONObject;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
