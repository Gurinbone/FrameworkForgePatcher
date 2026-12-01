.class public final Landroid/security/spoof/NativeSpoofHook;
.super Ljava/lang/Object;
.source "NativeSpoofHook.java"


# static fields
.field private static final APP_SPOOF_FILE_PATH:Ljava/lang/String; = "/data/system/app_spoof.json"

.field private static final DEFAULT_FP:Ljava/lang/String; = "google/bluejay_beta/bluejay:CANARY/ZP11.261016.008/16754936:user/release-keys"

.field private static final DEFAULT_MANUF:Ljava/lang/String; = "Google"

.field private static final DEFAULT_MODEL:Ljava/lang/String; = "Pixel 6a"

.field private static final DEFAULT_PATCH:Ljava/lang/String; = "2026-11-05"

.field private static final DEFAULT_SDK:Ljava/lang/String; = "32"

.field private static final KBV_DESCRIPTOR:Ljava/lang/String; = "android.security.spoof.IKeyboxVault"

.field private static final KBV_OP_GET_CACHED_CHAIN:I = 0x2

.field private static final KBV_OP_SIGN_ATTESTATION:I = 0x1

.field private static final KBV_TRANSACT_CODE:I = 0x5f4b4256

.field private static final KEYBOX_TMP_PATH:Ljava/lang/String; = "/data/local/tmp/keybox.xml"

.field private static final KEYBOX_XML_PATH:Ljava/lang/String; = "/data/system/keybox.xml"

.field private static final PIF_JSON_PATH:Ljava/lang/String; = "/data/system/pif.json"

.field private static final PIF_PROP_PATH:Ljava/lang/String; = "/data/system/pif.prop"

.field private static final PIF_TMP_PATH:Ljava/lang/String; = "/data/local/tmp/pif.json"

.field private static final PROP_APP_PREFIX:Ljava/lang/String; = "persist.sys.spoof.app."

.field private static final PROP_LEGACY_MASTER:Ljava/lang/String; = "persist.sys.spoof.pif_master"

.field private static final PROP_MASTER:Ljava/lang/String; = "persist.sys.spoof.master"

.field private static final PROP_PHOTOS_SWITCH:Ljava/lang/String; = "persist.sys.spoof.photos"

.field private static final PROP_PIF_GMS:Ljava/lang/String; = "persist.sys.spoof.pif_gms"

.field private static final PROP_PIF_VENDING:Ljava/lang/String; = "persist.sys.spoof.pif_vending"

.field private static final PROP_SPOOF_BRAND:Ljava/lang/String; = "persist.sys.spoof.brand"

.field private static final PROP_SPOOF_DEVICE:Ljava/lang/String; = "persist.sys.spoof.device"

.field private static final PROP_SPOOF_FP:Ljava/lang/String; = "persist.sys.spoof.fingerprint"

.field private static final PROP_SPOOF_ID:Ljava/lang/String; = "persist.sys.spoof.id"

.field private static final PROP_SPOOF_INCREMENTAL:Ljava/lang/String; = "persist.sys.spoof.incremental"

.field private static final PROP_SPOOF_MANUF:Ljava/lang/String; = "persist.sys.spoof.manuf"

.field private static final PROP_SPOOF_MODEL:Ljava/lang/String; = "persist.sys.spoof.model"

.field private static final PROP_SPOOF_PATCH:Ljava/lang/String; = "persist.sys.spoof.patch"

.field private static final PROP_SPOOF_PRODUCT:Ljava/lang/String; = "persist.sys.spoof.product"

.field private static final PROP_SPOOF_RELEASE:Ljava/lang/String; = "persist.sys.spoof.release"

.field private static final PROP_SPOOF_SDK:Ljava/lang/String; = "persist.sys.spoof.sdk"

.field private static final PROP_SPOOF_SDK_SWITCH:Ljava/lang/String; = "persist.sys.spoof.spoof_sdk"

.field private static final PROP_SPOOF_TAGS:Ljava/lang/String; = "persist.sys.spoof.tags"

.field private static final PROP_SPOOF_TYPE:Ljava/lang/String; = "persist.sys.spoof.type"

.field private static final PROP_SYNC_SEQ:Ljava/lang/String; = "persist.sys.spoof.sync_seq"

.field private static final SETTINGS_GLOBAL_APPS_KEY:Ljava/lang/String; = "sys_spoof_apps_json"

.field public static final SPOOF_MODE_CUSTOM:I = 0x2

.field public static final SPOOF_MODE_NONE:I = 0x0

.field public static final SPOOF_MODE_PIF:I = 0x1

.field private static final TAG:Ljava/lang/String; = "NativeSpoofHook"

.field private static final TRICKY_KEYBOX_PATH:Ljava/lang/String; = "/data/adb/tricky_store/keybox.xml"

