.class final Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;
.super Ljava/lang/Object;
.source "KeyboxVaultService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/spoof/KeyboxVaultService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ParsedKeybox"
.end annotation


# instance fields
.field deviceId:Ljava/lang/String;

.field earliestExpiry:Ljava/lang/String;

.field ecKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

.field rawXml:[B

.field rsaKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

.field totalCertCount:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 192
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->deviceId:Ljava/lang/String;

    .line 196
    iput-object v0, p0, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->earliestExpiry:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/spoof/KeyboxVaultService-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;-><init>()V

    return-void
.end method
