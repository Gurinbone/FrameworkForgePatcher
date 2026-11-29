.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$showCustomProfilesManagerDialog$23"
    proto = "(Ljava/util/List;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$17;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$17;->f$0:Ljava/util/List;

    invoke-static {v0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfilesManagerDialog$23(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
