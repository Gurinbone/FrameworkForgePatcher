.class public final Lcom/android/server/spoof/KeyboxVaultService;
.super Ljava/lang/Object;
.source "KeyboxVaultService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;,
        Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;,
        Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;
    }
.end annotation


# static fields
.field private static final CORE_TARGET_PKGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final DESCRIPTOR:Ljava/lang/String; = "android.security.spoof.IKeyboxVault"

.field private static final GOOGLE_CRL_URL:Ljava/lang/String; = "https://android.googleapis.com/attestation/status"

.field private static final KEYBOX_PATH:Ljava/lang/String; = "/data/system/keybox.xml"

.field private static final KEYBOX_TMP_PATH:Ljava/lang/String; = "/data/system/.keybox.xml.tmp"

.field private static final KM_ALG_EC:I = 0x3

.field private static final KM_ALG_RSA:I = 0x1

.field private static final LEGACY_TMP_KEYBOX:Ljava/lang/String; = "/data/local/tmp/keybox.xml"

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_CHAIN_CACHE:I = 0x100

.field private static final MIRROR_HTTP:Ljava/lang/String; = "http://evoker.qzz.io"

.field private static final MIRROR_HTTPS:Ljava/lang/String; = "https://evoker.qzz.io"

.field private static final OID_KEY_ATTESTATION:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

.field private static final OID_KEY_USAGE:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

.field public static final OP_CLEAR_KEYBOX:I = 0x4

.field public static final OP_GET_CACHED_CHAIN:I = 0x2

.field public static final OP_GET_KEYBOX_INFO:I = 0x5

.field public static final OP_SET_KEYBOX:I = 0x3

.field public static final OP_SIGN_ATTESTATION:I = 0x1

.field public static final OP_TRIGGER_KEYBOX_FETCH:I = 0x6

.field public static final OP_VERIFY_CURRENT_KEYBOX:I = 0x7

.field private static final PROP_AUTO_KEYBOX:Ljava/lang/String; = "persist.sys.spoof.auto_keybox"

.field private static final PROP_KEYBOX_CHECKED:Ljava/lang/String; = "persist.sys.spoof.keybox_checked"

.field private static final PROP_KEYBOX_CLEARED:Ljava/lang/String; = "persist.sys.spoof.keybox_cleared"

.field private static final PROP_KEYBOX_NAME:Ljava/lang/String; = "persist.sys.spoof.keybox_name"

.field private static final PROP_KEYBOX_SOURCE:Ljava/lang/String; = "persist.sys.spoof.keybox_source"

.field private static final PROP_KEYBOX_SRV_STATUS:Ljava/lang/String; = "persist.sys.spoof.keybox_srv_status"

.field private static final PROP_KEYBOX_STATUS:Ljava/lang/String; = "persist.sys.spoof.keybox_status"

.field private static final PROP_LEGACY_MASTER:Ljava/lang/String; = "persist.sys.spoof.pif_master"

.field private static final PROP_MASTER:Ljava/lang/String; = "persist.sys.spoof.master"

.field private static final PROP_SPOOF_PATCH:Ljava/lang/String; = "persist.sys.spoof.patch"

.field private static final PROP_TEE_ALL_APPS:Ljava/lang/String; = "persist.sys.spoof.tee_all_apps"

.field private static final RNG:Ljava/security/SecureRandom;

.field private static final SETTINGS_GLOBAL_APPS_KEY:Ljava/lang/String; = "sys_spoof_apps_json"

.field private static final TAG:Ljava/lang/String; = "KeyboxVault"

.field public static final TRANSACT_CODE:I = 0x5f4b4256

.field private static final USER_AGENT:Ljava/lang/String; = "AlwaysStrong/1.0"

.field private static volatile sAms:Lcom/android/server/am/ActivityManagerService;

.field private static sBootOfflineRetries:I

.field private static volatile sBootScheduled:Z

