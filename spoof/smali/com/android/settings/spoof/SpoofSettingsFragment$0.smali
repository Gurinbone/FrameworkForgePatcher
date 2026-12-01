.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$2:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$verifyKeyboxCrlAsync$39$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
