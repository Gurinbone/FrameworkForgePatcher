.class final Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;
.super Ljava/lang/Object;
.source "SpoofSettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/spoof/SpoofSettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FetchedPixelDevice"
.end annotation


# instance fields
.field final betaOtaUrl:Ljava/lang/String;

.field final codename:Ljava/lang/String;

.field final model:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1300
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1301
    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    .line 1302
    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    .line 1303
    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->betaOtaUrl:Ljava/lang/String;

    return-void
.end method
