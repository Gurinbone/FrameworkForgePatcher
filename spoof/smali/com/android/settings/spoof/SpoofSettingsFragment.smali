.class public Lcom/android/settings/spoof/SpoofSettingsFragment;
.super Lcom/android/settings/MiuiSettingsPreferenceFragment;
.source "SpoofSettingsFragment.java"

# interfaces
.implements Lcom/android/settings/core/OnActivityResultListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;,
        Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;,
        Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;,
        Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;
    }
.end annotation


# static fields
.field private static final APP_SPOOF_FILE_PATH:Ljava/lang/String; = "/data/system/app_spoof.json"

.field private static final DEFAULT_FP:Ljava/lang/String; = "google/bluejay_beta/bluejay:CANARY/ZP11.261016.008/16754936:user/release-keys"

.field private static final DEFAULT_MANUF:Ljava/lang/String; = "Google"

.field private static final DEFAULT_MODEL:Ljava/lang/String; = "Pixel 6a"

.field private static final DEFAULT_PATCH:Ljava/lang/String; = "2026-11-05"

.field private static final DEFAULT_SDK:Ljava/lang/String; = "32"

.field private static final GOOGLE_CRL_URL:Ljava/lang/String; = "https://android.googleapis.com/attestation/status"

.field private static final KEYBOX_MIRROR_HTTPS:Ljava/lang/String; = "https://evoker.qzz.io"

.field private static final KEYBOX_TMP_PATH:Ljava/lang/String; = "/data/local/tmp/keybox.xml"

.field private static final KEYBOX_UA:Ljava/lang/String; = "AlwaysStrong/1.0"

.field private static final KEYBOX_XML_PATH:Ljava/lang/String; = "/data/system/keybox.xml"

.field private static final PIF_JSON_PATH:Ljava/lang/String; = "/data/system/pif.json"

.field private static final PIF_TMP_PATH:Ljava/lang/String; = "/data/local/tmp/pif.json"

