.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$showEditCustomProfileDialog$25"
    proto = "(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Landroid/widget/EditText;

.field public final synthetic f$5:Landroid/widget/EditText;

.field public final synthetic f$6:Landroid/widget/EditText;

.field public final synthetic f$7:Landroid/content/Context;

.field public final synthetic f$8:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$4:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$5:Landroid/widget/EditText;

    iput-object p7, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$6:Landroid/widget/EditText;

    iput-object p8, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$7:Landroid/content/Context;

    iput-object p9, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$8:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 11

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$3:Landroid/widget/EditText;

    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$4:Landroid/widget/EditText;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$5:Landroid/widget/EditText;

    iget-object v6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$6:Landroid/widget/EditText;

    iget-object v7, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$7:Landroid/content/Context;

    iget-object v8, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;->f$8:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    move-object v9, p1

    move v10, p2

    invoke-static/range {v0 .. v10}, Lcom/android/settings/spoof/SpoofSettingsFragment;->$r8$lambda$xAxYdy56VdfKhflxX5Jcnn9VJOs(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V

    return-void
.end method
