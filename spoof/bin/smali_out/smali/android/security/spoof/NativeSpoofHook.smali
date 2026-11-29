.class public final Landroid/security/spoof/NativeSpoofHook;
.super Ljava/lang/Object;
.source "NativeSpoofHook.java"


# static fields
.field private static final CUSTOM_SPOOF_JSON_PATH:Ljava/lang/String; = "/data/system/custom_spoof.json"

.field private static final PIF_JSON_PATH:Ljava/lang/String; = "/data/system/pif.json"

.field private static final PROP_CUSTOM_MASTER:Ljava/lang/String; = "persist.sys.spoof.custom_master"

.field private static final PROP_PHOTOS_SWITCH:Ljava/lang/String; = "persist.sys.spoof.photos"

.field private static final PROP_PIF_APPS:Ljava/lang/String; = "persist.sys.spoof.pif_apps"

.field private static final PROP_PIF_GMS:Ljava/lang/String; = "persist.sys.spoof.pif_gms"

.field private static final PROP_PIF_MASTER:Ljava/lang/String; = "persist.sys.spoof.pif_master"

.field private static final PROP_PIF_VENDING:Ljava/lang/String; = "persist.sys.spoof.pif_vending"

.field private static final TAG:Ljava/lang/String; = "NativeSpoofHook"