.field private static final PRESETS:[[Ljava/lang/String;

.field private static final PROP_APP_PREFIX:Ljava/lang/String; = "persist.sys.spoof.app."

.field private static final PROP_AUTO_KEYBOX:Ljava/lang/String; = "persist.sys.spoof.auto_keybox"

.field private static final PROP_DISABLE_SECURE_WINDOW:Ljava/lang/String; = "persist.sys.spoof.disable_secure_window"

.field private static final PROP_KEYBOX_CHECKED:Ljava/lang/String; = "persist.sys.spoof.keybox_checked"

.field private static final PROP_KEYBOX_CHECK_REQ:Ljava/lang/String; = "persist.sys.spoof.keybox_check_req"

.field private static final PROP_KEYBOX_CLEARED:Ljava/lang/String; = "persist.sys.spoof.keybox_cleared"

.field private static final PROP_KEYBOX_NAME:Ljava/lang/String; = "persist.sys.spoof.keybox_name"

.field private static final PROP_KEYBOX_SOURCE:Ljava/lang/String; = "persist.sys.spoof.keybox_source"

.field private static final PROP_KEYBOX_SRV_STATUS:Ljava/lang/String; = "persist.sys.spoof.keybox_srv_status"

.field private static final PROP_KEYBOX_STATUS:Ljava/lang/String; = "persist.sys.spoof.keybox_status"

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

.field private static final PROP_TEE_ALL_APPS:Ljava/lang/String; = "persist.sys.spoof.tee_all_apps"

.field private static final REQ_PICK_KEYBOX:I = 0x3ea

.field private static final REQ_PICK_PIF:I = 0x3e9

.field private static final SETTINGS_GLOBAL_APPS_KEY:Ljava/lang/String; = "sys_spoof_apps_json"

.field private static final SETTINGS_GLOBAL_CUSTOM_PROFILES_KEY:Ljava/lang/String; = "sys_spoof_custom_profiles_json"

.field private static final TEESIM_SYNC_TRIGGER:Ljava/lang/String; = "/data/system/.spoof_sync"


# instance fields
.field private mAutoKeyboxPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mFetchKeyboxPref:Landroidx/preference/Preference;

.field private mFetchPifPref:Landroidx/preference/Preference;

.field private mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mSpoofSdkPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mTeeAllAppsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 153
    const-string v0, "none"

    const-string v1, "Default (No Spoof)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "pif"

    const-string v1, "Play Integrity (Active PIF)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "rog8"

    const-string v1, "ASUS ROG Phone 8 Pro (120 FPS)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "mi14pro"

    const-string v1, "Xiaomi 14 Pro (120 FPS)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "s24u"

    const-string v1, "Samsung Galaxy S24 Ultra (Max Graphics)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "xperia1v"

    const-string v1, "Sony Xperia 1 V (120 FPS)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "op12"

    const-string v1, "OnePlus 12 (High Frame Rate)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "bs5"

    const-string v1, "Black Shark 5 Pro (Gaming Mode)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    filled-new-array/range {v2 .. v9}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 96
    invoke-direct {p0}, Lcom/android/settings/MiuiSettingsPreferenceFragment;-><init>()V

    return-void
.end method

.method private applySelectedFetchedDevice(Landroid/content/Context;Landroid/os/Handler;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;ZLjava/lang/String;)V
    .locals 8

    .line 1456
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1457
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 1459
    :cond_0
    iget-object v0, p3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    if-eqz p4, :cond_1

    const-string v2, " (Canary)"

    goto :goto_0

    :cond_1
    const-string v2, " (Beta)"

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Downloading "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " metadata..."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1461
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$12;

    move-object v2, p0

    move-object v7, p1

    move-object v6, p2

    move-object v5, p3

    move v3, p4

    move-object v4, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$12;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;ZLjava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/os/Handler;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1556
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private clearCustomPifProfile()V
    .locals 3

    .line 543
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 544
    const-string v1, "pif.json"

    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 545
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 546
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/pif.json"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 547
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/pif.json"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 549
    const-string v1, "persist.sys.spoof.fingerprint"

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    const-string v1, "persist.sys.spoof.model"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    const-string v1, "persist.sys.spoof.brand"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 552
    const-string v1, "persist.sys.spoof.manuf"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    const-string v1, "persist.sys.spoof.device"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 554
    const-string v1, "persist.sys.spoof.product"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    const-string v1, "persist.sys.spoof.patch"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    const-string v1, "persist.sys.spoof.sdk"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    const-string v1, "persist.sys.spoof.release"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    const-string v1, "persist.sys.spoof.id"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 559
    const-string v1, "persist.sys.spoof.incremental"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    const-string v1, "persist.sys.spoof.type"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 561
    const-string v1, "persist.sys.spoof.tags"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 564
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 565
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 566
    const-string p0, "Reverted to default profile & ROM security patch"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static codenameToFriendlyModel(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1569
    const-string v0, "bluejay"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Pixel 6a"

    return-object p0

    .line 1570
    :cond_0
    const-string v0, "panther"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Pixel 7"

    return-object p0

    .line 1571
    :cond_1
    const-string v0, "cheetah"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Pixel 7 Pro"

    return-object p0

    .line 1572
    :cond_2
    const-string v0, "lynx"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "Pixel 7a"

    return-object p0

    .line 1573
    :cond_3
    const-string v0, "felix"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "Pixel Fold"

    return-object p0

    .line 1574
    :cond_4
    const-string v0, "tangorpro"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "Pixel Tablet"

    return-object p0

    .line 1575
    :cond_5
    const-string v0, "shiba"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "Pixel 8"

    return-object p0

    .line 1576
    :cond_6
    const-string v0, "husky"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "Pixel 8 Pro"

    return-object p0

    .line 1577
    :cond_7
    const-string v0, "akita"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "Pixel 8a"

    return-object p0

    .line 1578
    :cond_8
    const-string v0, "tokay"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "Pixel 9"

    return-object p0

    .line 1579
    :cond_9
    const-string v0, "caiman"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p0, "Pixel 9 Pro"

    return-object p0

    .line 1580
    :cond_a
    const-string v0, "komodo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "Pixel 9 Pro XL"

    return-object p0

    .line 1581
    :cond_b
    const-string v0, "comet"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string p0, "Pixel 9 Pro Fold"

    return-object p0

    .line 1582
    :cond_c
    const-string v0, "tegu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string p0, "Pixel 9a"

    return-object p0

    .line 1583
    :cond_d
    const-string v0, "frankel"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p0, "Pixel 10"

    return-object p0

    .line 1584
    :cond_e
    const-string v0, "blazer"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p0, "Pixel 10 Pro"

    return-object p0

    .line 1585
    :cond_f
    const-string v0, "mustang"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p0, "Pixel 10 Pro XL"

    return-object p0

    .line 1586
    :cond_10
    const-string v0, "rango"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p0, "Pixel 10 Pro Fold"

    return-object p0

    .line 1587
    :cond_11
    const-string v0, "stallion"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string p0, "Pixel 10a"

    return-object p0

    .line 1588
    :cond_12
    const-string v0, "cubs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string p0, "Pixel 11"

    return-object p0

    .line 1589
    :cond_13
    const-string v0, "grizzly"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "Pixel 11 Pro"

    return-object p0

    .line 1590
    :cond_14
    const-string v0, "kodiak"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string p0, "Pixel 11 Pro XL"

    return-object p0

    .line 1591
    :cond_15
    const-string v0, "yogi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "Pixel 11 Pro Fold"

    return-object p0

    .line 1592
    :cond_16
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Pixel ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 2

    .line 1173
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1174
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p3, 0x2

    const/high16 v1, 0x41500000    # 13.0f

    .line 1175
    invoke-virtual {v0, p3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const p3, -0x777778

    .line 1176
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1177
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x41000000    # 8.0f

    mul-float/2addr p0, p3

    float-to-int p0, p0

    const/4 p3, 0x0

    invoke-virtual {v0, p3, p0, p3, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1178
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1180
    new-instance p0, Landroid/widget/EditText;

    invoke-direct {p0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1181
    invoke-virtual {p0, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 1182
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1183
    invoke-virtual {p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p0
.end method

.method private deleteCustomProfile(Ljava/lang/String;)V
    .locals 9

    .line 701
    const-string v0, ""

    const-string v1, "sys_spoof_apps_json"

    const-string v2, "sys_spoof_custom_profiles_json"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 704
    :cond_0
    :try_start_0
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 705
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 706
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 707
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 708
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 712
    :cond_1
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 713
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 714
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 716
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    .line 717
    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 718
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 719
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 720
    const-string v8, "profile_id"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 721
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 722
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "persist.sys.spoof.app."

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x1

    goto :goto_0

    :cond_3
    if-eqz v5, :cond_4

    .line 727
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 728
    invoke-direct {p0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeAppSpoofFile(Lorg/json/JSONObject;)V

    .line 729
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 732
    :cond_4
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 733
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    :goto_1
    return-void
.end method

.method private enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 19

    move-object/from16 v0, p1

    .line 1695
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

    .line 1697
    :cond_0
    :try_start_0
    const-string v8, "FINGERPRINT"

    invoke-virtual {v0, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1698
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v10, "BRAND"

    const-string v11, "PRODUCT"

    const-string v12, "DEVICE"

    const-string v13, "TAGS"

    const-string v14, "TYPE"

    const/16 p0, 0x1

    if-nez v9, :cond_10

    .line 1699
    :try_start_1
    const-string v9, ":"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 1700
    array-length v9, v8

    const/16 v16, 0x0

    const/4 v15, 0x3

    if-lt v9, v15, :cond_11

    .line 1701
    aget-object v9, v8, v16

    invoke-virtual {v9, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1702
    aget-object v15, v8, p0

    invoke-virtual {v15, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    move-object/from16 v17, v8

    const/16 v18, 0x2

    .line 1703
    aget-object v8, v17, v18

    invoke-virtual {v8, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1704
    array-length v8, v9

    move-object/from16 v17, v9

    const/4 v9, 0x3

    if-lt v8, v9, :cond_6

    .line 1705
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    :cond_1
    aget-object v8, v17, v16

    invoke-virtual {v0, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1706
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
    aget-object v8, v17, p0

    invoke-virtual {v0, v11, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1707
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
    aget-object v8, v17, v18

    invoke-virtual {v0, v12, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1709
    :cond_6
    array-length v8, v15

    const/4 v9, 0x3

    if-lt v8, v9, :cond_c

    .line 1710
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_8

    :cond_7
    aget-object v8, v15, v16

    invoke-virtual {v0, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1711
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
    aget-object v3, v15, p0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1712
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
    aget-object v2, v15, v18

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1714
    :cond_c
    array-length v1, v5

    move/from16 v2, v18

    if-lt v1, v2, :cond_11

    .line 1715
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    :cond_d
    aget-object v1, v5, v16

    invoke-virtual {v0, v14, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1716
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
    aget-object v1, v5, p0

    invoke-virtual {v0, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_10
    const/16 v16, 0x0

    .line 1721
    :cond_11
    :goto_0
    invoke-virtual {v0, v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1722
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1723
    invoke-virtual {v0, v11, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1724
    const-string v2, "_beta"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x5

    move/from16 v3, v16

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 1728
    :cond_12
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "32"

    const-string v5, "DEVICE_INITIAL_SDK_INT"

    if-nez v2, :cond_37

    .line 1729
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

    .line 1730
    :cond_13
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const-string v2, "Pixel 6a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1731
    :cond_14
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v2, "Pixel 7"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1732
    :cond_15
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v2, "Pixel 7 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1733
    :cond_16
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const-string v2, "Pixel 7a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1734
    :cond_17
    const-string v2, "felix"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    const-string v2, "Pixel Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1735
    :cond_18
    const-string v2, "tangorpro"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const-string v2, "Pixel Tablet"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1736
    :cond_19
    const-string v2, "shiba"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string v2, "Pixel 8"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1737
    :cond_1a
    const-string v2, "husky"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const-string v2, "Pixel 8 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1738
    :cond_1b
    const-string v2, "akita"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    const-string v2, "Pixel 8a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1739
    :cond_1c
    const-string v2, "tokay"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    const-string v2, "Pixel 9"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1740
    :cond_1d
    const-string v2, "caiman"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const-string v2, "Pixel 9 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1741
    :cond_1e
    const-string v2, "komodo"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const-string v2, "Pixel 9 Pro XL"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1742
    :cond_1f
    const-string v2, "comet"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    const-string v2, "Pixel 9 Pro Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1743
    :cond_20
    const-string v2, "tegu"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    const-string v2, "Pixel 9a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1744
    :cond_21
    const-string v2, "frankel"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    const-string v2, "Pixel 10"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1745
    :cond_22
    const-string v2, "blazer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    const-string v2, "Pixel 10 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1746
    :cond_23
    const-string v2, "mustang"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    const-string v2, "Pixel 10 Pro XL"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1747
    :cond_24
    const-string v2, "rango"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const-string v2, "Pixel 10 Pro Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1748
    :cond_25
    const-string v2, "stallion"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    const-string v2, "Pixel 10a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1749
    :cond_26
    const-string v2, "cubs"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    const-string v2, "Pixel 11"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1750
    :cond_27
    const-string v2, "grizzly"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const-string v2, "Pixel 11 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1751
    :cond_28
    const-string v2, "kodiak"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    const-string v2, "Pixel 11 Pro XL"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1752
    :cond_29
    const-string v2, "yogi"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    const-string v2, "Pixel 11 Pro Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1754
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

    .line 1755
    :cond_2b
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_7

    .line 1756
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

    .line 1757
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

    .line 1758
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

    .line 1759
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

    .line 1760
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

    .line 1761
    :cond_31
    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1760
    :cond_32
    :goto_2
    const-string v1, "37"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1759
    :cond_33
    :goto_3
    const-string v1, "36"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1758
    :cond_34
    :goto_4
    const-string v1, "35"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1757
    :cond_35
    :goto_5
    const-string v1, "34"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1756
    :cond_36
    :goto_6
    const-string v1, "33"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1764
    :cond_37
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 1765
    :cond_38
    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1769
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

    .line 1770
    :cond_3a
    const-string v1, "Google"

    invoke-virtual {v0, v10, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 1771
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    move/from16 v5, p0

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

    .line 1773
    :cond_3c
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 1774
    :cond_3d
    const-string v1, "user"

    invoke-virtual {v0, v14, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1776
    :cond_3e
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_40

    .line 1777
    :cond_3f
    const-string v1, "release-keys"

    invoke-virtual {v0, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    :cond_40
    return-object v0
.end method

.method private static extractOtaField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1597
    :cond_0
    invoke-static {p1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(?:^|[\\r\\n])"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "=([^\\r\\n\\x00]+)"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 1598
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private fetchAlwaysStrongKeybox()V
    .locals 4

    .line 2028
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2030
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 2031
    :cond_1
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2033
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchKeyboxPref:Landroidx/preference/Preference;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 2034
    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 2036
    :cond_2
    const-string v2, "Fetching & verifying keybox (AlwaysStrong + Google CRL)..."

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 2038
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$13;

    invoke-direct {v3, p0, v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment$13;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/os/Handler;Landroid/content/Context;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2189
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static fetchGoogleCrlMap(I)Ljava/util/Map;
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

    .line 2299
    const-string v0, "https://android.googleapis.com/attestation/status"

    invoke-static {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetBytesSimple(Ljava/lang/String;I)[B

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 2300
    array-length v1, p0

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 2302
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2303
    const-string p0, "entries"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 2305
    :cond_1
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 2306
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 2307
    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 2308
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 2309
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2310
    const-string v5, "REVOKED"

    if-eqz v4, :cond_3

    :try_start_1
    const-string v6, "status"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2311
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

    .line 2312
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 2313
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

    .line 2314
    :goto_2
    invoke-interface {v1, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2315
    const-string v4, "^0+(?!$)"

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2316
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

.method private fetchLatestPixelBetaPif()V
    .locals 4

    .line 1266
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1268
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1269
    :cond_1
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1271
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 1272
    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 1274
    :cond_2
    const-string v2, "Fetching official Google Pixel profiles..."

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 1276
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$8;

    invoke-direct {v3, p0, v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment$8;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/os/Handler;Landroid/content/Context;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1422
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private getConfiguredAppCount()I
    .locals 2

    .line 461
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 464
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "sys_spoof_apps_json"

    invoke-static {p0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 465
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 466
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 467
    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_1
    return v0
.end method

.method private getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 783
    const-string p0, "Default (No Spoof)"

    if-nez p1, :cond_0

    return-object p0

    .line 784
    :cond_0
    const-string v0, "mode"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 785
    const-string v2, "pif"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 786
    const-string p0, "Play Integrity (Active PIF)"

    return-object p0

    .line 788
    :cond_1
    const-string v2, "preset"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 789
    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 790
    sget-object p1, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    array-length p2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_3

    aget-object v2, p1, v1

    .line 791
    aget-object v3, v2, v0

    invoke-virtual {v3, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    aget-object p0, v2, p0

    return-object p0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 793
    :cond_3
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 795
    :cond_4
    const-string v2, "custom"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 796
    const-string p0, "profile_id"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 797
    invoke-interface {p2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "Custom: "

    if-eqz v0, :cond_5

    .line 798
    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 800
    :cond_5
    const-string p0, "name"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 801
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 802
    :cond_6
    const-string p0, "MODEL"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 803
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p0, "Custom Device"

    return-object p0

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method private getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 1192
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1195
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 1197
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 1198
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    :cond_2
    return-object v0
.end method

.method private static httpGetBytesSimple(Ljava/lang/String;I)[B
    .locals 7

    const/4 v0, 0x0

    .line 2327
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 2328
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 2329
    :try_start_1
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 2330
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 2331
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 p1, 0x1

    .line 2332
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 2333
    const-string p1, "User-Agent"

    const-string v1, "AlwaysStrong/1.0"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2334
    const-string p1, "Accept"

    const-string v1, "*/*"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2335
    const-string p1, "Cache-Control"

    const-string v1, "no-cache"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2336
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    const/16 v1, 0xc8

    if-eq p1, v1, :cond_1

    if-eqz p0, :cond_0

    .line 2352
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-object v0

    .line 2337
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 2338
    :try_start_3
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/16 v2, 0x2000

    .line 2339
    :try_start_4
    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    .line 2342
    :cond_2
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    .line 2343
    invoke-virtual {v1, v2, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v4, v5

    const/high16 v5, 0x400000

    if-le v4, v5, :cond_2

    .line 2347
    :cond_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 2348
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

    .line 2352
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    return-object v2

    :catchall_0
    move-exception v2

    .line 2337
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

    .line 2352
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    return-object v0
.end method

.method private static httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    .line 1604
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1605
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1606
    :try_start_1
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v1, 0x2710

    .line 1607
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2ee0

    .line 1608
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    .line 1609
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1610
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Linux; Android 17) AppleWebKit/537.36"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 1611
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1612
    const-string v1, "Referer"

    invoke-virtual {p0, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 1614
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 1615
    const-string p2, "Range"

    invoke-virtual {p0, p2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1617
    :cond_1
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/16 v1, 0xc8

    if-eq p2, v1, :cond_3

    const/16 v1, 0xce

    if-eq p2, v1, :cond_3

    if-eqz p0, :cond_2

    .line 1637
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return-object v0

    .line 1621
    :cond_3
    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1622
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/16 v2, 0x1000

    .line 1623
    :try_start_3
    new-array v2, v2, [B

    if-eqz p1, :cond_4

    const/16 p1, 0x6000

    goto :goto_0

    :cond_4
    const/high16 p1, 0x100000

    :goto_0
    const/4 v3, 0x0

    move v4, v3

    .line 1627
    :cond_5
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_6

    .line 1628
    new-instance v6, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v6, v2, v3, v5, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/2addr v4, v5

    if-lt v4, p1, :cond_5

    :cond_6
    if-eqz v1, :cond_7

    .line 1632
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1633
    :cond_7
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz p0, :cond_8

    .line 1637
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_8
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz v1, :cond_9

    .line 1622
    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_6
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_2
    move-object p0, v0

    :catchall_3
    if-eqz p0, :cond_a

    .line 1637
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_a
    return-object v0
.end method

.method static synthetic lambda$loadCustomProfiles$17(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)I
    .locals 0

    .line 654
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$onCreate$3(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 263
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 264
    const-string p2, "true"

    goto :goto_0

    :cond_0
    const-string p2, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.photos"

    invoke-static {v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 265
    const-string p1, "Pixel XL (Unlimited)"

    goto :goto_1

    :cond_1
    const-string p1, "Disabled"

    :goto_1
    const-string p2, "Google Photos: "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 267
    :try_start_0
    const-string p1, "activity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    if-eqz p0, :cond_2

    .line 268
    const-string p1, "com.google.android.apps.photos"

    invoke-virtual {p0, p1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$onCreate$4(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 278
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 279
    const-string p2, "true"

    goto :goto_0

    :cond_0
    const-string p2, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.disable_secure_window"

    invoke-static {v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 280
    const-string p1, "Disabled (Screenshots allowed)"

    goto :goto_1

    :cond_1
    const-string p1, "Enforced"

    :goto_1
    const-string p2, "Secure window flag: "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$showAppManagerDialog$18(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;)I
    .locals 0

    .line 857
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$showAppManagerDialog$19(Landroid/widget/BaseAdapter;)V
    .locals 0

    .line 999
    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method static synthetic lambda$showCustomProfilesManagerDialog$28(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    if-ltz p2, :cond_0

    .line 1095
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge p2, p1, :cond_0

    .line 1096
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$showProfileChooserDialog$25(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    if-ltz p5, :cond_0

    .line 1056
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p4

    if-ge p5, p4, :cond_0

    .line 1057
    invoke-interface {p0, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 1058
    iget-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    iget-object p2, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "Set "

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " to "

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    if-eqz p3, :cond_0

    .line 1059
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private launchFilePicker(I)V
    .locals 5

    .line 1642
    const-string v0, "*/*"

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 1644
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1645
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1646
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1647
    invoke-virtual {p0, v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 1650
    :catchall_0
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.GET_CONTENT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1651
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1652
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1653
    invoke-virtual {p0, v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 1655
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Cannot open file manager: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {v2, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private loadAppConfigs()Lorg/json/JSONObject;
    .locals 1

    .line 738
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    .line 739
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    .line 741
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "sys_spoof_apps_json"

    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 742
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 743
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 746
    :catchall_0
    :cond_1
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private loadCustomProfiles()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;",
            ">;"
        }
    .end annotation

    .line 636
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 637
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 640
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "sys_spoof_custom_profiles_json"

    invoke-static {p0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 641
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 642
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 643
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 644
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 645
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 646
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 648
    invoke-static {v2}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->fromJson(Lorg/json/JSONObject;)Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 649
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 654
    :catchall_0
    :cond_2
    new-instance p0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$19;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private loadKeyboxValueString()Ljava/lang/String;
    .locals 5

    .line 502
    const-string v0, "Device Hardware TEE"

    const-string v1, ""

    :try_start_0
    const-string v2, "1"

    const-string v3, "persist.sys.spoof.keybox_cleared"

    const-string v4, "0"

    invoke-static {v3, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v0

    .line 505
    :cond_0
    const-string v2, "keybox.xml"

    invoke-direct {p0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 506
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    new-instance p0, Ljava/io/File;

    const-string v2, "/data/local/tmp/keybox.xml"

    invoke-direct {p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 507
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_4

    :cond_3
    new-instance p0, Ljava/io/File;

    const-string v2, "/data/system/keybox.xml"

    invoke-direct {p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 508
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 509
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v2

    .line 510
    invoke-virtual {v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v2

    .line 511
    invoke-virtual {v2, p0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object p0

    .line 512
    invoke-interface {p0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v2

    invoke-interface {v2}, Lorg/w3c/dom/Element;->normalize()V

    .line 514
    const-string v2, "Certificate"

    invoke-interface {p0, v2}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v2

    .line 515
    invoke-interface {v2}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v2

    .line 517
    const-string v3, "persist.sys.spoof.keybox_name"

    invoke-static {v3, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 518
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 519
    const-string v3, "Custom"

    .line 520
    const-string v4, "Keybox"

    invoke-interface {p0, v4}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object p0

    .line 521
    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v4

    if-lez v4, :cond_5

    const/4 v4, 0x0

    .line 522
    invoke-interface {p0, v4}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object p0

    check-cast p0, Lorg/w3c/dom/Element;

    .line 523
    const-string v4, "DeviceID"

    invoke-interface {p0, v4}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 524
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    move-object v3, p0

    :cond_5
    if-lez v2, :cond_a

    .line 529
    const-string p0, "persist.sys.spoof.keybox_status"

    invoke-static {p0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 531
    const-string v4, "valid"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const-string v1, " \u2022 Valid"

    goto :goto_0

    .line 532
    :cond_6
    const-string v4, "revoked"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string v1, " \u2022 Revoked"

    goto :goto_0

    .line 533
    :cond_7
    const-string v4, "expired"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const-string v1, " \u2022 Expired"

    goto :goto_0

    .line 534
    :cond_8
    const-string v4, "invalid"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    const-string v1, " \u2022 Invalid"

    .line 535
    :cond_9
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " certs"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_a
    return-object v0
.end method

.method private loadPifValueString()Ljava/lang/String;
    .locals 6

    .line 475
    const-string v0, ""

    :try_start_0
    const-string v1, "persist.sys.spoof.fingerprint"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 476
    const-string v2, "disabled"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 477
    const-string p0, "Disabled"

    return-object p0

    .line 479
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, " (Custom)"

    if-nez v1, :cond_2

    .line 480
    :try_start_1
    const-string p0, "persist.sys.spoof.model"

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 481
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Pixel 6a"

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 484
    :cond_2
    const-string v1, "pif.json"

    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 485
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/local/tmp/pif.json"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 486
    new-instance v4, Ljava/io/File;

    const-string v5, "/data/system/pif.json"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_3

    .line 487
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    move-object v1, v3

    goto :goto_0

    :cond_4
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    move-object v1, v4

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_6

    .line 488
    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 489
    invoke-static {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 490
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 491
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-lez v1, :cond_6

    .line 492
    const-string v1, "MODEL"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 493
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 497
    :catchall_0
    :cond_6
    const-string p0, "Pixel 6a (Default)"

    return-object p0
.end method

.method private normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 21

    move-object/from16 v0, p1

    .line 1784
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

    .line 1786
    :cond_0
    :try_start_0
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 1787
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v16

    .line 1788
    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1d

    .line 1789
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v18, v1

    move-object/from16 v1, v17

    check-cast v1, Ljava/lang/String;

    move-object/from16 v17, v2

    .line 1790
    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1791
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

    .line 1792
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

    .line 1794
    :goto_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1795
    const-string v1, "RO."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1796
    :cond_4
    const-string v1, "PRODUCT."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/16 v13, 0x8

    if-eqz v1, :cond_5

    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1797
    :cond_5
    const-string v1, "BUILD."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1798
    :cond_6
    const-string v1, "VERSION."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1800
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

    .line 1802
    :cond_8
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "MANUF"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto/16 :goto_8

    .line 1804
    :cond_9
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1805
    invoke-virtual {v15, v11, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_2
    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_b

    .line 1806
    :cond_a
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1807
    invoke-virtual {v15, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1808
    :cond_b
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "NAME"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_7

    .line 1810
    :cond_c
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1811
    invoke-virtual {v15, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1812
    :cond_d
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "RELEASE_OR_CODENAME"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_6

    .line 1814
    :cond_e
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    const-string v1, "DISPLAY_ID"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_5

    .line 1816
    :cond_f
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1817
    invoke-virtual {v15, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1818
    :cond_10
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1819
    invoke-virtual {v15, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1820
    :cond_11
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1821
    invoke-virtual {v15, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_12
    move-object/from16 v1, v17

    .line 1822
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

    .line 1824
    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_14

    move-object/from16 v17, v3

    const-string v3, "FIRST_API_LEVEL"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    const-string v3, "API_LEVEL"

    .line 1825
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

    .line 1826
    :cond_15
    :goto_3
    invoke-virtual {v15, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_16
    :goto_4
    move-object/from16 v17, v3

    move-object/from16 v13, v18

    .line 1823
    invoke-virtual {v15, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_17
    :goto_5
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1815
    invoke-virtual {v15, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_18
    :goto_6
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1813
    invoke-virtual {v15, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_19
    :goto_7
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1809
    invoke-virtual {v15, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_1a
    :goto_8
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1803
    invoke-virtual {v15, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1b
    :goto_9
    move-object/from16 v18, v13

    goto :goto_b

    :cond_1c
    :goto_a
    move-object/from16 v1, v17

    move-object/from16 v17, v3

    .line 1801
    invoke-virtual {v15, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_b
    move-object/from16 v0, p1

    move-object v2, v1

    move-object/from16 v3, v17

    move-object/from16 v1, v18

    move-object/from16 v13, v20

    goto/16 :goto_0

    :cond_1d
    move-object/from16 v0, p0

    .line 1829
    invoke-direct {v0, v15}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :catchall_0
    return-object p1
.end method

.method private static parseCanaryPatchFromMetaId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1561
    :cond_0
    const-string v1, "(20\\d{2})(0[1-9]|1[0-2])"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 1562
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    .line 1563
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "-05"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method private parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 2443
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2444
    const-string v0, "{"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "="

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2445
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 2447
    :try_start_0
    const-string v2, "FINGERPRINT"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2448
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2451
    :catchall_0
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2453
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2454
    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 2457
    :catchall_1
    :cond_2
    invoke-static {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 2458
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 8

    .line 2463
    const-string v0, "\'"

    const-string v1, "\""

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 2464
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/StringReader;

    invoke-direct {v5, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 2466
    :cond_0
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 2467
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2468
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

    .line 2469
    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_0

    const/4 v6, 0x0

    .line 2471
    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    .line 2472
    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2473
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

    .line 2474
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    sub-int/2addr v5, v7

    invoke-virtual {p0, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 2476
    :cond_4
    invoke-virtual {v3, v6, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 2479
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

.method private readCurrentKeyboxBytes()[B
    .locals 8

    const/4 v0, 0x3

    .line 2193
    new-array v1, v0, [Ljava/io/File;

    const-string v2, "keybox.xml"

    .line 2194
    invoke-direct {p0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, v1, v2

    new-instance p0, Ljava/io/File;

    const-string v3, "/data/system/keybox.xml"

    invoke-direct {p0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x1

    aput-object p0, v1, v3

    new-instance p0, Ljava/io/File;

    const-string v3, "/data/local/tmp/keybox.xml"

    invoke-direct {p0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x2

    aput-object p0, v1, v3

    move p0, v2

    :goto_0
    if-ge p0, v0, :cond_2

    .line 2198
    aget-object v3, v1, p0

    if-eqz v3, :cond_1

    .line 2199
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2200
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 2201
    :try_start_1
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v5, 0x1000

    .line 2202
    :try_start_2
    new-array v5, v5, [B

    .line 2204
    :goto_1
    invoke-virtual {v4, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_0

    invoke-virtual {v3, v5, v2, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 2205
    :cond_0
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2206
    :try_start_3
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    return-object v5

    :catchall_0
    move-exception v5

    .line 2200
    :try_start_5
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    :try_start_6
    invoke-virtual {v5, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v3

    :try_start_7
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v4

    :try_start_8
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readFileToString(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 2486
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2487
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2489
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2490
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2492
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2493
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 2487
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

.method private readUriToString(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 3

    .line 2372
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2373
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 2374
    :try_start_1
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 2376
    :goto_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2377
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2379
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2380
    :try_start_3
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_1

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :cond_1
    return-object p0

    :catchall_0
    move-exception p0

    .line 2373
    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    if-eqz p1, :cond_2

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 2382
    :catchall_4
    :try_start_9
    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 2383
    new-instance p0, Ljava/io/File;

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2384
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2385
    invoke-static {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    return-object p0

    :catchall_5
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private removeKeyboxFile()V
    .locals 3

    .line 1205
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1206
    const-string v1, "keybox.xml"

    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1207
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1208
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/keybox.xml"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1209
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/keybox.xml"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1210
    const-string v1, "persist.sys.spoof.keybox_cleared"

    const-string v2, "1"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1211
    const-string v1, "persist.sys.spoof.keybox_name"

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1212
    const-string v1, "persist.sys.spoof.keybox_source"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1213
    const-string v1, "persist.sys.spoof.keybox_status"

    const-string v2, "none"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1214
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 1215
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1216
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    if-eqz v0, :cond_1

    .line 1218
    const-string p0, "Custom keybox removed. Using device hardware TEE."

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method

.method private restartConfiguredProcesses()V
    .locals 7

    .line 2412
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 2415
    :cond_0
    :try_start_0
    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-nez v0, :cond_1

    goto :goto_2

    .line 2418
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2419
    const-string v2, "com.google.android.gms"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2420
    const-string v2, "com.android.vending"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2421
    const-string v2, "com.google.android.apps.photos"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2423
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object p0

    .line 2424
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 2425
    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2426
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2427
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2430
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2432
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "forceStopPackage"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 2433
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 2435
    :catchall_0
    :try_start_2
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    :cond_4
    :goto_2
    return-void
.end method

.method private restartGmsProcesses()V
    .locals 7

    .line 2394
    const-string v0, "com.android.vending"

    const-string v1, "com.google.android.gms"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 2397
    :cond_0
    :try_start_0
    const-string v2, "activity"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p0, :cond_1

    .line 2400
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "forceStopPackage"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 2401
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2402
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2404
    :catchall_0
    :try_start_2
    invoke-virtual {p0, v1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    .line 2405
    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_1
    :goto_0
    return-void
.end method

.method private saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 9

    .line 750
    const-string v0, "custom"

    const-string v1, "preset"

    const-string v2, "pif"

    const-string v3, "|"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 753
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v5

    .line 754
    const-string v6, "none"

    invoke-virtual {v6, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "persist.sys.spoof.app."

    if-eqz v6, :cond_1

    .line 755
    :try_start_1
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 756
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 757
    :cond_1
    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v8, "mode"

    if-eqz v6, :cond_2

    .line 758
    :try_start_2
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 759
    invoke-virtual {p2, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 760
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 761
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 762
    :cond_2
    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 763
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 764
    invoke-virtual {p2, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 765
    invoke-virtual {p2, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 766
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 767
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 768
    :cond_3
    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    if-eqz p4, :cond_4

    .line 769
    invoke-virtual {p4}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object p2

    .line 770
    invoke-virtual {p2, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 771
    const-string p3, "profile_id"

    iget-object v0, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 772
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 773
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->manufacturer:Ljava/lang/String;

    iget-object p3, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    iget-object v0, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->device:Ljava/lang/String;

    iget-object v1, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->brand:Ljava/lang/String;

    iget-object p4, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->product:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 775
    :cond_4
    :goto_0
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "sys_spoof_apps_json"

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 776
    invoke-direct {p0, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeAppSpoofFile(Lorg/json/JSONObject;)V

    .line 777
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 778
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_5
    :goto_1
    return-void
.end method

.method private saveCustomProfile(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 13

    .line 659
    const-string v0, "profile_id"

    const-string v1, "sys_spoof_apps_json"

    const-string v2, "sys_spoof_custom_profiles_json"

    const-string v3, "|"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 663
    :cond_0
    :try_start_0
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 664
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 665
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 667
    :cond_1
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 669
    :goto_0
    iget-object v5, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 670
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v2, v6}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 673
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 674
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    .line 675
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 677
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    const/4 v6, 0x0

    .line 678
    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 679
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 680
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 681
    iget-object v9, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    const-string v10, ""

    invoke-virtual {v8, v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 682
    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object v6

    .line 683
    const-string v8, "mode"

    const-string v9, "custom"

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 684
    iget-object v8, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {v6, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 685
    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 686
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "persist.sys.spoof.app."

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->manufacturer:Ljava/lang/String;

    iget-object v8, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    iget-object v9, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->device:Ljava/lang/String;

    iget-object v10, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->brand:Ljava/lang/String;

    iget-object v11, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->product:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x1

    goto :goto_1

    :cond_3
    if-eqz v6, :cond_4

    .line 691
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 692
    invoke-direct {p0, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeAppSpoofFile(Lorg/json/JSONObject;)V

    .line 693
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 696
    :cond_4
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    :goto_2
    return-void
.end method

.method private saveKeyboxContent(Ljava/lang/String;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 1907
    const-string v2, "custom"

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveKeyboxContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    return-void
.end method

.method private saveKeyboxContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 9

    .line 1912
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1914
    :try_start_0
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    const/4 v4, 0x0

    .line 1915
    invoke-static {v3, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->validateKeyboxXml([BLjava/util/Map;)Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

    move-result-object v4

    .line 1916
    iget-boolean v5, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->structureOk:Z

    if-eqz v5, :cond_b

    iget v5, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    if-nez v5, :cond_0

    goto/16 :goto_6

    .line 1924
    :cond_0
    const-string v5, "persist.sys.spoof.keybox_cleared"

    const-string v6, "0"

    invoke-static {v5, v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    .line 1925
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 1926
    const-string v5, "persist.sys.spoof.keybox_source"

    invoke-static {v5, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p3, :cond_2

    .line 1928
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    .line 1929
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 1930
    :cond_2
    iget-object p2, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "Custom"

    goto :goto_0

    :cond_3
    iget-object p2, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    .line 1931
    :goto_0
    const-string p3, "persist.sys.spoof.keybox_name"

    invoke-static {p3, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1932
    const-string p3, "persist.sys.spoof.keybox_status"

    if-eqz p4, :cond_4

    :try_start_1
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    .line 1933
    invoke-static {p3, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1934
    const-string p3, "persist.sys.spoof.keybox_checked"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 1936
    :cond_4
    iget-boolean p4, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z

    if-nez p4, :cond_6

    iget-boolean p4, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->notYetValid:Z

    if-eqz p4, :cond_5

    goto :goto_1

    :cond_5
    const-string p4, "unverified"

    goto :goto_2

    :cond_6
    :goto_1
    const-string p4, "expired"

    :goto_2
    invoke-static {p3, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1939
    :goto_3
    const-string p3, "keybox.xml"

    invoke-direct {p0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    if-eqz p3, :cond_7

    .line 1940
    invoke-static {p3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1942
    :cond_7
    new-instance p3, Ljava/io/File;

    const-string p4, "/data/system/keybox.xml"

    invoke-direct {p3, p4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1943
    invoke-static {p3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1944
    invoke-virtual {p3, v2, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1946
    new-instance p3, Ljava/io/File;

    const-string p4, "/data/local/tmp/keybox.xml"

    invoke-direct {p3, p4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1947
    invoke-static {p3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1948
    invoke-virtual {p3, v2, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1950
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 1951
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1952
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    if-eqz p5, :cond_a

    if-eqz v0, :cond_a

    .line 1955
    iget-boolean p1, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string p3, "Keybox imported ("

    if-nez p1, :cond_9

    :try_start_2
    iget-boolean p1, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->notYetValid:Z

    if-eqz p1, :cond_8

    goto :goto_4

    .line 1959
    :cond_8
    iget p1, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " certs). Checking Google CRL..."

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1960
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1961
    invoke-direct {p0, v3, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->verifyKeyboxCrlAsync([BLjava/lang/String;)V

    goto :goto_5

    .line 1956
    :cond_9
    :goto_4
    iget p0, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    iget-object p1, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " certs) \u2014 WARNING: Certificate expired ("

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1957
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_a
    :goto_5
    return v2

    :cond_b
    :goto_6
    if-eqz v0, :cond_d

    .line 1918
    iget-object p0, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_c

    const-string p0, "Invalid Keybox XML (missing ECDSA key or certs)"

    goto :goto_7

    :cond_c
    iget-object p0, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    .line 1919
    :goto_7
    invoke-static {v0, p0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_d
    return v1

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_e

    .line 1968
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed parsing keybox XML: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_e
    return v1
.end method

.method private savePifContent(Ljava/lang/String;)V
    .locals 19

    move-object/from16 v0, p0

    .line 1836
    const-string v1, "2026-11-05"

    const-string v2, ""

    const-string v3, "SECURITY_PATCH"

    .line 0
    const-string v4, "Profile loaded: "

    .line 1836
    invoke-virtual {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 1838
    :try_start_0
    invoke-direct/range {p0 .. p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_7

    .line 1839
    invoke-virtual {v7}, Lorg/json/JSONObject;->length()I

    move-result v9

    if-nez v9, :cond_0

    goto/16 :goto_2

    .line 1843
    :cond_0
    invoke-direct {v0, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v7

    .line 1845
    const-string v9, "FINGERPRINT"

    const-string v10, "google/bluejay_beta/bluejay:CANARY/ZP11.261016.008/16754936:user/release-keys"

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1846
    const-string v10, "MODEL"

    const-string v11, "Pixel 6a"

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1847
    const-string v11, "MANUFACTURER"

    const-string v12, "Google"

    invoke-virtual {v7, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1848
    const-string v12, "BRAND"

    const-string v13, "google"

    invoke-virtual {v7, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1849
    const-string v13, "DEVICE"

    const-string v14, "bluejay"

    invoke-virtual {v7, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 1850
    const-string v14, "PRODUCT"

    const-string v15, "bluejay_beta"

    invoke-virtual {v7, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 1851
    const-string v15, "ro.build.version.security_patch"

    invoke-static {v15, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_2

    .line 1852
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v15

    .line 1853
    :cond_2
    :goto_0
    invoke-virtual {v7, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 1854
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, v15

    .line 1855
    :goto_1
    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_4

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_5

    .line 1856
    :cond_4
    invoke-virtual {v7, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1858
    :cond_5
    const-string v3, "DEVICE_INITIAL_SDK_INT"

    const-string v15, "32"

    invoke-virtual {v7, v3, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1859
    const-string v15, "RELEASE"

    invoke-virtual {v7, v15, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 1860
    const-string v6, "ID"

    invoke-virtual {v7, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1861
    const-string v8, "INCREMENTAL"

    invoke-virtual {v7, v8, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1862
    const-string v8, "TYPE"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object/from16 v17, v5

    :try_start_1
    const-string v5, "user"

    invoke-virtual {v7, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1863
    const-string v8, "TAGS"

    move-object/from16 v18, v4

    const-string v4, "release-keys"

    invoke-virtual {v7, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1865
    const-string v8, "persist.sys.spoof.fingerprint"

    invoke-static {v8, v9}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1866
    const-string v8, "persist.sys.spoof.model"

    invoke-static {v8, v10}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1867
    const-string v8, "persist.sys.spoof.manuf"

    invoke-static {v8, v11}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1868
    const-string v8, "persist.sys.spoof.brand"

    invoke-static {v8, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1869
    const-string v8, "persist.sys.spoof.device"

    invoke-static {v8, v13}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1870
    const-string v8, "persist.sys.spoof.product"

    invoke-static {v8, v14}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1871
    const-string v8, "persist.sys.spoof.patch"

    invoke-static {v8, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1872
    const-string v1, "persist.sys.spoof.sdk"

    invoke-static {v1, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1873
    const-string v1, "persist.sys.spoof.release"

    invoke-static {v1, v15}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1874
    const-string v1, "persist.sys.spoof.id"

    invoke-static {v1, v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1875
    const-string v1, "persist.sys.spoof.incremental"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1876
    const-string v1, "persist.sys.spoof.type"

    invoke-static {v1, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1877
    const-string v1, "persist.sys.spoof.tags"

    invoke-static {v1, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x2

    .line 1879
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1880
    const-string v2, "pif.json"

    invoke-direct {v0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 1881
    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1883
    :cond_6
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/system/pif.json"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1884
    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 1885
    invoke-virtual {v2, v3, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1887
    new-instance v2, Ljava/io/File;

    const-string v5, "/data/local/tmp/pif.json"

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1888
    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1889
    invoke-virtual {v2, v3, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1891
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 1892
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1893
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    if-eqz v17, :cond_8

    .line 1896
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v1, v17

    const/4 v4, 0x0

    :try_start_2
    invoke-static {v1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :catchall_0
    move-exception v0

    move-object/from16 v1, v17

    goto :goto_3

    :cond_7
    :goto_2
    move-object v1, v5

    .line 1840
    const-string v0, "Invalid JSON or PROP format"

    const/4 v3, 0x1

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v1, v5

    :goto_3
    if-eqz v1, :cond_8

    .line 1901
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed saving profile: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_8
    return-void
.end method

.method private static setPropSafe(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    goto :goto_0

    .line 187
    :cond_0
    :try_start_0
    const-string p1, ""

    .line 188
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5a

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 189
    :cond_1
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 191
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed setting prop "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SpoofSettings"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static sha256HexBytes([B)Ljava/lang/String;
    .locals 6

    .line 2358
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 2359
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 2360
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 2361
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    .line 2362
    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    .line 2363
    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2365
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2367
    :catchall_0
    const-string p0, ""

    return-object p0
.end method

.method private showAppManagerDialog()V
    .locals 15

    .line 809
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 812
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 813
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v2

    .line 814
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 815
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    .line 816
    iget-object v6, v5, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 819
    :cond_1
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v4

    .line 822
    new-instance v5, Landroid/content/Intent;

    const-string v6, "android.intent.action.MAIN"

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 823
    const-string v6, "android.intent.category.LAUNCHER"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v6, 0x0

    .line 824
    invoke-virtual {v1, v5, v6}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v5

    .line 826
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 827
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 829
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/pm/ResolveInfo;

    .line 830
    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v10, :cond_2

    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    .line 831
    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 832
    invoke-virtual {v9, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v10

    .line 833
    invoke-virtual {v9, v1}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    .line 834
    iget-object v12, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v12, v12, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 835
    invoke-direct {p0, v12, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    .line 836
    new-instance v13, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    iget-object v14, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v14, v14, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz v10, :cond_3

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_3
    iget-object v9, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v9, v9, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    :goto_2
    invoke-direct {v13, v14, v9, v11, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 841
    :cond_4
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    .line 842
    :catchall_0
    :cond_5
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 843
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 844
    invoke-interface {v7, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    .line 846
    :try_start_0
    invoke-virtual {v1, v9, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v10

    .line 847
    invoke-virtual {v10, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v11

    .line 848
    invoke-virtual {v10, v1}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    .line 849
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 850
    invoke-direct {p0, v12, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    .line 851
    new-instance v13, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    if-eqz v11, :cond_6

    invoke-interface {v11}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_4

    :cond_6
    move-object v11, v9

    :goto_4
    invoke-direct {v13, v9, v11, v10, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 852
    invoke-interface {v7, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 857
    :cond_7
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$9;

    invoke-direct {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment$9;-><init>()V

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 860
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 861
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 862
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 863
    div-int/lit8 v5, v4, 0x2

    invoke-virtual {v1, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 865
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 866
    const-string v6, "Search applications..."

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 867
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 868
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 870
    new-instance v6, Landroid/widget/ListView;

    invoke-direct {v6, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 871
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->density:F

    const/high16 v10, 0x43c80000    # 400.0f

    mul-float/2addr v9, v10

    float-to-int v9, v9

    const/4 v10, -0x1

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 872
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 873
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 874
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setFastScrollEnabled(Z)V

    .line 875
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setNestedScrollingEnabled(Z)V

    .line 876
    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$1;

    invoke-direct {v3, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$1;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 888
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 890
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 892
    new-instance v7, Lcom/android/settings/spoof/SpoofSettingsFragment$2;

    invoke-direct {v7, p0, v3, v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment$2;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Landroid/content/Context;I)V

    .line 971
    invoke-virtual {v6, v7}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 974
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$3;

    invoke-direct {v4, p0, v3, v8, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$3;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v5, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 996
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$10;

    invoke-direct {v4, p0, v3, v2, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$10;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v6, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1003
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Application Device Profiles"

    .line 1004
    invoke-virtual {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1005
    invoke-virtual {v0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$11;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$11;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 1006
    const-string p0, "Done"

    invoke-virtual {v0, p0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1010
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private showCustomProfileActionsDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 4

    .line 1104
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    .line 1107
    new-array v1, v1, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const-string v3, "Edit Profile"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "Delete Profile"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "Add another profile"

    aput-object v3, v1, v2

    .line 1108
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    .line 1109
    invoke-virtual {v2, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$4;

    invoke-direct {v3, p0, p1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment$4;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;)V

    .line 1110
    invoke-virtual {v2, v1, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$5;

    invoke-direct {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$5;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 1121
    const-string p0, "Cancel"

    invoke-virtual {p1, p0, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1124
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private showCustomProfilesManagerDialog()V
    .locals 9

    .line 1071
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1074
    :cond_0
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v1

    .line 1075
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1076
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1078
    const-string v4, "Add new device profile"

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1079
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$22;

    invoke-direct {v4, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$22;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1083
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    .line 1084
    iget-object v5, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    iget-object v6, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->manufacturer:Ljava/lang/String;

    iget-object v7, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u2022 "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1085
    new-instance v5, Lcom/android/settings/spoof/SpoofSettingsFragment$23;

    invoke-direct {v5, p0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment$23;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 1090
    new-array p0, p0, [Ljava/lang/CharSequence;

    invoke-interface {v2, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/CharSequence;

    .line 1092
    new-instance v1, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Custom Device Profiles"

    .line 1093
    invoke-virtual {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$24;

    invoke-direct {v1, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$24;-><init>(Ljava/util/List;)V

    .line 1094
    invoke-virtual {v0, p0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Close"

    const/4 v1, 0x0

    .line 1099
    invoke-virtual {p0, v0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1100
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 11

    .line 1128
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v8

    if-nez v8, :cond_0

    return-void

    .line 1131
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1132
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1133
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 1134
    div-int/lit8 v2, v1, 0x2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz p1, :cond_1

    .line 1136
    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    const-string v2, "Profile Name"

    invoke-direct {p0, v8, v0, v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 1137
    const-string v1, "asus"

    if-eqz p1, :cond_2

    iget-object v3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->manufacturer:Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v3, v1

    :goto_1
    const-string v4, "Manufacturer (ro.product.manufacturer)"

    invoke-direct {p0, v8, v0, v4, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    if-eqz p1, :cond_3

    .line 1138
    iget-object v4, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    goto :goto_2

    :cond_3
    const-string v4, "ASUS_AI2401_A"

    :goto_2
    const-string v5, "Model (ro.product.model)"

    invoke-direct {p0, v8, v0, v5, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    if-eqz p1, :cond_4

    .line 1139
    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->brand:Ljava/lang/String;

    :cond_4
    const-string v5, "Brand (ro.product.brand)"

    invoke-direct {p0, v8, v0, v5, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v5

    if-eqz p1, :cond_5

    .line 1140
    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->device:Ljava/lang/String;

    goto :goto_3

    :cond_5
    const-string v1, "AI2401_A"

    :goto_3
    const-string v6, "Device (ro.product.device)"

    invoke-direct {p0, v8, v0, v6, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v6

    if-eqz p1, :cond_6

    .line 1141
    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->product:Ljava/lang/String;

    goto :goto_4

    :cond_6
    const-string v1, "WW_AI2401_A"

    :goto_4
    const-string v7, "Product (ro.product.name)"

    invoke-direct {p0, v8, v0, v7, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v7

    .line 1143
    new-instance v1, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v8}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_7

    .line 1144
    const-string v9, "Edit Profile"

    goto :goto_5

    :cond_7
    const-string v9, "New Device Profile"

    :goto_5
    invoke-virtual {v1, v9}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1145
    invoke-virtual {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v10

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$42;

    move-object v1, p0

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, Lcom/android/settings/spoof/SpoofSettingsFragment$42;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1146
    const-string p0, "Save"

    invoke-virtual {v10, p0, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/android/settings/spoof/SpoofSettingsFragment$43;

    invoke-direct {p1, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment$43;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 1166
    const-string v0, "Cancel"

    invoke-virtual {p0, v0, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1169
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private showFetchedPixelDevicePicker(Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;ZLjava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/Context;",
            "Landroid/os/Handler;",
            "Ljava/util/List<",
            "Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;",
            ">;Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1432
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    const/4 v1, 0x0

    .line 1433
    :goto_0
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 1434
    invoke-interface {p4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

    .line 1435
    iget-object v3, v2, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    iget-object v2, v2, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz p5, :cond_1

    .line 1438
    const-string v1, "Select Pixel Device (Canary)"

    goto :goto_1

    :cond_1
    const-string v1, "Select Pixel Device (Beta)"

    .line 1439
    :goto_1
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1440
    invoke-virtual {v2, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$6;

    move-object v2, p0

    move-object v4, p2

    move-object v5, p3

    move-object v3, p4

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$6;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Landroid/content/Context;Landroid/os/Handler;ZLjava/lang/String;)V

    .line 1441
    invoke-virtual {p1, v0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 1446
    invoke-virtual {p0, p1, p2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1447
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private showProfileChooserDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/util/List;Ljava/lang/Runnable;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;",
            "Ljava/util/List<",
            "Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 1014
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1017
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1018
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1020
    sget-object v3, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_1

    aget-object v7, v3, v6

    const/4 v8, 0x1

    .line 1021
    aget-object v8, v7, v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1022
    aget-object v8, v7, v5

    .line 1023
    new-instance v9, Lcom/android/settings/spoof/SpoofSettingsFragment$15;

    invoke-direct {v9, p0, v8, p1, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$15;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1038
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    .line 1039
    iget-object v4, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    iget-object v6, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Custom: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1040
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$16;

    invoke-direct {v4, p0, p1, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$16;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1046
    :cond_2
    const-string p2, "Create new custom profile..."

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1047
    new-instance p2, Lcom/android/settings/spoof/SpoofSettingsFragment$17;

    invoke-direct {p2, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$17;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1051
    new-array p0, v5, [Ljava/lang/CharSequence;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/CharSequence;

    .line 1053
    new-instance p2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {p2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    .line 1054
    invoke-virtual {p2, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$18;

    invoke-direct {v1, v2, v0, p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment$18;-><init>(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;)V

    .line 1055
    invoke-virtual {p2, p0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 1062
    invoke-virtual {p0, p1, p2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1063
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private syncPreferenceStates()V
    .locals 3

    .line 410
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 411
    const-string v2, "persist.sys.spoof.master"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 413
    :cond_0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_1

    .line 414
    const-string v2, "persist.sys.spoof.pif_gms"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 416
    :cond_1
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_2

    .line 417
    const-string v2, "persist.sys.spoof.pif_vending"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 419
    :cond_2
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_3

    .line 420
    const-string v2, "persist.sys.spoof.photos"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 422
    :cond_3
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_4

    .line 423
    const-string v2, "persist.sys.spoof.disable_secure_window"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 425
    :cond_4
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSpoofSdkPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_5

    .line 426
    const-string v2, "persist.sys.spoof.spoof_sdk"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 428
    :cond_5
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mAutoKeyboxPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_6

    .line 429
    const-string v2, "persist.sys.spoof.auto_keybox"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 431
    :cond_6
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mTeeAllAppsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz p0, :cond_7

    .line 432
    const-string v0, "persist.sys.spoof.tee_all_apps"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    :cond_7
    return-void
.end method

.method private triggerTeesimSync()V
    .locals 2

    .line 1223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 1224
    const-string v1, "persist.sys.spoof.sync_seq"

    invoke-static {v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1226
    :try_start_0
    const-string v1, ".spoof_sync"

    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1227
    invoke-static {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1230
    :catchall_0
    :cond_0
    :try_start_1
    new-instance p0, Ljava/io/File;

    const-string v1, "/data/system/.spoof_sync"

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private updateSummaries()V
    .locals 4

    .line 444
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_0

    .line 445
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadPifValueString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 447
    :cond_0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_1

    .line 448
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadKeyboxValueString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 450
    :cond_1
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    const-string v1, "None"

    if-eqz v0, :cond_3

    .line 451
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getConfiguredAppCount()I

    move-result v0

    .line 452
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-nez v0, :cond_2

    move-object v0, v1

    goto :goto_0

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " apps configured"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v2, v0}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 454
    :cond_3
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_5

    .line 455
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 456
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " saved"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {p0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method private static validateKeyboxXml([BLjava/util/Map;)Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;"
        }
    .end annotation

    .line 2213
    const-string v0, "Keybox"

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment-IA;)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p1, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v3

    .line 2214
    :goto_0
    iput-boolean v5, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->crlChecked:Z

    .line 2216
    :try_start_0
    new-instance v5, Ljava/lang/String;

    array-length v6, p0

    const/16 v7, 0x1000

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, p0, v3, v6, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 2217
    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "AndroidAttestation"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 2218
    const-string p0, "Missing <Keybox> element"

    iput-object p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    return-object v1

    .line 2221
    :cond_1
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v5

    .line 2222
    invoke-virtual {v5}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v5

    .line 2223
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v5, v6}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object p0

    .line 2224
    invoke-interface {p0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v5

    invoke-interface {v5}, Lorg/w3c/dom/Element;->normalize()V

    .line 2226
    invoke-interface {p0, v0}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 2227
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v5

    if-nez v5, :cond_2

    .line 2228
    const-string p0, "No <Keybox> tag found"

    iput-object p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    return-object v1

    .line 2231
    :cond_2
    invoke-interface {v0, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Element;

    .line 2232
    const-string v5, "DeviceID"

    invoke-interface {v0, v5}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 2233
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    const-string v0, ""

    :goto_1
    iput-object v0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    .line 2235
    const-string v0, "Key"

    invoke-interface {p0, v0}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    move v5, v3

    .line 2236
    :goto_2
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "Certificate"

    if-ge v5, v6, :cond_5

    .line 2237
    :try_start_1
    invoke-interface {v0, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    check-cast v6, Lorg/w3c/dom/Element;

    .line 2238
    const-string v8, "algorithm"

    invoke-interface {v6, v8}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2239
    const-string v9, "PrivateKey"

    invoke-interface {v6, v9}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v9

    .line 2240
    invoke-interface {v6, v7}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v6

    .line 2241
    invoke-interface {v9}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v7

    if-lez v7, :cond_4

    invoke-interface {v9, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v7

    invoke-interface {v7}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v7

    const-string v9, "PRIVATE KEY"

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 2242
    invoke-interface {v6}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6

    if-lez v6, :cond_4

    const-string v6, "ecdsa"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 2243
    iput-boolean v4, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->hasEcKey:Z

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 2247
    :cond_5
    invoke-interface {p0, v7}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object p0

    .line 2248
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 2249
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    move v6, v3

    .line 2252
    :goto_3
    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v7

    if-ge v6, v7, :cond_d

    .line 2253
    invoke-interface {p0, v6}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v7

    invoke-interface {v7}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 2254
    const-string v8, "-----BEGIN CERTIFICATE-----"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6

    goto/16 :goto_4

    .line 2255
    :cond_6
    new-instance v8, Ljava/io/ByteArrayInputStream;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 2256
    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-direct {v8, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 2255
    invoke-virtual {v0, v8}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v7

    check-cast v7, Ljava/security/cert/X509Certificate;

    .line 2257
    iget v8, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    add-int/2addr v8, v4

    iput v8, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    .line 2259
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getNotBefore()Ljava/util/Date;

    move-result-object v8

    .line 2260
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v9

    if-eqz v9, :cond_9

    if-eqz v2, :cond_7

    .line 2262
    invoke-virtual {v9, v2}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v10

    if-eqz v10, :cond_8

    :cond_7
    move-object v2, v9

    .line 2265
    :cond_8
    invoke-virtual {v5, v9}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v9

    if-eqz v9, :cond_9

    iput-boolean v4, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z

    :cond_9
    if-eqz v8, :cond_a

    .line 2267
    invoke-virtual {v5, v8}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v8

    if-eqz v8, :cond_a

    iput-boolean v4, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->notYetValid:Z

    :cond_a
    if-eqz p1, :cond_c

    .line 2269
    iget-boolean v8, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revoked:Z

    if-nez v8, :cond_c

    .line 2270
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v7

    const/16 v8, 0x10

    .line 2271
    invoke-virtual {v7, v8}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 2272
    invoke-interface {p1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_b

    .line 2273
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    rem-int/lit8 v9, v9, 0x2

    if-ne v9, v4, :cond_b

    .line 2274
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

    .line 2277
    iput-boolean v4, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revoked:Z

    .line 2278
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

    iput-object v7, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revokedDetail:Ljava/lang/String;

    :cond_c
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_3

    :cond_d
    if-eqz v2, :cond_e

    .line 2284
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string p1, "yyyy-MM-dd"

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, p1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 2285
    const-string p1, "UTC"

    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 2286
    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    .line 2289
    :cond_e
    iget p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    if-lez p0, :cond_f

    iget-boolean p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->hasEcKey:Z

    if-eqz p0, :cond_f

    goto :goto_5

    :cond_f
    move v4, v3

    :goto_5
    iput-boolean v4, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->structureOk:Z

    .line 2290
    iget-boolean p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->hasEcKey:Z

    if-nez p0, :cond_10

    const-string p0, "Missing ECDSA private key or certificate chain"

    iput-object p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_10
    return-object v1

    :catchall_0
    move-exception p0

    .line 2292
    iput-boolean v3, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->structureOk:Z

    .line 2293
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
    iput-object p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    return-object v1
.end method

.method private verifyKeyboxCrlAsync([BLjava/lang/String;)V
    .locals 7

    .line 2004
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2006
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    :cond_1
    move-object v5, v0

    .line 2007
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v4, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2008
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$44;

    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/settings/spoof/SpoofSettingsFragment$44;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;[BLandroid/os/Handler;Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2024
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private writeAppSpoofFile(Lorg/json/JSONObject;)V
    .locals 2

    .line 1236
    :try_start_0
    const-string v0, "app_spoof.json"

    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 1237
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/app_spoof.json"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_2

    .line 1238
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    .line 1242
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p0, :cond_1

    .line 1243
    invoke-static {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1244
    :cond_1
    invoke-static {v0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    if-eqz p0, :cond_3

    .line 1239
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 1240
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static writeStringToFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 2500
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2501
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 2502
    :cond_0
    new-instance v0, Ljava/io/FileWriter;

    invoke-direct {v0, p0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2503
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2504
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    const/4 p1, 0x1

    const/4 v0, 0x0

    .line 2505
    invoke-virtual {p0, p1, v0}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-void

    :catchall_0
    move-exception p0

    .line 2502
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-void
.end method


# virtual methods
.method public getMetricsCategory()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method synthetic lambda$applySelectedFetchedDevice$37$com-android-settings-spoof-SpoofSettingsFragment(Lorg/json/JSONObject;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 1539
    const-string v0, ""

    .line 0
    const-string v1, "Applied "

    .line 1539
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 1540
    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->setEnabled(Z)V

    :cond_0
    if-eqz p1, :cond_1

    const/4 p4, 0x2

    .line 1544
    :try_start_0
    invoke-virtual {p1, p4}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->savePifContent(Ljava/lang/String;)V

    .line 1545
    const-string p0, "ID"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1546
    const-string p4, "SECURITY_PATCH"

    invoke-virtual {p1, p4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 1547
    const-string v0, "MODEL"

    iget-object p2, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1548
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " / "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 1550
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Save failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1553
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Fetch failed: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$applySelectedFetchedDevice$38$com-android-settings-spoof-SpoofSettingsFragment(ZLjava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/os/Handler;Landroid/content/Context;)V
    .locals 14

    .line 0
    move-object/from16 v0, p2

    move-object/from16 v3, p3

    .line 1462
    const-string v1, ""

    .line 0
    const-string v2, "Unable to query Canary build for "

    const-string v4, "Unable to read OTA metadata header for "

    const-string v5, "https://content-flashstation-pa.googleapis.com/v1/builds?product="

    .line 1465
    const-string v6, "DEVICE"

    const-string v7, "SECURITY_PATCH"

    const-string v8, "MODEL"

    const-string v9, "FINGERPRINT"

    const/4 v10, 0x0

    if-eqz p1, :cond_8

    if-eqz v0, :cond_8

    .line 1466
    :try_start_0
    iget-object v4, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_beta&key="

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "https://flash.android.com/"

    invoke-static {v0, v10, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 1470
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    .line 1473
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1474
    const-string v0, "flashstationBuild"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1476
    const-string v2, "previewMetadata"

    if-eqz v0, :cond_2

    .line 1477
    :try_start_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    :goto_0
    if-ltz v4, :cond_2

    .line 1478
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1480
    :cond_0
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v11, :cond_1

    .line 1481
    const-string v12, "canary"

    const/4 v13, 0x0

    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_2
    move-object v5, v10

    :goto_2
    if-eqz v5, :cond_6

    .line 1490
    const-string v0, "releaseCandidateName"

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1491
    const-string v4, "buildId"

    invoke-virtual {v5, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1492
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 1493
    const-string v5, "id"

    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_3
    invoke-static {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseCanaryPatchFromMetaId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1494
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 1498
    iget-object v2, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    iget-object v5, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "google/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_beta/"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":CANARY/"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":user/release-keys"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1500
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1501
    invoke-virtual {v2, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1502
    iget-object v0, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    invoke-virtual {v2, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1503
    iget-object v0, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1504
    const-string v0, "PRODUCT"

    iget-object v4, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_beta"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v1, :cond_4

    .line 1505
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1506
    invoke-virtual {v2, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1508
    :cond_4
    invoke-direct {p0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_3

    .line 1495
    :cond_5
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Incomplete Canary build metadata"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1488
    :cond_6
    new-instance v0, Ljava/lang/Exception;

    iget-object v1, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No Canary build available for "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1471
    :cond_7
    new-instance v0, Ljava/lang/Exception;

    iget-object v1, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1510
    :cond_8
    iget-object v0, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->betaOtaUrl:Ljava/lang/String;

    const-string v1, "bytes=0-16383"

    invoke-static {v0, v1, v10}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 1511
    const-string v1, "post-build="

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1514
    const-string v1, "post-build"

    invoke-static {v0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->extractOtaField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1515
    const-string v2, "post-security-patch-level"

    invoke-static {v0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->extractOtaField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1516
    const-string v4, "pre-device"

    invoke-static {v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->extractOtaField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_b

    .line 1517
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b

    .line 1521
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1522
    invoke-virtual {v4, v9, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1523
    iget-object v1, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    invoke-virtual {v4, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v2, :cond_9

    .line 1524
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    .line 1525
    invoke-virtual {v4, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_9
    if-eqz v0, :cond_a

    .line 1527
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    .line 1528
    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1530
    :cond_a
    invoke-direct {p0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_3
    move-object v2, v0

    move-object v5, v10

    goto :goto_5

    .line 1518
    :cond_b
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Missing post-build fingerprint in OTA metadata"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1512
    :cond_c
    new-instance v0, Ljava/lang/Exception;

    iget-object v1, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 1533
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_d
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_4
    move-object v5, v0

    move-object v2, v10

    .line 1538
    :goto_5
    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$21;

    move-object v1, p0

    move-object/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/settings/spoof/SpoofSettingsFragment$21;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lorg/json/JSONObject;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/content/Context;Ljava/lang/String;)V

    move-object/from16 p0, p4

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$fetchAlwaysStrongKeybox$41$com-android-settings-spoof-SpoofSettingsFragment(Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 11

    .line 0
    move-object/from16 v4, p5

    .line 2121
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchKeyboxPref:Landroidx/preference/Preference;

    const/4 v7, 0x1

    if-eqz v1, :cond_0

    .line 2122
    invoke-virtual {v1, v7}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 2125
    :cond_0
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v8

    if-nez p1, :cond_f

    if-eqz p2, :cond_f

    if-nez p3, :cond_1

    goto/16 :goto_5

    .line 2131
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Keybox: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2132
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2133
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, ")"

    if-nez v1, :cond_2

    const-string v1, " ("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p6

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2134
    :cond_2
    invoke-virtual/range {p7 .. p7}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\nMirror status: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p7

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2135
    :cond_3
    const-string v1, "\nCertificates: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " X.509 certs (ECDSA "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2136
    iget-boolean v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->hasEcKey:Z

    const-string v9, "OK"

    if-eqz v1, :cond_4

    move-object v1, v9

    goto :goto_0

    :cond_4
    const-string v1, "MISSING"

    :goto_0
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2137
    iget-object v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 2138
    const-string v1, "\nValid until: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (UTC)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2140
    :cond_5
    iget-boolean v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->crlChecked:Z

    if-eqz v1, :cond_7

    .line 2141
    const-string v1, "\nGoogle CRL: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revoked:Z

    if-eqz v1, :cond_6

    iget-object v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revokedDetail:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "REVOKED \u2014 "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_6
    const-string v1, "0 revoked (Clean)"

    :goto_1
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2143
    :cond_7
    const-string v1, "\nGoogle CRL: Offline (local X.509 check only)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2146
    :goto_2
    invoke-virtual {p2}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->isValidForUse()Z

    move-result v1

    const/4 v10, 0x0

    if-nez v1, :cond_a

    .line 2147
    iget-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8

    const-string p0, "\nError: "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2148
    :cond_8
    const-string p0, "\n\nExisting keybox was preserved and NOT overwritten."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_9

    .line 2150
    new-instance p0, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {p0, v8}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2151
    invoke-virtual {p2}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->statusCode()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Keybox Rejected ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2152
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2153
    invoke-virtual {p0, v9, v10}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2154
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void

    .line 2156
    :cond_9
    invoke-virtual {p2}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->statusCode()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Fetched keybox rejected: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p4, p0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_a
    if-eqz p8, :cond_b

    .line 2162
    const-string v1, "persist.sys.spoof.keybox_cleared"

    const-string v2, "0"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 2163
    const-string v1, "persist.sys.spoof.keybox_name"

    invoke-static {v1, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2164
    const-string v1, "persist.sys.spoof.keybox_source"

    const-string v2, "auto"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2165
    const-string v1, "persist.sys.spoof.keybox_status"

    invoke-virtual {p2}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->statusCode()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2166
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v5, 0x3e8

    div-long/2addr v1, v5

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    const-string v1, "persist.sys.spoof.keybox_checked"

    invoke-static {v1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2167
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 2168
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 2170
    const-string p0, "\n\nActive keybox already matches the latest verified mirror keybox."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "Keybox Up to Date & Valid"

    goto :goto_4

    .line 2172
    :cond_b
    invoke-virtual {p2}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->statusCode()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const-string v3, "auto"

    move-object v1, p0

    move-object v2, p3

    invoke-direct/range {v1 .. v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveKeyboxContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 2173
    const-string p2, "Keybox Updated & Verified"

    goto :goto_3

    :cond_c
    const-string p2, "Failed Saving Keybox"

    :goto_3
    if-eqz p0, :cond_d

    .line 2175
    const-string p0, "\n\nSynced to TEESimulator-RS and restarted GMS/Play Store."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d
    move-object p0, p2

    :goto_4
    if-eqz v8, :cond_e

    .line 2180
    new-instance p2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {p2, v8}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2181
    invoke-virtual {p2, p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2182
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2183
    invoke-virtual {p0, v9, v10}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2184
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void

    .line 2186
    :cond_e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p4, p0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_f
    :goto_5
    if-eqz p1, :cond_10

    goto :goto_6

    .line 2127
    :cond_10
    const-string p1, "Unknown error"

    :goto_6
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Fetch keybox failed: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p4, p0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$fetchAlwaysStrongKeybox$42$com-android-settings-spoof-SpoofSettingsFragment(Landroid/os/Handler;Landroid/content/Context;)V
    .locals 19

    .line 2040
    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 2050
    :try_start_0
    const-string v0, "https://evoker.qzz.io/meta.json"

    const/16 v4, 0x2ee0

    invoke-static {v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetBytesSimple(Ljava/lang/String;I)[B

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2051
    array-length v4, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-lez v4, :cond_0

    .line 2053
    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    move-object v4, v2

    .line 2057
    :goto_0
    :try_start_2
    const-string v0, "https://evoker.qzz.io/status"

    const/16 v5, 0x2710

    invoke-static {v0, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetBytesSimple(Ljava/lang/String;I)[B

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2058
    array-length v5, v0

    if-lez v5, :cond_1

    .line 2059
    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v0, "\r"

    invoke-virtual {v5, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "\n"

    invoke-virtual {v0, v5, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 2060
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v6, 0x40

    if-gt v0, v6, :cond_1

    const-string v0, "<"

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "{"

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    if-nez v0, :cond_1

    .line 2062
    :try_start_3
    const-string v0, "persist.sys.spoof.keybox_srv_status"

    invoke-static {v0, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    move-object v5, v1

    .line 2067
    :goto_1
    const-string v0, "https://evoker.qzz.io/key"

    const/16 v6, 0x61a8

    invoke-static {v0, v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetBytesSimple(Ljava/lang/String;I)[B

    move-result-object v0

    if-eqz v0, :cond_c

    .line 2068
    array-length v6, v0

    if-nez v6, :cond_2

    goto/16 :goto_6

    .line 2071
    :cond_2
    new-instance v6, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v0, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v0, "\\s+"

    invoke-virtual {v6, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2072
    invoke-static {v0, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    if-eqz v0, :cond_b

    .line 2073
    array-length v6, v0

    const/16 v7, 0x64

    if-ge v6, v7, :cond_3

    goto/16 :goto_5

    .line 2076
    :cond_3
    invoke-static {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->sha256HexBytes([B)Ljava/lang/String;

    move-result-object v6

    if-eqz v4, :cond_7

    .line 2078
    const-string v7, "sha256_xml"

    invoke-virtual {v4, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 2079
    const-string v8, "filename"

    invoke-virtual {v4, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 2080
    :try_start_4
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v10, ".xml"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 2081
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x4

    invoke-virtual {v8, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 2083
    :cond_4
    const-string v9, "updated_at"

    invoke-virtual {v4, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 2084
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v9, 0xa

    if-lt v4, v9, :cond_5

    invoke-virtual {v1, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 2086
    :cond_5
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 2087
    const-string v4, "Keybox SHA-256 checksum mismatch against mirror metadata."
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v7, v4

    move-object v4, v1

    goto :goto_2

    :cond_6
    move-object v4, v1

    move-object v7, v2

    :goto_2
    move-object v1, v8

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v4, v1

    move-object v1, v8

    goto :goto_8

    :cond_7
    move-object v4, v1

    move-object v7, v2

    :goto_3
    if-nez v7, :cond_d

    const/16 v8, 0x3a98

    .line 2093
    :try_start_5
    invoke-static {v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->fetchGoogleCrlMap(I)Ljava/util/Map;

    move-result-object v8

    .line 2094
    invoke-static {v0, v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->validateKeyboxXml([BLjava/util/Map;)Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

    move-result-object v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 2095
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 2096
    iget-object v9, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_8

    const-string v1, "evoker-keybox"

    goto :goto_4

    :cond_8
    iget-object v1, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    .line 2099
    :cond_9
    :goto_4
    invoke-direct/range {p0 .. p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readCurrentKeyboxBytes()[B

    move-result-object v9

    if-eqz v9, :cond_a

    .line 2100
    array-length v10, v9

    if-lez v10, :cond_a

    .line 2101
    invoke-static {v9}, Lcom/android/settings/spoof/SpoofSettingsFragment;->sha256HexBytes([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    const/4 v3, 0x1

    .line 2104
    :cond_a
    new-instance v6, Ljava/lang/String;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v0, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-object v2, v6

    goto :goto_b

    :catchall_2
    move-exception v0

    goto :goto_9

    :catchall_3
    move-exception v0

    goto :goto_8

    .line 2074
    :cond_b
    :goto_5
    :try_start_7
    const-string v7, "Decoded keybox payload is empty or corrupted."

    goto :goto_7

    .line 2069
    :cond_c
    :goto_6
    const-string v7, "Could not download keybox from AlwaysStrong mirror (check internet connection)."
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :goto_7
    move-object v4, v1

    :cond_d
    move-object v8, v2

    goto :goto_b

    :catchall_4
    move-exception v0

    move-object v4, v1

    goto :goto_8

    :catchall_5
    move-exception v0

    move-object v4, v1

    move-object v5, v4

    :goto_8
    move-object v8, v2

    .line 2109
    :goto_9
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_e

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_a
    move-object v7, v0

    :goto_b
    move-object v15, v1

    move-object v13, v2

    move/from16 v18, v3

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-object v11, v7

    move-object v12, v8

    .line 2120
    new-instance v9, Lcom/android/settings/spoof/SpoofSettingsFragment$7;

    move-object/from16 v10, p0

    move-object/from16 v14, p2

    invoke-direct/range {v9 .. v18}, Lcom/android/settings/spoof/SpoofSettingsFragment$7;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    move-object/from16 v1, p1

    invoke-virtual {v1, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$fetchLatestPixelBetaPif$33$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 7

    .line 0
    if-nez p7, :cond_0

    const/4 p6, 0x1

    goto :goto_0

    :cond_0
    const/4 p6, 0x0

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    move v5, p6

    .line 1414
    invoke-direct/range {v0 .. v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showFetchedPixelDevicePicker(Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;ZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fetchLatestPixelBetaPif$34$com-android-settings-spoof-SpoofSettingsFragment(Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 4

    .line 1395
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1396
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setEnabled(Z)V

    :cond_0
    if-nez p1, :cond_6

    .line 1398
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 1402
    :cond_1
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    :cond_2
    if-eqz p4, :cond_5

    if-eqz p5, :cond_5

    .line 1405
    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    if-eqz p6, :cond_3

    .line 1407
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " \u2022 Patch "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    goto :goto_0

    :cond_3
    const-string p6, ""

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Android Canary (Recommended)\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    if-eqz p7, :cond_4

    goto :goto_1

    .line 1408
    :cond_4
    const-string p7, "Latest Beta OTA"

    :goto_1
    new-instance p6, Ljava/lang/StringBuilder;

    const-string v0, "Android Beta (QPR)\n"

    invoke-direct {p6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    const/4 p7, 0x2

    .line 1409
    new-array p7, p7, [Ljava/lang/CharSequence;

    const/4 v0, 0x0

    aput-object p5, p7, v0

    aput-object p6, p7, v1

    .line 1410
    new-instance p5, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {p5, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p6, "Select Release Channel"

    .line 1411
    invoke-virtual {p5, p6}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    move-object p5, p2

    move-object p2, p1

    move-object p1, p0

    new-instance p0, Lcom/android/settings/spoof/SpoofSettingsFragment$14;

    move-object p6, p4

    move-object p4, p8

    invoke-direct/range {p0 .. p6}, Lcom/android/settings/spoof/SpoofSettingsFragment$14;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;Ljava/lang/String;)V

    .line 1412
    invoke-virtual {v0, p7, p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 1416
    invoke-virtual {p0, p1, p2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1417
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void

    :cond_5
    move-object p5, p1

    move-object p1, p0

    move-object p0, p5

    move-object p5, p2

    move-object p2, p3

    move-object p3, p8

    move-object p4, p5

    const/4 p5, 0x0

    const/4 p6, 0x0

    move-object v3, p1

    move-object p1, p0

    move-object p0, v3

    .line 1419
    invoke-direct/range {p0 .. p6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showFetchedPixelDevicePicker(Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;ZLjava/lang/String;)V

    return-void

    :cond_6
    :goto_2
    move-object p2, p3

    if-eqz p1, :cond_7

    goto :goto_3

    .line 1399
    :cond_7
    const-string p1, "No devices"

    :goto_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Fetch failed: "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$fetchLatestPixelBetaPif$35$com-android-settings-spoof-SpoofSettingsFragment(Landroid/os/Handler;Landroid/content/Context;)V
    .locals 19

    .line 1277
    const-string v0, ""

    .line 1278
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 1286
    :try_start_0
    const-string v2, "https://developer.android.com/about/versions"

    invoke-static {v2, v1, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    const/16 v3, 0xf

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_2

    .line 1289
    :try_start_1
    const-string v7, "/about/versions/(\\d+)"

    invoke-static {v7}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    move v7, v5

    .line 1291
    :catchall_0
    :cond_0
    :goto_0
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v8, :cond_1

    .line 1293
    :try_start_2
    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-le v8, v7, :cond_0

    const/16 v9, 0x32

    if-ge v8, v9, :cond_0

    move v7, v8

    goto :goto_0

    :cond_1
    if-lt v7, v3, :cond_2

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v5, v1

    move-object v8, v5

    goto/16 :goto_13

    :cond_2
    const/16 v7, 0x11

    .line 1300
    :goto_1
    :try_start_3
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_b

    move v8, v7

    :goto_2
    add-int/lit8 v9, v7, -0x1

    if-lt v8, v9, :cond_5

    if-lt v8, v3, :cond_5

    const/4 v9, 0x4

    .line 1302
    :goto_3
    const-string v10, "/qpr"

    const-string v11, "/download-ota.md.txt"

    const-string v12, "https://developer.android.com/about/versions/"

    if-lt v9, v6, :cond_3

    .line 1303
    :try_start_4
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, -0x1

    goto :goto_3

    .line 1305
    :cond_3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v9, 0x3

    .line 1306
    :goto_4
    const-string v11, "/download-ota"

    if-lt v9, v6, :cond_4

    .line 1307
    :try_start_5
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, -0x1

    goto :goto_4

    .line 1309
    :cond_4
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    add-int/lit8 v8, v8, -0x1

    goto :goto_2

    .line 1312
    :cond_5
    :try_start_6
    const-string v3, "https://dl\\.google\\.com/developers/android/[^\\s\"\'<>()]+/([a-z0-9_]+)_beta-ota-([a-z0-9.]+)-[0-9a-f]+\\.zip"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 1313
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 1315
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_b

    move-object v8, v1

    :goto_5
    :try_start_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_a

    if-eqz v9, :cond_10

    :try_start_8
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 1316
    invoke-static {v9, v1, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_e

    .line 1317
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_6

    goto/16 :goto_9

    .line 1319
    :cond_6
    const-string v10, "\\r?\\n"

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1320
    array-length v10, v9

    move v11, v5

    :goto_6
    if-ge v11, v10, :cond_d

    aget-object v12, v9, v11

    .line 1321
    invoke-virtual {v3, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    .line 1322
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    move-result v14

    if-eqz v14, :cond_b

    .line 1323
    invoke-virtual {v13, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    .line 1324
    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v16, v6

    const/4 v6, 0x2

    .line 1325
    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    .line 1326
    invoke-interface {v7, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_c

    .line 1328
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v1, "|"

    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1329
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v5, "\\|"

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1330
    array-length v5, v1

    if-lt v5, v6, :cond_7

    .line 1331
    aget-object v1, v1, v16

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1332
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x28

    if-gt v5, v6, :cond_7

    const-string v5, "<"

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_7

    :cond_7
    const/4 v1, 0x0

    :goto_7
    if-eqz v1, :cond_8

    .line 1337
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 1338
    :cond_8
    invoke-static {v15}, Lcom/android/settings/spoof/SpoofSettingsFragment;->codenameToFriendlyModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_9
    if-nez v8, :cond_a

    if-eqz v13, :cond_a

    .line 1341
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    move-object v8, v5

    .line 1343
    :cond_a
    new-instance v5, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

    invoke-direct {v5, v1, v15, v14}, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_b
    move/from16 v16, v6

    :cond_c
    :goto_8
    add-int/lit8 v11, v11, 0x1

    move/from16 v6, v16

    const/4 v1, 0x0

    const/4 v5, 0x0

    goto/16 :goto_6

    :cond_d
    move/from16 v16, v6

    .line 1347
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-nez v1, :cond_f

    goto :goto_b

    :cond_e
    :goto_9
    move/from16 v16, v6

    :cond_f
    move/from16 v6, v16

    const/4 v1, 0x0

    const/4 v5, 0x0

    goto/16 :goto_5

    :catchall_2
    move-exception v0

    const/4 v1, 0x0

    :goto_a
    const/4 v5, 0x0

    const/16 v18, 0x0

    goto/16 :goto_14

    :cond_10
    move/from16 v16, v6

    .line 1351
    :goto_b
    :try_start_9
    const-string v1, "https://flash.android.com"
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    const/4 v2, 0x0

    :try_start_a
    invoke-static {v1, v2, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    if-eqz v1, :cond_16

    .line 1353
    :try_start_b
    const-string v2, "AIza[0-9A-Za-z_-]{35}"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 1354
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 1355
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    .line 1356
    :try_start_c
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    if-eqz v1, :cond_11

    :try_start_d
    const-string v1, "bluejay"
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    goto :goto_c

    :catchall_3
    move-exception v0

    move-object v1, v2

    goto :goto_a

    :cond_11
    const/4 v1, 0x0

    :try_start_e
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

    iget-object v1, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    .line 1357
    :goto_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://content-flashstation-pa.googleapis.com/v1/builds?product="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_beta&key="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "https://flash.android.com/"
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    const/4 v5, 0x0

    :try_start_f
    invoke-static {v1, v5, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 1361
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15

    .line 1362
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1363
    const-string v1, "flashstationBuild"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 1365
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_d
    if-ltz v3, :cond_15

    .line 1366
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_13

    :cond_12
    const/4 v10, 0x0

    goto :goto_e

    .line 1368
    :cond_13
    const-string v7, "previewMetadata"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_12

    .line 1369
    const-string v9, "canary"

    const/4 v10, 0x0

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_14

    .line 1370
    const-string v1, "releaseCandidateName"

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 1371
    :try_start_10
    const-string v3, "id"

    invoke-virtual {v7, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseCanaryPatchFromMetaId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    move-object v3, v0

    goto :goto_10

    :catchall_4
    move-exception v0

    move-object/from16 v18, v5

    move-object v5, v1

    move-object v1, v2

    goto :goto_14

    :cond_14
    :goto_e
    add-int/lit8 v3, v3, -0x1

    goto :goto_d

    :cond_15
    move-object v1, v5

    move-object v3, v1

    goto :goto_10

    :catchall_5
    move-exception v0

    goto :goto_f

    :catchall_6
    move-exception v0

    const/4 v5, 0x0

    :goto_f
    move-object v1, v2

    move-object/from16 v18, v5

    goto :goto_14

    :cond_16
    const/4 v5, 0x0

    move-object v1, v5

    move-object v2, v1

    move-object v3, v2

    .line 1380
    :goto_10
    :try_start_11
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    move-object v7, v1

    move-object v6, v2

    move-object v9, v8

    move-object v8, v3

    move-object v3, v5

    goto :goto_16

    .line 1381
    :cond_17
    new-instance v0, Ljava/lang/Exception;

    const-string v5, "No Pixel devices found on developer.android.com"

    invoke-direct {v0, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    :catchall_7
    move-exception v0

    move-object v5, v1

    move-object v1, v2

    move-object/from16 v18, v3

    goto :goto_14

    :catchall_8
    move-exception v0

    move-object v5, v2

    goto :goto_11

    :catchall_9
    move-exception v0

    const/4 v5, 0x0

    :goto_11
    move-object v1, v5

    goto :goto_12

    :catchall_a
    move-exception v0

    move-object v5, v1

    :goto_12
    move-object/from16 v18, v1

    goto :goto_14

    :catchall_b
    move-exception v0

    move-object v5, v1

    move-object v8, v1

    :goto_13
    move-object/from16 v18, v8

    .line 1384
    :goto_14
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_18

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_18
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_15
    move-object v3, v0

    move-object v6, v1

    move-object v7, v5

    move-object v9, v8

    move-object/from16 v8, v18

    .line 1394
    :goto_16
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$20;

    move-object/from16 v2, p0

    move-object/from16 v10, p1

    move-object/from16 v5, p2

    invoke-direct/range {v1 .. v10}, Lcom/android/settings/spoof/SpoofSettingsFragment$20;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V

    invoke-virtual {v10, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$onCreate$0$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 212
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 213
    const-string p3, "true"

    if-eqz p2, :cond_0

    move-object v0, p3

    goto :goto_0

    :cond_0
    const-string v0, "false"

    :goto_0
    const-string v1, "persist.sys.spoof.master"

    invoke-static {v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    .line 214
    const-string v0, "Enabled"

    goto :goto_1

    :cond_1
    const-string v0, "Disabled"

    :goto_1
    const-string v1, "Master spoof switch: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    if-eqz p2, :cond_5

    .line 216
    const-string p1, "persist.sys.spoof.pif_gms"

    const-string p2, ""

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 217
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    :cond_2
    const-string p1, "persist.sys.spoof.pif_vending"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 220
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    :cond_3
    const-string p1, "persist.sys.spoof.photos"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 223
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    :cond_4
    const-string p1, "persist.sys.spoof.disable_secure_window"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 226
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    :cond_5
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 230
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 231
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$1$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 241
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 242
    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    const-string p2, "persist.sys.spoof.pif_gms"

    invoke-static {p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$10$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 345
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->fetchAlwaysStrongKeybox()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$11$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 0
    const/16 p1, 0x3ea

    .line 353
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->launchFilePicker(I)V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$12$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 361
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->removeKeyboxFile()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$13$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 370
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 371
    const-string p3, "true"

    goto :goto_0

    :cond_0
    const-string p3, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.tee_all_apps"

    invoke-static {v0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    if-eqz p2, :cond_1

    .line 373
    const-string p0, "All installed user apps + core"

    goto :goto_1

    :cond_1
    const-string p0, "Core Google + configured apps only"

    :goto_1
    const-string p2, "TEE targets: "

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$14$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 382
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showAppManagerDialog()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$15$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 390
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$16$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;)Z
    .locals 0

    .line 399
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 400
    const-string p0, "Restarted configured applications"

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$2$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 252
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 253
    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    const-string p2, "persist.sys.spoof.pif_vending"

    invoke-static {p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$5$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 289
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->fetchLatestPixelBetaPif()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$6$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 0
    const/16 p1, 0x3e9

    .line 297
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->launchFilePicker(I)V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$7$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 305
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->clearCustomPifProfile()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$8$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 314
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 315
    const-string p3, "true"

    goto :goto_0

    :cond_0
    const-string p3, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.spoof_sdk"

    invoke-static {v0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 317
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    if-eqz p2, :cond_1

    .line 318
    const-string p0, "Enabled (board <= 32, PIFork mode)"

    goto :goto_1

    :cond_1
    const-string p0, "Disabled (Real device SDK)"

    :goto_1
    const-string p2, "Initial SDK spoof: "

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$9$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 328
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 329
    const-string p3, "true"

    goto :goto_0

    :cond_0
    const-string p3, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.auto_keybox"

    invoke-static {v0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x0

    if-eqz p2, :cond_1

    .line 331
    const-string p2, "persist.sys.spoof.keybox_cleared"

    const-string v0, "0"

    invoke-static {p2, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    const-string v0, "persist.sys.spoof.keybox_check_req"

    invoke-static {v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 334
    const-string p0, "Auto-fetch keybox: Enabled (Boot & daily check)"

    invoke-static {p1, p0, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 336
    :cond_1
    const-string p0, "Auto-fetch keybox: Disabled"

    invoke-static {p1, p0, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$showAppManagerDialog$20$com-android-settings-spoof-SpoofSettingsFragment(Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 997
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    .line 998
    new-instance p4, Lcom/android/settings/spoof/SpoofSettingsFragment$45;

    invoke-direct {p4, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment$45;-><init>(Landroid/widget/BaseAdapter;)V

    invoke-direct {p0, p1, p2, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showProfileChooserDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/util/List;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showAppManagerDialog$21$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1007
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 1008
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    return-void
.end method

.method synthetic lambda$showCustomProfileActionsDialog$29$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    if-nez p4, :cond_0

    .line 1112
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void

    :cond_0
    const/4 p3, 0x1

    if-ne p4, p3, :cond_1

    .line 1114
    iget-object p3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-direct {p0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->deleteCustomProfile(Ljava/lang/String;)V

    .line 1115
    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Deleted profile "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1116
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    return-void

    :cond_1
    const/4 p1, 0x2

    if-ne p4, p1, :cond_2

    const/4 p1, 0x0

    .line 1118
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    :cond_2
    return-void
.end method

.method synthetic lambda$showCustomProfileActionsDialog$30$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1122
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    return-void
.end method

.method synthetic lambda$showCustomProfilesManagerDialog$26$com-android-settings-spoof-SpoofSettingsFragment()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1080
    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method

.method synthetic lambda$showCustomProfilesManagerDialog$27$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    .line 1086
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfileActionsDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method

.method synthetic lambda$showEditCustomProfileDialog$31$com-android-settings-spoof-SpoofSettingsFragment(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V
    .locals 9

    .line 0
    move-object/from16 v0, p7

    move-object/from16 v1, p8

    .line 1147
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1148
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1149
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1150
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1151
    invoke-virtual {p5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 1152
    invoke-virtual {p6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 1154
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    move-object v3, v5

    goto :goto_0

    :cond_0
    move-object v3, p1

    .line 1155
    :goto_0
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 1156
    const-string p0, "Model or profile name cannot be empty"

    invoke-static {v0, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 1160
    iget-object p1, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    goto :goto_1

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "custom_"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    move-object v2, p1

    .line 1161
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    invoke-direct/range {v1 .. v8}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1162
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveCustomProfile(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1163
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Saved profile: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1164
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    return-void
.end method

.method synthetic lambda$showEditCustomProfileDialog$32$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1167
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    return-void
.end method

.method synthetic lambda$showFetchedPixelDevicePicker$36$com-android-settings-spoof-SpoofSettingsFragment(Ljava/util/List;Landroid/content/Context;Landroid/os/Handler;ZLjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    if-ltz p7, :cond_0

    .line 1442
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p6

    if-ge p7, p6, :cond_0

    .line 1443
    invoke-interface {p1, p7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

    move p6, p4

    move-object p7, p5

    move-object p5, p1

    move-object p4, p3

    move-object p3, p2

    move-object p2, p0

    invoke-direct/range {p2 .. p7}, Lcom/android/settings/spoof/SpoofSettingsFragment;->applySelectedFetchedDevice(Landroid/content/Context;Landroid/os/Handler;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;ZLjava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showProfileChooserDialog$22$com-android-settings-spoof-SpoofSettingsFragment(Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V
    .locals 3

    .line 1024
    const-string v0, "none"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1025
    iget-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1026
    const-string p0, "Default (No Spoof)"

    iput-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    return-void

    .line 1027
    :cond_0
    const-string v0, "pif"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1028
    iget-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1029
    const-string p0, "Play Integrity (Active PIF)"

    iput-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    return-void

    .line 1031
    :cond_1
    iget-object v0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    const-string v1, "preset"

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    const/4 p0, 0x1

    .line 1032
    aget-object p0, p3, p0

    iput-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$showProfileChooserDialog$23$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 3

    .line 1041
    iget-object v0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    const-string v1, "custom"

    iget-object v2, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1042
    iget-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Custom: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$showProfileChooserDialog$24$com-android-settings-spoof-SpoofSettingsFragment()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1048
    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method

.method synthetic lambda$verifyKeyboxCrlAsync$39$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 2015
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 2016
    iget-boolean p0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revoked:Z

    const/4 v0, 0x1

    const-string v1, "WARNING: "

    const-string v2, ")"

    if-eqz p0, :cond_0

    .line 2017
    iget-object p0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revokedDetail:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " is REVOKED in Google CRL ("

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2018
    :cond_0
    iget-boolean p0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z

    if-eqz p0, :cond_1

    .line 2019
    iget-object p0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " expired ("

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2020
    :cond_1
    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->isValidForUse()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 2021
    iget-object p0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " verified VALID (Google CRL: 0 revoked, exp "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p2, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    return-void
.end method

.method synthetic lambda$verifyKeyboxCrlAsync$40$com-android-settings-spoof-SpoofSettingsFragment([BLandroid/os/Handler;Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 0
    const/16 v0, 0x2ee0

    .line 2009
    invoke-static {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->fetchGoogleCrlMap(I)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2011
    :cond_0
    invoke-static {p1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->validateKeyboxXml([BLjava/util/Map;)Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

    move-result-object p1

    .line 2012
    const-string v0, "persist.sys.spoof.keybox_status"

    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->statusCode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2013
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "persist.sys.spoof.keybox_checked"

    invoke-static {v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2014
    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;

    invoke-direct {v0, p0, p1, p3, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment$0;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1662
    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_9

    if-eqz p3, :cond_9

    .line 1663
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 1667
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 1668
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    if-nez p3, :cond_1

    goto :goto_2

    :cond_1
    const/4 v0, 0x1

    .line 1672
    :try_start_0
    invoke-direct {p0, p3, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readUriToString(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    if-eqz p2, :cond_8

    .line 1673
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 1678
    :cond_2
    const-string v2, "<AndroidAttestation"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "<Keybox"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    move v1, v0

    :cond_4
    if-nez v1, :cond_6

    const/16 v2, 0x3ea

    if-ne p1, v2, :cond_5

    goto :goto_0

    .line 1686
    :cond_5
    invoke-direct {p0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->savePifContent(Ljava/lang/String;)V

    return-void

    :cond_6
    :goto_0
    if-eqz v1, :cond_7

    .line 1681
    invoke-direct {p0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveKeyboxContent(Ljava/lang/String;)V

    return-void

    .line 1683
    :cond_7
    const-string p0, "File does not contain valid Keybox XML"

    invoke-static {p3, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1674
    :cond_8
    :goto_1
    const-string p0, "Selected file is empty"

    invoke-static {p3, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 1690
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Error importing file: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_9
    :goto_2
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 197
    invoke-super {p0, p1}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 199
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 202
    :cond_0
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "xml"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "device_spoof_pif_settings"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 204
    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->addPreferencesFromResource(I)V

    .line 208
    :cond_1
    const-string v0, "persist.sys.spoof.master"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 210
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 211
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$25;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$25;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 237
    :cond_2
    const-string v0, "persist.sys.spoof.pif_gms"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_3

    .line 239
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 240
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$33;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$33;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 248
    :cond_3
    const-string v0, "persist.sys.spoof.pif_vending"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_4

    .line 250
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 251
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$34;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$34;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 259
    :cond_4
    const-string v0, "persist.sys.spoof.photos"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_5

    .line 261
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 262
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$35;

    invoke-direct {v1, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$35;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 274
    :cond_5
    const-string v0, "persist.sys.spoof.disable_secure_window"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_6

    .line 276
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 277
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$36;

    invoke-direct {v1, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$36;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 286
    :cond_6
    const-string v0, "fetch_pif_profile"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    if-eqz v0, :cond_7

    .line 288
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$37;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$37;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 294
    :cond_7
    const-string v0, "select_pif_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_8

    .line 296
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$38;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$38;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 302
    :cond_8
    const-string v0, "clear_pif_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 304
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$39;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$39;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 310
    :cond_9
    const-string v0, "persist.sys.spoof.spoof_sdk"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSpoofSdkPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_a

    .line 312
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 313
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSpoofSdkPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$40;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$40;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 324
    :cond_a
    const-string v0, "persist.sys.spoof.auto_keybox"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mAutoKeyboxPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_b

    .line 326
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 327
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mAutoKeyboxPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$41;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$41;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 342
    :cond_b
    const-string v0, "fetch_keybox"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchKeyboxPref:Landroidx/preference/Preference;

    if-eqz v0, :cond_c

    .line 344
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$26;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$26;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 350
    :cond_c
    const-string v0, "select_keybox_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_d

    .line 352
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$27;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$27;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 358
    :cond_d
    const-string v0, "clear_keybox_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 360
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$28;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$28;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 366
    :cond_e
    const-string v0, "persist.sys.spoof.tee_all_apps"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mTeeAllAppsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_f

    .line 368
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 369
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mTeeAllAppsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$29;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$29;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 379
    :cond_f
    const-string v0, "manage_app_spoof"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_10

    .line 381
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$30;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$30;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 387
    :cond_10
    const-string v0, "manage_custom_profiles"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_11

    .line 389
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$31;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$31;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 396
    :cond_11
    const-string v0, "kill_spoofed_apps"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 398
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$32;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$32;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 405
    :cond_12
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->syncPreferenceStates()V

    .line 406
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 438
    invoke-super {p0}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onResume()V

    .line 439
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->syncPreferenceStates()V

    .line 440
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    return-void
.end method
