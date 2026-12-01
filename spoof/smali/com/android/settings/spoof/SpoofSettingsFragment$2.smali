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

    .line 936
    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->this$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    iput p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 939
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 944
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    const p3, -0x777778

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-nez p2, :cond_0

    .line 960
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {p2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 961
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 962
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 963
    iget v3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    div-int/lit8 v4, v3, 0x2

    div-int/lit8 v5, v3, 0x2

    div-int/lit8 v6, v3, 0x2

    div-int/2addr v3, v2

    invoke-virtual {p2, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 965
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 966
    iget-object v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->this$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    invoke-virtual {v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x42280000    # 42.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 967
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 968
    iget v4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$pad:I

    invoke-virtual {v5, v1, v1, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 969
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 971
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 972
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 973
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 975
    new-instance v1, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x41700000    # 15.0f

    .line 976
    invoke-virtual {v1, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v5, 0x0

    .line 977
    invoke-virtual {v1, v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 979
    new-instance v0, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {v0, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 980
    invoke-virtual {v0, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 981
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 983
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 984
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 986
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 987
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 989
    filled-new-array {v3, v1, v0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 991
    :cond_0
    check-cast p2, Landroid/widget/LinearLayout;

    .line 992
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Object;

    .line 993
    aget-object v1, v3, v1

    check-cast v1, Landroid/widget/ImageView;

    .line 994
    aget-object v0, v3, v0

    check-cast v0, Landroid/widget/TextView;

    .line 995
    aget-object v2, v3, v2

    check-cast v2, Landroid/widget/TextView;

    move-object v3, v1

    move-object v1, v0

    move-object v0, v2

    .line 998
    :goto_0
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$2;->val$displayedApps:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    .line 999
    iget-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1000
    iget-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1002
    iget-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    const-string v1, "Default"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1004
    iget-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2022 "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1005
    const-string p0, "#007AFF"

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2

    .line 1007
    :cond_1
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1008
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2
.end method
