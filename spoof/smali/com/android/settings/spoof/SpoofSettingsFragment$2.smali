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

    .line 736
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

    .line 739
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 744
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 749
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    .line 759
    const p3, -0x777778

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-nez p2, :cond_0

    .line 760
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {p2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 761
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 762
    const/16 v3, 0x10

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 763
    iget v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    div-int/2addr v3, v2

    iget v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    div-int/2addr v4, v2

    iget v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    div-int/2addr v5, v2

    iget v6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    div-int/2addr v6, v2

    invoke-virtual {p2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 765
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 766
    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->this$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    invoke-virtual {v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x42280000    # 42.0f

    mul-float v4, v4, v5

    float-to-int v4, v4

    .line 767
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 768
    iget v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    invoke-virtual {v5, v1, v1, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 769
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 771
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 772
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 773
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 775
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 776
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v5, v2, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 777
    const/4 v6, 0x0

    invoke-virtual {v5, v6, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 779
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 780
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v6, v2, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 781
    invoke-virtual {v6, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 783
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 784
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 786
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 787
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 789
    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v1

    aput-object v5, v4, v0

    aput-object v6, v4, v2

    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 790
    goto :goto_0

    .line 791
    :cond_0
    check-cast p2, Landroid/widget/LinearLayout;

    .line 792
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Object;

    .line 793
    aget-object v1, v3, v1

    check-cast v1, Landroid/widget/ImageView;

    .line 794
    aget-object v0, v3, v0

    move-object v5, v0

    check-cast v5, Landroid/widget/TextView;

    .line 795
    aget-object v0, v3, v2

    move-object v6, v0

    check-cast v6, Landroid/widget/TextView;

    move-object v3, v1

    .line 798
    :goto_0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    .line 799
    iget-object v0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 800
    iget-object v0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 802
    iget-object v0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    const-string v1, "Default"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    .line 803
    if-nez v0, :cond_1

    .line 804
    iget-object p3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " \u2022 "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 805
    const-string p1, "#007AFF"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 807
    :cond_1
    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 808
    invoke-virtual {v6, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 811
    :goto_1
    return-object p2
.end method
