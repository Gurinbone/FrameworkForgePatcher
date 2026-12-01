.class final Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;
.super Ljava/lang/Object;
.source "KeyboxVaultService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/spoof/KeyboxVaultService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KeyMaterial"
.end annotation


# instance fields
.field caChainConcatDer:[B

.field certCount:I

.field isEc:Z

.field issuerHolder:Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

.field issuerNotAfter:Ljava/util/Date;

.field issuerNotBefore:Ljava/util/Date;

.field privateKey:Ljava/security/PrivateKey;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/spoof/KeyboxVaultService-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;-><init>()V

    return-void
.end method
