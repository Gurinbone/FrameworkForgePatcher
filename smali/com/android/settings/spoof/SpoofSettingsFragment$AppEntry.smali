.class Lcom/android/settings/spoof/SpoofSettingsFragment$AppEntry;
.super Ljava/lang/Object;
.source "SpoofSettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/spoof/SpoofSettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AppEntry"
.end annotation


# instance fields
.field final label:Ljava/lang/String;

.field final packageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 455
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 456
    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppEntry;->packageName:Ljava/lang/String;

    .line 457
    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppEntry;->label:Ljava/lang/String;

    .line 458
    return-void
.end method