.field private static final sAttestedAliases:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sCachedKeyboxCerts:[Ljava/security/cert/Certificate; = null

.field private static volatile sCachedPifJson:Lorg/json/JSONObject; = null

.field private static volatile sCachedPropFp:Ljava/lang/String; = null

.field private static volatile sCachedPropPifJson:Lorg/json/JSONObject; = null

.field private static volatile sCachedPropSyncSeq:Ljava/lang/String; = null

.field private static volatile sCurrentAppCustomJson:Lorg/json/JSONObject; = null

.field private static volatile sCurrentAppSpoofMode:I = 0x0

.field private static volatile sCurrentPackageName:Ljava/lang/String; = null

.field private static volatile sCurrentProcessName:Ljava/lang/String; = null

.field private static volatile sGlobalBootPropsActive:Z = false

.field private static final sInPropLookup:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sKeyboxLastModified:J = 0x0L

.field private static sNativeLoaded:Z = false

.field private static volatile sPifLastModified:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 119
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sAttestedAliases:Ljava/util/Set;

    const/4 v0, 0x0

    .line 122
    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedKeyboxCerts:[Ljava/security/cert/Certificate;

    const-wide/16 v1, 0x0

    .line 123
    sput-wide v1, Landroid/security/spoof/NativeSpoofHook;->sKeyboxLastModified:J

    .line 126
    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedPifJson:Lorg/json/JSONObject;

    .line 127
    sput-wide v1, Landroid/security/spoof/NativeSpoofHook;->sPifLastModified:J

    .line 128
    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedPropPifJson:Lorg/json/JSONObject;

    .line 129
    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedPropSyncSeq:Ljava/lang/String;

    .line 130
    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedPropFp:Ljava/lang/String;

    .line 133
    new-instance v0, Landroid/security/spoof/NativeSpoofHook$1;

    invoke-direct {v0}, Landroid/security/spoof/NativeSpoofHook$1;-><init>()V

    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sInPropLookup:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyCustomDeviceSpoof(Lorg/json/JSONObject;)V
    .locals 13

    .line 1093
    const-string v0, "FINGERPRINT"

    const-string v1, "PRODUCT"

    const-string v2, "DEVICE"

    const-string v3, "BRAND"

    const-string v4, "MANUFACTURER"

    const-string v5, "MODEL"

    const-string v6, ""

    if-nez p0, :cond_0

    goto/16 :goto_0

    .line 1095
    :cond_0
    :try_start_0
    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1096
    invoke-virtual {p0, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1097
    invoke-virtual {p0, v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1098
    invoke-virtual {p0, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1099
    invoke-virtual {p0, v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1100
    invoke-virtual {p0, v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1102
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_1

    .line 1103
    const-class v12, Landroid/os/Build;

    invoke-static {v12, v5, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1104
    const-class v5, Landroid/os/Build;

    const-string v12, "MODEL_FOR_ATTESTATION"

    invoke-static {v5, v12, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1106
    :cond_1
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 1107
    const-class v5, Landroid/os/Build;

    invoke-static {v5, v4, v8}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1108
    const-class v4, Landroid/os/Build;

    const-string v5, "MANUFACTURER_FOR_ATTESTATION"

    invoke-static {v4, v5, v8}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1110
    :cond_2
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 1111
    const-class v4, Landroid/os/Build;

    invoke-static {v4, v3, v9}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1112
    const-class v3, Landroid/os/Build;

    const-string v4, "BRAND_FOR_ATTESTATION"

    invoke-static {v3, v4, v9}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1114
    :cond_3
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 1115
    const-class v3, Landroid/os/Build;

    invoke-static {v3, v2, v10}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1116
    const-class v2, Landroid/os/Build;

    const-string v3, "DEVICE_FOR_ATTESTATION"

    invoke-static {v2, v3, v10}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1118
    :cond_4
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 1119
    const-class v2, Landroid/os/Build;

    invoke-static {v2, v1, v11}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1120
    const-class v1, Landroid/os/Build;

    const-string v2, "PRODUCT_FOR_ATTESTATION"

    invoke-static {v1, v2, v11}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1122
    :cond_5
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 1123
    const-class v1, Landroid/os/Build;

    invoke-static {v1, v0, v6}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    const/4 v0, 0x0

    .line 1125
    invoke-static {p0, v0}, Landroid/security/spoof/NativeSpoofHook;->initNativePropertyHooks(Lorg/json/JSONObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private static applyGooglePhotosSpoof()V
    .locals 3

    .line 954
    const-string v0, "NativeSpoofHook"

    const-string v1, "Applying Pixel XL profile for Google Photos unlimited backup"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 955
    const-class v0, Landroid/os/Build;

    const-string v1, "BRAND"

    const-string v2, "google"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 956
    const-class v0, Landroid/os/Build;

    const-string v1, "MANUFACTURER"

    const-string v2, "Google"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 957
    const-class v0, Landroid/os/Build;

    const-string v1, "DEVICE"

    const-string v2, "marlin"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 958
    const-class v0, Landroid/os/Build;

    const-string v1, "PRODUCT"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 959
    const-class v0, Landroid/os/Build;

    const-string v1, "MODEL"

    const-string v2, "Pixel XL"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 960
    const-class v0, Landroid/os/Build;

    const-string v1, "FINGERPRINT"

    const-string v2, "google/marlin/marlin:7.1.2/NJH47F/4146048:user/release-keys"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 961
    const-class v0, Landroid/os/Build$VERSION;

    const-string v1, "DEVICE_INITIAL_SDK_INT"

    const/16 v2, 0x19

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setIntField(Ljava/lang/Class;Ljava/lang/String;I)V

    return-void
.end method

.method private static applyPlayIntegritySpoof(Lorg/json/JSONObject;Z)V
    .locals 17

    move-object/from16 v0, p0

    .line 1151
    const-string v1, "TAGS"

    const-string v2, "TYPE"

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_7

    .line 1155
    :cond_0
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isSpoofSdkEnabled()Z

    move-result v3

    .line 1156
    const-string v4, "DEVICE_INITIAL_SDK_INT"

    const-string v5, ""

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1157
    const-string v7, "stock"

    if-eqz v3, :cond_1

    invoke-static {v6}, Landroid/security/spoof/NativeSpoofHook;->capInitialSdkToLegacy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_0

    :cond_1
    move-object v8, v7

    :goto_0
    if-eqz v3, :cond_2

    .line 1158
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v6, "32"

    goto :goto_1

    :cond_2
    move-object v6, v7

    :cond_3
    :goto_1
    if-eqz p1, :cond_4

    .line 1159
    const-string v7, "Build+Props"

    goto :goto_2

    :cond_4
    const-string v7, "BuildOnly"

    :goto_2
    sget-object v9, Landroid/security/spoof/NativeSpoofHook;->sCurrentProcessName:Ljava/lang/String;

    const-string v10, "FINGERPRINT"

    .line 1161
    invoke-virtual {v0, v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1162
    const-string v11, "MODEL"

    invoke-virtual {v0, v11, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1163
    const-string v13, "SECURITY_PATCH"

    invoke-virtual {v0, v13, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v16, v1

    const-string v1, "Applying PIF ("

    invoke-direct {v15, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") for: "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " fp="

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " model="

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " patch="

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " spoofSdk="

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " boardApi="

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " productApi="

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1159
    const-string v6, "NativeSpoofHook"

    invoke-static {v6, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1168
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 1169
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_11

    .line 1170
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1172
    :try_start_0
    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1173
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_3

    .line 1175
    :cond_5
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v8, :cond_7

    if-eqz v3, :cond_6

    .line 1178
    :try_start_1
    const-class v8, Landroid/os/Build$VERSION;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v8, v6, v7}, Landroid/security/spoof/NativeSpoofHook;->setIntField(Ljava/lang/Class;Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :catchall_0
    :cond_6
    :goto_4
    move-object/from16 v8, v16

    goto/16 :goto_6

    .line 1181
    :cond_7
    :try_start_2
    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v9, "RELEASE"

    if-nez v8, :cond_f

    :try_start_3
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f

    const-string v8, "INCREMENTAL"

    .line 1182
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f

    const-string v8, "SDK_INT"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    goto/16 :goto_5

    .line 1189
    :cond_8
    const-class v8, Landroid/os/Build;

    invoke-static {v8, v6, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1190
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 1191
    const-class v6, Landroid/os/Build;

    const-string v8, "MODEL_FOR_ATTESTATION"

    invoke-static {v6, v8, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1192
    :cond_9
    const-string v8, "MANUFACTURER"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 1193
    const-class v6, Landroid/os/Build;

    const-string v8, "MANUFACTURER_FOR_ATTESTATION"

    invoke-static {v6, v8, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1194
    :cond_a
    const-string v8, "BRAND"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 1195
    const-class v6, Landroid/os/Build;

    const-string v8, "BRAND_FOR_ATTESTATION"

    invoke-static {v6, v8, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1196
    :cond_b
    const-string v8, "DEVICE"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 1197
    const-class v6, Landroid/os/Build;

    const-string v8, "DEVICE_FOR_ATTESTATION"

    invoke-static {v6, v8, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1198
    :cond_c
    const-string v8, "PRODUCT"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_d

    .line 1199
    const-class v6, Landroid/os/Build;

    const-string v8, "PRODUCT_FOR_ATTESTATION"

    invoke-static {v6, v8, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1200
    :cond_d
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    .line 1201
    const-class v6, Landroid/os/Build;

    invoke-static {v6, v2, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_4

    :cond_e
    move-object/from16 v8, v16

    .line 1202
    :try_start_4
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    .line 1203
    const-class v6, Landroid/os/Build;

    invoke-static {v6, v8, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :cond_f
    :goto_5
    move-object/from16 v8, v16

    .line 1183
    const-class v10, Landroid/os/Build$VERSION;

    invoke-static {v10, v6, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1184
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    .line 1185
    const-class v6, Landroid/os/Build$VERSION;

    const-string v9, "RELEASE_OR_CODENAME"

    invoke-static {v6, v9, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    .line 1186
    const-class v6, Landroid/os/Build$VERSION;

    const-string v9, "RELEASE_OR_PREVIEW_DISPLAY"

    invoke-static {v6, v9, v7}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_10
    :goto_6
    move-object/from16 v16, v8

    goto/16 :goto_3

    :cond_11
    if-eqz p1, :cond_12

    const/4 v1, 0x1

    .line 1210
    invoke-static {v0, v1}, Landroid/security/spoof/NativeSpoofHook;->initNativePropertyHooks(Lorg/json/JSONObject;Z)V

    :cond_12
    :goto_7
    return-void
.end method

.method private static applyVendingFingerprintSpoof(Lorg/json/JSONObject;)V
    .locals 4

    if-eqz p0, :cond_1

    .line 1136
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1139
    :cond_0
    const-string v0, ""

    const-string v1, "FINGERPRINT"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1140
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1141
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentProcessName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Applying PIF (VendingFingerprintOnly) for: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " fp="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "NativeSpoofHook"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1142
    const-class v0, Landroid/os/Build;

    invoke-static {v0, v1, p0}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static callKeyboxVaultCachedChain(Ljava/lang/String;)[[B
    .locals 5

    .line 811
    const-string v0, "activity"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 813
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 814
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 816
    :try_start_0
    const-string v4, "android.security.spoof.IKeyboxVault"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v4, 0x2

    .line 817
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 818
    invoke-virtual {v2, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const p0, 0x5f4b4256

    const/4 v4, 0x0

    .line 819
    invoke-interface {v0, p0, v2, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    .line 830
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 831
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1

    .line 820
    :cond_1
    :try_start_1
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 821
    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result p0

    if-nez p0, :cond_2

    .line 822
    invoke-virtual {v3}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p0

    .line 823
    invoke-virtual {v3}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    if-eqz p0, :cond_2

    if-eqz v0, :cond_2

    .line 825
    filled-new-array {p0, v0}, [[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 830
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 831
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 830
    :catchall_0
    :cond_2
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 831
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1
.end method

.method private static callKeyboxVaultSign(Ljava/lang/String;[B[B[BLjava/util/Collection;I)[[B
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B[B[B",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;I)[[B"
        }
    .end annotation

    .line 744
    const-string v0, "activity"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 751
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 752
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 753
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 754
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 756
    invoke-interface/range {p4 .. p4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x3

    const/16 v10, 0x100

    move v12, v7

    move v11, v8

    :catchall_0
    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/hardware/security/keymint/KeyParameter;

    if-eqz v13, :cond_1

    .line 757
    iget-object v14, v13, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    if-nez v14, :cond_2

    goto :goto_0

    .line 759
    :cond_2
    :try_start_0
    iget v14, v13, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v15, 0x10000002

    if-ne v14, v15, :cond_3

    iget-object v13, v13, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v13}, Landroid/hardware/security/keymint/KeyParameterValue;->getAlgorithm()I

    move-result v9

    goto :goto_0

    .line 760
    :cond_3
    iget v14, v13, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v15, 0x30000003

    if-ne v14, v15, :cond_4

    iget-object v13, v13, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v13}, Landroid/hardware/security/keymint/KeyParameterValue;->getInteger()I

    move-result v10

    goto :goto_0

    .line 761
    :cond_4
    iget v14, v13, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v15, 0x1000000a

    if-ne v14, v15, :cond_5

    iget-object v13, v13, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v13}, Landroid/hardware/security/keymint/KeyParameterValue;->getEcCurve()I

    move-result v11

    goto :goto_0

    .line 762
    :cond_5
    iget v14, v13, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v15, 0x700001f7

    if-ne v14, v15, :cond_6

    iget-object v13, v13, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v13}, Landroid/hardware/security/keymint/KeyParameterValue;->getBoolValue()Z

    move-result v12

    goto :goto_0

    .line 763
    :cond_6
    iget v14, v13, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v15, 0x20000001

    if-ne v14, v15, :cond_7

    iget-object v13, v13, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v13}, Landroid/hardware/security/keymint/KeyParameterValue;->getKeyPurpose()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 764
    :cond_7
    iget v14, v13, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v15, 0x20000005

    if-ne v14, v15, :cond_8

    iget-object v13, v13, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v13}, Landroid/hardware/security/keymint/KeyParameterValue;->getDigest()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 765
    :cond_8
    iget v14, v13, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v15, 0x20000006

    if-ne v14, v15, :cond_9

    iget-object v13, v13, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v13}, Landroid/hardware/security/keymint/KeyParameterValue;->getPaddingMode()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 766
    :cond_9
    iget v14, v13, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v15, 0x20000004

    if-ne v14, v15, :cond_1

    iget-object v13, v13, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v13}, Landroid/hardware/security/keymint/KeyParameterValue;->getBlockMode()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_0

    .line 770
    :cond_a
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v6

    .line 771
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v13

    .line 773
    :try_start_1
    const-string v14, "android.security.spoof.IKeyboxVault"

    invoke-virtual {v6, v14}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 774
    invoke-virtual {v6, v8}, Landroid/os/Parcel;->writeInt(I)V

    move-object/from16 v8, p0

    .line 775
    invoke-virtual {v6, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    move-object/from16 v8, p1

    .line 776
    invoke-virtual {v6, v8}, Landroid/os/Parcel;->writeByteArray([B)V

    move-object/from16 v8, p2

    .line 777
    invoke-virtual {v6, v8}, Landroid/os/Parcel;->writeByteArray([B)V

    move-object/from16 v8, p3

    .line 778
    invoke-virtual {v6, v8}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 779
    invoke-virtual {v6, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 780
    invoke-virtual {v6, v10}, Landroid/os/Parcel;->writeInt(I)V

    .line 781
    invoke-virtual {v6, v11}, Landroid/os/Parcel;->writeInt(I)V

    .line 782
    invoke-static {v2}, Landroid/security/spoof/NativeSpoofHook;->toIntArray(Ljava/util/List;)[I

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 783
    invoke-static {v3}, Landroid/security/spoof/NativeSpoofHook;->toIntArray(Ljava/util/List;)[I

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 784
    invoke-static {v4}, Landroid/security/spoof/NativeSpoofHook;->toIntArray(Ljava/util/List;)[I

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 785
    invoke-static {v5}, Landroid/security/spoof/NativeSpoofHook;->toIntArray(Ljava/util/List;)[I

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 786
    invoke-virtual {v6, v12}, Landroid/os/Parcel;->writeInt(I)V

    move/from16 v2, p5

    .line 787
    invoke-virtual {v6, v2}, Landroid/os/Parcel;->writeInt(I)V

    const v2, 0x5f4b4256

    .line 789
    invoke-interface {v0, v2, v6, v13, v7}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v0, :cond_b

    .line 804
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 805
    invoke-virtual {v13}, Landroid/os/Parcel;->recycle()V

    return-object v1

    .line 792
    :cond_b
    :try_start_2
    invoke-virtual {v13}, Landroid/os/Parcel;->readException()V

    .line 793
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-nez v0, :cond_c

    .line 795
    invoke-virtual {v13}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    .line 796
    invoke-virtual {v13}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    if-eqz v0, :cond_c

    if-eqz v2, :cond_c

    .line 798
    filled-new-array {v0, v2}, [[B

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 804
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 805
    invoke-virtual {v13}, Landroid/os/Parcel;->recycle()V

    return-object v0

    :catchall_1
    move-exception v0

    .line 802
    :try_start_3
    const-string v2, "NativeSpoofHook"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "callKeyboxVaultSign transact failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 804
    :cond_c
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 805
    invoke-virtual {v13}, Landroid/os/Parcel;->recycle()V

    return-object v1

    :catchall_2
    move-exception v0

    .line 804
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 805
    invoke-virtual {v13}, Landroid/os/Parcel;->recycle()V

    .line 806
    throw v0
.end method

.method private static capInitialSdkToLegacy(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x20

    if-eqz p0, :cond_0

    .line 161
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 163
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    move p0, v0

    :goto_0
    if-lez p0, :cond_2

    if-le p0, v0, :cond_1

    goto :goto_1

    :cond_1
    move v0, p0

    .line 171
    :cond_2
    :goto_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 20

    move-object/from16 v0, p0

    .line 1303
    const-string v1, "INCREMENTAL"

    const-string v2, "ID"

    const-string v3, "RELEASE"

    const-string v4, "MANUFACTURER"

    const-string v5, "/"

    const-string v6, ""

    const-string v7, "MODEL"

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1305
    :cond_0
    :try_start_0
    const-string v8, "FINGERPRINT"

    invoke-virtual {v0, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1306
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v10, "BRAND"

    const-string v11, "PRODUCT"

    const-string v12, "DEVICE"

    const-string v13, "TAGS"

    const-string v14, "TYPE"

    const/16 v16, 0x1

    if-nez v9, :cond_10

    .line 1307
    :try_start_1
    const-string v9, ":"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 1308
    array-length v9, v8

    const/16 v17, 0x0

    const/4 v15, 0x3

    if-lt v9, v15, :cond_11

    .line 1309
    aget-object v9, v8, v17

    invoke-virtual {v9, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1310
    aget-object v15, v8, v16

    invoke-virtual {v15, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    move-object/from16 v18, v8

    const/16 v19, 0x2

    .line 1311
    aget-object v8, v18, v19

    invoke-virtual {v8, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1312
    array-length v8, v9

    move-object/from16 v18, v9

    const/4 v9, 0x3

    if-lt v8, v9, :cond_6

    .line 1313
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    :cond_1
    aget-object v8, v18, v17

    invoke-virtual {v0, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1314
    :cond_2
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    :cond_3
    aget-object v8, v18, v16

    invoke-virtual {v0, v11, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1315
    :cond_4
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    :cond_5
    aget-object v8, v18, v19

    invoke-virtual {v0, v12, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1317
    :cond_6
    array-length v8, v15

    const/4 v9, 0x3

    if-lt v8, v9, :cond_c

    .line 1318
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_8

    :cond_7
    aget-object v8, v15, v17

    invoke-virtual {v0, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1319
    :cond_8
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a

    :cond_9
    aget-object v3, v15, v16

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1320
    :cond_a
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_c

    :cond_b
    aget-object v2, v15, v19

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1322
    :cond_c
    array-length v1, v5

    move/from16 v2, v19

    if-lt v1, v2, :cond_11

    .line 1323
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    :cond_d
    aget-object v1, v5, v17

    invoke-virtual {v0, v14, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1324
    :cond_e
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    :cond_f
    aget-object v1, v5, v16

    invoke-virtual {v0, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_10
    const/16 v17, 0x0

    .line 1330
    :cond_11
    :goto_0
    invoke-virtual {v0, v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1331
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1332
    invoke-virtual {v0, v11, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1333
    const-string v2, "_beta"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x5

    move/from16 v3, v17

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 1337
    :cond_12
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "32"

    const-string v5, "DEVICE_INITIAL_SDK_INT"

    if-nez v2, :cond_37

    .line 1338
    :try_start_2
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v8, "lynx"

    const-string v9, "cheetah"

    const-string v11, "panther"

    const-string v12, "bluejay"

    if-eqz v2, :cond_13

    :try_start_3
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 1339
    :cond_13
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const-string v2, "Pixel 6a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1340
    :cond_14
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v2, "Pixel 7"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1341
    :cond_15
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v2, "Pixel 7 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1342
    :cond_16
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const-string v2, "Pixel 7a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1343
    :cond_17
    const-string v2, "felix"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    const-string v2, "Pixel Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1344
    :cond_18
    const-string v2, "tangorpro"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const-string v2, "Pixel Tablet"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1345
    :cond_19
    const-string v2, "shiba"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string v2, "Pixel 8"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1346
    :cond_1a
    const-string v2, "husky"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const-string v2, "Pixel 8 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1347
    :cond_1b
    const-string v2, "akita"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    const-string v2, "Pixel 8a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1348
    :cond_1c
    const-string v2, "tokay"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    const-string v2, "Pixel 9"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1349
    :cond_1d
    const-string v2, "caiman"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const-string v2, "Pixel 9 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1350
    :cond_1e
    const-string v2, "komodo"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const-string v2, "Pixel 9 Pro XL"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1351
    :cond_1f
    const-string v2, "comet"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    const-string v2, "Pixel 9 Pro Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1352
    :cond_20
    const-string v2, "tegu"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    const-string v2, "Pixel 9a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1353
    :cond_21
    const-string v2, "frankel"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    const-string v2, "Pixel 10"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1354
    :cond_22
    const-string v2, "blazer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    const-string v2, "Pixel 10 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1355
    :cond_23
    const-string v2, "mustang"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    const-string v2, "Pixel 10 Pro XL"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1356
    :cond_24
    const-string v2, "rango"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const-string v2, "Pixel 10 Pro Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1357
    :cond_25
    const-string v2, "stallion"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    const-string v2, "Pixel 10a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1358
    :cond_26
    const-string v2, "cubs"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    const-string v2, "Pixel 11"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1359
    :cond_27
    const-string v2, "grizzly"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const-string v2, "Pixel 11 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1360
    :cond_28
    const-string v2, "kodiak"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    const-string v2, "Pixel 11 Pro XL"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1361
    :cond_29
    const-string v2, "yogi"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    const-string v2, "Pixel 11 Pro Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1363
    :cond_2a
    :goto_1
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_39

    .line 1364
    :cond_2b
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_7

    .line 1365
    :cond_2c
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    const-string v2, "felix"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    const-string v2, "tangorpro"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    goto/16 :goto_6

    .line 1366
    :cond_2d
    const-string v2, "shiba"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    const-string v2, "husky"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    const-string v2, "akita"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    const-string v2, "tokay"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    const-string v2, "caiman"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    const-string v2, "komodo"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    const-string v2, "comet"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    goto/16 :goto_5

    .line 1367
    :cond_2e
    const-string v2, "tegu"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_34

    const-string v2, "stallion"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    goto :goto_4

    .line 1368
    :cond_2f
    const-string v2, "frankel"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33

    const-string v2, "blazer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33

    const-string v2, "mustang"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33

    const-string v2, "rango"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    goto :goto_3

    .line 1369
    :cond_30
    const-string v2, "cubs"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    const-string v2, "grizzly"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    const-string v2, "kodiak"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    const-string v2, "yogi"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    goto :goto_2

    .line 1370
    :cond_31
    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1369
    :cond_32
    :goto_2
    const-string v1, "37"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1368
    :cond_33
    :goto_3
    const-string v1, "36"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1367
    :cond_34
    :goto_4
    const-string v1, "35"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1366
    :cond_35
    :goto_5
    const-string v1, "34"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1365
    :cond_36
    :goto_6
    const-string v1, "33"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1373
    :cond_37
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 1374
    :cond_38
    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1378
    :cond_39
    :goto_7
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 1379
    :cond_3a
    const-string v1, "Google"

    invoke-virtual {v0, v10, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 1380
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    move/from16 v5, v16

    if-le v3, v5, :cond_3b

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :cond_3b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1382
    :cond_3c
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 1383
    :cond_3d
    const-string v1, "user"

    invoke-virtual {v0, v14, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1385
    :cond_3e
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_40

    .line 1386
    :cond_3f
    const-string v1, "release-keys"

    invoke-virtual {v0, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    :cond_40
    return-object v0
.end method

.method private static extractChallenge(Ljava/util/Collection;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;)[B"
        }
    .end annotation

    .line 717
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catchall_0
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/security/keymint/KeyParameter;

    if-eqz v0, :cond_0

    .line 718
    iget v1, v0, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v2, -0x6ffffd3c

    if-ne v1, v2, :cond_0

    iget-object v1, v0, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    if-eqz v1, :cond_0

    .line 720
    :try_start_0
    iget-object v0, v0, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v0}, Landroid/hardware/security/keymint/KeyParameterValue;->getBlob()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static extractPackageName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1654
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "appInfo"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 1655
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1656
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1657
    instance-of v1, p0, Landroid/content/pm/ApplicationInfo;

    if-eqz v1, :cond_1

    .line 1658
    check-cast p0, Landroid/content/pm/ApplicationInfo;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_1
    return-object v0
.end method

.method private static extractProcessName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1641
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "processName"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 1642
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1643
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1644
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 1645
    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_1
    return-object v0
.end method

.method private static extractSpkiFromCert([B)[B
    .locals 3

    const/4 v0, 0x0

    .line 729
    :try_start_0
    const-string v1, "X.509"

    invoke-static {v1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v1

    .line 730
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v1, v2}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    if-eqz p0, :cond_0

    .line 731
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p0

    invoke-interface {p0}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method public static getAppSpoofConfig(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 7

    .line 1036
    const-string v0, "preset"

    const-string v1, "pif"

    const-string v2, ""

    .line 0
    const-string v3, "persist.sys.spoof.app."

    const/4 v4, 0x0

    if-eqz p0, :cond_a

    .line 1036
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto/16 :goto_0

    .line 1039
    :cond_0
    :try_start_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1040
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "mode"

    if-nez v5, :cond_8

    .line 1041
    :try_start_1
    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1042
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1043
    invoke-virtual {v0, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0

    .line 1046
    :cond_1
    invoke-static {v3}, Landroid/security/spoof/NativeSpoofHook;->getPresetProfile(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_2

    return-object v1

    .line 1050
    :cond_2
    const-string v1, "|"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1051
    const-string v0, "\\|"

    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1052
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1053
    const-string v2, "custom"

    invoke-virtual {v1, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1054
    array-length v2, v0

    if-lez v2, :cond_3

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "MANUFACTURER"

    aget-object v2, v0, v2

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1055
    :cond_3
    array-length v2, v0

    const/4 v3, 0x1

    if-le v2, v3, :cond_4

    aget-object v2, v0, v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "MODEL"

    aget-object v3, v0, v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1056
    :cond_4
    array-length v2, v0

    const/4 v3, 0x2

    if-le v2, v3, :cond_5

    aget-object v2, v0, v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "DEVICE"

    aget-object v3, v0, v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1057
    :cond_5
    array-length v2, v0

    const/4 v3, 0x3

    if-le v2, v3, :cond_6

    aget-object v2, v0, v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "BRAND"

    aget-object v3, v0, v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1058
    :cond_6
    array-length v2, v0

    const/4 v3, 0x4

    if-le v2, v3, :cond_7

    aget-object v2, v0, v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "PRODUCT"

    aget-object v0, v0, v3

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_7
    return-object v1

    .line 1064
    :cond_8
    new-instance v1, Ljava/io/File;

    const-string v3, "/data/system/app_spoof.json"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1065
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1066
    invoke-static {v1}, Landroid/security/spoof/NativeSpoofHook;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 1067
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    .line 1068
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1069
    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1070
    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 1072
    invoke-virtual {v1, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1073
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 1074
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1075
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->getPresetProfile(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_9

    return-object p0

    :cond_9
    return-object v1

    :catchall_0
    move-exception v0

    .line 1084
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error looking up app spoof config for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "NativeSpoofHook"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    :goto_0
    return-object v4
.end method

.method private static getKeyboxCertificates()[Ljava/security/cert/Certificate;
    .locals 13

    .line 896
    const-string v0, "NativeSpoofHook"

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/local/tmp/keybox.xml"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 897
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v3

    if-nez v3, :cond_1

    .line 898
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/system/keybox.xml"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 900
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v3

    if-nez v3, :cond_3

    .line 901
    :cond_2
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/adb/tricky_store/keybox.xml"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 903
    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v3

    if-nez v3, :cond_4

    goto/16 :goto_1

    .line 909
    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    .line 910
    sget-object v5, Landroid/security/spoof/NativeSpoofHook;->sCachedKeyboxCerts:[Ljava/security/cert/Certificate;

    if-eqz v5, :cond_5

    sget-wide v5, Landroid/security/spoof/NativeSpoofHook;->sKeyboxLastModified:J

    cmp-long v5, v3, v5

    if-nez v5, :cond_5

    .line 911
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedKeyboxCerts:[Ljava/security/cert/Certificate;

    return-object v0

    .line 914
    :cond_5
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v5

    .line 915
    invoke-virtual {v5}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v5

    .line 916
    invoke-virtual {v5, v2}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object v5

    .line 917
    invoke-interface {v5}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v6

    invoke-interface {v6}, Lorg/w3c/dom/Element;->normalize()V

    .line 919
    const-string v6, "Certificate"

    invoke-interface {v5, v6}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v5

    .line 920
    invoke-interface {v5}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6

    if-nez v6, :cond_6

    .line 921
    sput-object v1, Landroid/security/spoof/NativeSpoofHook;->sCachedKeyboxCerts:[Ljava/security/cert/Certificate;

    return-object v1

    .line 925
    :cond_6
    const-string v6, "X.509"

    invoke-static {v6}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v6

    .line 926
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    move v9, v8

    .line 928
    :goto_0
    invoke-interface {v5}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v10

    if-ge v9, v10, :cond_8

    .line 929
    invoke-interface {v5, v9}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v10

    invoke-interface {v10}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 930
    const-string v11, "-----BEGIN CERTIFICATE-----"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 931
    new-instance v11, Ljava/io/ByteArrayInputStream;

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    invoke-direct {v11, v10}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 932
    invoke-virtual {v6, v11}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v10

    .line 933
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 937
    :cond_8
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    .line 938
    new-array v5, v8, [Ljava/security/cert/Certificate;

    invoke-interface {v7, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/security/cert/Certificate;

    sput-object v5, Landroid/security/spoof/NativeSpoofHook;->sCachedKeyboxCerts:[Ljava/security/cert/Certificate;

    .line 939
    sput-wide v3, Landroid/security/spoof/NativeSpoofHook;->sKeyboxLastModified:J

    .line 940
    sget-object v3, Landroid/security/spoof/NativeSpoofHook;->sCachedKeyboxCerts:[Ljava/security/cert/Certificate;

    array-length v3, v3

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Successfully loaded "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " certs from "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 941
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedKeyboxCerts:[Ljava/security/cert/Certificate;

    return-object v0

    .line 904
    :cond_9
    :goto_1
    sput-object v1, Landroid/security/spoof/NativeSpoofHook;->sCachedKeyboxCerts:[Ljava/security/cert/Certificate;

    const-wide/16 v2, 0x0

    .line 905
    sput-wide v2, Landroid/security/spoof/NativeSpoofHook;->sKeyboxLastModified:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v2

    .line 944
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed parsing keybox.xml: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 946
    :cond_a
    sput-object v1, Landroid/security/spoof/NativeSpoofHook;->sCachedKeyboxCerts:[Ljava/security/cert/Certificate;

    return-object v1
.end method

.method public static getPresetProfile(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 17

    move-object/from16 v0, p0

    .line 968
    const-string v1, "kaiser"

    const-string v2, "CPH2581"

    const-string v3, "pdx234"

    const-string v4, "OnePlus"

    const-string v5, "Sony"

    const-string v6, "houji"

    const-string v7, "Xiaomi"

    const-string v8, "asus"

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_0

    goto/16 :goto_5

    .line 970
    :cond_0
    :try_start_0
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 971
    const-string v11, "mode"

    const-string v12, "custom"

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 972
    const-string v11, "preset"

    invoke-virtual {v10, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 973
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 974
    const-string v11, "rog8"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v12, "PRODUCT"

    const-string v13, "DEVICE"

    const-string v14, "MODEL"

    const-string v15, "BRAND"

    const/16 v16, 0x0

    const-string v9, "MANUFACTURER"

    if-nez v11, :cond_b

    :try_start_1
    const-string v11, "rog"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    goto/16 :goto_4

    .line 981
    :cond_1
    const-string v8, "mi14pro"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a

    const-string v8, "xiaomi"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto/16 :goto_3

    .line 988
    :cond_2
    const-string v6, "s24u"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v7, "samsung"

    if-nez v6, :cond_9

    :try_start_2
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    .line 995
    :cond_3
    const-string v6, "xperia1v"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "sony"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_1

    .line 1002
    :cond_4
    const-string v3, "op12"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "oneplus"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_0

    .line 1009
    :cond_5
    const-string v2, "bs5"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v3, "blackshark"

    if-nez v2, :cond_6

    :try_start_3
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1010
    :cond_6
    invoke-virtual {v10, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1011
    invoke-virtual {v10, v15, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1012
    const-string v0, "SHARK KTUS-H0"

    invoke-virtual {v10, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1013
    invoke-virtual {v10, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1014
    invoke-virtual {v10, v12, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v10

    .line 1003
    :cond_7
    :goto_0
    invoke-virtual {v10, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1004
    invoke-virtual {v10, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1005
    invoke-virtual {v10, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1006
    const-string v0, "OP594DL1"

    invoke-virtual {v10, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1007
    invoke-virtual {v10, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v10

    .line 996
    :cond_8
    :goto_1
    invoke-virtual {v10, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 997
    invoke-virtual {v10, v15, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 998
    const-string v0, "XQ-DQ72"

    invoke-virtual {v10, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 999
    invoke-virtual {v10, v13, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1000
    invoke-virtual {v10, v12, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v10

    .line 989
    :cond_9
    :goto_2
    invoke-virtual {v10, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 990
    invoke-virtual {v10, v15, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 991
    const-string v0, "SM-S928B"

    invoke-virtual {v10, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 992
    const-string v0, "e3q"

    invoke-virtual {v10, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 993
    const-string v0, "e3qxxx"

    invoke-virtual {v10, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v10

    .line 982
    :cond_a
    :goto_3
    invoke-virtual {v10, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 983
    invoke-virtual {v10, v15, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 984
    const-string v0, "23116PN5BC"

    invoke-virtual {v10, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 985
    invoke-virtual {v10, v13, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 986
    invoke-virtual {v10, v12, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v10

    .line 975
    :cond_b
    :goto_4
    invoke-virtual {v10, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 976
    invoke-virtual {v10, v15, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 977
    const-string v0, "ASUS_AI2401_A"

    invoke-virtual {v10, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 978
    const-string v0, "AI2401_A"

    invoke-virtual {v10, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 979
    const-string v0, "WW_AI2401_A"

    invoke-virtual {v10, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-object v10

    :catchall_0
    const/16 v16, 0x0

    :catchall_1
    :cond_c
    return-object v16

    :cond_d
    :goto_5
    const/16 v16, 0x0

    return-object v16
.end method

.method public static hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;
    .locals 2

    .line 335
    const-string p1, "com.google.android.apps.photos"

    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 339
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isMasterEnabled()Z

    move-result p1

    if-nez p1, :cond_1

    return-object v0

    .line 342
    :cond_1
    const-string p1, "persist.sys.spoof.photos"

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 343
    const-string p1, "com.google.android.feature.PIXEL_2016_EXPERIENCE"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "com.google.android.feature.PIXEL_EXPERIENCE"

    .line 344
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 345
    :cond_2
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_3
    return-object v0
.end method

.method public static init(Ljava/lang/Object;)V
    .locals 10

    .line 207
    const-string v0, ""

    const-string v1, "com.google.android.gms"

    const-string v2, "NativeSpoofHook"

    const-string v3, "com.android.vending"

    .line 0
    const-string v4, "Per-App Spoof: Applied Custom profile ("

    const-string v5, "Per-App Spoof: Applied PIF profile to "

    .line 207
    :try_start_0
    invoke-static {}, Landroid/os/Process;->isIsolated()Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_3

    .line 212
    :cond_0
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isMasterEnabled()Z

    move-result v6

    if-nez v6, :cond_1

    goto/16 :goto_3

    .line 216
    :cond_1
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->extractPackageName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 217
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 218
    :cond_2
    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;

    move-result-object v6

    :cond_3
    if-eqz v6, :cond_4

    .line 220
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    .line 221
    :cond_4
    invoke-static {}, Landroid/app/ActivityThread;->currentProcessName()Ljava/lang/String;

    move-result-object v6

    :cond_5
    if-nez v6, :cond_6

    goto/16 :goto_3

    .line 227
    :cond_6
    sput-object v6, Landroid/security/spoof/NativeSpoofHook;->sCurrentPackageName:Ljava/lang/String;

    .line 228
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->extractProcessName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 229
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_8

    .line 230
    :cond_7
    invoke-static {}, Landroid/app/ActivityThread;->currentProcessName()Ljava/lang/String;

    move-result-object p0

    :cond_8
    if-eqz p0, :cond_9

    .line 232
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a

    :cond_9
    move-object p0, v6

    .line 235
    :cond_a
    sput-object p0, Landroid/security/spoof/NativeSpoofHook;->sCurrentProcessName:Ljava/lang/String;

    .line 238
    const-string v7, "android"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1b

    const-string v7, "system"

    .line 239
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1b

    const-string v7, "com.android.settings"

    .line 240
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1b

    const-string v7, "com.android.systemui"

    .line 241
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1b

    const-string v7, "com.miui.home"

    .line 242
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1b

    const-string v7, "com.android.launcher"

    .line 243
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1b

    const-string v7, "com.google.android.inputmethod"

    .line 244
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b

    goto/16 :goto_3

    .line 249
    :cond_b
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v7

    const/16 v8, 0x2710

    const/4 v9, 0x1

    if-lt v7, v8, :cond_c

    .line 250
    sput-boolean v9, Landroid/security/spoof/NativeSpoofHook;->sGlobalBootPropsActive:Z

    .line 255
    :cond_c
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "persist.sys.spoof.pif_vending"

    if-nez v7, :cond_d

    :try_start_1
    invoke-virtual {v6, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_e

    .line 256
    :cond_d
    invoke-static {v8, v9}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_e

    goto/16 :goto_3

    .line 262
    :cond_e
    const-string v7, "com.google.android.apps.photos"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f

    .line 263
    const-string p0, "persist.sys.spoof.photos"

    invoke-static {p0, v9}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 264
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->applyGooglePhotosSpoof()V

    return-void

    .line 271
    :cond_f
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_18

    .line 272
    invoke-virtual {v6, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_1

    .line 287
    :cond_10
    invoke-static {v6}, Landroid/security/spoof/NativeSpoofHook;->getAppSpoofConfig(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_15

    .line 289
    const-string v1, "mode"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 290
    const-string v7, "pif"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_12

    .line 291
    sput v9, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppSpoofMode:I

    .line 292
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->loadPifJson()Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_11

    .line 293
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_11

    .line 294
    invoke-static {p0, v9}, Landroid/security/spoof/NativeSpoofHook;->applyPlayIntegritySpoof(Lorg/json/JSONObject;Z)V

    .line 296
    :cond_11
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 298
    :cond_12
    const-string v5, "custom"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v7, "preset"

    if-nez v5, :cond_13

    :try_start_2
    invoke-virtual {v7, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_15

    .line 299
    :cond_13
    invoke-virtual {v7, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 300
    invoke-virtual {p0, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 301
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->getPresetProfile(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_14

    move-object p0, v0

    :cond_14
    const/4 v0, 0x2

    .line 304
    sput v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppSpoofMode:I

    .line 305
    sput-object p0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    .line 306
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->applyCustomDeviceSpoof(Lorg/json/JSONObject;)V

    .line 307
    const-string v0, "MODEL"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ") to "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 314
    :cond_15
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_17

    .line 315
    invoke-virtual {v6, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    goto :goto_0

    :cond_16
    return-void

    .line 317
    :cond_17
    :goto_0
    invoke-static {v8, v9}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 318
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->loadPifJson()Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1b

    .line 319
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_1b

    .line 320
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->applyVendingFingerprintSpoof(Lorg/json/JSONObject;)V

    return-void

    .line 274
    :cond_18
    :goto_1
    const-string v0, "com.google.android.gms.unstable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, ".unstable"

    .line 275
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_2

    :cond_19
    return-void

    .line 276
    :cond_1a
    :goto_2
    const-string p0, "persist.sys.spoof.pif_gms"

    invoke-static {p0, v9}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 277
    sput v9, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppSpoofMode:I

    .line 278
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->loadPifJson()Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1b

    .line 279
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_1b

    .line 280
    invoke-static {p0, v9}, Landroid/security/spoof/NativeSpoofHook;->applyPlayIntegritySpoof(Lorg/json/JSONObject;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_1b
    :goto_3
    return-void

    :catchall_0
    move-exception p0

    .line 327
    const-string v0, "Error in init()"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static initNativePropertyHooks(Lorg/json/JSONObject;Z)V
    .locals 10

    .line 1220
    const-string v0, "green"

    const-string v1, "0"

    const-string v2, "locked"

    const-string v3, "1"

    const-string v4, "enforcing"

    const-string v5, ""

    if-nez p0, :cond_0

    goto/16 :goto_0

    .line 1222
    :cond_0
    :try_start_0
    sget-boolean v6, Landroid/security/spoof/NativeSpoofHook;->sNativeLoaded:Z

    if-nez v6, :cond_2

    .line 1223
    new-instance v6, Ljava/io/File;

    const-string v7, "/system/lib64/libnativespoof.so"

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1224
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_1

    goto/16 :goto_0

    .line 1227
    :cond_1
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/System;->load(Ljava/lang/String;)V

    const/4 v6, 0x1

    .line 1228
    sput-boolean v6, Landroid/security/spoof/NativeSpoofHook;->sNativeLoaded:Z

    .line 1231
    :cond_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1232
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1234
    const-string v8, "FINGERPRINT"

    invoke-virtual {p0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1235
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_3

    const-string v9, "ro.build.fingerprint"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1237
    :cond_3
    const-string v8, "BRAND"

    invoke-virtual {p0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1238
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4

    const-string v9, "ro.product.brand"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1240
    :cond_4
    const-string v8, "MODEL"

    invoke-virtual {p0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1241
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    const-string v9, "ro.product.model"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1243
    :cond_5
    const-string v8, "DEVICE"

    invoke-virtual {p0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1244
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_6

    const-string v9, "ro.product.device"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1246
    :cond_6
    const-string v8, "PRODUCT"

    invoke-virtual {p0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1247
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    const-string v9, "ro.product.name"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1249
    :cond_7
    const-string v8, "ID"

    invoke-virtual {p0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1250
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_8

    const-string v9, "ro.build.id"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1252
    :cond_8
    const-string v8, "SECURITY_PATCH"

    invoke-virtual {p0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1253
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_9

    const-string v9, "ro.build.version.security_patch"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1255
    :cond_9
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isSpoofSdkEnabled()Z

    move-result v8

    if-eqz v8, :cond_a

    .line 1256
    const-string v8, "DEVICE_INITIAL_SDK_INT"

    invoke-virtual {p0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1257
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    .line 1258
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->capInitialSdkToLegacy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1259
    const-string v8, "ro.board.first_api_level"

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1260
    const-string v5, "ro.product.first_api_level"

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    if-eqz p1, :cond_b

    .line 1265
    const-string p0, "ro.boot.veritymode"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1266
    const-string p0, "vendor.boot.veritymode"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1267
    const-string p0, "ro.boot.verifiedbootstate"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1268
    const-string p0, "vendor.boot.verifiedbootstate"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1269
    const-string p0, "ro.boot.flash.locked"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1270
    const-string p0, "ro.secureboot.lockstate"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1271
    const-string p0, "ro.boot.vbmeta.device_state"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1272
    const-string p0, "vendor.boot.vbmeta.device_state"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1273
    const-string p0, "ro.boot.vbmeta.hash_alg"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "sha256"

    invoke-interface {v7, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1274
    const-string p0, "ro.boot.vbmeta.avb_version"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "1.0"

    invoke-interface {v7, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1275
    const-string p0, "ro.boot.selinux"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1276
    const-string p0, "ro.crypto.state"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "encrypted"

    invoke-interface {v7, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1277
    const-string p0, "sys.oem_unlock_allowed"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1278
    const-string p0, "sys.usb.state"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "mtp"

    invoke-interface {v7, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1279
    const-string p0, "init.svc.adbd"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "stopped"

    invoke-interface {v7, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1280
    const-string p0, "ro.debuggable"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1281
    const-string p0, "ro.force.debuggable"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1282
    const-string p0, "ro.secure"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1283
    const-string p0, "ro.adb.secure"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1284
    const-string p0, "ro.build.tags"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "release-keys"

    invoke-interface {v7, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1285
    const-string p0, "ro.build.type"

    invoke-interface {v6, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "user"

    invoke-interface {v7, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1288
    :cond_b
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x0

    .line 1289
    new-array p1, p0, [Ljava/lang/String;

    .line 1290
    invoke-interface {v6, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    new-array p0, p0, [Ljava/lang/String;

    .line 1291
    invoke-interface {v7, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    .line 1289
    invoke-static {p1, p0}, Landroid/security/spoof/NativeSpoofHook;->nativeSetSpoofProps([Ljava/lang/String;[Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_c
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    .line 1294
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Native property hook unavailable: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NativeSpoofHook"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;
    .locals 6

    .line 850
    :try_start_0
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isMasterEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 854
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 856
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    .line 857
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 858
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "droidguard"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 866
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->getKeyboxCertificates()[Ljava/security/cert/Certificate;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 867
    const-string v1, "NativeSpoofHook"

    if-eqz v0, :cond_1

    :try_start_1
    array-length v3, v0

    if-lez v3, :cond_1

    .line 868
    array-length v2, v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DroidGuard key attestation: supplying custom keybox certificate chain ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " certs) for Strong Integrity."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 876
    :cond_1
    const-string v0, "persist.sys.spoof.keystore_bypass"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    .line 881
    const-string v0, "DroidGuard key attestation: Keybox is empty. Passing through genuine hardware TEE certs."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    .line 878
    :cond_2
    const-string v0, "DroidGuard key attestation: No custom keybox.xml found. Blocking hardware attestation to force fallback to Device Integrity."

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 879
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :cond_4
    :goto_1
    return-object p0

    :catch_0
    move-exception p0

    .line 886
    throw p0
.end method

.method public static isMasterEnabled()Z
    .locals 3

    .line 146
    const-string v0, "persist.sys.spoof.master"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "persist.sys.spoof.pif_master"

    const/4 v2, 0x0

    .line 147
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

.method private static isPackageInCsv(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 1022
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1023
    :cond_0
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1024
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 1025
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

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

.method public static isSpoofSdkEnabled()Z
    .locals 2

    .line 156
    const-string v0, "persist.sys.spoof.spoof_sdk"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static isTargetProcessForSpoof()Z
    .locals 5

    .line 178
    sget v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppSpoofMode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_4

    .line 181
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentProcessName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 182
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 183
    :cond_0
    invoke-static {}, Landroid/app/ActivityThread;->currentProcessName()Ljava/lang/String;

    move-result-object v0

    .line 185
    :cond_1
    sget-object v3, Landroid/security/spoof/NativeSpoofHook;->sCurrentPackageName:Ljava/lang/String;

    const-string v4, "com.android.vending"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    if-eqz v0, :cond_2

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    return v1

    :cond_3
    return v2

    .line 191
    :cond_4
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentProcessName:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 192
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 193
    :cond_5
    invoke-static {}, Landroid/app/ActivityThread;->currentProcessName()Ljava/lang/String;

    move-result-object v0

    :cond_6
    if-eqz v0, :cond_8

    .line 195
    const-string v3, "com.google.android.gms.unstable"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, ".unstable"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 196
    :cond_7
    const-string v0, "persist.sys.spoof.pif_gms"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :cond_8
    return v1
.end method

.method private static loadPifJson()Lorg/json/JSONObject;
    .locals 11

    .line 1457
    const-string v0, ""

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "persist.sys.spoof.fingerprint"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1458
    const-string v3, "disabled"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v1

    .line 1461
    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "DEVICE_INITIAL_SDK_INT"

    const-string v5, "SECURITY_PATCH"

    const-string v6, "MANUFACTURER"

    const-string v7, "MODEL"

    const-string v8, "FINGERPRINT"

    if-nez v3, :cond_e

    .line 1462
    :try_start_1
    const-string v3, "persist.sys.spoof.sync_seq"

    invoke-static {v3, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1463
    sget-object v9, Landroid/security/spoof/NativeSpoofHook;->sCachedPropPifJson:Lorg/json/JSONObject;

    if-eqz v9, :cond_1

    .line 1464
    sget-object v10, Landroid/security/spoof/NativeSpoofHook;->sCachedPropFp:Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    sget-object v10, Landroid/security/spoof/NativeSpoofHook;->sCachedPropSyncSeq:Ljava/lang/String;

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    return-object v9

    .line 1467
    :cond_1
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 1468
    invoke-virtual {v9, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1469
    const-string v8, "persist.sys.spoof.model"

    invoke-static {v8, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1470
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_2

    invoke-virtual {v9, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1471
    :cond_2
    const-string v7, "persist.sys.spoof.manuf"

    invoke-static {v7, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1472
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3

    invoke-virtual {v9, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1473
    :cond_3
    const-string v6, "persist.sys.spoof.brand"

    invoke-static {v6, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1474
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "BRAND"

    invoke-virtual {v9, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1475
    :cond_4
    const-string v6, "persist.sys.spoof.device"

    invoke-static {v6, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1476
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    const-string v7, "DEVICE"

    invoke-virtual {v9, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1477
    :cond_5
    const-string v6, "persist.sys.spoof.product"

    invoke-static {v6, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1478
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "PRODUCT"

    invoke-virtual {v9, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1479
    :cond_6
    const-string v6, "persist.sys.spoof.patch"

    invoke-static {v6, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1480
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_7

    invoke-virtual {v9, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1481
    :cond_7
    const-string v5, "persist.sys.spoof.sdk"

    invoke-static {v5, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1482
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8

    invoke-virtual {v9, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1483
    :cond_8
    const-string v4, "persist.sys.spoof.release"

    invoke-static {v4, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1484
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_9

    const-string v5, "RELEASE"

    invoke-virtual {v9, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1485
    :cond_9
    const-string v4, "persist.sys.spoof.id"

    invoke-static {v4, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1486
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, "ID"

    invoke-virtual {v9, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1487
    :cond_a
    const-string v4, "persist.sys.spoof.incremental"

    invoke-static {v4, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1488
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b

    const-string v5, "INCREMENTAL"

    invoke-virtual {v9, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1489
    :cond_b
    const-string v4, "persist.sys.spoof.type"

    invoke-static {v4, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1490
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_c

    const-string v5, "TYPE"

    invoke-virtual {v9, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1491
    :cond_c
    const-string v4, "persist.sys.spoof.tags"

    invoke-static {v4, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1492
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    const-string v4, "TAGS"

    invoke-virtual {v9, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1493
    :cond_d
    invoke-static {v9}, Landroid/security/spoof/NativeSpoofHook;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1494
    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedPropPifJson:Lorg/json/JSONObject;

    .line 1495
    sput-object v2, Landroid/security/spoof/NativeSpoofHook;->sCachedPropFp:Ljava/lang/String;

    .line 1496
    sput-object v3, Landroid/security/spoof/NativeSpoofHook;->sCachedPropSyncSeq:Ljava/lang/String;

    return-object v0

    .line 1501
    :cond_e
    new-instance v0, Ljava/io/File;

    const-string v2, "/data/local/tmp/pif.json"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1502
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1503
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    .line 1504
    sget-object v9, Landroid/security/spoof/NativeSpoofHook;->sCachedPifJson:Lorg/json/JSONObject;

    if-eqz v9, :cond_f

    sget-wide v9, Landroid/security/spoof/NativeSpoofHook;->sPifLastModified:J

    cmp-long v9, v2, v9

    if-nez v9, :cond_f

    .line 1505
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedPifJson:Lorg/json/JSONObject;

    return-object v0

    .line 1507
    :cond_f
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 1508
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_10

    .line 1509
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 1510
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v9

    if-lez v9, :cond_10

    .line 1511
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1512
    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedPifJson:Lorg/json/JSONObject;

    .line 1513
    sput-wide v2, Landroid/security/spoof/NativeSpoofHook;->sPifLastModified:J

    return-object v0

    .line 1520
    :cond_10
    new-instance v0, Ljava/io/File;

    const-string v2, "/data/system/pif.json"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1521
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1522
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    .line 1523
    sget-object v9, Landroid/security/spoof/NativeSpoofHook;->sCachedPifJson:Lorg/json/JSONObject;

    if-eqz v9, :cond_11

    sget-wide v9, Landroid/security/spoof/NativeSpoofHook;->sPifLastModified:J

    cmp-long v9, v2, v9

    if-nez v9, :cond_11

    .line 1524
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedPifJson:Lorg/json/JSONObject;

    return-object v0

    .line 1526
    :cond_11
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 1527
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_12

    .line 1528
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 1529
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v9

    if-lez v9, :cond_12

    .line 1530
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1531
    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sCachedPifJson:Lorg/json/JSONObject;

    .line 1532
    sput-wide v2, Landroid/security/spoof/NativeSpoofHook;->sPifLastModified:J

    return-object v0

    .line 1539
    :cond_12
    new-instance v0, Ljava/io/File;

    const-string v2, "/data/system/pif.prop"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1540
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_13

    .line 1541
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 1542
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_13

    .line 1543
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 1544
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v2

    if-lez v2, :cond_13

    .line 1545
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 1551
    :cond_13
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1552
    const-string v2, "google/bluejay_beta/bluejay:CANARY/ZP11.261016.008/16754936:user/release-keys"

    invoke-virtual {v0, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1553
    const-string v2, "Google"

    invoke-virtual {v0, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1554
    const-string v2, "Pixel 6a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1555
    const-string v2, "2026-11-05"

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1556
    const-string v2, "32"

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1557
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1560
    const-string v2, "NativeSpoofHook"

    const-string v3, "Error in loadPifJson()"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private static matchGlobalBootProp(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_15

    .line 368
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x9

    if-ge v1, v2, :cond_0

    goto/16 :goto_6

    :cond_0
    const/4 v1, 0x0

    .line 369
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x72

    if-eq v1, v2, :cond_1

    const/16 v2, 0x76

    if-eq v1, v2, :cond_1

    const/16 v2, 0x73

    if-eq v1, v2, :cond_1

    const/16 v2, 0x69

    if-eq v1, v2, :cond_1

    return-object v0

    .line 372
    :cond_1
    const-string v1, "ro.boot.verifiedbootstate"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "vendor.boot.verifiedbootstate"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "ro.boot.realmebootstate"

    .line 373
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_5

    .line 376
    :cond_2
    const-string v1, "ro.boot.vbmeta.device_state"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "vendor.boot.vbmeta.device_state"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "ro.secureboot.lockstate"

    .line 377
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_4

    .line 380
    :cond_3
    const-string v1, "ro.boot.flash.locked"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "ro.boot.realme.lockstate"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "ro.secure"

    .line 381
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "ro.adb.secure"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto/16 :goto_3

    .line 384
    :cond_4
    const-string v1, "ro.boot.veritymode"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    const-string v1, "vendor.boot.veritymode"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    const-string v1, "ro.boot.selinux"

    .line 385
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto/16 :goto_2

    .line 388
    :cond_5
    const-string v1, "ro.boot.veritymode.managed"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, "ro.boot.vbmeta.invalidate_on_error"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto/16 :goto_1

    .line 391
    :cond_6
    const-string v1, "ro.boot.vbmeta.hash_alg"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 392
    const-string p0, "sha256"

    return-object p0

    .line 394
    :cond_7
    const-string v1, "ro.boot.vbmeta.avb_version"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 395
    const-string p0, "1.0"

    return-object p0

    .line 397
    :cond_8
    const-string v1, "ro.crypto.state"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 398
    const-string p0, "encrypted"

    return-object p0

    .line 400
    :cond_9
    const-string v1, "ro.debuggable"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "ro.force.debuggable"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "sys.oem_unlock_allowed"

    .line 401
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "service.adb.root"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "ro.is_ever_orange"

    .line 402
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "ro.boot.warranty_bit"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "ro.vendor.boot.warranty_bit"

    .line 403
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "ro.vendor.warranty_bit"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "ro.warranty_bit"

    .line 404
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_0

    .line 407
    :cond_a
    const-string v1, "ro.build.tags"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 408
    const-string p0, "release-keys"

    return-object p0

    .line 410
    :cond_b
    const-string v1, "ro.build.type"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 411
    const-string p0, "user"

    return-object p0

    .line 413
    :cond_c
    const-string v1, "init.svc.adbd"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 414
    const-string p0, "stopped"

    return-object p0

    .line 416
    :cond_d
    const-string v1, "sys.usb.state"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    .line 417
    const-string p0, "mtp"

    return-object p0

    :cond_e
    return-object v0

    .line 405
    :cond_f
    :goto_0
    const-string p0, "0"

    return-object p0

    .line 389
    :cond_10
    :goto_1
    const-string p0, "yes"

    return-object p0

    .line 386
    :cond_11
    :goto_2
    const-string p0, "enforcing"

    return-object p0

    .line 382
    :cond_12
    :goto_3
    const-string p0, "1"

    return-object p0

    .line 378
    :cond_13
    :goto_4
    const-string p0, "locked"

    return-object p0

    .line 374
    :cond_14
    :goto_5
    const-string p0, "green"

    return-object p0

    :cond_15
    :goto_6
    return-object v0
.end method

.method private static native nativeSetSpoofProps([Ljava/lang/String;[Ljava/lang/String;)V
.end method

.method public static normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 21

    move-object/from16 v0, p0

    .line 1396
    const-string v1, "DEVICE_INITIAL_SDK_INT"

    const-string v2, "SECURITY_PATCH"

    const-string v3, "TAGS"

    const-string v4, "TYPE"

    const-string v5, "INCREMENTAL"

    const-string v6, "ID"

    const-string v7, "RELEASE"

    const-string v8, "DEVICE"

    const-string v9, "PRODUCT"

    const-string v10, "BRAND"

    const-string v11, "MODEL"

    const-string v12, "MANUFACTURER"

    const-string v13, "\'"

    const-string v14, "\""

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1398
    :cond_0
    :try_start_0
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 1399
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v16

    .line 1400
    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1d

    .line 1401
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v18, v1

    move-object/from16 v1, v17

    check-cast v1, Ljava/lang/String;

    move-object/from16 v17, v2

    .line 1402
    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1403
    invoke-virtual {v2, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_1

    invoke-virtual {v2, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v19

    if-nez v19, :cond_2

    :cond_1
    invoke-virtual {v2, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_3

    invoke-virtual {v2, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_3

    .line 1404
    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v19

    const/4 v0, 0x1

    move-object/from16 v20, v13

    add-int/lit8 v13, v19, -0x1

    invoke-virtual {v2, v0, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object/from16 v20, v13

    .line 1406
    :goto_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1407
    const-string v1, "RO."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1408
    :cond_4
    const-string v1, "PRODUCT."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/16 v13, 0x8

    if-eqz v1, :cond_5

    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1409
    :cond_5
    const-string v1, "BUILD."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1410
    :cond_6
    const-string v1, "VERSION."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1412
    :cond_7
    const-string v1, "FP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v13, "FINGERPRINT"

    if-nez v1, :cond_1c

    :try_start_1
    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto/16 :goto_a

    .line 1414
    :cond_8
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "MANUF"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto/16 :goto_8

    .line 1416
    :cond_9
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1417
    invoke-virtual {v15, v11, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_2
    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_b

    .line 1418
    :cond_a
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1419
    invoke-virtual {v15, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1420
    :cond_b
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "NAME"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_7

    .line 1422
    :cond_c
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1423
    invoke-virtual {v15, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1424
    :cond_d
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "RELEASE_OR_CODENAME"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_6

    .line 1426
    :cond_e
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    const-string v1, "DISPLAY_ID"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_5

    .line 1428
    :cond_f
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1429
    invoke-virtual {v15, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1430
    :cond_10
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1431
    invoke-virtual {v15, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1432
    :cond_11
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1433
    invoke-virtual {v15, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_12
    move-object/from16 v1, v17

    .line 1434
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_16

    const-string v13, "PATCH"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_13

    goto :goto_4

    :cond_13
    move-object/from16 v13, v18

    .line 1436
    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_14

    move-object/from16 v17, v3

    const-string v3, "FIRST_API_LEVEL"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    const-string v3, "API_LEVEL"

    .line 1437
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    const-string v3, "SDK_INT"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_3

    :cond_14
    move-object/from16 v17, v3

    .line 1438
    :cond_15
    :goto_3
    invoke-virtual {v15, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_16
    :goto_4
    move-object/from16 v17, v3

    move-object/from16 v13, v18

    .line 1435
    invoke-virtual {v15, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_17
    :goto_5
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1427
    invoke-virtual {v15, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_18
    :goto_6
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1425
    invoke-virtual {v15, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_19
    :goto_7
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1421
    invoke-virtual {v15, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_1a
    :goto_8
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1415
    invoke-virtual {v15, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1b
    :goto_9
    move-object/from16 v18, v13

    goto :goto_b

    :cond_1c
    :goto_a
    move-object/from16 v1, v17

    move-object/from16 v17, v3

    .line 1413
    invoke-virtual {v15, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_b
    move-object/from16 v0, p0

    move-object v2, v1

    move-object/from16 v3, v17

    move-object/from16 v1, v18

    move-object/from16 v13, v20

    goto/16 :goto_0

    .line 1441
    :cond_1d
    invoke-static {v15}, Landroid/security/spoof/NativeSpoofHook;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :catchall_0
    return-object p0
.end method

.method public static onAfterGenerateKey(Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;Landroid/system/keystore2/KeyMetadata;)Landroid/system/keystore2/KeyMetadata;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/security/KeyStoreSecurityLevel;",
            "Landroid/system/keystore2/KeyDescriptor;",
            "Landroid/system/keystore2/KeyDescriptor;",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;",
            "Landroid/system/keystore2/KeyMetadata;",
            ")",
            "Landroid/system/keystore2/KeyMetadata;"
        }
    .end annotation

    .line 600
    const-string p0, "NativeSpoofHook"

    .line 0
    const-string v1, "updateSubcomponents fallback to Vault cache: "

    if-eqz p4, :cond_7

    if-nez p2, :cond_7

    if-nez p3, :cond_0

    goto/16 :goto_2

    .line 603
    :cond_0
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result p2

    const/16 v0, 0x2710

    if-ge p2, v0, :cond_1

    goto/16 :goto_2

    .line 606
    :cond_1
    invoke-static {p3}, Landroid/security/spoof/NativeSpoofHook;->extractChallenge(Ljava/util/Collection;)[B

    move-result-object v5

    if-eqz v5, :cond_7

    .line 607
    array-length p2, v5

    if-nez p2, :cond_2

    goto/16 :goto_2

    .line 611
    :cond_2
    :try_start_0
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isMasterEnabled()Z

    move-result p2

    if-nez p2, :cond_3

    goto/16 :goto_2

    :cond_3
    if-eqz p1, :cond_4

    .line 612
    iget-object p2, p1, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    if-eqz p2, :cond_4

    iget-object p1, p1, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    goto :goto_0

    :cond_4
    const-string p1, ""

    :goto_0
    move-object v2, p1

    .line 613
    iget-object v3, p4, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    if-eqz v3, :cond_5

    .line 615
    array-length p1, v3

    if-lez p1, :cond_5

    .line 616
    invoke-static {v3}, Landroid/security/spoof/NativeSpoofHook;->extractSpkiFromCert([B)[B

    move-result-object p1

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    :goto_1
    move-object v4, p1

    .line 618
    iget v7, p4, Landroid/system/keystore2/KeyMetadata;->keySecurityLevel:I

    move-object v6, p3

    invoke-static/range {v2 .. v7}, Landroid/security/spoof/NativeSpoofHook;->callKeyboxVaultSign(Ljava/lang/String;[B[B[BLjava/util/Collection;I)[[B

    move-result-object p1

    if-eqz p1, :cond_7

    .line 619
    array-length p2, p1

    const/4 p3, 0x2

    if-ne p2, p3, :cond_7

    const/4 p2, 0x0

    aget-object p3, p1, p2

    if-eqz p3, :cond_7

    const/4 v0, 0x1

    aget-object v3, p1, v0

    if-eqz v3, :cond_7

    .line 620
    iput-object p3, p4, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    .line 621
    aget-object p3, p1, v0

    iput-object p3, p4, Landroid/system/keystore2/KeyMetadata;->certificateChain:[B

    .line 622
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_6

    sget-object p3, Landroid/security/spoof/NativeSpoofHook;->sAttestedAliases:Ljava/util/Set;

    invoke-interface {p3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 624
    :cond_6
    :try_start_1
    iget-object p3, p4, Landroid/system/keystore2/KeyMetadata;->key:Landroid/system/keystore2/KeyDescriptor;

    if-eqz p3, :cond_7

    .line 625
    invoke-static {}, Landroid/security/KeyStore2;->getInstance()Landroid/security/KeyStore2;

    move-result-object p3

    iget-object v2, p4, Landroid/system/keystore2/KeyMetadata;->key:Landroid/system/keystore2/KeyDescriptor;

    aget-object p2, p1, p2

    aget-object p1, p1, v0

    invoke-virtual {p3, v2, p2, p1}, Landroid/security/KeyStore2;->updateSubcomponents(Landroid/system/keystore2/KeyDescriptor;[B[B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 628
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object p1, v0

    .line 632
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onAfterGenerateKey error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_2
    return-object p4
.end method

.method public static onAfterGetKeyEntry(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyEntryResponse;)Landroid/system/keystore2/KeyEntryResponse;
    .locals 3

    if-eqz p1, :cond_3

    .line 699
    iget-object v0, p1, Landroid/system/keystore2/KeyEntryResponse;->metadata:Landroid/system/keystore2/KeyMetadata;

    if-eqz v0, :cond_3

    if-eqz p0, :cond_3

    iget-object v0, p0, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 702
    :cond_0
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/16 v1, 0x2710

    if-lt v0, v1, :cond_3

    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sAttestedAliases:Ljava/util/Set;

    iget-object v1, p0, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 706
    :cond_1
    :try_start_0
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isMasterEnabled()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 707
    :cond_2
    iget-object p0, p0, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->callKeyboxVaultCachedChain(Ljava/lang/String;)[[B

    move-result-object p0

    if-eqz p0, :cond_3

    .line 708
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    const/4 v0, 0x0

    aget-object v1, p0, v0

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    aget-object v2, p0, v1

    if-eqz v2, :cond_3

    .line 709
    iget-object v2, p1, Landroid/system/keystore2/KeyEntryResponse;->metadata:Landroid/system/keystore2/KeyMetadata;

    aget-object v0, p0, v0

    iput-object v0, v2, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    .line 710
    iget-object v0, p1, Landroid/system/keystore2/KeyEntryResponse;->metadata:Landroid/system/keystore2/KeyMetadata;

    aget-object p0, p0, v1

    iput-object p0, v0, Landroid/system/keystore2/KeyMetadata;->certificateChain:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    :goto_0
    return-object p1
.end method

.method public static onGenerateKeyFailed(Landroid/security/KeyStoreException;Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/security/KeyStoreException;",
            "Landroid/security/KeyStoreSecurityLevel;",
            "Landroid/system/keystore2/KeyDescriptor;",
            "Landroid/system/keystore2/KeyDescriptor;",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;I[B)",
            "Landroid/system/keystore2/KeyMetadata;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/security/KeyStoreException;
        }
    .end annotation

    if-eqz p0, :cond_a

    if-eqz p1, :cond_a

    if-nez p3, :cond_a

    if-eqz p4, :cond_a

    .line 652
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/16 v1, 0x2710

    if-lt v0, v1, :cond_a

    .line 655
    invoke-static {p4}, Landroid/security/spoof/NativeSpoofHook;->extractChallenge(Ljava/util/Collection;)[B

    move-result-object v6

    if-eqz v6, :cond_9

    .line 656
    array-length v0, v6

    if-eqz v0, :cond_9

    .line 660
    :try_start_0
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isMasterEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 661
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 662
    invoke-interface {p4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/security/keymint/KeyParameter;

    if-eqz v1, :cond_0

    .line 663
    iget v2, v1, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v4, -0x6ffffd3c

    if-eq v2, v4, :cond_0

    .line 664
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    move-object v0, p1

    move-object v1, p2

    move v4, p5

    move-object v5, p6

    .line 667
    invoke-virtual/range {v0 .. v5}, Landroid/security/KeyStoreSecurityLevel;->generateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 668
    iget-object v2, v0, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    if-eqz v2, :cond_6

    .line 671
    iget-object v2, v0, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    invoke-static {v2}, Landroid/security/spoof/NativeSpoofHook;->extractSpkiFromCert([B)[B

    move-result-object v4

    if-eqz v4, :cond_5

    if-eqz p2, :cond_2

    .line 673
    iget-object v2, p2, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v1, p2, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-string v1, ""

    :goto_1
    move-object v2, v1

    .line 674
    iget v7, v0, Landroid/system/keystore2/KeyMetadata;->keySecurityLevel:I

    const/4 v3, 0x0

    move-object v5, v6

    move-object v6, p4

    invoke-static/range {v2 .. v7}, Landroid/security/spoof/NativeSpoofHook;->callKeyboxVaultSign(Ljava/lang/String;[B[B[BLjava/util/Collection;I)[[B

    move-result-object v1

    if-eqz v1, :cond_8

    .line 675
    array-length v3, v1

    const/4 v4, 0x2

    if-ne v3, v4, :cond_8

    const/4 v3, 0x0

    aget-object v4, v1, v3

    if-eqz v4, :cond_8

    const/4 v5, 0x1

    aget-object v6, v1, v5

    if-eqz v6, :cond_8

    .line 676
    iput-object v4, v0, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    .line 677
    aget-object v4, v1, v5

    iput-object v4, v0, Landroid/system/keystore2/KeyMetadata;->certificateChain:[B

    .line 678
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    sget-object v4, Landroid/security/spoof/NativeSpoofHook;->sAttestedAliases:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/security/KeyStoreException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 680
    :cond_3
    :try_start_1
    iget-object v2, v0, Landroid/system/keystore2/KeyMetadata;->key:Landroid/system/keystore2/KeyDescriptor;

    if-eqz v2, :cond_4

    .line 681
    invoke-static {}, Landroid/security/KeyStore2;->getInstance()Landroid/security/KeyStore2;

    move-result-object v2

    iget-object v4, v0, Landroid/system/keystore2/KeyMetadata;->key:Landroid/system/keystore2/KeyDescriptor;

    aget-object v3, v1, v3

    aget-object v1, v1, v5

    invoke-virtual {v2, v4, v3, v1}, Landroid/security/KeyStore2;->updateSubcomponents(Landroid/system/keystore2/KeyDescriptor;[B[B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_4
    return-object v0

    .line 672
    :cond_5
    :try_start_2
    throw p0

    .line 669
    :cond_6
    throw p0

    .line 660
    :cond_7
    throw p0
    :try_end_2
    .catch Landroid/security/KeyStoreException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    .line 689
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onGenerateKeyFailed fallback error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeSpoofHook"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    :cond_8
    throw p0

    :catch_0
    move-exception v0

    .line 687
    throw v0

    .line 657
    :cond_9
    throw p0

    .line 653
    :cond_a
    throw p0
.end method

.method public static onGetBooleanProperty(Ljava/lang/String;Z)Ljava/lang/Boolean;
    .locals 1

    .line 573
    sget p1, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppSpoofMode:I

    const/4 v0, 0x0

    if-nez p1, :cond_0

    sget-boolean p1, Landroid/security/spoof/NativeSpoofHook;->sGlobalBootPropsActive:Z

    if-nez p1, :cond_0

    return-object v0

    .line 576
    :cond_0
    invoke-static {p0, v0}, Landroid/security/spoof/NativeSpoofHook;->onGetProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 578
    const-string p1, "1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "true"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 579
    :cond_1
    const-string p1, "0"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "false"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_2
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 578
    :cond_3
    :goto_0
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :cond_4
    return-object v0
.end method

.method public static onGetIntProperty(Ljava/lang/String;I)Ljava/lang/Integer;
    .locals 1

    .line 557
    sget p1, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppSpoofMode:I

    const/4 v0, 0x0

    if-nez p1, :cond_0

    sget-boolean p1, Landroid/security/spoof/NativeSpoofHook;->sGlobalBootPropsActive:Z

    if-nez p1, :cond_0

    return-object v0

    .line 560
    :cond_0
    invoke-static {p0, v0}, Landroid/security/spoof/NativeSpoofHook;->onGetProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 563
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    return-object v0
.end method

.method public static onGetProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 357
    sget v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppSpoofMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-boolean v0, Landroid/security/spoof/NativeSpoofHook;->sGlobalBootPropsActive:Z

    if-nez v0, :cond_0

    return-object v1

    .line 360
    :cond_0
    invoke-static {p0, v1}, Landroid/security/spoof/NativeSpoofHook;->onGetProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onGetProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 423
    const-string v2, "SECURITY_PATCH"

    const-string v3, "ID"

    const-string v4, "MANUFACTURER"

    const-string v5, "DEVICE_INITIAL_SDK_INT"

    sget v6, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppSpoofMode:I

    const/4 v7, 0x0

    if-nez v6, :cond_4

    .line 425
    sget-boolean v1, Landroid/security/spoof/NativeSpoofHook;->sGlobalBootPropsActive:Z

    if-nez v1, :cond_0

    return-object v7

    .line 426
    :cond_0
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->matchGlobalBootProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v7

    .line 428
    :cond_1
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Landroid/security/spoof/NativeSpoofHook;->sInPropLookup:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v7

    .line 430
    :cond_2
    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 431
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isMasterEnabled()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_3

    move-object v7, v0

    .line 435
    :cond_3
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v7

    :catchall_0
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sInPropLookup:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v7

    :cond_4
    if-eqz v0, :cond_21

    .line 438
    const-string v8, "persist.sys.spoof."

    invoke-virtual {v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto/16 :goto_2

    .line 441
    :cond_5
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v9, Landroid/security/spoof/NativeSpoofHook;->sInPropLookup:Ljava/lang/ThreadLocal;

    invoke-virtual {v9}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    return-object v7

    .line 446
    :cond_6
    :try_start_1
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v9, v8}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 448
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isMasterEnabled()Z

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v8, :cond_7

    .line 548
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v9, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v7

    .line 453
    :cond_7
    const-string v10, "ro.product.name"

    const-string v11, "ro.product.device"

    const-string v12, "ro.product.brand"

    const-string v13, "ro.build.fingerprint"

    const-string v14, "ro.product.model"

    const-string v15, "PRODUCT"

    move-object/from16 v16, v7

    const-string v7, "DEVICE"

    const-string v8, "BRAND"

    move-object/from16 v17, v5

    const-string v5, "FINGERPRINT"

    move-object/from16 v18, v2

    const-string v2, "MODEL"

    move-object/from16 v19, v3

    const/4 v3, 0x2

    if-ne v6, v3, :cond_14

    :try_start_2
    sget-object v3, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    if-eqz v3, :cond_14

    .line 454
    sget-object v3, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "ro.product.vendor.model"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "ro.product.system.model"

    .line 455
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "ro.product.product.model"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "ro.product.system_ext.model"

    .line 456
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "ro.product.odm.model"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 457
    :cond_8
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 548
    :goto_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v9, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v0

    .line 459
    :cond_9
    :try_start_3
    sget-object v2, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    const-string v2, "ro.product.manufacturer"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    const-string v2, "ro.product.vendor.manufacturer"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    const-string v2, "ro.product.system.manufacturer"

    .line 460
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 461
    :cond_a
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 463
    :cond_b
    sget-object v2, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "ro.product.vendor.brand"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "ro.product.system.brand"

    .line 464
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "ro.product.product.brand"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "ro.product.system_ext.brand"

    .line 465
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "ro.product.odm.brand"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 466
    :cond_c
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v0, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 468
    :cond_d
    sget-object v2, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    const-string v2, "ro.product.vendor.device"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    const-string v2, "ro.product.system.device"

    .line 469
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    const-string v2, "ro.product.product.device"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    const-string v2, "ro.product.system_ext.device"

    .line 470
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    const-string v2, "ro.product.odm.device"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 471
    :cond_e
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v0, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 473
    :cond_f
    sget-object v2, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "ro.product.vendor.name"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "ro.product.system.name"

    .line 474
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "ro.product.product.name"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "ro.product.system_ext.name"

    .line 475
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "ro.product.odm.name"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 476
    :cond_10
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v0, v15, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 478
    :cond_11
    sget-object v2, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    const-string v2, "ro.bootimage.build.fingerprint"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    const-string v2, "ro.system.build.fingerprint"

    .line 479
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    const-string v2, "ro.vendor.build.fingerprint"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 480
    :cond_12
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentAppCustomJson:Lorg/json/JSONObject;

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 482
    :cond_13
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->matchGlobalBootProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 486
    :cond_14
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isTargetProcessForSpoof()Z

    move-result v3

    if-nez v3, :cond_15

    .line 487
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->matchGlobalBootProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 490
    :cond_15
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->loadPifJson()Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_20

    .line 491
    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-nez v4, :cond_16

    goto/16 :goto_1

    .line 496
    :cond_16
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 497
    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 501
    :cond_17
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 502
    invoke-virtual {v3, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 506
    :cond_18
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 507
    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 511
    :cond_19
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 512
    invoke-virtual {v3, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 516
    :cond_1a
    invoke-virtual {v3, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 517
    invoke-virtual {v3, v15, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_1b
    move-object/from16 v2, v19

    .line 521
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1c

    const-string v4, "ro.build.id"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    .line 522
    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_1c
    move-object/from16 v2, v18

    .line 526
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1d

    const-string v4, "ro.build.version.security_patch"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 527
    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 534
    :cond_1d
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->isSpoofSdkEnabled()Z

    move-result v1

    if-eqz v1, :cond_1f

    move-object/from16 v1, v17

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 535
    const-string v2, "ro.board.first_api_level"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-string v4, "32"

    if-eqz v2, :cond_1e

    .line 536
    :try_start_4
    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->capInitialSdkToLegacy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 538
    :cond_1e
    const-string v2, "ro.product.first_api_level"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 539
    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 544
    :cond_1f
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->matchGlobalBootProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 492
    :cond_20
    :goto_1
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->matchGlobalBootProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto/16 :goto_0

    :catchall_1
    move-object/from16 v16, v7

    .line 548
    :catchall_2
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sInPropLookup:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v16

    :cond_21
    :goto_2
    move-object/from16 v16, v7

    return-object v16
.end method

.method private static parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1567
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1568
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1569
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1571
    :try_start_0
    const-string v2, "FINGERPRINT"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1572
    invoke-static {v1}, Landroid/security/spoof/NativeSpoofHook;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1575
    :catchall_0
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1577
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1578
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 1581
    :catchall_1
    :cond_2
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 1582
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 8

    .line 1587
    const-string v0, "\'"

    const-string v1, "\""

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1588
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/StringReader;

    invoke-direct {v5, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1590
    :cond_0
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 1591
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1592
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "#"

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    const/16 v5, 0x3d

    .line 1593
    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_0

    const/4 v6, 0x0

    .line 1595
    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    .line 1596
    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1597
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    :cond_2
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1598
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    sub-int/2addr v5, v7

    invoke-virtual {p0, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1600
    :cond_4
    invoke-virtual {v3, v6, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1603
    :cond_5
    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p0, :cond_6

    return-object v3

    :catchall_0
    :cond_6
    return-object v2
.end method

.method private static readFileToString(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 1626
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1627
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1629
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1630
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1632
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1633
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 1627
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1611
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x1

    .line 1612
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 p1, 0x0

    .line 1613
    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static setIntField(Ljava/lang/Class;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 1619
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x1

    .line 1620
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 p1, 0x0

    .line 1621
    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static toIntArray(Ljava/util/List;)[I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    .line 837
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 838
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
