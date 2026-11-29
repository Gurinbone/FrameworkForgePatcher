.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$showAppManagerDialog$13"
    proto = "(Landroid/widget/BaseAdapter;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/widget/BaseAdapter;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/BaseAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$8;->f$0:Landroid/widget/BaseAdapter;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$8;->f$0:Landroid/widget/BaseAdapter;

    invoke-static {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showAppManagerDialog$13(Landroid/widget/BaseAdapter;)V

    return-void
.end method