.field private static final sChainCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[[B>;"
        }
    .end annotation
.end field

.field private static volatile sContext:Landroid/content/Context;

.field private static sKeyboxMtime:J

.field private static sParsedKeybox:Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

.field private static sScheduler:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public static synthetic $r8$lambda$E_e8BnVd5VDQZxkG_BX_QohhzaI()V
    .locals 0

    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->runScheduledAutoCheck()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 142
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    const-string v1, "1.3.6.1.4.1.11129.2.1.17"

    invoke-direct {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/spoof/KeyboxVaultService;->OID_KEY_ATTESTATION:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    .line 144
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    const-string v1, "2.5.29.15"

    invoke-direct {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/spoof/KeyboxVaultService;->OID_KEY_USAGE:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    .line 152
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "com.google.android.gsf"

    const-string v2, "io.github.vvb2060.keyattestation"

    const-string v3, "com.google.android.gms"

    const-string v4, "com.android.vending"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/android/server/spoof/KeyboxVaultService;->CORE_TARGET_PKGS:Ljava/util/Set;

    .line 159
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/spoof/KeyboxVaultService;->LOCK:Ljava/lang/Object;

    .line 160
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/android/server/spoof/KeyboxVaultService;->RNG:Ljava/security/SecureRandom;

    const/4 v0, 0x0

    .line 164
    sput-boolean v0, Lcom/android/server/spoof/KeyboxVaultService;->sBootScheduled:Z

    .line 166
    sput v0, Lcom/android/server/spoof/KeyboxVaultService;->sBootOfflineRetries:I

    const-wide/16 v0, -0x1

    .line 170
    sput-wide v0, Lcom/android/server/spoof/KeyboxVaultService;->sKeyboxMtime:J

    .line 174
    new-instance v0, Lcom/android/server/spoof/KeyboxVaultService$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x40

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/spoof/KeyboxVaultService$1;-><init>(IFZ)V

    sput-object v0, Lcom/android/server/spoof/KeyboxVaultService;->sChainCache:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildAttestationApplicationId(I)[B
    .locals 14

    .line 723
    sget-object v0, Lcom/android/server/spoof/KeyboxVaultService;->sContext:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 726
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 727
    invoke-virtual {v0, p0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 728
    array-length v2, p0

    if-nez v2, :cond_1

    goto/16 :goto_3

    .line 730
    :cond_1
    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 731
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 732
    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 733
    const-string v5, "SHA-256"

    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    .line 735
    array-length v6, p0

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v6, :cond_5

    aget-object v9, p0, v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/high16 v10, 0x8000000

    .line 737
    :try_start_1
    invoke-virtual {v0, v9, v10}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v10

    .line 738
    new-instance v11, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 739
    new-instance v12, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    invoke-direct {v12, v9}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v11, v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 740
    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-virtual {v10}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v12

    invoke-direct {v9, v12, v13}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v11, v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 741
    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v9, v11}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    invoke-virtual {v2, v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 743
    iget-object v9, v10, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v9, :cond_2

    .line 744
    invoke-virtual {v9}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v9

    goto :goto_1

    :cond_2
    move-object v9, v1

    :goto_1
    if-eqz v9, :cond_4

    .line 746
    array-length v10, v9

    move v11, v7

    :goto_2
    if-ge v11, v10, :cond_4

    aget-object v12, v9, v11

    .line 747
    invoke-virtual {v12}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v12

    .line 748
    invoke-static {v12}, Lcom/android/server/spoof/KeyboxVaultService;->bytesToHex([B)Ljava/lang/String;

    move-result-object v13

    .line 749
    invoke-interface {v3, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 750
    new-instance v13, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v13, v12}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v4, v13}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :catchall_0
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 757
    :cond_5
    :try_start_2
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 758
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    invoke-direct {v0, v2}, Lcom/android/internal/org/bouncycastle/asn1/DERSet;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    invoke-virtual {p0, v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 759
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    invoke-direct {v0, v4}, Lcom/android/internal/org/bouncycastle/asn1/DERSet;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    invoke-virtual {p0, v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 760
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v0, p0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;->getEncoded()[B

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    :catchall_1
    :cond_6
    :goto_3
    return-object v1
.end method

.method private static buildRootOfTrust([B[B)Lcom/android/internal/org/bouncycastle/asn1/DERSequence;
    .locals 3

    .line 767
    invoke-static {p0}, Lcom/android/server/spoof/KeyboxVaultService;->isNonZero32([B)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 769
    :cond_0
    sget-object p0, Landroid/os/Build;->BOARD:Ljava/lang/String;

    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FrameworkForge:vbk:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/spoof/KeyboxVaultService;->sha256Bytes([B)[B

    move-result-object p0

    .line 771
    :goto_0
    const-string v0, "ro.boot.vbmeta.digest"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/spoof/KeyboxVaultService;->hexTo32Bytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 772
    invoke-static {v0}, Lcom/android/server/spoof/KeyboxVaultService;->isNonZero32([B)Z

    move-result v1

    if-nez v1, :cond_2

    .line 773
    invoke-static {p1}, Lcom/android/server/spoof/KeyboxVaultService;->isNonZero32([B)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 775
    :cond_1
    sget-object p1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FrameworkForge:vbh:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/spoof/KeyboxVaultService;->sha256Bytes([B)[B

    move-result-object p1

    :goto_1
    move-object v0, p1

    .line 778
    :cond_2
    new-instance p1, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {p1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 779
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v1, p0}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {p1, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 780
    sget-object p0, Lcom/android/internal/org/bouncycastle/asn1/ASN1Boolean;->TRUE:Lcom/android/internal/org/bouncycastle/asn1/ASN1Boolean;

    invoke-virtual {p1, p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 781
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    invoke-virtual {p1, p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 782
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {p0, v0}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {p1, p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 783
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {p0, p1}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    return-object p0
.end method

.method private static buildSyntheticLeaf(I[BLcom/android/server/spoof/KeyboxVaultService$KeyMaterial;[BIII[I[I[I[IZI)[B
    .locals 17

    move-object/from16 v0, p2

    move/from16 v1, p4

    move/from16 v2, p5

    move/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v7, p10

    .line 639
    :try_start_0
    new-instance v9, Ljava/util/TreeMap;

    invoke-direct {v9}, Ljava/util/TreeMap;-><init>()V

    const/16 v10, 0x2bd

    .line 640
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-direct {v11, v12, v13}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v9, v10, v11}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 641
    invoke-static/range {p0 .. p0}, Lcom/android/server/spoof/KeyboxVaultService;->buildAttestationApplicationId(I)[B

    move-result-object v10

    if-eqz v10, :cond_0

    const/16 v11, 0x2c5

    .line 643
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v12, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v12, v10}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v9, v11, v12}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    :cond_0
    new-instance v10, Ljava/util/TreeMap;

    invoke-direct {v10}, Ljava/util/TreeMap;-><init>()V

    const/4 v11, 0x1

    if-eqz v4, :cond_1

    .line 647
    array-length v12, v4

    if-lez v12, :cond_1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v4}, Lcom/android/server/spoof/KeyboxVaultService;->intArrayToDerSet([I)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v4

    invoke-virtual {v10, v12, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/4 v4, 0x2

    if-lez v1, :cond_2

    .line 648
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v13, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    int-to-long v14, v1

    invoke-direct {v13, v14, v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v12, v13}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const/4 v12, 0x3

    if-lez v2, :cond_3

    .line 649
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    new-instance v14, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    move-object/from16 v16, v9

    int-to-long v8, v2

    invoke-direct {v14, v8, v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v13, v14}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    move-object/from16 v16, v9

    :goto_0
    if-eqz v7, :cond_4

    .line 650
    array-length v2, v7

    if-lez v2, :cond_4

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v7}, Lcom/android/server/spoof/KeyboxVaultService;->intArrayToDerSet([I)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v7

    invoke-virtual {v10, v2, v7}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    if-eqz v5, :cond_5

    .line 651
    array-length v2, v5

    if-lez v2, :cond_5

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v5}, Lcom/android/server/spoof/KeyboxVaultService;->intArrayToDerSet([I)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v5

    invoke-virtual {v10, v2, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    if-eqz v6, :cond_6

    .line 652
    array-length v2, v6

    if-lez v2, :cond_6

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v6}, Lcom/android/server/spoof/KeyboxVaultService;->intArrayToDerSet([I)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v5

    invoke-virtual {v10, v2, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    if-ltz v3, :cond_7

    if-ne v1, v12, :cond_7

    const/16 v1, 0xa

    .line 653
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    int-to-long v5, v3

    invoke-direct {v2, v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    if-eqz p11, :cond_8

    const/16 v1, 0x1f7

    .line 654
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/android/internal/org/bouncycastle/asn1/DERNull;->INSTANCE:Lcom/android/internal/org/bouncycastle/asn1/DERNull;

    invoke-virtual {v10, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    const/16 v1, 0x2be

    .line 655
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    const-wide/16 v5, 0x0

    invoke-direct {v2, v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x2c0

    .line 656
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v15, 0x0

    invoke-static {v15, v15}, Lcom/android/server/spoof/KeyboxVaultService;->buildRootOfTrust([B[B)Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    move-result-object v2

    invoke-virtual {v10, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x2c1

    .line 657
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->getOsVersionInt()I

    move-result v3

    int-to-long v5, v3

    invoke-direct {v2, v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 658
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->getActivePatchInts()[I

    move-result-object v1

    const/4 v2, 0x0

    .line 659
    aget v3, v1, v2

    if-lez v3, :cond_9

    const/16 v3, 0x2c2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v6, v1, v2

    int-to-long v6, v6

    invoke-direct {v5, v6, v7}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v3, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 660
    :cond_9
    aget v3, v1, v11

    if-lez v3, :cond_a

    const/16 v3, 0x2ce

    .line 661
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v6, v1, v11

    int-to-long v6, v6

    invoke-direct {v5, v6, v7}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v3, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0x2cf

    .line 662
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v1, v1, v11

    int-to-long v6, v1

    invoke-direct {v5, v6, v7}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v3, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 665
    :cond_a
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 666
    invoke-virtual/range {v16 .. v16}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 667
    new-instance v6, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    invoke-direct {v6, v11, v7, v5}, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;-><init>(ZILcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    invoke-virtual {v1, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    goto :goto_1

    .line 669
    :cond_b
    new-instance v3, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v3}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 670
    invoke-virtual {v10}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 671
    new-instance v7, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    invoke-direct {v7, v11, v8, v6}, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;-><init>(ZILcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    invoke-virtual {v3, v7}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    goto :goto_2

    :cond_c
    move/from16 v5, p12

    if-ne v5, v4, :cond_d

    goto :goto_3

    :cond_d
    move v4, v11

    .line 675
    :goto_3
    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 676
    new-instance v6, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    const-wide/16 v7, 0x12c

    invoke-direct {v6, v7, v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 677
    new-instance v6, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v6, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    invoke-virtual {v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 678
    new-instance v6, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-direct {v6, v7, v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 679
    new-instance v6, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v6, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    invoke-virtual {v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 680
    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    if-eqz p3, :cond_e

    move-object/from16 v6, p3

    goto :goto_4

    :cond_e
    new-array v6, v2, [B

    :goto_4
    invoke-direct {v4, v6}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v5, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 681
    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    new-array v6, v2, [B

    invoke-direct {v4, v6}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v5, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 682
    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v4, v1}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    invoke-virtual {v5, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 683
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v1, v3}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    invoke-virtual {v5, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 685
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 686
    new-instance v3, Ljava/util/Date;

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    const-wide/32 v8, 0xea60

    sub-long/2addr v6, v8

    invoke-direct {v3, v6, v7}, Ljava/util/Date;-><init>(J)V

    .line 687
    iget-object v4, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotBefore:Ljava/util/Date;

    if-eqz v4, :cond_f

    iget-object v4, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotBefore:Ljava/util/Date;

    invoke-virtual {v3, v4}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 688
    iget-object v3, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotBefore:Ljava/util/Date;

    .line 690
    :cond_f
    new-instance v4, Ljava/util/Date;

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    const-wide v8, 0x757b12c00L

    add-long/2addr v6, v8

    invoke-direct {v4, v6, v7}, Ljava/util/Date;-><init>(J)V

    .line 691
    iget-object v1, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotAfter:Ljava/util/Date;

    if-eqz v1, :cond_10

    iget-object v1, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotAfter:Ljava/util/Date;

    invoke-virtual {v4, v1}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 692
    iget-object v4, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotAfter:Ljava/util/Date;

    .line 695
    :cond_10
    invoke-static/range {p1 .. p1}, Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;

    move-result-object v1

    .line 696
    new-instance v6, Ljava/math/BigInteger;

    sget-object v7, Lcom/android/server/spoof/KeyboxVaultService;->RNG:Ljava/security/SecureRandom;

    const/16 v8, 0x3e

    invoke-direct {v6, v8, v7}, Ljava/math/BigInteger;-><init>(ILjava/util/Random;)V

    sget-object v7, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v6, v7}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v6

    .line 697
    new-instance v7, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    iget-object v8, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerHolder:Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    .line 698
    invoke-virtual {v8}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getSubject()Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    move-result-object v8

    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    const-string v10, "CN=Android Keystore Key"

    invoke-direct {v9, v10}, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;-><init>(Ljava/lang/String;)V

    move-object/from16 p9, v1

    move-object/from16 p6, v3

    move-object/from16 p7, v4

    move-object/from16 p5, v6

    move-object/from16 p3, v7

    move-object/from16 p4, v8

    move-object/from16 p8, v9

    invoke-direct/range {p3 .. p9}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;-><init>(Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;Ljava/math/BigInteger;Ljava/util/Date;Ljava/util/Date;Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;)V

    move-object/from16 v1, p3

    .line 704
    sget-object v3, Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;->keyUsage:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/x509/KeyUsage;

    const/16 v6, 0x80

    invoke-direct {v4, v6}, Lcom/android/internal/org/bouncycastle/asn1/x509/KeyUsage;-><init>(I)V

    invoke-virtual {v1, v3, v11, v4}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->addExtension(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;ZLcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    .line 705
    sget-object v3, Lcom/android/server/spoof/KeyboxVaultService;->OID_KEY_ATTESTATION:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    invoke-virtual {v1, v3, v2, v4}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->addExtension(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;ZLcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    .line 707
    iget-boolean v2, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->isEc:Z

    if-eqz v2, :cond_11

    const-string v2, "SHA256withECDSA"

    goto :goto_5

    :cond_11
    const-string v2, "SHA256withRSA"

    .line 708
    :goto_5
    new-instance v3, Lcom/android/internal/org/bouncycastle/operator/jcajce/JcaContentSignerBuilder;

    invoke-direct {v3, v2}, Lcom/android/internal/org/bouncycastle/operator/jcajce/JcaContentSignerBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->privateKey:Ljava/security/PrivateKey;

    invoke-virtual {v3, v0}, Lcom/android/internal/org/bouncycastle/operator/jcajce/JcaContentSignerBuilder;->build(Ljava/security/PrivateKey;)Lcom/android/internal/org/bouncycastle/operator/ContentSigner;

    move-result-object v0

    .line 709
    invoke-virtual {v1, v0}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->build(Lcom/android/internal/org/bouncycastle/operator/ContentSigner;)Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getEncoded()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 711
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "buildSyntheticLeaf failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeyboxVault"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v15, 0x0

    return-object v15
.end method

.method private static bytesToHex([B)Ljava/lang/String;
    .locals 6

    .line 1615
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1616
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    .line 1617
    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    .line 1618
    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1620
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static captureAms(Lcom/android/server/am/ActivityManagerService;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 357
    :cond_0
    sget-object v0, Lcom/android/server/spoof/KeyboxVaultService;->sAms:Lcom/android/server/am/ActivityManagerService;

    if-nez v0, :cond_1

    sput-object p0, Lcom/android/server/spoof/KeyboxVaultService;->sAms:Lcom/android/server/am/ActivityManagerService;

    .line 358
    :cond_1
    sget-object v0, Lcom/android/server/spoof/KeyboxVaultService;->sContext:Landroid/content/Context;

    if-nez v0, :cond_2

    .line 360
    :try_start_0
    const-class v0, Lcom/android/server/am/ActivityManagerService;

    const-string v1, "mContext"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 361
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 362
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 363
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_2

    .line 364
    check-cast p0, Landroid/content/Context;

    sput-object p0, Lcom/android/server/spoof/KeyboxVaultService;->sContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static enforceSystemUid(I)V
    .locals 3

    const/16 v0, 0x3e8

    if-eq p0, v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 351
    :cond_0
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "KeyboxVault admin op denied for uid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private static fetchGoogleCrl(I)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1469
    const-string v0, "https://android.googleapis.com/attestation/status"

    invoke-static {v0, p0}, Lcom/android/server/spoof/KeyboxVaultService;->httpGetBytes(Ljava/lang/String;I)[B

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 1470
    array-length v1, p0

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 1472
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1473
    const-string p0, "entries"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 1475
    :cond_1
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1476
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 1477
    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1478
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1479
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1480
    const-string v5, "REVOKED"

    if-eqz v4, :cond_3

    :try_start_1
    const-string v6, "status"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1481
    :cond_3
    const-string v6, ""

    if-eqz v4, :cond_4

    :try_start_2
    const-string v7, "reason"

    invoke-virtual {v4, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_4
    move-object v4, v6

    .line 1482
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 1483
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_2

    :cond_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1484
    :goto_2
    invoke-interface {v1, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1485
    const-string v4, "^0+(?!$)"

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1486
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :cond_6
    return-object v1

    :catchall_0
    :cond_7
    :goto_3
    return-object v0
.end method

.method private static fetchMirrorMeta()Lorg/json/JSONObject;
    .locals 5

    .line 1495
    const-string v0, "/meta.json"

    const/16 v1, 0x2ee0

    invoke-static {v0, v1}, Lcom/android/server/spoof/KeyboxVaultService;->httpGetBytesWithFallback(Ljava/lang/String;I)[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1496
    array-length v2, v0

    if-nez v2, :cond_0

    goto :goto_0

    .line 1498
    :cond_0
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    :cond_1
    :goto_0
    return-object v1
.end method

.method private static fetchMirrorStatus()Ljava/lang/String;
    .locals 4

    .line 1505
    const-string v0, "/status"

    const/16 v1, 0x2710

    invoke-static {v0, v1}, Lcom/android/server/spoof/KeyboxVaultService;->httpGetBytesWithFallback(Ljava/lang/String;I)[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1506
    array-length v2, v0

    if-nez v2, :cond_0

    goto :goto_0

    .line 1507
    :cond_0
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v0, "\r"

    const-string v3, ""

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1508
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x40

    if-gt v2, v3, :cond_2

    const-string v2, "<"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "{"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_0
    return-object v1
.end method

.method private static forceStopIntegrityTargets()V
    .locals 3

    .line 1213
    sget-object v0, Lcom/android/server/spoof/KeyboxVaultService;->sAms:Lcom/android/server/am/ActivityManagerService;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1216
    :cond_0
    :try_start_0
    const-string v1, "com.google.android.gms"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/ActivityManagerService;->forceStopPackage(Ljava/lang/String;I)V

    .line 1217
    const-string v1, "com.android.vending"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/ActivityManagerService;->forceStopPackage(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private static getActivePatchInts()[I
    .locals 6

    .line 821
    const-string v0, "persist.sys.spoof.patch"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 822
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-ge v1, v2, :cond_0

    sget-object v0, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    :cond_0
    if-eqz v0, :cond_1

    .line 823
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v1, v2, :cond_1

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_1

    const/4 v3, 0x7

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v4, :cond_1

    const/4 v4, 0x0

    .line 825
    :try_start_0
    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v4, 0x5

    .line 826
    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x8

    .line 827
    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    mul-int/lit8 v2, v1, 0x64

    add-int/2addr v2, v3

    mul-int/lit16 v1, v1, 0x2710

    mul-int/lit8 v3, v3, 0x64

    add-int/2addr v1, v3

    add-int/2addr v1, v0

    .line 828
    filled-new-array {v2, v1}, [I

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_1
    const v0, 0x31773

    const v1, 0x13528f1

    .line 831
    filled-new-array {v0, v1}, [I

    move-result-object v0

    return-object v0
.end method

.method private static getOrLoadKeybox()Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;
    .locals 8

    .line 1226
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/keybox.xml"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1227
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-gtz v1, :cond_0

    goto :goto_1

    .line 1228
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    .line 1229
    sget-object v1, Lcom/android/server/spoof/KeyboxVaultService;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 1230
    :try_start_0
    sget-object v5, Lcom/android/server/spoof/KeyboxVaultService;->sParsedKeybox:Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    if-eqz v5, :cond_1

    sget-wide v6, Lcom/android/server/spoof/KeyboxVaultService;->sKeyboxMtime:J

    cmp-long v6, v3, v6

    if-nez v6, :cond_1

    .line 1231
    monitor-exit v1

    return-object v5

    .line 1233
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1234
    invoke-static {v0}, Lcom/android/server/spoof/KeyboxVaultService;->readFileBytes(Ljava/io/File;)[B

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1235
    array-length v5, v0

    if-nez v5, :cond_2

    goto :goto_0

    .line 1236
    :cond_2
    invoke-static {v0}, Lcom/android/server/spoof/KeyboxVaultService;->parseKeybox([B)Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    move-result-object v0

    .line 1237
    monitor-enter v1

    .line 1238
    :try_start_1
    sput-object v0, Lcom/android/server/spoof/KeyboxVaultService;->sParsedKeybox:Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    .line 1239
    sput-wide v3, Lcom/android/server/spoof/KeyboxVaultService;->sKeyboxMtime:J

    .line 1240
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_3
    :goto_0
    return-object v2

    :catchall_1
    move-exception v0

    .line 1233
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    :cond_4
    :goto_1
    return-object v2
.end method

.method private static getOsVersionInt()I
    .locals 8

    .line 808
    const-string v0, ""

    const-string v1, "[^0-9]"

    :try_start_0
    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 809
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 810
    const-string v3, "\\."

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 811
    aget-object v4, v2, v3

    invoke-virtual {v4, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 812
    array-length v5, v2

    const/4 v6, 0x1

    if-le v5, v6, :cond_0

    aget-object v5, v2, v6

    invoke-virtual {v5, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_0

    :cond_0
    move v5, v3

    .line 813
    :goto_0
    array-length v6, v2

    const/4 v7, 0x2

    if-le v6, v7, :cond_1

    aget-object v2, v2, v7

    invoke-virtual {v2, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    mul-int/lit16 v4, v4, 0x2710

    mul-int/lit8 v5, v5, 0x64

    add-int/2addr v4, v5

    add-int/2addr v4, v3

    return v4

    :catchall_0
    :cond_2
    const v0, 0x29810

    return v0
.end method

.method private static handleClearKeybox(Landroid/os/Parcel;)V
    .locals 5

    .line 952
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 954
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/system/keybox.xml"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 955
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/local/tmp/keybox.xml"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 956
    const-string v2, "persist.sys.spoof.keybox_cleared"

    const-string v3, "1"

    invoke-static {v2, v3}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 957
    const-string v2, "persist.sys.spoof.keybox_name"

    const-string v3, ""

    invoke-static {v2, v3}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 958
    const-string v2, "persist.sys.spoof.keybox_source"

    const-string v3, ""

    invoke-static {v2, v3}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 959
    const-string v2, "persist.sys.spoof.keybox_status"

    const-string v3, "none"

    invoke-static {v2, v3}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 960
    sget-object v2, Lcom/android/server/spoof/KeyboxVaultService;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v3, 0x0

    .line 961
    :try_start_1
    sput-object v3, Lcom/android/server/spoof/KeyboxVaultService;->sParsedKeybox:Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    const-wide/16 v3, -0x1

    .line 962
    sput-wide v3, Lcom/android/server/spoof/KeyboxVaultService;->sKeyboxMtime:J

    .line 963
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 964
    :try_start_2
    sget-object v2, Lcom/android/server/spoof/KeyboxVaultService;->sChainCache:Ljava/util/Map;

    monitor-enter v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 965
    :try_start_3
    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 966
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 967
    :try_start_4
    invoke-virtual {p0}, Landroid/os/Parcel;->writeNoException()V

    const/4 v2, 0x0

    .line 968
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 970
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_0
    move-exception p0

    .line 966
    :try_start_5
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_1
    move-exception p0

    .line 963
    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception p0

    .line 970
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 971
    throw p0
.end method

.method private static handleGetCachedChain(ILandroid/os/Parcel;Landroid/os/Parcel;)V
    .locals 4

    .line 461
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 462
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->isMasterEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "1"

    const-string v2, "persist.sys.spoof.keybox_cleared"

    const-string v3, "0"

    .line 463
    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 469
    :cond_0
    sget-object v1, Lcom/android/server/spoof/KeyboxVaultService;->sChainCache:Ljava/util/Map;

    monitor-enter v1

    .line 470
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[B

    .line 471
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    .line 472
    array-length p1, p0

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    const/4 p1, 0x0

    aget-object v1, p0, p1

    if-eqz v1, :cond_1

    aget-object v1, p0, v0

    if-eqz v1, :cond_1

    .line 473
    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    .line 474
    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 475
    aget-object p1, p0, p1

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 476
    aget-object p0, p0, v0

    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    return-void

    .line 478
    :cond_1
    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    .line 479
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void

    :catchall_0
    move-exception p0

    .line 471
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 464
    :cond_2
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    .line 465
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method private static handleGetKeyboxInfo(Landroid/os/Parcel;)V
    .locals 8

    .line 975
    const-string v0, ""

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 977
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 978
    const-string v4, "1"

    const-string v5, "persist.sys.spoof.keybox_cleared"

    const-string v6, "0"

    invoke-static {v5, v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    .line 979
    :cond_0
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->getOrLoadKeybox()Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    move-result-object v4

    .line 980
    :goto_0
    const-string v5, "present"

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    iget v7, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->totalCertCount:I

    if-lez v7, :cond_1

    const/4 v7, 0x1

    goto :goto_1

    :cond_1
    move v7, v6

    :goto_1
    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 981
    const-string v5, "persist.sys.spoof.keybox_name"

    invoke-static {v5, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 982
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    if-eqz v4, :cond_2

    iget-object v5, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->deviceId:Ljava/lang/String;

    .line 983
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v5, "Custom"

    .line 984
    :cond_3
    const-string v7, "name"

    invoke-virtual {v3, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 985
    const-string v5, "source"

    const-string v7, "persist.sys.spoof.keybox_source"

    invoke-static {v7, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 986
    const-string v5, "status"

    const-string v7, "persist.sys.spoof.keybox_status"

    invoke-static {v7, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 987
    const-string v5, "certs"

    if-eqz v4, :cond_4

    iget v7, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->totalCertCount:I

    goto :goto_2

    :cond_4
    move v7, v6

    :goto_2
    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 988
    const-string v5, "expiry"

    if-eqz v4, :cond_5

    iget-object v4, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->earliestExpiry:Ljava/lang/String;

    goto :goto_3

    :cond_5
    move-object v4, v0

    :goto_3
    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 989
    const-string v4, "serverStatus"

    const-string v5, "persist.sys.spoof.keybox_srv_status"

    invoke-static {v5, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 991
    invoke-virtual {p0}, Landroid/os/Parcel;->writeNoException()V

    .line 992
    invoke-virtual {p0, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 993
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 999
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 995
    :catchall_0
    :try_start_1
    invoke-virtual {p0}, Landroid/os/Parcel;->writeNoException()V

    const/4 v0, -0x1

    .line 996
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 997
    const-string v0, "{}"

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 999
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1000
    throw p0
.end method

.method private static handleSetKeybox(Landroid/os/Parcel;Landroid/os/Parcel;)V
    .locals 9

    .line 889
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 890
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 891
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 892
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    .line 894
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    const/4 v5, -0x2

    const/4 v6, -0x1

    if-eqz v0, :cond_d

    .line 896
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_0

    goto/16 :goto_8

    .line 902
    :cond_0
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const/4 v7, 0x0

    .line 903
    invoke-static {v0, v7}, Lcom/android/server/spoof/KeyboxVaultService;->validateKeyboxBytes([BLjava/util/Map;)Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;

    move-result-object v7

    .line 904
    iget-boolean v8, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->structureOk:Z

    if-eqz v8, :cond_b

    iget v8, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->certCount:I

    if-nez v8, :cond_1

    goto/16 :goto_6

    .line 911
    :cond_1
    invoke-static {v0}, Lcom/android/server/spoof/KeyboxVaultService;->writeKeyboxAtomically([B)Z

    move-result v0

    if-nez v0, :cond_2

    .line 912
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 913
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 914
    const-string p0, "Failed writing /data/system/keybox.xml"

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 947
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :cond_2
    if-eqz v2, :cond_3

    .line 918
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 919
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 920
    :cond_3
    iget-object v0, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->deviceId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "Custom"

    goto :goto_0

    :cond_4
    iget-object v0, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->deviceId:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 921
    :goto_0
    const-string v2, "expired"

    if-eqz p0, :cond_5

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    goto :goto_2

    .line 923
    :cond_5
    iget-boolean p0, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->expired:Z

    if-nez p0, :cond_7

    iget-boolean p0, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->notYetValid:Z

    if-eqz p0, :cond_6

    goto :goto_1

    :cond_6
    const-string p0, "unverified"

    goto :goto_2

    :cond_7
    :goto_1
    move-object p0, v2

    .line 925
    :goto_2
    const-string v6, "persist.sys.spoof.keybox_cleared"

    const-string v8, "0"

    invoke-static {v6, v8}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 926
    const-string v6, "persist.sys.spoof.keybox_source"

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_8

    goto :goto_3

    :cond_8
    const-string v1, "custom"

    :goto_3
    invoke-static {v6, v1}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 927
    const-string v1, "persist.sys.spoof.keybox_name"

    invoke-static {v1, v0}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 928
    const-string v1, "persist.sys.spoof.keybox_status"

    invoke-static {v1, p0}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 930
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->invalidateAndReloadKeybox()V

    .line 932
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 933
    const-string v6, "name"

    invoke-virtual {v1, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 934
    const-string v0, "certs"

    iget v6, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->certCount:I

    invoke-virtual {v1, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 935
    const-string v0, "expiry"

    iget-object v6, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->earliestExpiry:Ljava/lang/String;

    invoke-virtual {v1, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 936
    iget-boolean v0, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->expired:Z

    const/4 v6, 0x0

    if-nez v0, :cond_a

    iget-boolean v0, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->notYetValid:Z

    if-eqz v0, :cond_9

    goto :goto_4

    :cond_9
    move v0, v6

    goto :goto_5

    :cond_a
    :goto_4
    const/4 v0, 0x1

    :goto_5
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 937
    const-string v0, "status"

    invoke-virtual {v1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 939
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 940
    invoke-virtual {p1, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 941
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 947
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 905
    :cond_b
    :goto_6
    :try_start_3
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 906
    invoke-virtual {p1, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 907
    iget-object p0, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->error:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_c

    const-string p0, "Invalid Keybox XML (missing ECDSA key/certs)"

    goto :goto_7

    :cond_c
    iget-object p0, v7, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->error:Ljava/lang/String;

    :goto_7
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 947
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 897
    :cond_d
    :goto_8
    :try_start_4
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 898
    invoke-virtual {p1, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 899
    const-string p0, "Empty keybox XML"

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 947
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_0
    move-exception p0

    .line 943
    :try_start_5
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 944
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 945
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 947
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1
    move-exception p0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 948
    throw p0
.end method

.method private static handleSignAttestation(ILandroid/os/Parcel;Landroid/os/Parcel;)V
    .locals 23

    move-object/from16 v14, p2

    const-string v0, "Attested uid="

    .line 375
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v15

    .line 376
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 377
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 378
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 379
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 380
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 381
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 382
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v8

    .line 383
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v9

    .line 384
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v10

    .line 385
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v11

    .line 386
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    const/4 v12, 0x0

    if-eqz v3, :cond_0

    const/4 v12, 0x1

    .line 387
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 389
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v17

    .line 391
    :try_start_0
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->isMasterEnabled()Z

    move-result v19

    if-eqz v19, :cond_11

    const-string v13, "1"

    move/from16 v20, v6

    const-string v6, "persist.sys.spoof.keybox_cleared"

    move/from16 v21, v7

    const-string v7, "0"

    invoke-static {v6, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto/16 :goto_a

    .line 397
    :cond_1
    invoke-static/range {p0 .. p0}, Lcom/android/server/spoof/KeyboxVaultService;->isUidEligibleForAttestation(I)Z

    move-result v6

    if-nez v6, :cond_2

    .line 398
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    const/4 v1, 0x1

    .line 399
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 456
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 403
    :cond_2
    :try_start_1
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->getOrLoadKeybox()Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    move-result-object v6

    if-eqz v6, :cond_10

    .line 404
    iget-object v7, v6, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->ecKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    if-nez v7, :cond_3

    iget-object v7, v6, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->rsaKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-nez v7, :cond_3

    goto/16 :goto_9

    :cond_3
    const/4 v7, 0x1

    if-ne v5, v7, :cond_4

    move/from16 v19, v7

    goto :goto_0

    :cond_4
    const/16 v19, 0x0

    :goto_0
    if-eqz v19, :cond_6

    .line 412
    :try_start_2
    iget-object v13, v6, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->rsaKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    if-eqz v13, :cond_5

    iget-object v6, v6, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->rsaKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    goto :goto_1

    :cond_5
    iget-object v6, v6, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->ecKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    goto :goto_1

    .line 413
    :cond_6
    iget-object v13, v6, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->ecKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    if-eqz v13, :cond_7

    iget-object v6, v6, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->ecKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    goto :goto_1

    :cond_7
    iget-object v6, v6, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->rsaKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    :goto_1
    if-eqz v6, :cond_f

    .line 414
    iget-object v13, v6, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->privateKey:Ljava/security/PrivateKey;

    if-eqz v13, :cond_f

    iget-object v13, v6, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerHolder:Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    if-nez v13, :cond_8

    goto/16 :goto_8

    :cond_8
    if-eqz v1, :cond_9

    .line 421
    array-length v13, v1

    if-lez v13, :cond_9

    .line 422
    invoke-static {v1, v6, v4, v3}, Lcom/android/server/spoof/KeyboxVaultService;->resignLeafHack([BLcom/android/server/spoof/KeyboxVaultService$KeyMaterial;[BI)[B

    move-result-object v13

    goto :goto_2

    :cond_9
    const/4 v13, 0x0

    :goto_2
    move-object/from16 v22, v13

    if-nez v22, :cond_a

    if-eqz v2, :cond_a

    .line 424
    array-length v13, v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-lez v13, :cond_a

    move-object/from16 v16, v1

    move v13, v3

    move-object v3, v6

    move/from16 v6, v20

    move/from16 v1, p0

    move-object/from16 v20, v15

    move v15, v7

    move/from16 v7, v21

    .line 425
    :try_start_3
    invoke-static/range {v1 .. v13}, Lcom/android/server/spoof/KeyboxVaultService;->buildSyntheticLeaf(I[BLcom/android/server/spoof/KeyboxVaultService$KeyMaterial;[BIII[I[I[I[IZI)[B

    move-result-object v22

    goto :goto_3

    :cond_a
    move-object/from16 v16, v1

    move-object v3, v6

    move-object/from16 v20, v15

    move/from16 v1, p0

    move v15, v7

    :goto_3
    move-object/from16 v2, v22

    if-nez v2, :cond_b

    .line 431
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 432
    invoke-virtual {v14, v15}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 456
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :cond_b
    if-eqz v20, :cond_c

    .line 436
    :try_start_4
    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_c

    .line 437
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v20

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 438
    sget-object v5, Lcom/android/server/spoof/KeyboxVaultService;->sChainCache:Ljava/util/Map;

    monitor-enter v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 439
    :try_start_5
    iget-object v6, v3, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->caChainConcatDer:[B

    filled-new-array {v2, v6}, [[B

    move-result-object v6

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 440
    monitor-exit v5

    goto :goto_5

    :goto_4
    monitor-exit v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0

    :catchall_0
    move-exception v0

    goto :goto_4

    .line 443
    :cond_c
    :goto_5
    const-string v4, "KeyboxVault"

    if-eqz v19, :cond_d

    const-string v5, "RSA"

    goto :goto_6

    :cond_d
    const-string v5, "EC"

    :goto_6
    if-eqz v16, :cond_e

    .line 444
    const-string v6, "leaf-hack"

    goto :goto_7

    :cond_e
    const-string v6, "synthetic"

    :goto_7
    iget v7, v3, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->certCount:I

    add-int/2addr v7, v15

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " alg="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mode="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " certs="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 443
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    const/4 v0, 0x0

    .line 448
    invoke-virtual {v14, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 449
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 450
    iget-object v0, v3, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->caChainConcatDer:[B

    invoke-virtual {v14, v0}, Landroid/os/Parcel;->writeByteArray([B)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 456
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :cond_f
    :goto_8
    move/from16 v1, p0

    move v15, v7

    .line 415
    :try_start_7
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 416
    invoke-virtual {v14, v15}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 456
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1
    move-exception v0

    move/from16 v1, p0

    move v15, v7

    goto :goto_b

    :cond_10
    :goto_9
    move/from16 v1, p0

    const/4 v15, 0x1

    .line 405
    :try_start_8
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 406
    invoke-virtual {v14, v15}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 456
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :cond_11
    :goto_a
    move/from16 v1, p0

    const/4 v15, 0x1

    .line 392
    :try_start_9
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 393
    invoke-virtual {v14, v15}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 456
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_2
    move-exception v0

    goto :goto_b

    :catchall_3
    move-exception v0

    move/from16 v1, p0

    const/4 v15, 0x1

    .line 452
    :goto_b
    :try_start_a
    const-string v2, "KeyboxVault"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleSignAttestation failed for uid="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 453
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 454
    invoke-virtual {v14, v15}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 456
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_4
    move-exception v0

    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 457
    throw v0
.end method

.method public static handleTransact(Lcom/android/server/am/ActivityManagerService;Landroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 3

    .line 300
    invoke-static {p0}, Lcom/android/server/spoof/KeyboxVaultService;->captureAms(Lcom/android/server/am/ActivityManagerService;)V

    const/4 p0, 0x1

    .line 302
    :try_start_0
    const-string v0, "android.security.spoof.IKeyboxVault"

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 303
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 304
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    packed-switch v0, :pswitch_data_0

    .line 334
    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_0

    .line 330
    :pswitch_0
    invoke-static {v1}, Lcom/android/server/spoof/KeyboxVaultService;->enforceSystemUid(I)V

    .line 331
    invoke-static {p2}, Lcom/android/server/spoof/KeyboxVaultService;->handleVerifyCurrent(Landroid/os/Parcel;)V

    return p0

    .line 326
    :pswitch_1
    invoke-static {v1}, Lcom/android/server/spoof/KeyboxVaultService;->enforceSystemUid(I)V

    .line 327
    invoke-static {p1, p2}, Lcom/android/server/spoof/KeyboxVaultService;->handleTriggerFetch(Landroid/os/Parcel;Landroid/os/Parcel;)V

    return p0

    .line 322
    :pswitch_2
    invoke-static {v1}, Lcom/android/server/spoof/KeyboxVaultService;->enforceSystemUid(I)V

    .line 323
    invoke-static {p2}, Lcom/android/server/spoof/KeyboxVaultService;->handleGetKeyboxInfo(Landroid/os/Parcel;)V

    return p0

    .line 318
    :pswitch_3
    invoke-static {v1}, Lcom/android/server/spoof/KeyboxVaultService;->enforceSystemUid(I)V

    .line 319
    invoke-static {p2}, Lcom/android/server/spoof/KeyboxVaultService;->handleClearKeybox(Landroid/os/Parcel;)V

    return p0

    .line 314
    :pswitch_4
    invoke-static {v1}, Lcom/android/server/spoof/KeyboxVaultService;->enforceSystemUid(I)V

    .line 315
    invoke-static {p1, p2}, Lcom/android/server/spoof/KeyboxVaultService;->handleSetKeybox(Landroid/os/Parcel;Landroid/os/Parcel;)V

    return p0

    .line 311
    :pswitch_5
    invoke-static {v1, p1, p2}, Lcom/android/server/spoof/KeyboxVaultService;->handleGetCachedChain(ILandroid/os/Parcel;Landroid/os/Parcel;)V

    return p0

    .line 308
    :pswitch_6
    invoke-static {v1, p1, p2}, Lcom/android/server/spoof/KeyboxVaultService;->handleSignAttestation(ILandroid/os/Parcel;Landroid/os/Parcel;)V

    return p0

    :goto_0
    const/4 p1, -0x1

    .line 335
    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p1

    .line 342
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleTransact error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeyboxVault"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 343
    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    const/4 p1, -0x2

    .line 344
    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeInt(I)V

    return p0

    :catch_0
    move-exception p1

    .line 339
    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeException(Ljava/lang/Exception;)V

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static handleTriggerFetch(Landroid/os/Parcel;Landroid/os/Parcel;)V
    .locals 6

    const-string v0, "{\"result\":\"error\",\"error\":\""

    .line 1004
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    move p0, v1

    .line 1005
    :goto_0
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 1007
    :try_start_0
    invoke-static {p0}, Lcom/android/server/spoof/KeyboxVaultService;->performAutoOrManualFetch(Z)Lorg/json/JSONObject;

    move-result-object p0

    .line 1008
    const-string v4, "updated"

    const-string v5, "result"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1009
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->forceStopIntegrityTargets()V

    .line 1011
    :cond_1
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 1012
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1013
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1019
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_0
    move-exception p0

    .line 1015
    :try_start_1
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    const/4 v1, -0x1

    .line 1016
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1017
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\"}"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1019
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1
    move-exception p0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1020
    throw p0
.end method

.method private static handleVerifyCurrent(Landroid/os/Parcel;)V
    .locals 11

    .line 1024
    const-string v0, "none"

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1026
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1027
    new-instance v4, Ljava/io/File;

    const-string v5, "/data/system/keybox.xml"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/android/server/spoof/KeyboxVaultService;->readFileBytes(Ljava/io/File;)[B

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v5, 0x0

    .line 1028
    const-string v6, "status"

    const-string v7, "persist.sys.spoof.keybox_status"

    if-eqz v4, :cond_2

    :try_start_1
    array-length v8, v4

    if-nez v8, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x2ee0

    .line 1036
    invoke-static {v0}, Lcom/android/server/spoof/KeyboxVaultService;->fetchGoogleCrl(I)Ljava/util/Map;

    move-result-object v0

    .line 1037
    invoke-static {v4, v0}, Lcom/android/server/spoof/KeyboxVaultService;->validateKeyboxBytes([BLjava/util/Map;)Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;

    move-result-object v4

    .line 1038
    invoke-virtual {v4}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->statusCode()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 1040
    const-string v0, "persist.sys.spoof.keybox_checked"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x3e8

    div-long/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1042
    :cond_1
    invoke-virtual {v4}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->statusCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1043
    const-string v0, "valid"

    invoke-virtual {v4}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->isValidForUse()Z

    move-result v6

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1044
    const-string v0, "certs"

    iget v6, v4, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->certCount:I

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1045
    const-string v0, "expiry"

    iget-object v6, v4, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->earliestExpiry:Ljava/lang/String;

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1046
    const-string v0, "crlChecked"

    iget-boolean v6, v4, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->crlChecked:Z

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1047
    const-string v0, "revoked"

    iget-boolean v6, v4, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->revoked:Z

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1048
    const-string v0, "revokedDetail"

    iget-object v6, v4, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->revokedDetail:Ljava/lang/String;

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1049
    const-string v0, "name"

    const-string v6, "persist.sys.spoof.keybox_name"

    iget-object v4, v4, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->deviceId:Ljava/lang/String;

    invoke-static {v6, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1050
    invoke-virtual {p0}, Landroid/os/Parcel;->writeNoException()V

    .line 1051
    invoke-virtual {p0, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1052
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1058
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 1029
    :cond_2
    :goto_0
    :try_start_2
    invoke-static {v7, v0}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1030
    invoke-virtual {v3, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1031
    invoke-virtual {p0}, Landroid/os/Parcel;->writeNoException()V

    .line 1032
    invoke-virtual {p0, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1033
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1058
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 1054
    :catchall_0
    :try_start_3
    invoke-virtual {p0}, Landroid/os/Parcel;->writeNoException()V

    const/4 v0, -0x1

    .line 1055
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1056
    const-string v0, "{\"status\":\"error\"}"

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1058
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1059
    throw p0
.end method

.method private static hexTo32Bytes(Ljava/lang/String;)[B
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 794
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 795
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-eq v1, v2, :cond_1

    return-object v0

    :cond_1
    const/16 v1, 0x20

    .line 796
    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    mul-int/lit8 v4, v3, 0x2

    .line 798
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    add-int/lit8 v4, v4, 0x1

    .line 799
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4, v6}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    if-ltz v5, :cond_3

    if-gez v4, :cond_2

    goto :goto_1

    :cond_2
    shl-int/lit8 v5, v5, 0x4

    or-int/2addr v4, v5

    int-to-byte v4, v4

    .line 801
    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0

    :cond_4
    return-object v2
.end method

.method private static httpGetBytes(Ljava/lang/String;I)[B
    .locals 7

    const/4 v0, 0x0

    .line 1521
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1522
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1523
    :try_start_1
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 1524
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1525
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 p1, 0x1

    .line 1526
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1527
    const-string p1, "User-Agent"

    const-string v1, "AlwaysStrong/1.0"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1528
    const-string p1, "Accept"

    const-string v1, "*/*"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1529
    const-string p1, "Cache-Control"

    const-string v1, "no-cache"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1530
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    const/16 v1, 0xc8

    if-eq p1, v1, :cond_1

    if-eqz p0, :cond_0

    .line 1546
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-object v0

    .line 1531
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 1532
    :try_start_3
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/16 v2, 0x2000

    .line 1533
    :try_start_4
    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    .line 1536
    :cond_2
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    .line 1537
    invoke-virtual {v1, v2, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v4, v5

    const/high16 v5, 0x400000

    if-le v4, v5, :cond_2

    .line 1541
    :cond_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1542
    :try_start_5
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz p1, :cond_4

    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :cond_4
    if-eqz p0, :cond_5

    .line 1546
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    return-object v2

    :catchall_0
    move-exception v2

    .line 1531
    :try_start_7
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_8
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz p1, :cond_6

    :try_start_9
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p1

    :try_start_a
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_1
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :catchall_4
    move-object p0, v0

    :catchall_5
    if-eqz p0, :cond_7

    .line 1546
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    return-object v0
.end method

.method private static httpGetBytesWithFallback(Ljava/lang/String;I)[B
    .locals 2

    .line 1513
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://evoker.qzz.io"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/spoof/KeyboxVaultService;->httpGetBytes(Ljava/lang/String;I)[B

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1514
    array-length v1, v0

    if-lez v1, :cond_0

    return-object v0

    .line 1515
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://evoker.qzz.io"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/server/spoof/KeyboxVaultService;->httpGetBytes(Ljava/lang/String;I)[B

    move-result-object p0

    return-object p0
.end method

.method private static intArrayToDerSet([I)Lcom/android/internal/org/bouncycastle/asn1/DERSet;
    .locals 7

    .line 717
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 718
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p0, v2

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    int-to-long v5, v3

    invoke-direct {v4, v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v0, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 719
    :cond_0
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    invoke-direct {p0, v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSet;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    return-object p0
.end method

.method private static invalidateAndReloadKeybox()V
    .locals 3

    .line 1245
    sget-object v0, Lcom/android/server/spoof/KeyboxVaultService;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1246
    :try_start_0
    sput-object v1, Lcom/android/server/spoof/KeyboxVaultService;->sParsedKeybox:Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    const-wide/16 v1, -0x1

    .line 1247
    sput-wide v1, Lcom/android/server/spoof/KeyboxVaultService;->sKeyboxMtime:J

    .line 1248
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1249
    sget-object v1, Lcom/android/server/spoof/KeyboxVaultService;->sChainCache:Ljava/util/Map;

    monitor-enter v1

    .line 1250
    :try_start_1
    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 1251
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1252
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->getOrLoadKeybox()Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    return-void

    :catchall_0
    move-exception v0

    .line 1251
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v1

    .line 1248
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method private static isAutoKeyboxEnabled()Z
    .locals 2

    .line 1591
    const-string v0, "persist.sys.spoof.auto_keybox"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static isMasterEnabled()Z
    .locals 3

    .line 1586
    const-string v0, "persist.sys.spoof.master"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "persist.sys.spoof.pif_master"

    const/4 v2, 0x0

    .line 1587
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return v2

    :cond_1
    :goto_0
    return v1
.end method

.method private static isNonZero32([B)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 787
    array-length v1, p0

    const/16 v2, 0x20

    if-eq v1, v2, :cond_0

    goto :goto_1

    .line 788
    :cond_0
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-byte v3, p0, v2

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0
.end method

.method private static isUidEligibleForAttestation(I)Z
    .locals 10

    const/16 v0, 0x2710

    const/4 v1, 0x0

    if-ge p0, v0, :cond_0

    return v1

    .line 840
    :cond_0
    sget-object v0, Lcom/android/server/spoof/KeyboxVaultService;->sContext:Landroid/content/Context;

    const/4 v2, 0x1

    if-nez v0, :cond_1

    return v2

    .line 843
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 844
    invoke-virtual {v3, p0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 845
    array-length v4, p0

    if-nez v4, :cond_2

    goto :goto_3

    .line 847
    :cond_2
    const-string v4, "persist.sys.spoof.tee_all_apps"

    invoke-static {v4, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 850
    array-length v5, p0

    const/4 v6, 0x0

    move v7, v1

    :goto_0
    if-ge v7, v5, :cond_9

    aget-object v8, p0, v7

    .line 851
    sget-object v9, Lcom/android/server/spoof/KeyboxVaultService;->CORE_TARGET_PKGS:Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    return v2

    :cond_3
    if-nez v6, :cond_4

    .line 855
    invoke-static {v0}, Lcom/android/server/spoof/KeyboxVaultService;->loadConfiguredApps(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v6

    :cond_4
    if-eqz v6, :cond_5

    .line 857
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v9, :cond_5

    return v2

    :cond_5
    if-eqz v4, :cond_8

    .line 861
    :try_start_1
    invoke-virtual {v3, v8, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v8

    .line 862
    iget v9, v8, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v9, v2

    if-eqz v9, :cond_6

    move v9, v2

    goto :goto_1

    :cond_6
    move v9, v1

    .line 863
    :goto_1
    iget v8, v8, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    and-int/lit16 v8, v8, 0x80

    if-eqz v8, :cond_7

    move v8, v2

    goto :goto_2

    :cond_7
    move v8, v1

    :goto_2
    if-nez v9, :cond_8

    if-nez v8, :cond_8

    return v2

    :catchall_0
    :cond_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :catchall_1
    :cond_9
    :goto_3
    return v1
.end method

.method static synthetic lambda$onBootCompleted$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 253
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "KeyboxVaultScheduler"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 254
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private static loadConfiguredApps(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 1

    .line 876
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "sys_spoof_apps_json"

    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 877
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 878
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static onBootCompleted(Lcom/android/server/am/ActivityManagerService;)V
    .locals 4

    .line 232
    invoke-static {p0}, Lcom/android/server/spoof/KeyboxVaultService;->captureAms(Lcom/android/server/am/ActivityManagerService;)V

    .line 233
    sget-object p0, Lcom/android/server/spoof/KeyboxVaultService;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 234
    :try_start_0
    sget-boolean v0, Lcom/android/server/spoof/KeyboxVaultService;->sBootScheduled:Z

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 235
    sput-boolean v0, Lcom/android/server/spoof/KeyboxVaultService;->sBootScheduled:Z

    .line 236
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 237
    const-string p0, "KeyboxVault"

    const-string v0, "SystemServer KeyboxVault initialized (rootless in-framework mode)."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    :try_start_1
    new-instance p0, Ljava/io/File;

    const-string v0, "/data/system/keybox.xml"

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 242
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_1

    .line 243
    :try_start_2
    const-string p0, "/data/system/keybox.xml"

    const/16 v0, 0x180

    invoke-static {p0, v0}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 244
    :catchall_0
    :try_start_3
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->getOrLoadKeybox()Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    .line 246
    :cond_1
    new-instance p0, Ljava/io/File;

    const-string v0, "/data/local/tmp/keybox.xml"

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 248
    const-string v0, "KeyboxVault"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Initial keybox warm-up warning: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    :goto_0
    :try_start_4
    new-instance p0, Lcom/android/server/spoof/KeyboxVaultService$0;

    invoke-direct {p0}, Lcom/android/server/spoof/KeyboxVaultService$0;-><init>()V

    invoke-static {p0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p0

    sput-object p0, Lcom/android/server/spoof/KeyboxVaultService;->sScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    .line 258
    new-instance v0, Lcom/android/server/spoof/KeyboxVaultService$2;

    invoke-direct {v0}, Lcom/android/server/spoof/KeyboxVaultService$2;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x14

    invoke-interface {p0, v0, v2, v3, v1}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    .line 260
    const-string v0, "KeyboxVault"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed starting boot/daily scheduler: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void

    :catchall_3
    move-exception v0

    .line 236
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw v0
.end method

.method private static parseKeybox([B)Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;
    .locals 18

    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1257
    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v2

    .line 1258
    invoke-virtual {v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v2

    .line 1259
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v2, v3}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v2

    .line 1260
    invoke-interface {v2}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/Element;->normalize()V

    .line 1262
    const-string v3, "Keybox"

    invoke-interface {v2, v3}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v3

    .line 1263
    invoke-interface {v3}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v4

    if-nez v4, :cond_0

    return-object v1

    .line 1265
    :cond_0
    new-instance v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;

    invoke-direct {v4, v1}, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;-><init>(Lcom/android/server/spoof/KeyboxVaultService-IA;)V

    .line 1266
    iput-object v0, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->rawXml:[B

    const/4 v0, 0x0

    .line 1267
    invoke-interface {v3, v0}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    check-cast v3, Lorg/w3c/dom/Element;

    .line 1268
    const-string v5, "DeviceID"

    invoke-interface {v3, v5}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1269
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    const-string v3, ""

    :goto_0
    iput-object v3, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->deviceId:Ljava/lang/String;

    .line 1271
    const-string v3, "X.509"

    invoke-static {v3}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v3

    .line 1274
    const-string v5, "Key"

    invoke-interface {v2, v5}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v2

    move v5, v0

    move-object v6, v1

    .line 1275
    :goto_1
    invoke-interface {v2}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v7

    if-ge v5, v7, :cond_d

    .line 1276
    invoke-interface {v2, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v7

    check-cast v7, Lorg/w3c/dom/Element;

    .line 1277
    const-string v8, "algorithm"

    invoke-interface {v7, v8}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1278
    const-string v9, "ecdsa"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    .line 1279
    const-string v10, "rsa"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v9, :cond_3

    if-nez v8, :cond_3

    :cond_2
    :goto_2
    move-object/from16 v17, v2

    goto/16 :goto_6

    .line 1282
    :cond_3
    const-string v8, "PrivateKey"

    invoke-interface {v7, v8}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v8

    .line 1283
    const-string v10, "Certificate"

    invoke-interface {v7, v10}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v7

    .line 1284
    invoke-interface {v8}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v7}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v10

    if-nez v10, :cond_4

    goto :goto_2

    .line 1286
    :cond_4
    invoke-interface {v8, v0}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v8

    invoke-interface {v8}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 1287
    invoke-static {v8, v9}, Lcom/android/server/spoof/KeyboxVaultService;->parsePemPrivateKey(Ljava/lang/String;Z)Ljava/security/PrivateKey;

    move-result-object v8

    if-nez v8, :cond_5

    goto :goto_2

    .line 1290
    :cond_5
    new-instance v10, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move v11, v0

    move v13, v11

    move-object v12, v1

    move-object v14, v12

    move-object v15, v14

    .line 1296
    :goto_3
    invoke-interface {v7}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v0

    if-ge v11, v0, :cond_a

    .line 1297
    invoke-interface {v7, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1298
    const-string v1, "-----BEGIN CERTIFICATE-----"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    move-object/from16 v17, v2

    goto :goto_4

    .line 1299
    :cond_6
    new-instance v1, Ljava/io/ByteArrayInputStream;

    move-object/from16 v17, v2

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1300
    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1299
    invoke-virtual {v3, v1}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 1301
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v1

    .line 1302
    invoke-virtual {v10, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    if-nez v12, :cond_7

    .line 1304
    new-instance v2, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    invoke-direct {v2, v1}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;-><init>([B)V

    .line 1305
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getNotBefore()Ljava/util/Date;

    move-result-object v1

    .line 1306
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v12

    move-object v14, v1

    move-object v15, v12

    move-object v12, v2

    .line 1308
    :cond_7
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v0

    if-eqz v0, :cond_9

    if-eqz v6, :cond_8

    .line 1309
    invoke-virtual {v0, v6}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v1

    if-eqz v1, :cond_9

    :cond_8
    move-object v6, v0

    :cond_9
    add-int/lit8 v13, v13, 0x1

    :goto_4
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, v17

    const/4 v1, 0x0

    goto :goto_3

    :cond_a
    move-object/from16 v17, v2

    if-eqz v12, :cond_c

    if-lez v13, :cond_c

    .line 1316
    new-instance v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;-><init>(Lcom/android/server/spoof/KeyboxVaultService-IA;)V

    .line 1317
    iput-object v8, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->privateKey:Ljava/security/PrivateKey;

    .line 1318
    iput-boolean v9, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->isEc:Z

    .line 1319
    iput-object v12, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerHolder:Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    .line 1320
    iput-object v14, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotBefore:Ljava/util/Date;

    .line 1321
    iput-object v15, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotAfter:Ljava/util/Date;

    .line 1322
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->caChainConcatDer:[B

    .line 1323
    iput v13, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->certCount:I

    if-eqz v9, :cond_b

    .line 1324
    iput-object v0, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->ecKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    goto :goto_5

    .line 1325
    :cond_b
    iput-object v0, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->rsaKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    .line 1326
    :goto_5
    iget v0, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->totalCertCount:I

    add-int/2addr v0, v13

    iput v0, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->totalCertCount:I

    :cond_c
    :goto_6
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v2, v17

    const/4 v0, 0x0

    const/4 v1, 0x0

    goto/16 :goto_1

    :cond_d
    if-eqz v6, :cond_e

    .line 1331
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1332
    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 1333
    invoke-virtual {v0, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->earliestExpiry:Ljava/lang/String;

    .line 1336
    :cond_e
    iget-object v0, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->ecKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;

    if-nez v0, :cond_10

    iget-object v0, v4, Lcom/android/server/spoof/KeyboxVaultService$ParsedKeybox;->rsaKey:Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_f

    goto :goto_7

    :cond_f
    const/16 v16, 0x0

    return-object v16

    :cond_10
    :goto_7
    return-object v4

    :catchall_0
    move-exception v0

    .line 1338
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "parseKeybox failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeyboxVault"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v16, 0x0

    return-object v16
.end method

.method private static parsePemPrivateKey(Ljava/lang/String;Z)Ljava/security/PrivateKey;
    .locals 4

    .line 1349
    const-string v0, ""

    :try_start_0
    const-string v1, "BEGIN EC PRIVATE KEY"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    .line 1350
    const-string v2, "BEGIN RSA PRIVATE KEY"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 1351
    const-string v3, "-----BEGIN [^-]+-----"

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "-----END [^-]+-----"

    .line 1352
    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "\\s+"

    .line 1353
    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 1354
    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    if-eqz v1, :cond_1

    .line 1358
    invoke-static {p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/org/bouncycastle/asn1/sec/ECPrivateKey;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/sec/ECPrivateKey;

    move-result-object p0

    .line 1359
    invoke-virtual {p0}, Lcom/android/internal/org/bouncycastle/asn1/sec/ECPrivateKey;->getParametersObject()Lcom/android/internal/org/bouncycastle/asn1/ASN1Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1362
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    const-string v1, "1.2.840.10045.3.1.7"

    invoke-direct {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;-><init>(Ljava/lang/String;)V

    .line 1364
    :cond_0
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    sget-object v2, Lcom/android/internal/org/bouncycastle/asn1/x9/X9ObjectIdentifiers;->id_ecPublicKey:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    invoke-direct {v1, v2, v0}, Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 1365
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    invoke-direct {v0, v1, p0}, Lcom/android/internal/org/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 1366
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/pkcs/PrivateKeyInfo;->getEncoded()[B

    move-result-object p0

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_2

    .line 1368
    invoke-static {p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/org/bouncycastle/asn1/pkcs/RSAPrivateKey;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/pkcs/RSAPrivateKey;

    move-result-object p0

    .line 1369
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    sget-object v1, Lcom/android/internal/org/bouncycastle/asn1/pkcs/PKCSObjectIdentifiers;->rsaEncryption:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    sget-object v2, Lcom/android/internal/org/bouncycastle/asn1/DERNull;->INSTANCE:Lcom/android/internal/org/bouncycastle/asn1/DERNull;

    invoke-direct {v0, v1, v2}, Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 1370
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    invoke-direct {v1, v0, p0}, Lcom/android/internal/org/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 1371
    invoke-virtual {v1}, Lcom/android/internal/org/bouncycastle/asn1/pkcs/PrivateKeyInfo;->getEncoded()[B

    move-result-object p0

    :cond_2
    :goto_0
    if-eqz p1, :cond_3

    .line 1376
    const-string v0, "EC"

    goto :goto_1

    :cond_3
    const-string v0, "RSA"

    :goto_1
    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    .line 1377
    new-instance v1, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-direct {v1, p0}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1379
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "parsePemPrivateKey failed (ec="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "): "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "KeyboxVault"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static patchHardwareEnforced(Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;
    .locals 10

    .line 584
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    move v4, v2

    .line 588
    :goto_0
    invoke-virtual {p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v5

    const/16 v6, 0x2c0

    const/4 v7, 0x1

    if-ge v4, v5, :cond_3

    .line 589
    invoke-virtual {p0, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v5

    .line 590
    instance-of v8, v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;

    if-eqz v8, :cond_2

    .line 591
    check-cast v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;

    .line 592
    invoke-virtual {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;->getTagNo()I

    move-result v8

    .line 593
    invoke-virtual {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;->getBaseObject()Lcom/android/internal/org/bouncycastle/asn1/ASN1Object;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Object;->toASN1Primitive()Lcom/android/internal/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v5

    if-ne v8, v6, :cond_1

    .line 594
    instance-of v6, v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    if-eqz v6, :cond_1

    .line 595
    check-cast v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    .line 596
    invoke-virtual {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v6

    if-lt v6, v7, :cond_0

    invoke-virtual {v5, v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v6

    instance-of v6, v6, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    if-eqz v6, :cond_0

    .line 597
    invoke-virtual {v5, v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v1

    check-cast v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    invoke-virtual {v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    move-result-object v1

    .line 599
    :cond_0
    invoke-virtual {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v6

    const/4 v7, 0x4

    if-lt v6, v7, :cond_2

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v7

    instance-of v7, v7, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    if-eqz v7, :cond_2

    .line 600
    invoke-virtual {v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v3

    check-cast v3, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    invoke-virtual {v3}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    move-result-object v3

    goto :goto_1

    .line 603
    :cond_1
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    const/16 p0, 0x2be

    .line 609
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    const-wide/16 v8, 0x0

    invoke-direct {v4, v8, v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v0, p0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v1, v3}, Lcom/android/server/spoof/KeyboxVaultService;->buildRootOfTrust([B[B)Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p0, 0x2c1

    .line 613
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 614
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->getOsVersionInt()I

    move-result v3

    int-to-long v3, v3

    invoke-direct {v1, v3, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v0, p0, v1}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 617
    :cond_4
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->getActivePatchInts()[I

    move-result-object p0

    .line 618
    aget v1, p0, v2

    if-lez v1, :cond_5

    const/16 v1, 0x2c2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v2, p0, v2

    int-to-long v4, v2

    invoke-direct {v3, v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v0, v1, v3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 619
    :cond_5
    aget v1, p0, v7

    if-lez v1, :cond_6

    const/16 v1, 0x2ce

    .line 620
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v3, p0, v7

    int-to-long v3, v3

    invoke-direct {v2, v3, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v0, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x2cf

    .line 621
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget p0, p0, v7

    int-to-long v3, p0

    invoke-direct {v2, v3, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v0, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    :cond_6
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 625
    invoke-virtual {v0}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 626
    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    invoke-direct {v2, v7, v3, v1}, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;-><init>(ZILcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    invoke-virtual {p0, v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    goto :goto_2

    .line 628
    :cond_7
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v0, p0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    return-object v0
.end method

.method private static performAutoOrManualFetch(Z)Lorg/json/JSONObject;
    .locals 25

    .line 1067
    const-string v0, "persist.sys.spoof.keybox_source"

    const-string v1, ""

    const-string v2, "error"

    const-string v3, "result"

    .line 0
    const-string v4, "Base64 decode failed: "

    .line 1067
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 1069
    :try_start_0
    new-instance v6, Ljava/io/File;

    const-string v7, "/data/system/keybox.xml"

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lcom/android/server/spoof/KeyboxVaultService;->readFileBytes(Ljava/io/File;)[B

    move-result-object v6

    .line 1070
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x3a98

    .line 1071
    invoke-static {v8}, Lcom/android/server/spoof/KeyboxVaultService;->fetchGoogleCrl(I)Ljava/util/Map;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 1073
    const-string v9, "filename"

    const-string v10, "sha256_xml"

    const-string v11, "persist.sys.spoof.keybox_srv_status"

    const-string v12, "offline"

    const-string v13, "persist.sys.spoof.keybox_name"

    const-string v14, "name"

    const-wide/16 v17, 0x3e8

    const-string v15, "persist.sys.spoof.keybox_checked"

    move-object/from16 v16, v4

    const-string v4, "persist.sys.spoof.keybox_status"

    move-object/from16 v19, v0

    const-string v0, "status"

    move-object/from16 v20, v2

    const-string v2, "up_to_date"

    if-nez p0, :cond_5

    if-nez v8, :cond_0

    .line 1075
    :try_start_1
    invoke-virtual {v5, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v5

    :cond_0
    if-eqz v6, :cond_5

    move-object/from16 v21, v12

    .line 1078
    array-length v12, v6

    if-lez v12, :cond_4

    .line 1079
    invoke-static {v6, v8}, Lcom/android/server/spoof/KeyboxVaultService;->validateKeyboxBytes([BLjava/util/Map;)Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;

    move-result-object v12

    move-object/from16 v22, v6

    .line 1080
    invoke-virtual {v12}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->statusCode()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1081
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v23

    div-long v23, v23, v17

    invoke-static/range {v23 .. v24}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v15, v6}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1082
    invoke-virtual {v12}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->isValidForUse()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1084
    const-string v6, "custom"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1085
    invoke-virtual {v5, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1086
    invoke-virtual {v12}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->statusCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1087
    iget-object v0, v12, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->deviceId:Ljava/lang/String;

    invoke-static {v13, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v5

    .line 1090
    :cond_1
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->fetchMirrorMeta()Lorg/json/JSONObject;

    move-result-object v6

    .line 1091
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->fetchMirrorStatus()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 1092
    invoke-static {v11, v7}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    if-eqz v6, :cond_3

    .line 1094
    invoke-virtual {v6, v10, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v23, v15

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 1095
    invoke-static/range {v22 .. v22}, Lcom/android/server/spoof/KeyboxVaultService;->sha256Hex([B)Ljava/lang/String;

    move-result-object v15

    .line 1096
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v24

    if-nez v24, :cond_7

    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 1097
    invoke-virtual {v5, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1098
    invoke-virtual {v12}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->statusCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1099
    iget-object v0, v12, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->deviceId:Ljava/lang/String;

    invoke-virtual {v6, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/spoof/KeyboxVaultService;->stripXmlExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v5

    .line 1103
    :cond_3
    invoke-virtual {v5, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1104
    invoke-virtual {v12}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->statusCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v5

    :cond_4
    move-object/from16 v22, v6

    goto :goto_0

    :cond_5
    move-object/from16 v22, v6

    move-object/from16 v21, v12

    :cond_6
    :goto_0
    move-object/from16 v23, v15

    .line 1111
    :cond_7
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->fetchMirrorMeta()Lorg/json/JSONObject;

    move-result-object v6

    .line 1112
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->fetchMirrorStatus()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_8

    .line 1113
    invoke-static {v11, v7}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1115
    :cond_8
    const-string v11, "/key"

    const/16 v12, 0x61a8

    invoke-static {v11, v12}, Lcom/android/server/spoof/KeyboxVaultService;->httpGetBytesWithFallback(Ljava/lang/String;I)[B

    move-result-object v11

    if-eqz v11, :cond_15

    .line 1116
    array-length v12, v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v12, :cond_9

    goto/16 :goto_5

    .line 1124
    :cond_9
    :try_start_2
    new-instance v12, Ljava/lang/String;

    sget-object v15, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v12, v11, v15}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v11, "\\s+"

    invoke-virtual {v12, v11, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    .line 1125
    invoke-static {v11, v12}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v11, :cond_14

    .line 1132
    :try_start_3
    array-length v15, v11

    const/16 v12, 0x64

    if-ge v15, v12, :cond_a

    goto/16 :goto_4

    .line 1138
    :cond_a
    invoke-static {v11}, Lcom/android/server/spoof/KeyboxVaultService;->sha256Hex([B)Ljava/lang/String;

    move-result-object v12

    if-eqz v6, :cond_d

    .line 1142
    invoke-virtual {v6, v10, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 1143
    invoke-virtual {v6, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/android/server/spoof/KeyboxVaultService;->stripXmlExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1144
    const-string v15, "updated_at"

    invoke-virtual {v6, v15, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1145
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v15

    move-object/from16 v24, v1

    const/16 v1, 0xa

    if-lt v15, v1, :cond_b

    const/4 v15, 0x0

    invoke-virtual {v6, v15, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 1146
    :cond_b
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-nez v1, :cond_c

    move-object/from16 v1, v20

    .line 1147
    :try_start_4
    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1148
    const-string v0, "SHA-256 checksum mismatch vs mirror metadata."

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v5

    :cond_c
    move-object/from16 v1, v20

    goto :goto_1

    :cond_d
    move-object/from16 v24, v1

    move-object/from16 v1, v20

    move-object/from16 v6, v24

    move-object v9, v6

    .line 1153
    :goto_1
    invoke-static {v11, v8}, Lcom/android/server/spoof/KeyboxVaultService;->validateKeyboxBytes([BLjava/util/Map;)Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;

    move-result-object v8

    .line 1154
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_f

    .line 1155
    iget-object v9, v8, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->deviceId:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_e

    const-string v9, "evoker-keybox"

    goto :goto_2

    :cond_e
    iget-object v9, v8, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->deviceId:Ljava/lang/String;

    .line 1158
    :cond_f
    :goto_2
    invoke-virtual {v5, v14, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1159
    const-string v10, "updatedAt"

    invoke-virtual {v5, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1160
    const-string v6, "serverStatus"

    if-eqz v7, :cond_10

    goto :goto_3

    :cond_10
    move-object/from16 v7, v24

    :goto_3
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1161
    const-string v6, "certs"

    iget v7, v8, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->certCount:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1162
    const-string v6, "hasEc"

    iget-boolean v7, v8, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->hasEcKey:Z

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1163
    const-string v6, "expiry"

    iget-object v7, v8, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->earliestExpiry:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1164
    const-string v6, "crlChecked"

    iget-boolean v7, v8, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->crlChecked:Z

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1165
    const-string v6, "revoked"

    iget-boolean v7, v8, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->revoked:Z

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1166
    const-string v6, "revokedDetail"

    iget-object v7, v8, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->revokedDetail:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1167
    invoke-virtual {v8}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->statusCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1168
    iget-object v0, v8, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->error:Ljava/lang/String;

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1170
    invoke-virtual {v8}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->isValidForUse()Z

    move-result v0

    if-nez v0, :cond_11

    .line 1171
    const-string v0, "rejected"

    invoke-virtual {v5, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return-object v5

    .line 1175
    :cond_11
    const-string v0, "auto"

    const-string v6, "0"

    const-string v7, "persist.sys.spoof.keybox_cleared"

    if-eqz v22, :cond_12

    move-object/from16 v10, v22

    :try_start_5
    array-length v14, v10

    if-lez v14, :cond_12

    .line 1176
    invoke-static {v10}, Lcom/android/server/spoof/KeyboxVaultService;->sha256Hex([B)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_12

    const-string v10, "1"

    .line 1177
    invoke-static {v7, v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_12

    .line 1180
    invoke-static {v13, v9}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v10, v19

    .line 1181
    invoke-static {v10, v0}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1182
    invoke-virtual {v8}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->statusCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1183
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    div-long v6, v6, v17

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v12, v23

    invoke-static {v12, v0}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1184
    invoke-virtual {v5, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v5

    :cond_12
    move-object/from16 v10, v19

    move-object/from16 v12, v23

    .line 1188
    invoke-static {v11}, Lcom/android/server/spoof/KeyboxVaultService;->writeKeyboxAtomically([B)Z

    move-result v2

    if-nez v2, :cond_13

    .line 1189
    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1190
    const-string v0, "Failed writing /data/system/keybox.xml"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v5

    .line 1194
    :cond_13
    invoke-static {v7, v6}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1195
    invoke-static {v10, v0}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1196
    invoke-static {v13, v9}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1197
    invoke-virtual {v8}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->statusCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1198
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    div-long v6, v6, v17

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/android/server/spoof/KeyboxVaultService;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1199
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->invalidateAndReloadKeybox()V

    .line 1201
    const-string v0, "updated"

    invoke-virtual {v5, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v5

    :cond_14
    :goto_4
    move-object/from16 v1, v20

    .line 1133
    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1134
    const-string v0, "Decoded keybox payload is empty or corrupted."

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v5

    :catchall_0
    move-exception v0

    move-object/from16 v1, v20

    .line 1127
    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1128
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v16

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_8

    :cond_15
    :goto_5
    move-object/from16 v1, v20

    move-object/from16 v0, v21

    .line 1117
    invoke-virtual {v5, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1118
    const-string v0, "Could not download keybox from AlwaysStrong mirror."

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    return-object v5

    :catchall_1
    move-exception v0

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object/from16 v1, v20

    goto :goto_6

    :catchall_3
    move-exception v0

    move-object v1, v2

    .line 1205
    :goto_6
    :try_start_6
    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1206
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_16

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_7
    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_4
    :goto_8
    return-object v5
.end method

.method private static readFileBytes(Ljava/io/File;)[B
    .locals 6

    .line 1573
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 1574
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1575
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v2, 0x1000

    .line 1576
    :try_start_2
    new-array v2, v2, [B

    .line 1578
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1579
    :cond_1
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1580
    :try_start_3
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    return-object v2

    :catchall_0
    move-exception v2

    .line 1574
    :try_start_5
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_7
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    :cond_2
    :goto_3
    return-object v1
.end method

.method private static resignLeafHack([BLcom/android/server/spoof/KeyboxVaultService$KeyMaterial;[BI)[B
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, 0x0

    .line 492
    :try_start_0
    new-instance v3, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    move-object/from16 v4, p0

    invoke-direct {v3, v4}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;-><init>([B)V

    .line 493
    sget-object v4, Lcom/android/server/spoof/KeyboxVaultService;->OID_KEY_ATTESTATION:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    invoke-virtual {v3, v4}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getExtension(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;)Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;

    move-result-object v5

    if-nez v5, :cond_0

    return-object v2

    .line 498
    :cond_0
    invoke-virtual {v5}, Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;->getParsedValue()Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v5

    invoke-static {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object v5

    .line 499
    invoke-virtual {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v6

    const/16 v7, 0x8

    if-ge v6, v7, :cond_1

    return-object v2

    :cond_1
    const/4 v6, 0x0

    .line 503
    invoke-virtual {v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v7

    invoke-static {v7}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    move-result-object v7

    const/4 v8, 0x1

    .line 504
    invoke-virtual {v5, v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v9

    invoke-static {v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    move-result-object v9

    const/4 v10, 0x2

    .line 505
    invoke-virtual {v5, v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v11

    invoke-static {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    move-result-object v11

    const/4 v12, 0x3

    .line 506
    invoke-virtual {v5, v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v12

    invoke-static {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    move-result-object v12

    const/4 v13, 0x4

    .line 507
    invoke-virtual {v5, v13}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v13

    invoke-static {v13}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    move-result-object v13

    const/4 v14, 0x5

    .line 508
    invoke-virtual {v5, v14}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v14

    invoke-static {v14}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    move-result-object v14

    const/4 v15, 0x6

    .line 509
    invoke-virtual {v5, v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v15

    invoke-static {v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v2

    const/4 v2, 0x7

    .line 510
    :try_start_1
    invoke-virtual {v5, v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object v2

    .line 513
    invoke-virtual {v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;->intValueExact()I

    move-result v5

    if-ge v5, v8, :cond_3

    move/from16 v9, p3

    if-ne v9, v10, :cond_2

    goto :goto_0

    :cond_2
    move v10, v8

    :goto_0
    move v5, v10

    .line 515
    :cond_3
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;->intValueExact()I

    move-result v9

    if-ge v9, v8, :cond_4

    move v9, v5

    .line 518
    :cond_4
    invoke-static {v2}, Lcom/android/server/spoof/KeyboxVaultService;->patchHardwareEnforced(Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object v2

    .line 520
    new-instance v10, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 521
    invoke-virtual {v10, v7}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 522
    new-instance v7, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v7, v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    invoke-virtual {v10, v7}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 523
    invoke-virtual {v10, v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 524
    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v5, v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    invoke-virtual {v10, v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    if-eqz v1, :cond_5

    .line 525
    new-instance v13, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v13, v1}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    :cond_5
    invoke-virtual {v10, v13}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 526
    invoke-virtual {v10, v14}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 527
    invoke-virtual {v10, v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 528
    invoke-virtual {v10, v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 529
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v1, v10}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    .line 532
    invoke-virtual {v3}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 533
    invoke-virtual {v2}, Ljava/math/BigInteger;->signum()I

    move-result v5

    if-gtz v5, :cond_7

    .line 534
    :cond_6
    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    :cond_7
    move-object v11, v2

    .line 536
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    .line 537
    invoke-virtual {v3}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getNotBefore()Ljava/util/Date;

    move-result-object v5

    if-nez v5, :cond_8

    .line 538
    new-instance v5, Ljava/util/Date;

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    const-wide/32 v12, 0xea60

    sub-long/2addr v9, v12

    invoke-direct {v5, v9, v10}, Ljava/util/Date;-><init>(J)V

    .line 539
    :cond_8
    iget-object v7, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotBefore:Ljava/util/Date;

    if-eqz v7, :cond_9

    iget-object v7, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotBefore:Ljava/util/Date;

    invoke-virtual {v5, v7}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 540
    iget-object v5, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotBefore:Ljava/util/Date;

    .line 542
    :cond_9
    invoke-virtual {v3}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getNotAfter()Ljava/util/Date;

    move-result-object v7

    if-eqz v7, :cond_a

    .line 543
    invoke-virtual {v7, v2}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 544
    :cond_a
    new-instance v7, Ljava/util/Date;

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    const-wide v12, 0x757b12c00L

    add-long/2addr v9, v12

    invoke-direct {v7, v9, v10}, Ljava/util/Date;-><init>(J)V

    .line 546
    :cond_b
    iget-object v9, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotAfter:Ljava/util/Date;

    if-eqz v9, :cond_c

    iget-object v9, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotAfter:Ljava/util/Date;

    invoke-virtual {v7, v9}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 547
    iget-object v7, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotAfter:Ljava/util/Date;

    .line 549
    :cond_c
    invoke-virtual {v7, v5}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v9

    if-eqz v9, :cond_f

    .line 550
    iget-object v5, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotBefore:Ljava/util/Date;

    if-eqz v5, :cond_d

    iget-object v5, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotBefore:Ljava/util/Date;

    goto :goto_1

    :cond_d
    move-object v5, v2

    .line 551
    :goto_1
    iget-object v7, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotAfter:Ljava/util/Date;

    if-eqz v7, :cond_e

    iget-object v2, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerNotAfter:Ljava/util/Date;

    move-object v7, v2

    goto :goto_2

    :cond_e
    new-instance v7, Ljava/util/Date;

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    const-wide/32 v12, 0x5265c00

    add-long/2addr v9, v12

    invoke-direct {v7, v9, v10}, Ljava/util/Date;-><init>(J)V

    :cond_f
    :goto_2
    move-object v12, v5

    move-object v13, v7

    .line 554
    iget-object v2, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->issuerHolder:Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    invoke-virtual {v2}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getSubject()Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    move-result-object v10

    .line 555
    invoke-virtual {v3}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getSubject()Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    move-result-object v2

    if-nez v2, :cond_10

    .line 556
    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    const-string v5, "CN=Android Keystore Key"

    invoke-direct {v2, v5}, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;-><init>(Ljava/lang/String;)V

    :cond_10
    move-object v14, v2

    .line 557
    invoke-virtual {v3}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getSubjectPublicKeyInfo()Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;

    move-result-object v15

    .line 559
    new-instance v9, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    invoke-direct/range {v9 .. v15}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;-><init>(Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;Ljava/math/BigInteger;Ljava/util/Date;Ljava/util/Date;Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;)V

    .line 562
    sget-object v2, Lcom/android/server/spoof/KeyboxVaultService;->OID_KEY_USAGE:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    invoke-virtual {v3, v2}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getExtension(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;)Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 564
    invoke-virtual {v9, v2}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->addExtension(Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;)Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    goto :goto_3

    .line 566
    :cond_11
    sget-object v2, Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;->keyUsage:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    new-instance v3, Lcom/android/internal/org/bouncycastle/asn1/x509/KeyUsage;

    const/16 v5, 0x80

    invoke-direct {v3, v5}, Lcom/android/internal/org/bouncycastle/asn1/x509/KeyUsage;-><init>(I)V

    invoke-virtual {v9, v2, v8, v3}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->addExtension(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;ZLcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    .line 568
    :goto_3
    invoke-virtual {v9, v4, v6, v1}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->addExtension(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;ZLcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    .line 570
    iget-boolean v1, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->isEc:Z

    if-eqz v1, :cond_12

    const-string v1, "SHA256withECDSA"

    goto :goto_4

    :cond_12
    const-string v1, "SHA256withRSA"

    .line 571
    :goto_4
    new-instance v2, Lcom/android/internal/org/bouncycastle/operator/jcajce/JcaContentSignerBuilder;

    invoke-direct {v2, v1}, Lcom/android/internal/org/bouncycastle/operator/jcajce/JcaContentSignerBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/android/server/spoof/KeyboxVaultService$KeyMaterial;->privateKey:Ljava/security/PrivateKey;

    invoke-virtual {v2, v0}, Lcom/android/internal/org/bouncycastle/operator/jcajce/JcaContentSignerBuilder;->build(Ljava/security/PrivateKey;)Lcom/android/internal/org/bouncycastle/operator/ContentSigner;

    move-result-object v0

    .line 572
    invoke-virtual {v9, v0}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->build(Lcom/android/internal/org/bouncycastle/operator/ContentSigner;)Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getEncoded()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object/from16 v16, v2

    .line 574
    :goto_5
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "resignLeafHack failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeyboxVault"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v16
.end method

.method private static runScheduledAutoCheck()V
    .locals 11

    .line 265
    const-string v0, "KeyboxVault"

    const-string v1, "Auto-fetched & verified new keybox: "

    const-string v2, "Scheduled keybox check result="

    const-string v3, "Boot check offline (retry "

    const-string v4, "Scheduled auto-check error: "

    const-wide/32 v5, 0x15180

    .line 267
    :try_start_0
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->isMasterEnabled()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->isAutoKeyboxEnabled()Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v7, "1"

    const-string v8, "persist.sys.spoof.keybox_cleared"

    const-string v9, "0"

    .line 268
    invoke-static {v8, v9}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    const/4 v7, 0x0

    .line 269
    invoke-static {v7}, Lcom/android/server/spoof/KeyboxVaultService;->performAutoOrManualFetch(Z)Lorg/json/JSONObject;

    move-result-object v7

    .line 270
    const-string v8, "result"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 271
    const-string v9, "offline"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x3

    if-eqz v9, :cond_0

    sget v9, Lcom/android/server/spoof/KeyboxVaultService;->sBootOfflineRetries:I

    if-ge v9, v10, :cond_0

    add-int/lit8 v9, v9, 0x1

    .line 272
    sput v9, Lcom/android/server/spoof/KeyboxVaultService;->sBootOfflineRetries:I

    const-wide/16 v5, 0x12c

    .line 274
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/3 in 5m)."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 276
    :cond_0
    sput v10, Lcom/android/server/spoof/KeyboxVaultService;->sBootOfflineRetries:I

    .line 277
    const-string v3, "updated"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 278
    const-string v2, "name"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    invoke-static {}, Lcom/android/server/spoof/KeyboxVaultService;->forceStopIntegrityTargets()V

    goto :goto_0

    .line 281
    :cond_1
    const-string v1, "status"

    .line 282
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " status="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 281
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 289
    :cond_2
    :goto_0
    sget-object v0, Lcom/android/server/spoof/KeyboxVaultService;->sScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_3

    .line 290
    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result v1

    if-nez v1, :cond_3

    .line 291
    new-instance v1, Lcom/android/server/spoof/KeyboxVaultService$2;

    invoke-direct {v1}, Lcom/android/server/spoof/KeyboxVaultService$2;-><init>()V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v5, v6, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void

    :catchall_0
    move-exception v1

    .line 287
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 289
    sget-object v0, Lcom/android/server/spoof/KeyboxVaultService;->sScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_3

    .line 290
    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result v1

    if-nez v1, :cond_3

    .line 291
    new-instance v1, Lcom/android/server/spoof/KeyboxVaultService$2;

    invoke-direct {v1}, Lcom/android/server/spoof/KeyboxVaultService$2;-><init>()V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v5, v6, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    :cond_3
    return-void

    :catchall_1
    move-exception v0

    .line 289
    sget-object v1, Lcom/android/server/spoof/KeyboxVaultService;->sScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v1, :cond_4

    .line 290
    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result v2

    if-nez v2, :cond_4

    .line 291
    new-instance v2, Lcom/android/server/spoof/KeyboxVaultService$2;

    invoke-direct {v2}, Lcom/android/server/spoof/KeyboxVaultService$2;-><init>()V

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v1, v2, v5, v6, v3}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 293
    :cond_4
    throw v0
.end method

.method private static setPropSafe(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1596
    :cond_0
    :try_start_0
    const-string p1, ""

    .line 1597
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5a

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 1598
    :cond_1
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static sha256Bytes([B)[B
    .locals 1

    .line 1604
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/16 p0, 0x20

    .line 1606
    new-array p0, p0, [B

    return-object p0
.end method

.method private static sha256Hex([B)Ljava/lang/String;
    .locals 0

    .line 1611
    invoke-static {p0}, Lcom/android/server/spoof/KeyboxVaultService;->sha256Bytes([B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/spoof/KeyboxVaultService;->bytesToHex([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stripXmlExt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 1624
    const-string p0, ""

    return-object p0

    .line 1625
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1626
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1627
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static validateKeyboxBytes([BLjava/util/Map;)Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;"
        }
    .end annotation

    .line 1385
    const-string v0, "Keybox"

    new-instance v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;-><init>(Lcom/android/server/spoof/KeyboxVaultService-IA;)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p1, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v3

    .line 1386
    :goto_0
    iput-boolean v5, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->crlChecked:Z

    .line 1388
    :try_start_0
    new-instance v5, Ljava/lang/String;

    array-length v6, p0

    const/16 v7, 0x1000

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, p0, v3, v6, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 1389
    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "AndroidAttestation"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1390
    const-string p0, "Missing <Keybox> element"

    iput-object p0, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->error:Ljava/lang/String;

    return-object v1

    .line 1393
    :cond_1
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v5

    .line 1394
    invoke-virtual {v5}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v5

    .line 1395
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v5, v6}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object p0

    .line 1396
    invoke-interface {p0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v5

    invoke-interface {v5}, Lorg/w3c/dom/Element;->normalize()V

    .line 1398
    invoke-interface {p0, v0}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 1399
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v5

    if-nez v5, :cond_2

    .line 1400
    const-string p0, "No <Keybox> element"

    iput-object p0, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->error:Ljava/lang/String;

    return-object v1

    .line 1403
    :cond_2
    invoke-interface {v0, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Element;

    const-string v5, "DeviceID"

    invoke-interface {v0, v5}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1404
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    const-string v0, ""

    :goto_1
    iput-object v0, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->deviceId:Ljava/lang/String;

    .line 1406
    const-string v0, "Key"

    invoke-interface {p0, v0}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    move v5, v3

    .line 1407
    :goto_2
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "Certificate"

    if-ge v5, v6, :cond_5

    .line 1408
    :try_start_1
    invoke-interface {v0, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    check-cast v6, Lorg/w3c/dom/Element;

    .line 1409
    const-string v8, "algorithm"

    invoke-interface {v6, v8}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1410
    const-string v9, "PrivateKey"

    invoke-interface {v6, v9}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v9

    .line 1411
    invoke-interface {v6, v7}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v6

    .line 1412
    const-string v7, "ecdsa"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v9}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v7

    if-lez v7, :cond_4

    invoke-interface {v6}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6

    if-lez v6, :cond_4

    .line 1413
    invoke-interface {v9, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Lcom/android/server/spoof/KeyboxVaultService;->parsePemPrivateKey(Ljava/lang/String;Z)Ljava/security/PrivateKey;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 1414
    iput-boolean v4, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->hasEcKey:Z

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 1418
    :cond_5
    invoke-interface {p0, v7}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object p0

    .line 1419
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 1420
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    move v6, v3

    .line 1423
    :goto_3
    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v7

    if-ge v6, v7, :cond_d

    .line 1424
    invoke-interface {p0, v6}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v7

    invoke-interface {v7}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 1425
    const-string v8, "-----BEGIN CERTIFICATE-----"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6

    goto/16 :goto_4

    .line 1426
    :cond_6
    new-instance v8, Ljava/io/ByteArrayInputStream;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1427
    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-direct {v8, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1426
    invoke-virtual {v0, v8}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v7

    check-cast v7, Ljava/security/cert/X509Certificate;

    .line 1428
    iget v8, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->certCount:I

    add-int/2addr v8, v4

    iput v8, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->certCount:I

    .line 1430
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getNotBefore()Ljava/util/Date;

    move-result-object v8

    .line 1431
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v9

    if-eqz v9, :cond_9

    if-eqz v2, :cond_7

    .line 1433
    invoke-virtual {v9, v2}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v10

    if-eqz v10, :cond_8

    :cond_7
    move-object v2, v9

    .line 1434
    :cond_8
    invoke-virtual {v5, v9}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v9

    if-eqz v9, :cond_9

    iput-boolean v4, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->expired:Z

    :cond_9
    if-eqz v8, :cond_a

    .line 1436
    invoke-virtual {v5, v8}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v8

    if-eqz v8, :cond_a

    iput-boolean v4, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->notYetValid:Z

    :cond_a
    if-eqz p1, :cond_c

    .line 1438
    iget-boolean v8, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->revoked:Z

    if-nez v8, :cond_c

    .line 1439
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v7

    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 1440
    invoke-interface {p1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_b

    .line 1441
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    rem-int/lit8 v9, v9, 0x2

    if-ne v9, v4, :cond_b

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "0"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    :cond_b
    if-eqz v8, :cond_c

    .line 1443
    iput-boolean v4, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->revoked:Z

    .line 1444
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->revokedDetail:Ljava/lang/String;

    :cond_c
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_3

    :cond_d
    if-eqz v2, :cond_e

    .line 1450
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string p1, "yyyy-MM-dd"

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, p1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1451
    const-string p1, "UTC"

    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 1452
    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->earliestExpiry:Ljava/lang/String;

    .line 1455
    :cond_e
    iget p0, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->certCount:I

    if-lez p0, :cond_f

    iget-boolean p0, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->hasEcKey:Z

    if-eqz p0, :cond_f

    goto :goto_5

    :cond_f
    move v4, v3

    :goto_5
    iput-boolean v4, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->structureOk:Z

    .line 1456
    iget-boolean p0, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->hasEcKey:Z

    if-nez p0, :cond_10

    const-string p0, "Missing valid ECDSA private key or certificate chain"

    iput-object p0, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->error:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_10
    return-object v1

    :catchall_0
    move-exception p0

    .line 1458
    iput-boolean v3, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->structureOk:Z

    .line 1459
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_11

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_6

    :cond_11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    :goto_6
    iput-object p0, v1, Lcom/android/server/spoof/KeyboxVaultService$ValidationResult;->error:Ljava/lang/String;

    return-object v1
.end method

.method private static writeKeyboxAtomically([B)Z
    .locals 4

    const/4 v0, 0x0

    .line 1552
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/.keybox.xml.tmp"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1553
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/system/keybox.xml"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1554
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1555
    :try_start_1
    invoke-virtual {v3, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 1556
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1557
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    const/16 p0, 0x180

    .line 1558
    :try_start_3
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p0}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1559
    :catchall_0
    :try_start_4
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1560
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    return v0

    .line 1563
    :cond_0
    :try_start_5
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p0}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1564
    :catchall_1
    :try_start_6
    new-instance p0, Ljava/io/File;

    const-string v1, "/data/local/tmp/keybox.xml"

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    const/4 p0, 0x1

    return p0

    :catchall_2
    move-exception p0

    .line 1554
    :try_start_7
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_0

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception p0

    .line 1567
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "writeKeyboxAtomically failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "KeyboxVault"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method
