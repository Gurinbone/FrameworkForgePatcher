.class Lcom/android/settings/spoof/SpoofSettingsFragment$3;
.super Ljava/lang/Object;
.source "SpoofSettingsFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

.field final synthetic val$adapter:Landroid/widget/BaseAdapter;

.field final synthetic val$allApps:Ljava/util/List;

.field final synthetic val$displayedApps:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1013
    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$3;->this$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$3;->val$displayedApps:Ljava/util/List;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$3;->val$allApps:Ljava/util/List;

    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$3;->val$adapter:Landroid/widget/BaseAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 1

    .line 1019
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1020
    iget-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$3;->val$displayedApps:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 1021
    iget-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$3;->val$allApps:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    .line 1022
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_1

    iget-object p4, p3, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_1

    iget-object p4, p3, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1023
    invoke-virtual {p4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 1024
    :cond_1
    iget-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$3;->val$displayedApps:Ljava/util/List;

    invoke-interface {p4, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1027
    :cond_2
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$3;->val$adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method