.field private static volatile sCurrentPackageName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const/4 v0, 0x0

    sput-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentPackageName:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyCustomAppSpoof(Ljava/lang/String;)V
    .locals 10

    .line 213
    const-string v0, "NativeSpoofHook"

    const-string v1, "persist.sys.spoof."

    .line 214
    nop

    .line 215
    nop

    .line 218
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/system/custom_spoof.json"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 219
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "MANUFACTURER"

    const-string v5, "BRAND"

    const-string v6, "MODEL"

    const-string v7, ""

    if-eqz v3, :cond_0

    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 220
    invoke-static {v2}, Landroid/security/spoof/NativeSpoofHook;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    .line 221
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 222
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 223
    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 224
    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 225
    if-eqz v2, :cond_0

    .line 226
    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 227
    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 228
    invoke-virtual {v2, v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 235
    :cond_0
    const/4 v3, 0x0

    move-object v2, v3

    move-object v8, v2

    :goto_0
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 236
    :cond_1
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->makeSafePropKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 237
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ".model"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 238
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".brand"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 239
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".manuf"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 242
    :cond_2
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 243
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Custom spoofing "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " -> Model: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, ", Brand: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    const-class v1, Landroid/os/Build;

    invoke-static {v1, v6, v3}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 245
    if-eqz v8, :cond_3

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 246
    const-class v1, Landroid/os/Build;

    invoke-static {v1, v5, v8}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 248
    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 249
    const-class v1, Landroid/os/Build;

    invoke-static {v1, v4, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 254
    :cond_4
    goto :goto_1

    .line 252
    :catchall_0
    move-exception v1

    .line 253
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error applying custom spoof for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 255
    :goto_1
    return-void
.end method

.method private static applyGooglePhotosSpoof()V
    .locals 3

    .line 155
    const-string v0, "NativeSpoofHook"

    const-string v1, "Applying Pixel XL profile for Google Photos unlimited backup"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    const-class v0, Landroid/os/Build;

    const-string v1, "BRAND"

    const-string v2, "google"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 157
    const-class v0, Landroid/os/Build;

    const-string v1, "MANUFACTURER"

    const-string v2, "Google"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 158
    const-class v0, Landroid/os/Build;

    const-string v1, "DEVICE"

    const-string v2, "marlin"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 159
    const-class v0, Landroid/os/Build;

    const-string v1, "PRODUCT"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 160
    const-class v0, Landroid/os/Build;

    const-string v1, "MODEL"

    const-string v2, "Pixel XL"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 161
    const-class v0, Landroid/os/Build;

    const-string v1, "FINGERPRINT"

    const-string v2, "google/marlin/marlin:7.1.2/NJH47F/4146048:user/release-keys"

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 162
    const-class v0, Landroid/os/Build$VERSION;

    const-string v1, "DEVICE_INITIAL_SDK_INT"

    const/16 v2, 0x19

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setIntField(Ljava/lang/Class;Ljava/lang/String;I)V

    .line 163
    return-void
.end method

.method private static applyPlayIntegritySpoof()V
    .locals 7

    .line 169
    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentPackageName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Applying Play Integrity profile for: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeSpoofHook"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->loadPifJson()Lorg/json/JSONObject;

    move-result-object v0

    .line 172
    const-string v1, "DEVICE_INITIAL_SDK_INT"

    const-string v2, "SECURITY_PATCH"

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 174
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 175
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 176
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 178
    :try_start_0
    const-string v5, ""

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 179
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    .line 181
    :cond_0
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_1

    .line 183
    :try_start_1
    const-class v6, Landroid/os/Build$VERSION;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v6, v4, v5}, Landroid/security/spoof/NativeSpoofHook;->setIntField(Ljava/lang/Class;Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 184
    :catch_0
    move-exception v4

    :goto_1
    goto :goto_3

    .line 185
    :cond_1
    :try_start_2
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "RELEASE"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "SDK_INT"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_2

    .line 188
    :cond_2
    const-class v6, Landroid/os/Build;

    invoke-static {v6, v4, v5}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_3

    .line 186
    :cond_3
    :goto_2
    const-class v6, Landroid/os/Build$VERSION;

    invoke-static {v6, v4, v5}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 190
    :catchall_0
    move-exception v4

    :goto_3
    nop

    .line 191
    goto :goto_0

    .line 192
    :cond_4
    goto :goto_4

    .line 194
    :cond_5
    const-class v0, Landroid/os/Build;

    const-string v3, "MANUFACTURER"

    const-string v4, "Google"

    invoke-static {v0, v3, v4}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 195
    const-class v0, Landroid/os/Build;

    const-string v3, "BRAND"

    const-string v4, "google"

    invoke-static {v0, v3, v4}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 196
    const-class v0, Landroid/os/Build;

    const-string v3, "MODEL"

    const-string v4, "Pixel 11 Pro XL"

    invoke-static {v0, v3, v4}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 197
    const-class v0, Landroid/os/Build;

    const-string v3, "PRODUCT"

    const-string v4, "kodiak_beta"

    invoke-static {v0, v3, v4}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 198
    const-class v0, Landroid/os/Build;

    const-string v3, "DEVICE"

    const-string v4, "kodiak"

    invoke-static {v0, v3, v4}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 199
    const-class v0, Landroid/os/Build;

    const-string v3, "FINGERPRINT"

    const-string v4, "google/kodiak_beta/kodiak:17/DP11.260918.005/16443917:user/release-keys"

    invoke-static {v0, v3, v4}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 200
    const-class v0, Landroid/os/Build;

    const-string v3, "ID"

    const-string v4, "DP11.260918.005"

    invoke-static {v0, v3, v4}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 201
    const-class v0, Landroid/os/Build;

    const-string v3, "TYPE"

    const-string v4, "user"

    invoke-static {v0, v3, v4}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 202
    const-class v0, Landroid/os/Build;

    const-string v3, "TAGS"

    const-string v4, "release-keys"

    invoke-static {v0, v3, v4}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 203
    const-class v0, Landroid/os/Build$VERSION;

    const-string v3, "2026-09-01"

    invoke-static {v0, v2, v3}, Landroid/security/spoof/NativeSpoofHook;->setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    .line 204
    const-class v0, Landroid/os/Build$VERSION;

    const/16 v2, 0x25

    invoke-static {v0, v1, v2}, Landroid/security/spoof/NativeSpoofHook;->setIntField(Ljava/lang/Class;Ljava/lang/String;I)V

    .line 206
    :goto_4
    return-void
.end method

.method private static extractPackageName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    .line 295
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 297
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "appInfo"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 298
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 299
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ApplicationInfo;

    .line 300
    if-eqz p0, :cond_1

    iget-object v1, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 301
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 303
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 304
    return-object v0
.end method

.method public static hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;
    .locals 1

    .line 92
    :try_start_0
    const-string p1, "com.google.android.apps.photos"

    sget-object v0, Landroid/security/spoof/NativeSpoofHook;->sCurrentPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 93
    const-string p1, "persist.sys.spoof.photos"

    const/4 v0, 0x1

    invoke-static {p1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 94
    const-string p1, "com.google.android.feature.PIXEL_2016_EXPERIENCE"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "com.google.android.feature.PIXEL_EXPERIENCE"

    .line 95
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 96
    :cond_0
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 100
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 101
    const/4 p0, 0x0

    return-object p0
.end method

.method public static init(Ljava/lang/Object;)V
    .locals 2

    .line 50
    :try_start_0
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->extractPackageName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 51
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 52
    :cond_0
    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;

    move-result-object p0

    .line 54
    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 55
    :cond_2
    invoke-static {}, Landroid/app/ActivityThread;->currentProcessName()Ljava/lang/String;

    move-result-object p0

    .line 57
    :cond_3
    if-nez p0, :cond_4

    .line 58
    return-void

    .line 61
    :cond_4
    sput-object p0, Landroid/security/spoof/NativeSpoofHook;->sCurrentPackageName:Ljava/lang/String;

    .line 64
    const-string v0, "com.google.android.apps.photos"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    .line 65
    const-string v0, "persist.sys.spoof.photos"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 66
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->applyGooglePhotosSpoof()V

    .line 71
    :cond_5
    const-string v0, "persist.sys.spoof.pif_master"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 72
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->isPackageTargetedByPif(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 73
    invoke-static {}, Landroid/security/spoof/NativeSpoofHook;->applyPlayIntegritySpoof()V

    .line 78
    :cond_6
    const-string v0, "persist.sys.spoof.custom_master"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 79
    invoke-static {p0}, Landroid/security/spoof/NativeSpoofHook;->applyCustomAppSpoof(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    :cond_7
    goto :goto_0

    .line 82
    :catchall_0
    move-exception p0

    .line 83
    const-string v0, "NativeSpoofHook"

    const-string v1, "Error in init()"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    :goto_0
    return-void
.end method

.method public static interceptCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;
    .locals 5

    .line 110
    :try_start_0
    const-string v0, "persist.sys.spoof.pif_master"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 111
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 112
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 113
    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v3

    .line 114
    if-eqz v3, :cond_1

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "droidguard"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    .line 115
    :cond_0
    const-string v0, "NativeSpoofHook"

    const-string v1, "DroidGuard key attestation intercepted! Enforcing basic attestation fallback."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "KeyStore hardware attestation bypassed for basic attestation"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 122
    :catchall_0
    move-exception v0

    :cond_2
    nop

    .line 123
    return-object p0

    .line 120
    :catch_0
    move-exception p0

    .line 121
    throw p0
.end method

.method private static isPackageTargetedByPif(Ljava/lang/String;)Z
    .locals 6

    .line 130
    const-string v0, "com.google.android.gms"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 131
    const-string p0, "persist.sys.spoof.pif_gms"

    invoke-static {p0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    .line 133
    :cond_0
    const-string v0, "com.android.vending"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 134
    const-string p0, "persist.sys.spoof.pif_vending"

    invoke-static {p0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    .line 138
    :cond_1
    const-string v0, "persist.sys.spoof.pif_apps"

    const-string v2, ""

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 139
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3

    .line 140
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 141
    array-length v2, v0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v0, v4

    .line 142
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 143
    return v1

    .line 141
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 148
    :cond_3
    return v3
.end method

.method private static loadPifJson()Lorg/json/JSONObject;
    .locals 2

    .line 259
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/pif.json"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 260
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 261
    invoke-static {v0}, Landroid/security/spoof/NativeSpoofHook;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 262
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 263
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 267
    :cond_0
    const-string v0, "persist.sys.spoof.pif_json"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 268
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 269
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 271
    :catchall_0
    move-exception v0

    :cond_1
    nop

    .line 272
    const/4 v0, 0x0

    return-object v0
.end method

.method private static makeSafePropKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 289
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x14

    if-gt v0, v1, :cond_0

    return-object p0

    .line 291
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readFileToString(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 277
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 279
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 280
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 282
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 283
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 282
    return-object p0

    .line 277
    :catchall_0
    move-exception p0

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

    .line 283
    :catchall_2
    move-exception p0

    .line 284
    const/4 p0, 0x0

    return-object p0
.end method

.method private static setField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 309
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 310
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 311
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 312
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 313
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

    .line 317
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 318
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 319
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 320
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 321
    return-void
.end method
