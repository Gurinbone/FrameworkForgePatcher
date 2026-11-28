.class public Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;
.super Ljava/lang/Object;
.source "SpoofSettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/spoof/SpoofSettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CustomDeviceProfile"
.end annotation


# instance fields
.field public brand:Ljava/lang/String;

.field public device:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public manufacturer:Ljava/lang/String;

.field public model:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public product:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 470
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 471
    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    .line 472
    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    .line 473
    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->manufacturer:Ljava/lang/String;

    .line 474
    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    .line 475
    iput-object p5, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->brand:Ljava/lang/String;

    .line 476
    iput-object p6, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->device:Ljava/lang/String;

    .line 477
    iput-object p7, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->product:Ljava/lang/String;

    .line 478
    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;
    .locals 10

    .line 497
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 498
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 499
    const-string v0, "name"

    const-string v1, "Custom Profile"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 500
    const-string v0, "MANUFACTURER"

    const-string v1, "asus"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 501
    const-string v0, "MODEL"

    const-string v1, "ASUS_AI2401_A"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 502
    const-string v0, "BRAND"

    invoke-virtual {p0, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 503
    const-string v0, "DEVICE"

    const-string v1, "AI2401_A"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 504
    const-string v0, "PRODUCT"

    const-string v1, "WW_AI2401_A"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 505
    new-instance v2, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    invoke-direct/range {v2 .. v9}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method


# virtual methods
.method public toJson()Lorg/json/JSONObject;
    .locals 3

    .line 482
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 483
    const-string v1, "id"

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 484
    const-string v1, "name"

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 485
    const-string v1, "MANUFACTURER"

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->manufacturer:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 486
    const-string v1, "MODEL"

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 487
    const-string v1, "BRAND"

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->brand:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 488
    const-string v1, "DEVICE"

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->device:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 489
    const-string v1, "PRODUCT"

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->product:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 490
    return-object v0

    .line 491
    :catchall_0
    move-exception v0

    .line 492
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method
