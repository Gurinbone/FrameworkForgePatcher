.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$showCustomProfileActionsDialog$23"
    proto = "(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->$r8$lambda$UYQ64PxvCHrG9-Awywz7zbfbOFI(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method
