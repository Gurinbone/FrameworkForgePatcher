.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Ljava/lang/String;

.field public final synthetic f$8:Landroid/os/Handler;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$2:Ljava/util/List;

    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$3:Landroid/content/Context;

    iput-object p5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$7:Ljava/lang/String;

    iput-object p9, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$8:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$2:Ljava/util/List;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$3:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$6:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$7:Ljava/lang/String;

    iget-object v8, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;->f$8:Landroid/os/Handler;

    invoke-virtual/range {v0 .. v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$fetchLatestPixelBetaPif$34$com-android-settings-spoof-SpoofSettingsFragment(Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V

    return-void
.end method
