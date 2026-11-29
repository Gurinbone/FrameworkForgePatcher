.class Lcom/android/settings/spoof/SpoofSettingsFragment$2;
.super Landroid/widget/BaseAdapter;
.source "SpoofSettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/spoof/SpoofSettingsFragment;->showAppManagerDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$displayedApps:Ljava/util/List;

.field final synthetic val$pad:I


# direct methods
.method constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Landroid/content/Context;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 680
    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->this$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    iput p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 683
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 688
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 693
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    .line 703
    const p3, -0x777778

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-nez p2, :cond_0

    .line 704
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {p2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 705
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 706
    const/16 v3, 0x10

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 707
    iget v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    div-int/2addr v3, v2

    iget v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    div-int/2addr v4, v2

    iget v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    div-int/2addr v5, v2

    iget v6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    div-int/2addr v6, v2

    invoke-virtual {p2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 709
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 710
    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->this$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    invoke-virtual {v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x42280000    # 42.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 711
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 712
    iget v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    invoke-virtual {v5, v1, v1, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 713
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 715
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 716
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 717
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 719
    new-instance v1, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 720
    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v1, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 721
    const/4 v5, 0x0

    invoke-virtual {v1, v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 723
    new-instance v0, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v0, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 724
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v0, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 725
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 727
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 728
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 730
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 731
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 733
    filled-new-array {v3, v1, v0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 734
    goto :goto_0

    .line 735
    :cond_0
    check-cast p2, Landroid/widget/LinearLayout;

    .line 736
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Object;

    .line 737
    aget-object v1, v3, v1

    check-cast v1, Landroid/widget/ImageView;

    .line 738
    aget-object v0, v3, v0

    check-cast v0, Landroid/widget/TextView;

    .line 739
    aget-object v2, v3, v2

    check-cast v2, Landroid/widget/TextView;

    move-object v3, v1

    move-object v1, v0

    move-object v0, v2

    .line 742
    :goto_0
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    .line 743
    iget-object v2, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 744
    iget-object v2, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 746
    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    const-string v2, "Default"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    .line 747
    if-nez v1, :cond_1

    .line 748
    iget-object p3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " \u2022 "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 749
    const-string p1, "#007AFF"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 751
    :cond_1
    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 752
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 755
    :goto_1
    return-object p2
.end method
