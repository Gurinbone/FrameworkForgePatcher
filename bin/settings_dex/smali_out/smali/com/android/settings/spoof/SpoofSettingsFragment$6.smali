.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$showAppManagerDialog$14"
    proto = "(Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Landroid/widget/BaseAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$6;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$6;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$6;->f$2:Ljava/util/List;

    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$6;->f$3:Landroid/widget/BaseAdapter;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$6;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$6;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$6;->f$2:Ljava/util/List;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$6;->f$3:Landroid/widget/BaseAdapter;

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-wide v7, p4

    invoke-static/range {v0 .. v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->$r8$lambda$csqJPjE2wZOM8URi5wznFOk19mc(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
