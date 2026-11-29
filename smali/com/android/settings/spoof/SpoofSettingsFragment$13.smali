.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$showProfileChooserDialog$20"
    proto = "(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$13;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$13;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$13;->f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$13;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$13;->f$0:Ljava/util/List;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$13;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$13;->f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$13;->f$3:Ljava/lang/Runnable;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showProfileChooserDialog$20(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method
