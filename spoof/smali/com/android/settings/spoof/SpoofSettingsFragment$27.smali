.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$27;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$27;->f$0:Ljava/util/List;

    invoke-static {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfilesManagerDialog$29(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
