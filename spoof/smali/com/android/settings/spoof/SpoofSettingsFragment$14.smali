.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Landroid/os/Handler;

.field public final synthetic f$4:Ljava/util/List;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$3:Landroid/os/Handler;

    iput-object p5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$4:Ljava/util/List;

    iput-object p6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$2:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$3:Landroid/os/Handler;

    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$4:Ljava/util/List;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;->f$5:Ljava/lang/String;

    move-object v6, p1

    move v7, p2

    invoke-virtual/range {v0 .. v7}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$fetchLatestPixelBetaPif$33$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
