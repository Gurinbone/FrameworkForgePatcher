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

.field private static final GOOGLE_CRL_URL:Ljava/lang/String; = "https://android.googleapis.com/attestation/status"

.field private static final KBV_DESCRIPTOR:Ljava/lang/String; = "android.security.spoof.IKeyboxVault"

.field private static final KBV_OP_CLEAR_KEYBOX:I = 0x4

.field private static final KBV_OP_GET_KEYBOX_INFO:I = 0x5

.field private static final KBV_OP_SET_KEYBOX:I = 0x3

.field private static final KBV_OP_TRIGGER_KEYBOX_FETCH:I = 0x6

.field private static final KBV_OP_VERIFY_CURRENT_KEYBOX:I = 0x7

.field private static final KBV_TRANSACT_CODE:I = 0x5f4b4256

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
.method public static synthetic $r8$lambda$edyJSFHsUatkNFltJdmzcTu-HJo(Lcom/android/settings/spoof/SpoofSettingsFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 10

    .line 159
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

    .line 99
    invoke-direct {p0}, Lcom/android/settings/MiuiSettingsPreferenceFragment;-><init>()V

    return-void
.end method

.method private applySelectedFetchedDevice(Landroid/content/Context;Landroid/os/Handler;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;ZLjava/lang/String;)V
    .locals 8

    .line 1503
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1504
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 1506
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

    .line 1508
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$15;

    move-object v2, p0

    move-object v7, p1

    move-object v6, p2

    move-object v5, p3

    move v3, p4

    move-object v4, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$15;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;ZLjava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/os/Handler;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1603
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private clearCustomPifProfile()V
    .locals 3

    .line 587
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 588
    const-string v1, "pif.json"

    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 589
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 590
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/pif.json"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 591
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/pif.json"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 593
    const-string v1, "persist.sys.spoof.fingerprint"

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 594
    const-string v1, "persist.sys.spoof.model"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 595
    const-string v1, "persist.sys.spoof.brand"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 596
    const-string v1, "persist.sys.spoof.manuf"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 597
    const-string v1, "persist.sys.spoof.device"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    const-string v1, "persist.sys.spoof.product"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 599
    const-string v1, "persist.sys.spoof.patch"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 600
    const-string v1, "persist.sys.spoof.sdk"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    const-string v1, "persist.sys.spoof.release"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    const-string v1, "persist.sys.spoof.id"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    const-string v1, "persist.sys.spoof.incremental"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    const-string v1, "persist.sys.spoof.type"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    const-string v1, "persist.sys.spoof.tags"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 608
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 609
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 610
    const-string p0, "Profile cleared \u2014 using stock device fingerprint"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static codenameToFriendlyModel(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1616
    const-string v0, "bluejay"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Pixel 6a"

    return-object p0

    .line 1617
    :cond_0
    const-string v0, "panther"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Pixel 7"

    return-object p0

    .line 1618
    :cond_1
    const-string v0, "cheetah"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Pixel 7 Pro"

    return-object p0

    .line 1619
    :cond_2
    const-string v0, "lynx"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "Pixel 7a"

    return-object p0

    .line 1620
    :cond_3
    const-string v0, "felix"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "Pixel Fold"

    return-object p0

    .line 1621
    :cond_4
    const-string v0, "tangorpro"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "Pixel Tablet"

    return-object p0

    .line 1622
    :cond_5
    const-string v0, "shiba"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "Pixel 8"

    return-object p0

    .line 1623
    :cond_6
    const-string v0, "husky"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "Pixel 8 Pro"

    return-object p0

    .line 1624
    :cond_7
    const-string v0, "akita"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "Pixel 8a"

    return-object p0

    .line 1625
    :cond_8
    const-string v0, "tokay"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "Pixel 9"

    return-object p0

    .line 1626
    :cond_9
    const-string v0, "caiman"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p0, "Pixel 9 Pro"

    return-object p0

    .line 1627
    :cond_a
    const-string v0, "komodo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "Pixel 9 Pro XL"

    return-object p0

    .line 1628
    :cond_b
    const-string v0, "comet"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string p0, "Pixel 9 Pro Fold"

    return-object p0

    .line 1629
    :cond_c
    const-string v0, "tegu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string p0, "Pixel 9a"

    return-object p0

    .line 1630
    :cond_d
    const-string v0, "frankel"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p0, "Pixel 10"

    return-object p0

    .line 1631
    :cond_e
    const-string v0, "blazer"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p0, "Pixel 10 Pro"

    return-object p0

    .line 1632
    :cond_f
    const-string v0, "mustang"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p0, "Pixel 10 Pro XL"

    return-object p0

    .line 1633
    :cond_10
    const-string v0, "rango"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p0, "Pixel 10 Pro Fold"

    return-object p0

    .line 1634
    :cond_11
    const-string v0, "stallion"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string p0, "Pixel 10a"

    return-object p0

    .line 1635
    :cond_12
    const-string v0, "cubs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string p0, "Pixel 11"

    return-object p0

    .line 1636
    :cond_13
    const-string v0, "grizzly"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "Pixel 11 Pro"

    return-object p0

    .line 1637
    :cond_14
    const-string v0, "kodiak"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string p0, "Pixel 11 Pro XL"

    return-object p0

    .line 1638
    :cond_15
    const-string v0, "yogi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "Pixel 11 Pro Fold"

    return-object p0

    .line 1639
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

    .line 1217
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1218
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p3, 0x2

    const/high16 v1, 0x41500000    # 13.0f

    .line 1219
    invoke-virtual {v0, p3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const p3, -0x777778

    .line 1220
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1221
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

    .line 1222
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1224
    new-instance p0, Landroid/widget/EditText;

    invoke-direct {p0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1225
    invoke-virtual {p0, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 1226
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1227
    invoke-virtual {p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p0
.end method

.method private deleteCustomProfile(Ljava/lang/String;)V
    .locals 9

    .line 745
    const-string v0, ""

    const-string v1, "sys_spoof_apps_json"

    const-string v2, "sys_spoof_custom_profiles_json"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 748
    :cond_0
    :try_start_0
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 749
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 750
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 751
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 752
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 756
    :cond_1
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 757
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 758
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 760
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    .line 761
    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 762
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 763
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 764
    const-string v8, "profile_id"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 765
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 766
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

    .line 771
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 772
    invoke-direct {p0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeAppSpoofFile(Lorg/json/JSONObject;)V

    .line 773
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 776
    :cond_4
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 777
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

    .line 1742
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

    .line 1744
    :cond_0
    :try_start_0
    const-string v8, "FINGERPRINT"

    invoke-virtual {v0, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1745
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

    .line 1746
    :try_start_1
    const-string v9, ":"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 1747
    array-length v9, v8

    const/16 v16, 0x0

    const/4 v15, 0x3

    if-lt v9, v15, :cond_11

    .line 1748
    aget-object v9, v8, v16

    invoke-virtual {v9, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1749
    aget-object v15, v8, p0

    invoke-virtual {v15, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    move-object/from16 v17, v8

    const/16 v18, 0x2

    .line 1750
    aget-object v8, v17, v18

    invoke-virtual {v8, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1751
    array-length v8, v9

    move-object/from16 v17, v9

    const/4 v9, 0x3

    if-lt v8, v9, :cond_6

    .line 1752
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

    .line 1753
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

    .line 1754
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

    .line 1756
    :cond_6
    array-length v8, v15

    const/4 v9, 0x3

    if-lt v8, v9, :cond_c

    .line 1757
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

    .line 1758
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

    .line 1759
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

    .line 1761
    :cond_c
    array-length v1, v5

    move/from16 v2, v18

    if-lt v1, v2, :cond_11

    .line 1762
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

    .line 1763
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

    .line 1768
    :cond_11
    :goto_0
    invoke-virtual {v0, v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1769
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1770
    invoke-virtual {v0, v11, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1771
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

    .line 1775
    :cond_12
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "32"

    const-string v5, "DEVICE_INITIAL_SDK_INT"

    if-nez v2, :cond_37

    .line 1776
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

    .line 1777
    :cond_13
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const-string v2, "Pixel 6a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1778
    :cond_14
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v2, "Pixel 7"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1779
    :cond_15
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v2, "Pixel 7 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1780
    :cond_16
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const-string v2, "Pixel 7a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1781
    :cond_17
    const-string v2, "felix"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    const-string v2, "Pixel Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1782
    :cond_18
    const-string v2, "tangorpro"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const-string v2, "Pixel Tablet"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1783
    :cond_19
    const-string v2, "shiba"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string v2, "Pixel 8"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1784
    :cond_1a
    const-string v2, "husky"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const-string v2, "Pixel 8 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1785
    :cond_1b
    const-string v2, "akita"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    const-string v2, "Pixel 8a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1786
    :cond_1c
    const-string v2, "tokay"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    const-string v2, "Pixel 9"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1787
    :cond_1d
    const-string v2, "caiman"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const-string v2, "Pixel 9 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1788
    :cond_1e
    const-string v2, "komodo"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const-string v2, "Pixel 9 Pro XL"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1789
    :cond_1f
    const-string v2, "comet"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    const-string v2, "Pixel 9 Pro Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1790
    :cond_20
    const-string v2, "tegu"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    const-string v2, "Pixel 9a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1791
    :cond_21
    const-string v2, "frankel"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    const-string v2, "Pixel 10"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 1792
    :cond_22
    const-string v2, "blazer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    const-string v2, "Pixel 10 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1793
    :cond_23
    const-string v2, "mustang"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    const-string v2, "Pixel 10 Pro XL"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1794
    :cond_24
    const-string v2, "rango"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const-string v2, "Pixel 10 Pro Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1795
    :cond_25
    const-string v2, "stallion"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    const-string v2, "Pixel 10a"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1796
    :cond_26
    const-string v2, "cubs"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    const-string v2, "Pixel 11"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1797
    :cond_27
    const-string v2, "grizzly"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const-string v2, "Pixel 11 Pro"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1798
    :cond_28
    const-string v2, "kodiak"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    const-string v2, "Pixel 11 Pro XL"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1799
    :cond_29
    const-string v2, "yogi"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    const-string v2, "Pixel 11 Pro Fold"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1801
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

    .line 1802
    :cond_2b
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_7

    .line 1803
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

    .line 1804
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

    .line 1805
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

    .line 1806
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

    .line 1807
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

    .line 1808
    :cond_31
    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1807
    :cond_32
    :goto_2
    const-string v1, "37"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1806
    :cond_33
    :goto_3
    const-string v1, "36"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1805
    :cond_34
    :goto_4
    const-string v1, "35"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1804
    :cond_35
    :goto_5
    const-string v1, "34"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1803
    :cond_36
    :goto_6
    const-string v1, "33"

    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1811
    :cond_37
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 1812
    :cond_38
    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1816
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

    .line 1817
    :cond_3a
    const-string v1, "Google"

    invoke-virtual {v0, v10, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 1818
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

    .line 1820
    :cond_3c
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 1821
    :cond_3d
    const-string v1, "user"

    invoke-virtual {v0, v14, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1823
    :cond_3e
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_40

    .line 1824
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

    .line 1644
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

    .line 1645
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

    .line 2257
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2259
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 2260
    :cond_1
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2262
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchKeyboxPref:Landroidx/preference/Preference;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 2263
    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 2265
    :cond_2
    const-string v2, "Fetching & verifying keybox (AlwaysStrong + Google CRL)..."

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 2267
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$17;

    invoke-direct {v3, p0, v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment$17;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/os/Handler;Landroid/content/Context;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2334
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private fetchAlwaysStrongKeyboxLegacy(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 2

    .line 2338
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$16;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$16;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/os/Handler;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2489
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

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

    .line 2599
    const-string v0, "https://android.googleapis.com/attestation/status"

    invoke-static {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetBytesSimple(Ljava/lang/String;I)[B

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 2600
    array-length v1, p0

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 2602
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2603
    const-string p0, "entries"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 2605
    :cond_1
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 2606
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 2607
    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 2608
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 2609
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2610
    const-string v5, "REVOKED"

    if-eqz v4, :cond_3

    :try_start_1
    const-string v6, "status"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2611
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

    .line 2612
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 2613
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

    .line 2614
    :goto_2
    invoke-interface {v1, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2615
    const-string v4, "^0+(?!$)"

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2616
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

    .line 1313
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1315
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1316
    :cond_1
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1318
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 1319
    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 1321
    :cond_2
    const-string v2, "Fetching official Google Pixel profiles..."

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 1323
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$8;

    invoke-direct {v3, p0, v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment$8;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/os/Handler;Landroid/content/Context;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1469
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static formatKeyboxStatusBadge(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 579
    const-string v0, "valid"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, " \u2022 Valid"

    return-object p0

    .line 580
    :cond_0
    const-string v0, "revoked"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, " \u2022 Revoked"

    return-object p0

    .line 581
    :cond_1
    const-string v0, "expired"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, " \u2022 Expired"

    return-object p0

    .line 582
    :cond_2
    const-string v0, "invalid"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, " \u2022 Invalid"

    return-object p0

    .line 583
    :cond_3
    const-string p0, ""

    return-object p0
.end method

.method private getConfiguredAppCount()I
    .locals 2

    .line 485
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 488
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "sys_spoof_apps_json"

    invoke-static {p0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 489
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 490
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 491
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

    .line 827
    const-string p0, "Default (No Spoof)"

    if-nez p1, :cond_0

    return-object p0

    .line 828
    :cond_0
    const-string v0, "mode"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 829
    const-string v2, "pif"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 830
    const-string p0, "Play Integrity (Active PIF)"

    return-object p0

    .line 832
    :cond_1
    const-string v2, "preset"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 833
    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 834
    sget-object p1, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    array-length p2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_3

    aget-object v2, p1, v1

    .line 835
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

    .line 837
    :cond_3
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 839
    :cond_4
    const-string v2, "custom"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 840
    const-string p0, "profile_id"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 841
    invoke-interface {p2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "Custom: "

    if-eqz v0, :cond_5

    .line 842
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

    .line 844
    :cond_5
    const-string p0, "name"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 845
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 846
    :cond_6
    const-string p0, "MODEL"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 847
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

    .line 1236
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1239
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 1241
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 1242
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

    .line 2627
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 2628
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 2629
    :try_start_1
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 2630
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 2631
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 p1, 0x1

    .line 2632
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 2633
    const-string p1, "User-Agent"

    const-string v1, "AlwaysStrong/1.0"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2634
    const-string p1, "Accept"

    const-string v1, "*/*"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2635
    const-string p1, "Cache-Control"

    const-string v1, "no-cache"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2636
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    const/16 v1, 0xc8

    if-eq p1, v1, :cond_1

    if-eqz p0, :cond_0

    .line 2652
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-object v0

    .line 2637
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 2638
    :try_start_3
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/16 v2, 0x2000

    .line 2639
    :try_start_4
    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    .line 2642
    :cond_2
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    .line 2643
    invoke-virtual {v1, v2, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v4, v5

    const/high16 v5, 0x400000

    if-le v4, v5, :cond_2

    .line 2647
    :cond_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 2648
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

    .line 2652
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    return-object v2

    :catchall_0
    move-exception v2

    .line 2637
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

    .line 2652
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    return-object v0
.end method

.method private static httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    .line 1651
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1652
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1653
    :try_start_1
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v1, 0x2710

    .line 1654
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2ee0

    .line 1655
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    .line 1656
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1657
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Linux; Android 17) AppleWebKit/537.36"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 1658
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1659
    const-string v1, "Referer"

    invoke-virtual {p0, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 1661
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 1662
    const-string p2, "Range"

    invoke-virtual {p0, p2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1664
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

    .line 1684
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return-object v0

    .line 1668
    :cond_3
    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1669
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/16 v2, 0x1000

    .line 1670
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

    .line 1674
    :cond_5
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_6

    .line 1675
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

    .line 1679
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1680
    :cond_7
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz p0, :cond_8

    .line 1684
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_8
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz v1, :cond_9

    .line 1669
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

    .line 1684
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_a
    return-object v0
.end method

.method static synthetic lambda$loadCustomProfiles$18(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)I
    .locals 0

    .line 698
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$onCreate$3(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 269
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 270
    const-string p2, "true"

    goto :goto_0

    :cond_0
    const-string p2, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.photos"

    invoke-static {v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 271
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

    .line 273
    :try_start_0
    const-string p1, "activity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    if-eqz p0, :cond_2

    .line 274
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

    .line 284
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 285
    const-string p2, "true"

    goto :goto_0

    :cond_0
    const-string p2, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.disable_secure_window"

    invoke-static {v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 286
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

.method static synthetic lambda$showAppManagerDialog$19(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;)I
    .locals 0

    .line 901
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$showAppManagerDialog$20(Landroid/widget/BaseAdapter;)V
    .locals 0

    .line 1043
    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method static synthetic lambda$showCustomProfilesManagerDialog$29(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    if-ltz p2, :cond_0

    .line 1139
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge p2, p1, :cond_0

    .line 1140
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$showProfileChooserDialog$26(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    if-ltz p5, :cond_0

    .line 1100
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p4

    if-ge p5, p4, :cond_0

    .line 1101
    invoke-interface {p0, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 1102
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

    .line 1103
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private launchFilePicker(I)V
    .locals 5

    .line 1689
    const-string v0, "*/*"

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 1691
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1692
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1693
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1694
    invoke-virtual {p0, v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 1697
    :catchall_0
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.GET_CONTENT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1698
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1699
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1700
    invoke-virtual {p0, v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 1702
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

    .line 782
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    .line 783
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    .line 785
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "sys_spoof_apps_json"

    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 786
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 787
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 790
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

    .line 680
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 681
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 684
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "sys_spoof_custom_profiles_json"

    invoke-static {p0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 685
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 686
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 687
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 688
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 689
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 690
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 692
    invoke-static {v2}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->fromJson(Lorg/json/JSONObject;)Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 693
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 698
    :catchall_0
    :cond_2
    new-instance p0, Lcom/android/settings/spoof/SpoofSettingsFragment$22;

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$22;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private loadKeyboxValueString()Ljava/lang/String;
    .locals 10

    .line 526
    const-string v0, "Device Hardware TEE"

    :try_start_0
    const-string v1, "1"

    const-string v2, "persist.sys.spoof.keybox_cleared"

    const-string v3, "0"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 530
    :cond_0
    invoke-static {}, Lcom/android/settings/spoof/SpoofSettingsFragment;->vaultGetKeyboxInfo()Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 531
    const-string v2, ")"

    const-string v3, " certs"

    const-string v4, " ("

    const-string v5, ""

    const-string v6, "Custom"

    const/4 v7, 0x0

    if-eqz v1, :cond_4

    .line 532
    :try_start_1
    const-string p0, "present"

    invoke-virtual {v1, p0, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_1

    return-object v0

    .line 535
    :cond_1
    const-string p0, "certs"

    invoke-virtual {v1, p0, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 536
    const-string v7, "name"

    invoke-virtual {v1, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 537
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_0

    :cond_2
    move-object v6, v7

    .line 538
    :goto_0
    const-string v7, "status"

    invoke-virtual {v1, v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    if-lez p0, :cond_3

    .line 540
    invoke-static {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->formatKeyboxStatusBadge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0

    .line 546
    :cond_4
    const-string v1, "keybox.xml"

    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 547
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-nez v1, :cond_6

    :cond_5
    new-instance p0, Ljava/io/File;

    const-string v1, "/data/local/tmp/keybox.xml"

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 548
    :cond_6
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-nez v1, :cond_8

    :cond_7
    new-instance p0, Ljava/io/File;

    const-string v1, "/data/system/keybox.xml"

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 549
    :cond_8
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 550
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    .line 551
    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    .line 552
    invoke-virtual {v1, p0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object p0

    .line 553
    invoke-interface {p0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v1}, Lorg/w3c/dom/Element;->normalize()V

    .line 555
    const-string v1, "Certificate"

    invoke-interface {p0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v1

    .line 556
    invoke-interface {v1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    .line 558
    const-string v8, "persist.sys.spoof.keybox_name"

    invoke-static {v8, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 559
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 561
    const-string v8, "Keybox"

    invoke-interface {p0, v8}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object p0

    .line 562
    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v8

    if-lez v8, :cond_a

    .line 563
    invoke-interface {p0, v7}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object p0

    check-cast p0, Lorg/w3c/dom/Element;

    .line 564
    const-string v7, "DeviceID"

    invoke-interface {p0, v7}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_a

    .line 565
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a

    move-object v6, p0

    goto :goto_1

    :cond_9
    move-object v6, v8

    :cond_a
    :goto_1
    if-lez v1, :cond_b

    .line 570
    const-string p0, "persist.sys.spoof.keybox_status"

    invoke-static {p0, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 571
    invoke-static {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->formatKeyboxStatusBadge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    :cond_b
    return-object v0
.end method

.method private loadPifValueString()Ljava/lang/String;
    .locals 6

    .line 499
    const-string v0, ""

    :try_start_0
    const-string v1, "persist.sys.spoof.fingerprint"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 500
    const-string v2, "disabled"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 501
    const-string p0, "Disabled"

    return-object p0

    .line 503
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "Custom"

    if-nez v1, :cond_2

    .line 504
    :try_start_1
    const-string p0, "persist.sys.spoof.model"

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 505
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v2

    :cond_1
    return-object p0

    .line 508
    :cond_2
    const-string v1, "pif.json"

    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 509
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/local/tmp/pif.json"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 510
    new-instance v4, Ljava/io/File;

    const-string v5, "/data/system/pif.json"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_3

    .line 511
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
    if-eqz v1, :cond_7

    .line 512
    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 513
    invoke-static {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 514
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 515
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-lez v1, :cond_7

    const-string v1, "FINGERPRINT"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    .line 516
    const-string v1, "MODEL"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 517
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_6

    return-object v2

    :cond_6
    return-object p0

    .line 521
    :catchall_0
    :cond_7
    const-string p0, "None (Stock)"

    return-object p0
.end method

.method private normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 21

    move-object/from16 v0, p1

    .line 1831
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

    .line 1833
    :cond_0
    :try_start_0
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 1834
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v16

    .line 1835
    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1d

    .line 1836
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v18, v1

    move-object/from16 v1, v17

    check-cast v1, Ljava/lang/String;

    move-object/from16 v17, v2

    .line 1837
    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1838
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

    .line 1839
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

    .line 1841
    :goto_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1842
    const-string v1, "RO."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1843
    :cond_4
    const-string v1, "PRODUCT."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/16 v13, 0x8

    if-eqz v1, :cond_5

    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1844
    :cond_5
    const-string v1, "BUILD."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1845
    :cond_6
    const-string v1, "VERSION."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1847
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

    .line 1849
    :cond_8
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "MANUF"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto/16 :goto_8

    .line 1851
    :cond_9
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1852
    invoke-virtual {v15, v11, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_2
    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_b

    .line 1853
    :cond_a
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1854
    invoke-virtual {v15, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1855
    :cond_b
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "NAME"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_7

    .line 1857
    :cond_c
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1858
    invoke-virtual {v15, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1859
    :cond_d
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "RELEASE_OR_CODENAME"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_6

    .line 1861
    :cond_e
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    const-string v1, "DISPLAY_ID"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_5

    .line 1863
    :cond_f
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1864
    invoke-virtual {v15, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1865
    :cond_10
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1866
    invoke-virtual {v15, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1867
    :cond_11
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1868
    invoke-virtual {v15, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_12
    move-object/from16 v1, v17

    .line 1869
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

    .line 1871
    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_14

    move-object/from16 v17, v3

    const-string v3, "FIRST_API_LEVEL"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    const-string v3, "API_LEVEL"

    .line 1872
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

    .line 1873
    :cond_15
    :goto_3
    invoke-virtual {v15, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_16
    :goto_4
    move-object/from16 v17, v3

    move-object/from16 v13, v18

    .line 1870
    invoke-virtual {v15, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_17
    :goto_5
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1862
    invoke-virtual {v15, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_18
    :goto_6
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1860
    invoke-virtual {v15, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_19
    :goto_7
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1856
    invoke-virtual {v15, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    :cond_1a
    :goto_8
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1850
    invoke-virtual {v15, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1b
    :goto_9
    move-object/from16 v18, v13

    goto :goto_b

    :cond_1c
    :goto_a
    move-object/from16 v1, v17

    move-object/from16 v17, v3

    .line 1848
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

    .line 1876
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

    .line 1608
    :cond_0
    const-string v1, "(20\\d{2})(0[1-9]|1[0-2])"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 1609
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    .line 1610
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

    .line 2743
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2744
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

    .line 2745
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 2747
    :try_start_0
    const-string v2, "FINGERPRINT"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2748
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2751
    :catchall_0
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2753
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2754
    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 2757
    :catchall_1
    :cond_2
    invoke-static {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 2758
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 8

    .line 2763
    const-string v0, "\'"

    const-string v1, "\""

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 2764
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/StringReader;

    invoke-direct {v5, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 2766
    :cond_0
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 2767
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2768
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

    .line 2769
    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_0

    const/4 v6, 0x0

    .line 2771
    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    .line 2772
    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2773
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

    .line 2774
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    sub-int/2addr v5, v7

    invoke-virtual {p0, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 2776
    :cond_4
    invoke-virtual {v3, v6, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 2779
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

    .line 2493
    new-array v1, v0, [Ljava/io/File;

    const-string v2, "keybox.xml"

    .line 2494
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

    .line 2498
    aget-object v3, v1, p0

    if-eqz v3, :cond_1

    .line 2499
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

    .line 2500
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 2501
    :try_start_1
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v5, 0x1000

    .line 2502
    :try_start_2
    new-array v5, v5, [B

    .line 2504
    :goto_1
    invoke-virtual {v4, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_0

    invoke-virtual {v3, v5, v2, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 2505
    :cond_0
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2506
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

    .line 2500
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

    .line 2786
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2787
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2789
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2790
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2792
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2793
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 2787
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

    .line 2672
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2673
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 2674
    :try_start_1
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 2676
    :goto_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2677
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2679
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2680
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

    .line 2673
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

    .line 2682
    :catchall_4
    :try_start_9
    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 2683
    new-instance p0, Ljava/io/File;

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2684
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2685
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

    .line 1249
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1250
    invoke-static {}, Lcom/android/settings/spoof/SpoofSettingsFragment;->vaultClearKeybox()Z

    move-result v1

    .line 1251
    const-string v2, "keybox.xml"

    invoke-direct {p0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1252
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_0
    if-nez v1, :cond_1

    .line 1254
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/keybox.xml"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1255
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/keybox.xml"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1256
    const-string v1, "persist.sys.spoof.keybox_cleared"

    const-string v2, "1"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1257
    const-string v1, "persist.sys.spoof.keybox_name"

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1258
    const-string v1, "persist.sys.spoof.keybox_source"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1259
    const-string v1, "persist.sys.spoof.keybox_status"

    const-string v2, "none"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1261
    :cond_1
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 1262
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1263
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    if-eqz v0, :cond_2

    .line 1265
    const-string p0, "Custom keybox removed. Using device hardware TEE."

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    return-void
.end method

.method private restartConfiguredProcesses()V
    .locals 7

    .line 2712
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 2715
    :cond_0
    :try_start_0
    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-nez v0, :cond_1

    goto :goto_2

    .line 2718
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2719
    const-string v2, "com.google.android.gms"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2720
    const-string v2, "com.android.vending"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2721
    const-string v2, "com.google.android.apps.photos"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2723
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object p0

    .line 2724
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 2725
    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2726
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2727
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2730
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

    .line 2732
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

    .line 2733
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 2735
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

    .line 2694
    const-string v0, "com.android.vending"

    const-string v1, "com.google.android.gms"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 2697
    :cond_0
    :try_start_0
    const-string v2, "activity"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p0, :cond_1

    .line 2700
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

    .line 2701
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2702
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2704
    :catchall_0
    :try_start_2
    invoke-virtual {p0, v1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    .line 2705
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

    .line 794
    const-string v0, "custom"

    const-string v1, "preset"

    const-string v2, "pif"

    const-string v3, "|"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 797
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v5

    .line 798
    const-string v6, "none"

    invoke-virtual {v6, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "persist.sys.spoof.app."

    if-eqz v6, :cond_1

    .line 799
    :try_start_1
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 800
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 801
    :cond_1
    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v8, "mode"

    if-eqz v6, :cond_2

    .line 802
    :try_start_2
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 803
    invoke-virtual {p2, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 804
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 805
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 806
    :cond_2
    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 807
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 808
    invoke-virtual {p2, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 809
    invoke-virtual {p2, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 810
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 811
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 812
    :cond_3
    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    if-eqz p4, :cond_4

    .line 813
    invoke-virtual {p4}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object p2

    .line 814
    invoke-virtual {p2, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 815
    const-string p3, "profile_id"

    iget-object v0, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 816
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 817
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

    .line 819
    :cond_4
    :goto_0
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "sys_spoof_apps_json"

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 820
    invoke-direct {p0, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeAppSpoofFile(Lorg/json/JSONObject;)V

    .line 821
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 822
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

    .line 703
    const-string v0, "profile_id"

    const-string v1, "sys_spoof_apps_json"

    const-string v2, "sys_spoof_custom_profiles_json"

    const-string v3, "|"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 707
    :cond_0
    :try_start_0
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 708
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 709
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 711
    :cond_1
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 713
    :goto_0
    iget-object v5, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 714
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v2, v6}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 717
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 718
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    .line 719
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 721
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    const/4 v6, 0x0

    .line 722
    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 723
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 724
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 725
    iget-object v9, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    const-string v10, ""

    invoke-virtual {v8, v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 726
    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object v6

    .line 727
    const-string v8, "mode"

    const-string v9, "custom"

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 728
    iget-object v8, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {v6, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 729
    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 730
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

    .line 735
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 736
    invoke-direct {p0, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeAppSpoofFile(Lorg/json/JSONObject;)V

    .line 737
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 740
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

    .line 1957
    const-string v2, "custom"

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveKeyboxContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    return-void
.end method

.method private saveKeyboxContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    .line 1962
    const-string v4, "vaultError"

    invoke-virtual {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 1965
    :try_start_0
    invoke-static/range {p1 .. p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->vaultSetKeybox(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1966
    const-string v9, ")"

    const-string v10, " certs) \u2014 WARNING: Certificate expired ("

    const-string v11, " certs). Checking Google CRL..."

    const-string v12, "Custom"

    const-string v13, "expired"

    const-string v14, "keybox.xml"

    const-string v15, "Keybox imported ("

    if-eqz v8, :cond_5

    .line 1967
    :try_start_1
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v5, :cond_0

    .line 1969
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    return v7

    .line 1974
    :cond_1
    invoke-direct {v0, v14}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 1975
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1977
    :cond_2
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1978
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 1980
    const-string v1, "certs"

    invoke-virtual {v8, v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 1981
    invoke-virtual {v8, v13, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 1982
    const-string v3, "expiry"

    const-string v4, ""

    invoke-virtual {v8, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1983
    const-string v4, "name"

    invoke-virtual {v8, v4, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz p5, :cond_4

    if-eqz v5, :cond_4

    if-eqz v2, :cond_3

    .line 1987
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1988
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1990
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 1991
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1992
    invoke-direct {v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->verifyKeyboxVaultCrlAsync(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return v6

    .line 1999
    :cond_5
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const/4 v8, 0x0

    .line 2000
    invoke-static {v4, v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->validateKeyboxXml([BLjava/util/Map;)Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

    move-result-object v8

    .line 2001
    iget-boolean v6, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->structureOk:Z

    if-eqz v6, :cond_11

    iget v6, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    if-nez v6, :cond_6

    goto/16 :goto_6

    .line 2009
    :cond_6
    const-string v6, "persist.sys.spoof.keybox_cleared"

    const-string v7, "0"

    invoke-static {v6, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_7

    .line 2010
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    .line 2011
    const-string v6, "persist.sys.spoof.keybox_source"

    invoke-static {v6, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    if-eqz p3, :cond_8

    .line 2013
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    .line 2014
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    goto :goto_1

    .line 2015
    :cond_8
    iget-object v2, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_1

    :cond_9
    iget-object v12, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    .line 2016
    :goto_1
    const-string v2, "persist.sys.spoof.keybox_name"

    invoke-static {v2, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2017
    const-string v2, "persist.sys.spoof.keybox_status"

    if-eqz v3, :cond_a

    :try_start_2
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_a

    .line 2018
    invoke-static {v2, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2019
    const-string v2, "persist.sys.spoof.keybox_checked"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v18, 0x3e8

    div-long v6, v6, v18

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 2021
    :cond_a
    iget-boolean v3, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z

    if-nez v3, :cond_c

    iget-boolean v3, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->notYetValid:Z

    if-eqz v3, :cond_b

    goto :goto_2

    :cond_b
    const-string v13, "unverified"

    :cond_c
    :goto_2
    invoke-static {v2, v13}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2024
    :goto_3
    invoke-direct {v0, v14}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_d

    .line 2025
    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 2027
    :cond_d
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/system/keybox.xml"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2028
    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x1

    const/4 v6, 0x0

    .line 2029
    invoke-virtual {v2, v3, v6}, Ljava/io/File;->setReadable(ZZ)Z

    .line 2031
    new-instance v2, Ljava/io/File;

    const-string v7, "/data/local/tmp/keybox.xml"

    invoke-direct {v2, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2032
    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 2033
    invoke-virtual {v2, v3, v6}, Ljava/io/File;->setReadable(ZZ)Z

    .line 2035
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 2036
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 2037
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    if-eqz p5, :cond_10

    if-eqz v5, :cond_10

    .line 2040
    iget-boolean v1, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z

    if-nez v1, :cond_f

    iget-boolean v1, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->notYetValid:Z

    if-eqz v1, :cond_e

    goto :goto_4

    .line 2044
    :cond_e
    iget v1, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x0

    invoke-static {v5, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 2045
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 2046
    invoke-direct {v0, v4, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment;->verifyKeyboxCrlAsync([BLjava/lang/String;)V

    goto :goto_5

    .line 2041
    :cond_f
    :goto_4
    iget v0, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    iget-object v1, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-static {v5, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 2042
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_10
    :goto_5
    const/16 v16, 0x1

    return v16

    :cond_11
    :goto_6
    if-eqz v5, :cond_13

    .line 2003
    iget-object v0, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "Invalid Keybox XML (missing ECDSA key or certs)"

    goto :goto_7

    :cond_12
    iget-object v0, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    :goto_7
    const/4 v3, 0x1

    .line 2004
    invoke-static {v5, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_13
    const/16 v17, 0x0

    return v17

    :catchall_0
    move-exception v0

    if-eqz v5, :cond_14

    .line 2053
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed parsing keybox XML: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-static {v5, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_14
    const/16 v17, 0x0

    return v17
.end method

.method private savePifContent(Ljava/lang/String;)V
    .locals 19

    move-object/from16 v0, p0

    .line 1883
    const-string v1, "SECURITY_PATCH"

    const-string v2, ""

    .line 0
    const-string v3, "Profile loaded: "

    .line 1883
    invoke-virtual {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 1885
    :try_start_0
    invoke-direct/range {p0 .. p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const/4 v7, 0x1

    if-eqz v6, :cond_7

    .line 1886
    invoke-virtual {v6}, Lorg/json/JSONObject;->length()I

    move-result v8

    if-nez v8, :cond_0

    goto/16 :goto_1

    .line 1890
    :cond_0
    invoke-direct {v0, v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6

    .line 1892
    const-string v8, "FINGERPRINT"

    invoke-virtual {v6, v8, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 1893
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 1894
    const-string v0, "Invalid profile: missing FINGERPRINT"

    invoke-static {v4, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1897
    :cond_1
    const-string v9, "MODEL"

    invoke-virtual {v6, v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 1898
    const-string v10, "MANUFACTURER"

    invoke-virtual {v6, v10, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 1899
    const-string v11, "BRAND"

    invoke-virtual {v6, v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 1900
    const-string v12, "DEVICE"

    invoke-virtual {v6, v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 1901
    const-string v13, "PRODUCT"

    invoke-virtual {v6, v13, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 1902
    const-string v14, "ro.build.version.security_patch"

    invoke-static {v14, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    .line 1903
    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 1904
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_2

    goto :goto_0

    :cond_2
    move-object v14, v15

    .line 1905
    :goto_0
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_4

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_4

    .line 1906
    :cond_3
    invoke-virtual {v6, v1, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1908
    :cond_4
    const-string v1, "DEVICE_INITIAL_SDK_INT"

    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1909
    const-string v15, "RELEASE"

    invoke-virtual {v6, v15, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 1910
    const-string v5, "ID"

    invoke-virtual {v6, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1911
    const-string v7, "INCREMENTAL"

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1912
    const-string v7, "TYPE"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object/from16 v17, v4

    :try_start_1
    const-string v4, "user"

    invoke-virtual {v6, v7, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1913
    const-string v7, "TAGS"

    move-object/from16 v18, v3

    const-string v3, "release-keys"

    invoke-virtual {v6, v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1915
    const-string v7, "persist.sys.spoof.fingerprint"

    invoke-static {v7, v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1916
    const-string v7, "persist.sys.spoof.model"

    invoke-static {v7, v9}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1917
    const-string v7, "persist.sys.spoof.manuf"

    invoke-static {v7, v10}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1918
    const-string v7, "persist.sys.spoof.brand"

    invoke-static {v7, v11}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1919
    const-string v7, "persist.sys.spoof.device"

    invoke-static {v7, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1920
    const-string v7, "persist.sys.spoof.product"

    invoke-static {v7, v13}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1921
    const-string v7, "persist.sys.spoof.patch"

    invoke-static {v7, v14}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1922
    const-string v7, "persist.sys.spoof.sdk"

    invoke-static {v7, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1923
    const-string v1, "persist.sys.spoof.release"

    invoke-static {v1, v15}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1924
    const-string v1, "persist.sys.spoof.id"

    invoke-static {v1, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1925
    const-string v1, "persist.sys.spoof.incremental"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1926
    const-string v1, "persist.sys.spoof.type"

    invoke-static {v1, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1927
    const-string v1, "persist.sys.spoof.tags"

    invoke-static {v1, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x2

    .line 1929
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1930
    const-string v2, "pif.json"

    invoke-direct {v0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 1931
    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1933
    :cond_5
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/system/pif.json"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1934
    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 1935
    invoke-virtual {v2, v3, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1937
    new-instance v2, Ljava/io/File;

    const-string v5, "/data/local/tmp/pif.json"

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1938
    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1939
    invoke-virtual {v2, v3, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1941
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 1942
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1943
    invoke-direct {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    if-eqz v17, :cond_8

    .line 1946
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v9, "Custom"

    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    goto :goto_2

    :cond_7
    :goto_1
    move-object v1, v4

    .line 1887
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

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v1, v4

    :goto_2
    if-eqz v1, :cond_8

    .line 1951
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

    .line 193
    :cond_0
    :try_start_0
    const-string p1, ""

    .line 194
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5a

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 195
    :cond_1
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 197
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

    .line 2658
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 2659
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 2660
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 2661
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    .line 2662
    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    .line 2663
    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2665
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2667
    :catchall_0
    const-string p0, ""

    return-object p0
.end method

.method private showAppManagerDialog()V
    .locals 15

    .line 853
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 856
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 857
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v2

    .line 858
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 859
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    .line 860
    iget-object v6, v5, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 863
    :cond_1
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v4

    .line 866
    new-instance v5, Landroid/content/Intent;

    const-string v6, "android.intent.action.MAIN"

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 867
    const-string v6, "android.intent.category.LAUNCHER"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v6, 0x0

    .line 868
    invoke-virtual {v1, v5, v6}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v5

    .line 870
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 871
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 873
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

    .line 874
    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v10, :cond_2

    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    .line 875
    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 876
    invoke-virtual {v9, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v10

    .line 877
    invoke-virtual {v9, v1}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    .line 878
    iget-object v12, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v12, v12, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 879
    invoke-direct {p0, v12, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    .line 880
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

    .line 885
    :cond_4
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    .line 886
    :catchall_0
    :cond_5
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 887
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 888
    invoke-interface {v7, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    .line 890
    :try_start_0
    invoke-virtual {v1, v9, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v10

    .line 891
    invoke-virtual {v10, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v11

    .line 892
    invoke-virtual {v10, v1}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    .line 893
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 894
    invoke-direct {p0, v12, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    .line 895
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

    .line 896
    invoke-interface {v7, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 901
    :cond_7
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$11;

    invoke-direct {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment$11;-><init>()V

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 904
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 905
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 906
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 907
    div-int/lit8 v5, v4, 0x2

    invoke-virtual {v1, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 909
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 910
    const-string v6, "Search applications..."

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 911
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 912
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 914
    new-instance v6, Landroid/widget/ListView;

    invoke-direct {v6, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 915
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

    .line 916
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 917
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 918
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setFastScrollEnabled(Z)V

    .line 919
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setNestedScrollingEnabled(Z)V

    .line 920
    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$1;

    invoke-direct {v3, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$1;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 932
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 934
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 936
    new-instance v7, Lcom/android/settings/spoof/SpoofSettingsFragment$2;

    invoke-direct {v7, p0, v3, v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment$2;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Landroid/content/Context;I)V

    .line 1015
    invoke-virtual {v6, v7}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1018
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$3;

    invoke-direct {v4, p0, v3, v8, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$3;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v5, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1040
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$12;

    invoke-direct {v4, p0, v3, v2, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$12;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v6, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1047
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Application Device Profiles"

    .line 1048
    invoke-virtual {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1049
    invoke-virtual {v0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$13;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$13;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 1050
    const-string p0, "Done"

    invoke-virtual {v0, p0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1054
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private showCustomProfileActionsDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 4

    .line 1148
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    .line 1151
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

    .line 1152
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    .line 1153
    invoke-virtual {v2, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$4;

    invoke-direct {v3, p0, p1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment$4;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;)V

    .line 1154
    invoke-virtual {v2, v1, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$5;

    invoke-direct {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$5;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 1165
    const-string p0, "Cancel"

    invoke-virtual {p1, p0, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1168
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private showCustomProfilesManagerDialog()V
    .locals 9

    .line 1115
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1118
    :cond_0
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v1

    .line 1119
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1120
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1122
    const-string v4, "Add new device profile"

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1123
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$25;

    invoke-direct {v4, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$25;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1127
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    .line 1128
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

    .line 1129
    new-instance v5, Lcom/android/settings/spoof/SpoofSettingsFragment$26;

    invoke-direct {v5, p0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment$26;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 1134
    new-array p0, p0, [Ljava/lang/CharSequence;

    invoke-interface {v2, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/CharSequence;

    .line 1136
    new-instance v1, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Custom Device Profiles"

    .line 1137
    invoke-virtual {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$27;

    invoke-direct {v1, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$27;-><init>(Ljava/util/List;)V

    .line 1138
    invoke-virtual {v0, p0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Close"

    const/4 v1, 0x0

    .line 1143
    invoke-virtual {p0, v0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1144
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 11

    .line 1172
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v8

    if-nez v8, :cond_0

    return-void

    .line 1175
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1176
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1177
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 1178
    div-int/lit8 v2, v1, 0x2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz p1, :cond_1

    .line 1180
    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    const-string v2, "Profile Name"

    invoke-direct {p0, v8, v0, v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 1181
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

    .line 1182
    iget-object v4, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    goto :goto_2

    :cond_3
    const-string v4, "ASUS_AI2401_A"

    :goto_2
    const-string v5, "Model (ro.product.model)"

    invoke-direct {p0, v8, v0, v5, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    if-eqz p1, :cond_4

    .line 1183
    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->brand:Ljava/lang/String;

    :cond_4
    const-string v5, "Brand (ro.product.brand)"

    invoke-direct {p0, v8, v0, v5, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v5

    if-eqz p1, :cond_5

    .line 1184
    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->device:Ljava/lang/String;

    goto :goto_3

    :cond_5
    const-string v1, "AI2401_A"

    :goto_3
    const-string v6, "Device (ro.product.device)"

    invoke-direct {p0, v8, v0, v6, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v6

    if-eqz p1, :cond_6

    .line 1185
    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->product:Ljava/lang/String;

    goto :goto_4

    :cond_6
    const-string v1, "WW_AI2401_A"

    :goto_4
    const-string v7, "Product (ro.product.name)"

    invoke-direct {p0, v8, v0, v7, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v7

    .line 1187
    new-instance v1, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v8}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_7

    .line 1188
    const-string v9, "Edit Profile"

    goto :goto_5

    :cond_7
    const-string v9, "New Device Profile"

    :goto_5
    invoke-virtual {v1, v9}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1189
    invoke-virtual {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v10

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$45;

    move-object v1, p0

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, Lcom/android/settings/spoof/SpoofSettingsFragment$45;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1190
    const-string p0, "Save"

    invoke-virtual {v10, p0, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/android/settings/spoof/SpoofSettingsFragment$46;

    invoke-direct {p1, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment$46;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 1210
    const-string v0, "Cancel"

    invoke-virtual {p0, v0, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1213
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

    .line 1479
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    const/4 v1, 0x0

    .line 1480
    :goto_0
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 1481
    invoke-interface {p4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;

    .line 1482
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

    .line 1485
    const-string v1, "Select Pixel Device (Canary)"

    goto :goto_1

    :cond_1
    const-string v1, "Select Pixel Device (Beta)"

    .line 1486
    :goto_1
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1487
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

    .line 1488
    invoke-virtual {p1, v0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 1493
    invoke-virtual {p0, p1, p2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1494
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

    .line 1058
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1061
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1062
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1064
    sget-object v3, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_1

    aget-object v7, v3, v6

    const/4 v8, 0x1

    .line 1065
    aget-object v8, v7, v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1066
    aget-object v8, v7, v5

    .line 1067
    new-instance v9, Lcom/android/settings/spoof/SpoofSettingsFragment$18;

    invoke-direct {v9, p0, v8, p1, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$18;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1082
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

    .line 1083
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

    .line 1084
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$19;

    invoke-direct {v4, p0, p1, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$19;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1090
    :cond_2
    const-string p2, "Create new custom profile..."

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1091
    new-instance p2, Lcom/android/settings/spoof/SpoofSettingsFragment$20;

    invoke-direct {p2, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$20;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1095
    new-array p0, v5, [Ljava/lang/CharSequence;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/CharSequence;

    .line 1097
    new-instance p2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {p2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    .line 1098
    invoke-virtual {p2, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$21;

    invoke-direct {v1, v2, v0, p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment$21;-><init>(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;)V

    .line 1099
    invoke-virtual {p2, p0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 1106
    invoke-virtual {p0, p1, p2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1107
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void
.end method

.method private syncPreferenceStates()V
    .locals 3

    .line 423
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 424
    const-string v2, "persist.sys.spoof.master"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 426
    :cond_0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_1

    .line 427
    const-string v2, "persist.sys.spoof.pif_gms"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 429
    :cond_1
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_2

    .line 430
    const-string v2, "persist.sys.spoof.pif_vending"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 432
    :cond_2
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_3

    .line 433
    const-string v2, "persist.sys.spoof.photos"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 435
    :cond_3
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_4

    .line 436
    const-string v2, "persist.sys.spoof.disable_secure_window"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 438
    :cond_4
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSpoofSdkPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_5

    .line 439
    const-string v2, "persist.sys.spoof.spoof_sdk"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 441
    :cond_5
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mAutoKeyboxPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_6

    .line 442
    const-string v2, "persist.sys.spoof.auto_keybox"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 444
    :cond_6
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mTeeAllAppsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz p0, :cond_7

    .line 445
    const-string v0, "persist.sys.spoof.tee_all_apps"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    :cond_7
    return-void
.end method

.method private triggerTeesimSync()V
    .locals 2

    .line 1270
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 1271
    const-string v1, "persist.sys.spoof.sync_seq"

    invoke-static {v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1273
    :try_start_0
    const-string v1, ".spoof_sync"

    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1274
    invoke-static {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1277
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

    .line 457
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_3

    .line 458
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadPifValueString()Ljava/lang/String;

    move-result-object v0

    .line 459
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 460
    const-string v1, "None (Stock)"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "Disabled"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 463
    :cond_0
    const-string v0, "persist.sys.spoof.patch"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 464
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    .line 467
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-nez v1, :cond_1

    .line 465
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Patch "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 Tap to import custom .json or .prop file"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 467
    :cond_1
    const-string v0, "Tap to import custom .json or .prop file"

    invoke-virtual {v2, v0}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 461
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    const-string v1, "Using stock device fingerprint \u2014 fetch above or tap to import .json/.prop"

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 471
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_4

    .line 472
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadKeyboxValueString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 474
    :cond_4
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    const-string v1, "None"

    if-eqz v0, :cond_6

    .line 475
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getConfiguredAppCount()I

    move-result v0

    .line 476
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-nez v0, :cond_5

    move-object v0, v1

    goto :goto_2

    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " apps configured"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v2, v0}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 478
    :cond_6
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_8

    .line 479
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 480
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-nez v0, :cond_7

    goto :goto_3

    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " saved"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-virtual {p0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    :cond_8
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

    .line 2513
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

    .line 2514
    :goto_0
    iput-boolean v5, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->crlChecked:Z

    .line 2516
    :try_start_0
    new-instance v5, Ljava/lang/String;

    array-length v6, p0

    const/16 v7, 0x1000

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, p0, v3, v6, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 2517
    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "AndroidAttestation"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 2518
    const-string p0, "Missing <Keybox> element"

    iput-object p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    return-object v1

    .line 2521
    :cond_1
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v5

    .line 2522
    invoke-virtual {v5}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v5

    .line 2523
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v5, v6}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object p0

    .line 2524
    invoke-interface {p0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v5

    invoke-interface {v5}, Lorg/w3c/dom/Element;->normalize()V

    .line 2526
    invoke-interface {p0, v0}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 2527
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v5

    if-nez v5, :cond_2

    .line 2528
    const-string p0, "No <Keybox> tag found"

    iput-object p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    return-object v1

    .line 2531
    :cond_2
    invoke-interface {v0, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Element;

    .line 2532
    const-string v5, "DeviceID"

    invoke-interface {v0, v5}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 2533
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    const-string v0, ""

    :goto_1
    iput-object v0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    .line 2535
    const-string v0, "Key"

    invoke-interface {p0, v0}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    move v5, v3

    .line 2536
    :goto_2
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "Certificate"

    if-ge v5, v6, :cond_5

    .line 2537
    :try_start_1
    invoke-interface {v0, v5}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    check-cast v6, Lorg/w3c/dom/Element;

    .line 2538
    const-string v8, "algorithm"

    invoke-interface {v6, v8}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2539
    const-string v9, "PrivateKey"

    invoke-interface {v6, v9}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v9

    .line 2540
    invoke-interface {v6, v7}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v6

    .line 2541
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

    .line 2542
    invoke-interface {v6}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6

    if-lez v6, :cond_4

    const-string v6, "ecdsa"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 2543
    iput-boolean v4, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->hasEcKey:Z

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 2547
    :cond_5
    invoke-interface {p0, v7}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object p0

    .line 2548
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 2549
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    move v6, v3

    .line 2552
    :goto_3
    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v7

    if-ge v6, v7, :cond_d

    .line 2553
    invoke-interface {p0, v6}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v7

    invoke-interface {v7}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 2554
    const-string v8, "-----BEGIN CERTIFICATE-----"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6

    goto/16 :goto_4

    .line 2555
    :cond_6
    new-instance v8, Ljava/io/ByteArrayInputStream;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 2556
    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-direct {v8, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 2555
    invoke-virtual {v0, v8}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v7

    check-cast v7, Ljava/security/cert/X509Certificate;

    .line 2557
    iget v8, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    add-int/2addr v8, v4

    iput v8, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    .line 2559
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getNotBefore()Ljava/util/Date;

    move-result-object v8

    .line 2560
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v9

    if-eqz v9, :cond_9

    if-eqz v2, :cond_7

    .line 2562
    invoke-virtual {v9, v2}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v10

    if-eqz v10, :cond_8

    :cond_7
    move-object v2, v9

    .line 2565
    :cond_8
    invoke-virtual {v5, v9}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v9

    if-eqz v9, :cond_9

    iput-boolean v4, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z

    :cond_9
    if-eqz v8, :cond_a

    .line 2567
    invoke-virtual {v5, v8}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v8

    if-eqz v8, :cond_a

    iput-boolean v4, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->notYetValid:Z

    :cond_a
    if-eqz p1, :cond_c

    .line 2569
    iget-boolean v8, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revoked:Z

    if-nez v8, :cond_c

    .line 2570
    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v7

    const/16 v8, 0x10

    .line 2571
    invoke-virtual {v7, v8}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 2572
    invoke-interface {p1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_b

    .line 2573
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    rem-int/lit8 v9, v9, 0x2

    if-ne v9, v4, :cond_b

    .line 2574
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

    .line 2577
    iput-boolean v4, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revoked:Z

    .line 2578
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

    .line 2584
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string p1, "yyyy-MM-dd"

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, p1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 2585
    const-string p1, "UTC"

    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 2586
    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    .line 2589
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

    .line 2590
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

    .line 2592
    iput-boolean v3, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->structureOk:Z

    .line 2593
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

.method private static vaultClearKeybox()Z
    .locals 5

    .line 2169
    const-string v0, "activity"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2171
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 2172
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2174
    :try_start_0
    const-string v4, "android.security.spoof.IKeyboxVault"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v4, 0x4

    .line 2175
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    const v4, 0x5f4b4256

    .line 2176
    invoke-interface {v0, v4, v2, v3, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_2

    .line 2182
    :catchall_0
    :cond_1
    :goto_0
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2183
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return v1

    .line 2177
    :cond_2
    :try_start_1
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 2178
    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    const/4 v1, 0x1

    goto :goto_0
.end method

.method private static vaultGetKeyboxInfo()Lorg/json/JSONObject;
    .locals 6

    .line 2117
    const-string v0, "activity"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2119
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 2120
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2122
    :try_start_0
    const-string v4, "android.security.spoof.IKeyboxVault"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v4, 0x5

    .line 2123
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    const v4, 0x5f4b4256

    const/4 v5, 0x0

    .line 2124
    invoke-interface {v0, v4, v2, v3, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 2132
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2133
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1

    .line 2125
    :cond_1
    :try_start_1
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 2126
    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-nez v0, :cond_2

    .line 2127
    invoke-virtual {v3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2128
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2132
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2133
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v4

    .line 2132
    :catchall_0
    :cond_2
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2133
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1
.end method

.method private static vaultSetKeybox(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5

    .line 2139
    const-string v0, "activity"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2141
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 2142
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2144
    :try_start_0
    const-string v4, "android.security.spoof.IKeyboxVault"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v4, 0x3

    .line 2145
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2146
    invoke-virtual {v2, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    goto :goto_0

    .line 2147
    :cond_1
    const-string p1, "custom"

    :goto_0
    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2148
    const-string p0, ""

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    move-object p2, p0

    :goto_1
    :try_start_1
    invoke-virtual {v2, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p3, :cond_3

    goto :goto_2

    :cond_3
    move-object p3, p0

    .line 2149
    :goto_2
    invoke-virtual {v2, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const p0, 0x5f4b4256

    const/4 p1, 0x0

    .line 2150
    invoke-interface {v0, p0, v2, v3, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p0, :cond_4

    .line 2162
    :catchall_0
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2163
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1

    .line 2151
    :cond_4
    :try_start_2
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 2152
    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result p0

    .line 2153
    invoke-virtual {v3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    if-nez p0, :cond_5

    if-eqz p1, :cond_5

    .line 2154
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5

    .line 2155
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2162
    :goto_3
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2163
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object p0

    .line 2157
    :cond_5
    :try_start_3
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 2158
    const-string p2, "vaultError"

    if-eqz p1, :cond_6

    goto :goto_4

    :cond_6
    const-string p1, "Invalid keybox XML"

    :goto_4
    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3
.end method

.method private static vaultTriggerFetch(Z)Lorg/json/JSONObject;
    .locals 5

    .line 2188
    const-string v0, "activity"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2190
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 2191
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2193
    :try_start_0
    const-string v4, "android.security.spoof.IKeyboxVault"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v4, 0x6

    .line 2194
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2195
    invoke-virtual {v2, p0}, Landroid/os/Parcel;->writeInt(I)V

    const p0, 0x5f4b4256

    const/4 v4, 0x0

    .line 2196
    invoke-interface {v0, p0, v2, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    .line 2204
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2205
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1

    .line 2197
    :cond_1
    :try_start_1
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 2198
    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result p0

    if-nez p0, :cond_2

    .line 2199
    invoke-virtual {v3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 2200
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2204
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2205
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v0

    .line 2204
    :catchall_0
    :cond_2
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2205
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1
.end method

.method private static vaultVerifyCurrent()Lorg/json/JSONObject;
    .locals 6

    .line 2211
    const-string v0, "activity"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2213
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 2214
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2216
    :try_start_0
    const-string v4, "android.security.spoof.IKeyboxVault"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v4, 0x7

    .line 2217
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    const v4, 0x5f4b4256

    const/4 v5, 0x0

    .line 2218
    invoke-interface {v0, v4, v2, v3, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 2226
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2227
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1

    .line 2219
    :cond_1
    :try_start_1
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 2220
    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-nez v0, :cond_2

    .line 2221
    invoke-virtual {v3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2222
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2226
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2227
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v4

    .line 2226
    :catchall_0
    :cond_2
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 2227
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object v1
.end method

.method private verifyKeyboxCrlAsync([BLjava/lang/String;)V
    .locals 7

    .line 2089
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2091
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    :cond_1
    move-object v5, v0

    .line 2092
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v4, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2093
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$48;

    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/settings/spoof/SpoofSettingsFragment$48;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;[BLandroid/os/Handler;Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2109
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private verifyKeyboxVaultCrlAsync(Ljava/lang/String;)V
    .locals 4

    .line 2233
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2235
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 2236
    :cond_1
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2237
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$49;

    invoke-direct {v3, p0, v1, v0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$49;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/os/Handler;Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2253
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private writeAppSpoofFile(Lorg/json/JSONObject;)V
    .locals 2

    .line 1283
    :try_start_0
    const-string v0, "app_spoof.json"

    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getSettingsDataFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 1284
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/app_spoof.json"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_2

    .line 1285
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    .line 1289
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p0, :cond_1

    .line 1290
    invoke-static {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1291
    :cond_1
    invoke-static {v0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    if-eqz p0, :cond_3

    .line 1286
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 1287
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static writeStringToFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 2800
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2801
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 2802
    :cond_0
    new-instance v0, Ljava/io/FileWriter;

    invoke-direct {v0, p0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2803
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2804
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    const/4 p1, 0x1

    const/4 v0, 0x0

    .line 2805
    invoke-virtual {p0, p1, v0}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-void

    :catchall_0
    move-exception p0

    .line 2802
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

.method synthetic lambda$applySelectedFetchedDevice$38$com-android-settings-spoof-SpoofSettingsFragment(Lorg/json/JSONObject;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 1586
    const-string v0, ""

    .line 0
    const-string v1, "Applied "

    .line 1586
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 1587
    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->setEnabled(Z)V

    :cond_0
    if-eqz p1, :cond_1

    const/4 p4, 0x2

    .line 1591
    :try_start_0
    invoke-virtual {p1, p4}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->savePifContent(Ljava/lang/String;)V

    .line 1592
    const-string p0, "ID"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1593
    const-string p4, "SECURITY_PATCH"

    invoke-virtual {p1, p4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 1594
    const-string v0, "MODEL"

    iget-object p2, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1595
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

    .line 1597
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

    .line 1600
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

.method synthetic lambda$applySelectedFetchedDevice$39$com-android-settings-spoof-SpoofSettingsFragment(ZLjava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/os/Handler;Landroid/content/Context;)V
    .locals 14

    .line 0
    move-object/from16 v0, p2

    move-object/from16 v3, p3

    .line 1509
    const-string v1, ""

    .line 0
    const-string v2, "Unable to query Canary build for "

    const-string v4, "Unable to read OTA metadata header for "

    const-string v5, "https://content-flashstation-pa.googleapis.com/v1/builds?product="

    .line 1512
    const-string v6, "DEVICE"

    const-string v7, "SECURITY_PATCH"

    const-string v8, "MODEL"

    const-string v9, "FINGERPRINT"

    const/4 v10, 0x0

    if-eqz p1, :cond_8

    if-eqz v0, :cond_8

    .line 1513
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

    .line 1517
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    .line 1520
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1521
    const-string v0, "flashstationBuild"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1523
    const-string v2, "previewMetadata"

    if-eqz v0, :cond_2

    .line 1524
    :try_start_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    :goto_0
    if-ltz v4, :cond_2

    .line 1525
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1527
    :cond_0
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v11, :cond_1

    .line 1528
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

    .line 1537
    const-string v0, "releaseCandidateName"

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1538
    const-string v4, "buildId"

    invoke-virtual {v5, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1539
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 1540
    const-string v5, "id"

    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_3
    invoke-static {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseCanaryPatchFromMetaId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1541
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 1545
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

    .line 1547
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1548
    invoke-virtual {v2, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1549
    iget-object v0, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    invoke-virtual {v2, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1550
    iget-object v0, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->codename:Ljava/lang/String;

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1551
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

    .line 1552
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1553
    invoke-virtual {v2, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1555
    :cond_4
    invoke-direct {p0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_3

    .line 1542
    :cond_5
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Incomplete Canary build metadata"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1535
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

    .line 1518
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

    .line 1557
    :cond_8
    iget-object v0, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->betaOtaUrl:Ljava/lang/String;

    const-string v1, "bytes=0-16383"

    invoke-static {v0, v1, v10}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 1558
    const-string v1, "post-build="

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1561
    const-string v1, "post-build"

    invoke-static {v0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->extractOtaField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1562
    const-string v2, "post-security-patch-level"

    invoke-static {v0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->extractOtaField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1563
    const-string v4, "pre-device"

    invoke-static {v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->extractOtaField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_b

    .line 1564
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b

    .line 1568
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1569
    invoke-virtual {v4, v9, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1570
    iget-object v1, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;->model:Ljava/lang/String;

    invoke-virtual {v4, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v2, :cond_9

    .line 1571
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    .line 1572
    invoke-virtual {v4, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_9
    if-eqz v0, :cond_a

    .line 1574
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    .line 1575
    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1577
    :cond_a
    invoke-direct {p0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_3
    move-object v2, v0

    move-object v5, v10

    goto :goto_5

    .line 1565
    :cond_b
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Missing post-build fingerprint in OTA metadata"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1559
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

    .line 1580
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

    .line 1585
    :goto_5
    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;

    move-object v1, p0

    move-object/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/settings/spoof/SpoofSettingsFragment$24;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lorg/json/JSONObject;Lcom/android/settings/spoof/SpoofSettingsFragment$FetchedPixelDevice;Landroid/content/Context;Ljava/lang/String;)V

    move-object/from16 p0, p4

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$fetchAlwaysStrongKeybox$44$com-android-settings-spoof-SpoofSettingsFragment(Lorg/json/JSONObject;Landroid/content/Context;)V
    .locals 18

    .line 0
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    .line 2272
    iget-object v3, v1, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchKeyboxPref:Landroidx/preference/Preference;

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    invoke-virtual {v3, v4}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 2273
    :cond_0
    invoke-direct {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 2274
    const-string v3, "result"

    const-string v5, "error"

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2275
    const-string v6, "offline"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto/16 :goto_5

    .line 2280
    :cond_1
    const-string v6, "name"

    const-string v7, "keybox"

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 2281
    const-string v7, "updatedAt"

    const-string v8, ""

    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2282
    const-string v9, "serverStatus"

    invoke-virtual {v0, v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2283
    const-string v10, "certs"

    const/4 v11, 0x0

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 2284
    const-string v12, "hasEc"

    invoke-virtual {v0, v12, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v12

    .line 2285
    const-string v13, "expiry"

    invoke-virtual {v0, v13, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 2286
    const-string v14, "crlChecked"

    invoke-virtual {v0, v14, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v14

    .line 2287
    const-string v15, "revoked"

    invoke-virtual {v0, v15, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    .line 2288
    const-string v15, "revokedDetail"

    invoke-virtual {v0, v15, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 2289
    const-string v4, "status"

    invoke-virtual {v0, v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2291
    new-instance v1, Ljava/lang/StringBuilder;

    move/from16 v16, v11

    const-string v11, "Keybox: "

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2292
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2293
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    move/from16 v17, v11

    const-string v11, ")"

    if-nez v17, :cond_2

    move/from16 v17, v12

    const-string v12, " ("

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    move/from16 v17, v12

    .line 2294
    :goto_0
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "\nMirror status: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2295
    :cond_3
    const-string v7, "\nCertificates: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " X.509 certs (ECDSA "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2296
    const-string v7, "OK"

    if-eqz v17, :cond_4

    move-object v9, v7

    goto :goto_1

    :cond_4
    const-string v9, "MISSING"

    :goto_1
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2297
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    const-string v9, "\nValid until: "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " (UTC)"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    if-eqz v14, :cond_7

    .line 2299
    const-string v9, "\nGoogle CRL: "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v16, :cond_6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "REVOKED \u2014 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_6
    const-string v9, "0 revoked (Clean)"

    :goto_2
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 2301
    :cond_7
    const-string v9, "\nGoogle CRL: Offline (local X.509 check only)"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2305
    :goto_3
    const-string v9, "rejected"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 2306
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v9, "Keybox Rejected ("

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2307
    invoke-virtual {v0, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2308
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    const-string v4, "\nError: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2309
    :cond_8
    const-string v0, "\n\nExisting keybox was preserved and NOT overwritten."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 2310
    :cond_9
    const-string v0, "up_to_date"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 2312
    const-string v0, "\n\nActive keybox already matches the latest verified mirror keybox."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "Keybox Up to Date & Valid"

    goto :goto_4

    .line 2315
    :cond_a
    const-string v0, "\n\nStored securely in SystemServer KeyboxVault (0600) and restarted GMS/Play Store."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "Keybox Updated & Verified"

    .line 2318
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 2320
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2321
    invoke-virtual {v2, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 2322
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 2323
    invoke-virtual {v0, v7, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 2324
    invoke-virtual {v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void

    .line 2326
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_c
    :goto_5
    move v1, v4

    .line 2276
    const-string v3, "Network or validation error"

    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2277
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Fetch keybox failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$fetchAlwaysStrongKeybox$45$com-android-settings-spoof-SpoofSettingsFragment(Landroid/os/Handler;Landroid/content/Context;)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    .line 2269
    invoke-static {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->vaultTriggerFetch(Z)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2271
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$7;

    invoke-direct {v1, p0, v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment$7;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lorg/json/JSONObject;Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 2333
    :cond_0
    invoke-direct {p0, p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->fetchAlwaysStrongKeyboxLegacy(Landroid/content/Context;Landroid/os/Handler;)V

    return-void
.end method

.method synthetic lambda$fetchAlwaysStrongKeyboxLegacy$46$com-android-settings-spoof-SpoofSettingsFragment(Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 11

    .line 0
    move-object/from16 v4, p5

    .line 2421
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchKeyboxPref:Landroidx/preference/Preference;

    const/4 v7, 0x1

    if-eqz v1, :cond_0

    .line 2422
    invoke-virtual {v1, v7}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 2425
    :cond_0
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v8

    if-nez p1, :cond_f

    if-eqz p2, :cond_f

    if-nez p3, :cond_1

    goto/16 :goto_5

    .line 2431
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Keybox: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2432
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2433
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, ")"

    if-nez v1, :cond_2

    const-string v1, " ("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p6

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2434
    :cond_2
    invoke-virtual/range {p7 .. p7}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\nMirror status: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p7

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2435
    :cond_3
    const-string v1, "\nCertificates: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " X.509 certs (ECDSA "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2436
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

    .line 2437
    iget-object v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 2438
    const-string v1, "\nValid until: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (UTC)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2440
    :cond_5
    iget-boolean v1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->crlChecked:Z

    if-eqz v1, :cond_7

    .line 2441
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

    .line 2443
    :cond_7
    const-string v1, "\nGoogle CRL: Offline (local X.509 check only)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2446
    :goto_2
    invoke-virtual {p2}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->isValidForUse()Z

    move-result v1

    const/4 v10, 0x0

    if-nez v1, :cond_a

    .line 2447
    iget-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8

    const-string p0, "\nError: "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2448
    :cond_8
    const-string p0, "\n\nExisting keybox was preserved and NOT overwritten."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_9

    .line 2450
    new-instance p0, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {p0, v8}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2451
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

    .line 2452
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2453
    invoke-virtual {p0, v9, v10}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2454
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void

    .line 2456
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

    .line 2462
    const-string v1, "persist.sys.spoof.keybox_cleared"

    const-string v2, "0"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 2463
    const-string v1, "persist.sys.spoof.keybox_name"

    invoke-static {v1, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2464
    const-string v1, "persist.sys.spoof.keybox_source"

    const-string v2, "auto"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2465
    const-string v1, "persist.sys.spoof.keybox_status"

    invoke-virtual {p2}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->statusCode()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2466
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v5, 0x3e8

    div-long/2addr v1, v5

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    const-string v1, "persist.sys.spoof.keybox_checked"

    invoke-static {v1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2467
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 2468
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 2470
    const-string p0, "\n\nActive keybox already matches the latest verified mirror keybox."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "Keybox Up to Date & Valid"

    goto :goto_4

    .line 2472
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

    .line 2473
    const-string p2, "Keybox Updated & Verified"

    goto :goto_3

    :cond_c
    const-string p2, "Failed Saving Keybox"

    :goto_3
    if-eqz p0, :cond_d

    .line 2475
    const-string p0, "\n\nSynced to TEESimulator-RS and restarted GMS/Play Store."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d
    move-object p0, p2

    :goto_4
    if-eqz v8, :cond_e

    .line 2480
    new-instance p2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {p2, v8}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2481
    invoke-virtual {p2, p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2482
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2483
    invoke-virtual {p0, v9, v10}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 2484
    invoke-virtual {p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    return-void

    .line 2486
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

    .line 2427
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

.method synthetic lambda$fetchAlwaysStrongKeyboxLegacy$47$com-android-settings-spoof-SpoofSettingsFragment(Landroid/os/Handler;Landroid/content/Context;)V
    .locals 19

    .line 2340
    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 2350
    :try_start_0
    const-string v0, "https://evoker.qzz.io/meta.json"

    const/16 v4, 0x2ee0

    invoke-static {v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetBytesSimple(Ljava/lang/String;I)[B

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2351
    array-length v4, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-lez v4, :cond_0

    .line 2353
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

    .line 2357
    :goto_0
    :try_start_2
    const-string v0, "https://evoker.qzz.io/status"

    const/16 v5, 0x2710

    invoke-static {v0, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetBytesSimple(Ljava/lang/String;I)[B

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2358
    array-length v5, v0

    if-lez v5, :cond_1

    .line 2359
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

    .line 2360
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

    .line 2362
    :try_start_3
    const-string v0, "persist.sys.spoof.keybox_srv_status"

    invoke-static {v0, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    move-object v5, v1

    .line 2367
    :goto_1
    const-string v0, "https://evoker.qzz.io/key"

    const/16 v6, 0x61a8

    invoke-static {v0, v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetBytesSimple(Ljava/lang/String;I)[B

    move-result-object v0

    if-eqz v0, :cond_c

    .line 2368
    array-length v6, v0

    if-nez v6, :cond_2

    goto/16 :goto_6

    .line 2371
    :cond_2
    new-instance v6, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v0, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v0, "\\s+"

    invoke-virtual {v6, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2372
    invoke-static {v0, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    if-eqz v0, :cond_b

    .line 2373
    array-length v6, v0

    const/16 v7, 0x64

    if-ge v6, v7, :cond_3

    goto/16 :goto_5

    .line 2376
    :cond_3
    invoke-static {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->sha256HexBytes([B)Ljava/lang/String;

    move-result-object v6

    if-eqz v4, :cond_7

    .line 2378
    const-string v7, "sha256_xml"

    invoke-virtual {v4, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 2379
    const-string v8, "filename"

    invoke-virtual {v4, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 2380
    :try_start_4
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v10, ".xml"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 2381
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x4

    invoke-virtual {v8, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 2383
    :cond_4
    const-string v9, "updated_at"

    invoke-virtual {v4, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 2384
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v9, 0xa

    if-lt v4, v9, :cond_5

    invoke-virtual {v1, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 2386
    :cond_5
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 2387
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

    .line 2393
    :try_start_5
    invoke-static {v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->fetchGoogleCrlMap(I)Ljava/util/Map;

    move-result-object v8

    .line 2394
    invoke-static {v0, v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->validateKeyboxXml([BLjava/util/Map;)Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

    move-result-object v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 2395
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 2396
    iget-object v9, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_8

    const-string v1, "evoker-keybox"

    goto :goto_4

    :cond_8
    iget-object v1, v8, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    .line 2399
    :cond_9
    :goto_4
    invoke-direct/range {p0 .. p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readCurrentKeyboxBytes()[B

    move-result-object v9

    if-eqz v9, :cond_a

    .line 2400
    array-length v10, v9

    if-lez v10, :cond_a

    .line 2401
    invoke-static {v9}, Lcom/android/settings/spoof/SpoofSettingsFragment;->sha256HexBytes([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    const/4 v3, 0x1

    .line 2404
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

    .line 2374
    :cond_b
    :goto_5
    :try_start_7
    const-string v7, "Decoded keybox payload is empty or corrupted."

    goto :goto_7

    .line 2369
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

    .line 2409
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

    .line 2420
    new-instance v9, Lcom/android/settings/spoof/SpoofSettingsFragment$14;

    move-object/from16 v10, p0

    move-object/from16 v14, p2

    invoke-direct/range {v9 .. v18}, Lcom/android/settings/spoof/SpoofSettingsFragment$14;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    move-object/from16 v1, p1

    invoke-virtual {v1, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$fetchLatestPixelBetaPif$34$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;Ljava/lang/String;Landroid/content/DialogInterface;I)V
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

    .line 1461
    invoke-direct/range {v0 .. v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showFetchedPixelDevicePicker(Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;ZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fetchLatestPixelBetaPif$35$com-android-settings-spoof-SpoofSettingsFragment(Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 4

    .line 1442
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1443
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setEnabled(Z)V

    :cond_0
    if-nez p1, :cond_6

    .line 1445
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 1449
    :cond_1
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    :cond_2
    if-eqz p4, :cond_5

    if-eqz p5, :cond_5

    .line 1452
    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    if-eqz p6, :cond_3

    .line 1454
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

    .line 1455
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

    .line 1456
    new-array p7, p7, [Ljava/lang/CharSequence;

    const/4 v0, 0x0

    aput-object p5, p7, v0

    aput-object p6, p7, v1

    .line 1457
    new-instance p5, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {p5, p1}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p6, "Select Release Channel"

    .line 1458
    invoke-virtual {p5, p6}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    move-object p5, p2

    move-object p2, p1

    move-object p1, p0

    new-instance p0, Lcom/android/settings/spoof/SpoofSettingsFragment$10;

    move-object p6, p4

    move-object p4, p8

    invoke-direct/range {p0 .. p6}, Lcom/android/settings/spoof/SpoofSettingsFragment$10;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;Ljava/lang/String;)V

    .line 1459
    invoke-virtual {v0, p7, p0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 1463
    invoke-virtual {p0, p1, p2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1464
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

    .line 1466
    invoke-direct/range {p0 .. p6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showFetchedPixelDevicePicker(Landroid/content/Context;Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;ZLjava/lang/String;)V

    return-void

    :cond_6
    :goto_2
    move-object p2, p3

    if-eqz p1, :cond_7

    goto :goto_3

    .line 1446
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

.method synthetic lambda$fetchLatestPixelBetaPif$36$com-android-settings-spoof-SpoofSettingsFragment(Landroid/os/Handler;Landroid/content/Context;)V
    .locals 19

    .line 1324
    const-string v0, ""

    .line 1325
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 1333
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

    .line 1336
    :try_start_1
    const-string v7, "/about/versions/(\\d+)"

    invoke-static {v7}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    move v7, v5

    .line 1338
    :catchall_0
    :cond_0
    :goto_0
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v8, :cond_1

    .line 1340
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

    .line 1347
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

    .line 1349
    :goto_3
    const-string v10, "/qpr"

    const-string v11, "/download-ota.md.txt"

    const-string v12, "https://developer.android.com/about/versions/"

    if-lt v9, v6, :cond_3

    .line 1350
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

    .line 1352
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

    .line 1353
    :goto_4
    const-string v11, "/download-ota"

    if-lt v9, v6, :cond_4

    .line 1354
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

    .line 1356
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

    .line 1359
    :cond_5
    :try_start_6
    const-string v3, "https://dl\\.google\\.com/developers/android/[^\\s\"\'<>()]+/([a-z0-9_]+)_beta-ota-([a-z0-9.]+)-[0-9a-f]+\\.zip"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 1360
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 1362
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

    .line 1363
    invoke-static {v9, v1, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->httpGetText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_e

    .line 1364
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_6

    goto/16 :goto_9

    .line 1366
    :cond_6
    const-string v10, "\\r?\\n"

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1367
    array-length v10, v9

    move v11, v5

    :goto_6
    if-ge v11, v10, :cond_d

    aget-object v12, v9, v11

    .line 1368
    invoke-virtual {v3, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    .line 1369
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    move-result v14

    if-eqz v14, :cond_b

    .line 1370
    invoke-virtual {v13, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    .line 1371
    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v16, v6

    const/4 v6, 0x2

    .line 1372
    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    .line 1373
    invoke-interface {v7, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_c

    .line 1375
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v1, "|"

    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1376
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v5, "\\|"

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1377
    array-length v5, v1

    if-lt v5, v6, :cond_7

    .line 1378
    aget-object v1, v1, v16

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1379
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

    .line 1384
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 1385
    :cond_8
    invoke-static {v15}, Lcom/android/settings/spoof/SpoofSettingsFragment;->codenameToFriendlyModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_9
    if-nez v8, :cond_a

    if-eqz v13, :cond_a

    .line 1388
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v13, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    move-object v8, v5

    .line 1390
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

    .line 1394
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

    .line 1398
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

    .line 1400
    :try_start_b
    const-string v2, "AIza[0-9A-Za-z_-]{35}"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 1401
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 1402
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    .line 1403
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

    .line 1404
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

    .line 1408
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15

    .line 1409
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1410
    const-string v1, "flashstationBuild"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 1412
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_d
    if-ltz v3, :cond_15

    .line 1413
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_13

    :cond_12
    const/4 v10, 0x0

    goto :goto_e

    .line 1415
    :cond_13
    const-string v7, "previewMetadata"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_12

    .line 1416
    const-string v9, "canary"

    const/4 v10, 0x0

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_14

    .line 1417
    const-string v1, "releaseCandidateName"

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 1418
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

    .line 1427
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

    .line 1428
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

    .line 1431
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

    .line 1441
    :goto_16
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$23;

    move-object/from16 v2, p0

    move-object/from16 v10, p1

    move-object/from16 v5, p2

    invoke-direct/range {v1 .. v10}, Lcom/android/settings/spoof/SpoofSettingsFragment$23;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V

    invoke-virtual {v10, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$onCreate$0$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 218
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 219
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

    .line 220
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

    .line 222
    const-string p1, "persist.sys.spoof.pif_gms"

    const-string p2, ""

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 223
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    :cond_2
    const-string p1, "persist.sys.spoof.pif_vending"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 226
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    :cond_3
    const-string p1, "persist.sys.spoof.photos"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 229
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    :cond_4
    iget-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz p1, :cond_5

    const-string p1, "persist.sys.spoof.disable_secure_window"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 232
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    :cond_5
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 236
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 237
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$1$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 247
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 248
    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    const-string p2, "persist.sys.spoof.pif_gms"

    invoke-static {p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$10$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 334
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 335
    const-string p3, "true"

    goto :goto_0

    :cond_0
    const-string p3, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.auto_keybox"

    invoke-static {v0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x0

    if-eqz p2, :cond_1

    .line 337
    const-string p2, "persist.sys.spoof.keybox_cleared"

    const-string v0, "0"

    invoke-static {p2, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    const-string v0, "persist.sys.spoof.keybox_check_req"

    invoke-static {v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 340
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 341
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$51;

    invoke-direct {v1, p0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment$51;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/os/Handler;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 346
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 347
    const-string p0, "Auto-fetch keybox: Enabled (Boot & daily check)"

    invoke-static {p1, p0, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 349
    :cond_1
    const-string p0, "Auto-fetch keybox: Disabled"

    invoke-static {p1, p0, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$11$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 358
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->fetchAlwaysStrongKeybox()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$12$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 0
    const/16 p1, 0x3ea

    .line 366
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->launchFilePicker(I)V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$13$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 374
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->removeKeyboxFile()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$14$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 383
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 384
    const-string p3, "true"

    goto :goto_0

    :cond_0
    const-string p3, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.tee_all_apps"

    invoke-static {v0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    if-eqz p2, :cond_1

    .line 386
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

.method synthetic lambda$onCreate$15$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 395
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showAppManagerDialog()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$16$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 403
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$17$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;)Z
    .locals 0

    .line 412
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 413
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

    .line 258
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 259
    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    const-string p2, "persist.sys.spoof.pif_vending"

    invoke-static {p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$5$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 295
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->fetchLatestPixelBetaPif()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$6$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 0
    const/16 p1, 0x3e9

    .line 303
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->launchFilePicker(I)V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$7$com-android-settings-spoof-SpoofSettingsFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 311
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->clearCustomPifProfile()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$8$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 320
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 321
    const-string p3, "true"

    goto :goto_0

    :cond_0
    const-string p3, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.spoof_sdk"

    invoke-static {v0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->triggerTeesimSync()V

    .line 323
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    if-eqz p2, :cond_1

    .line 324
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

.method synthetic lambda$onCreate$9$com-android-settings-spoof-SpoofSettingsFragment(Landroid/os/Handler;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 342
    invoke-static {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->vaultTriggerFetch(Z)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 344
    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$50;

    invoke-direct {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$50;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$showAppManagerDialog$21$com-android-settings-spoof-SpoofSettingsFragment(Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 1041
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    .line 1042
    new-instance p4, Lcom/android/settings/spoof/SpoofSettingsFragment$47;

    invoke-direct {p4, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment$47;-><init>(Landroid/widget/BaseAdapter;)V

    invoke-direct {p0, p1, p2, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showProfileChooserDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/util/List;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showAppManagerDialog$22$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1051
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 1052
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    return-void
.end method

.method synthetic lambda$showCustomProfileActionsDialog$30$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    if-nez p4, :cond_0

    .line 1156
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void

    :cond_0
    const/4 p3, 0x1

    if-ne p4, p3, :cond_1

    .line 1158
    iget-object p3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-direct {p0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->deleteCustomProfile(Ljava/lang/String;)V

    .line 1159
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

    .line 1160
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    return-void

    :cond_1
    const/4 p1, 0x2

    if-ne p4, p1, :cond_2

    const/4 p1, 0x0

    .line 1162
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    :cond_2
    return-void
.end method

.method synthetic lambda$showCustomProfileActionsDialog$31$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1166
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    return-void
.end method

.method synthetic lambda$showCustomProfilesManagerDialog$27$com-android-settings-spoof-SpoofSettingsFragment()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1124
    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method

.method synthetic lambda$showCustomProfilesManagerDialog$28$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    .line 1130
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfileActionsDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method

.method synthetic lambda$showEditCustomProfileDialog$32$com-android-settings-spoof-SpoofSettingsFragment(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V
    .locals 9

    .line 0
    move-object/from16 v0, p7

    move-object/from16 v1, p8

    .line 1191
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1192
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1193
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1194
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1195
    invoke-virtual {p5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 1196
    invoke-virtual {p6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 1198
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    move-object v3, v5

    goto :goto_0

    :cond_0
    move-object v3, p1

    .line 1199
    :goto_0
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 1200
    const-string p0, "Model or profile name cannot be empty"

    invoke-static {v0, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 1204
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

    .line 1205
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    invoke-direct/range {v1 .. v8}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1206
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveCustomProfile(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1207
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Saved profile: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1208
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    return-void
.end method

.method synthetic lambda$showEditCustomProfileDialog$33$com-android-settings-spoof-SpoofSettingsFragment(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1211
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    return-void
.end method

.method synthetic lambda$showFetchedPixelDevicePicker$37$com-android-settings-spoof-SpoofSettingsFragment(Ljava/util/List;Landroid/content/Context;Landroid/os/Handler;ZLjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    if-ltz p7, :cond_0

    .line 1489
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p6

    if-ge p7, p6, :cond_0

    .line 1490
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

.method synthetic lambda$showProfileChooserDialog$23$com-android-settings-spoof-SpoofSettingsFragment(Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V
    .locals 3

    .line 1068
    const-string v0, "none"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1069
    iget-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1070
    const-string p0, "Default (No Spoof)"

    iput-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    return-void

    .line 1071
    :cond_0
    const-string v0, "pif"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1072
    iget-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1073
    const-string p0, "Play Integrity (Active PIF)"

    iput-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    return-void

    .line 1075
    :cond_1
    iget-object v0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    const-string v1, "preset"

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    const/4 p0, 0x1

    .line 1076
    aget-object p0, p3, p0

    iput-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$showProfileChooserDialog$24$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 3

    .line 1085
    iget-object v0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    const-string v1, "custom"

    iget-object v2, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1086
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

.method synthetic lambda$showProfileChooserDialog$25$com-android-settings-spoof-SpoofSettingsFragment()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1092
    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method

.method synthetic lambda$verifyKeyboxCrlAsync$40$com-android-settings-spoof-SpoofSettingsFragment(Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 2100
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 2101
    iget-boolean p0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revoked:Z

    const/4 v0, 0x1

    const-string v1, "WARNING: "

    const-string v2, ")"

    if-eqz p0, :cond_0

    .line 2102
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

    .line 2103
    :cond_0
    iget-boolean p0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z

    if-eqz p0, :cond_1

    .line 2104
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

    .line 2105
    :cond_1
    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->isValidForUse()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 2106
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

.method synthetic lambda$verifyKeyboxCrlAsync$41$com-android-settings-spoof-SpoofSettingsFragment([BLandroid/os/Handler;Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 0
    const/16 v0, 0x2ee0

    .line 2094
    invoke-static {v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->fetchGoogleCrlMap(I)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2096
    :cond_0
    invoke-static {p1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->validateKeyboxXml([BLjava/util/Map;)Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;

    move-result-object p1

    .line 2097
    const-string v0, "persist.sys.spoof.keybox_status"

    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->statusCode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2098
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "persist.sys.spoof.keybox_checked"

    invoke-static {v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 2099
    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$0;

    invoke-direct {v0, p0, p1, p3, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment$0;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$verifyKeyboxVaultCrlAsync$42$com-android-settings-spoof-SpoofSettingsFragment(Lorg/json/JSONObject;Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    .line 2241
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 2242
    const-string p0, "revoked"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    .line 2243
    const-string v1, "status"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2244
    const-string v3, "expiry"

    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 2245
    const-string v4, "WARNING: "

    const-string v5, ")"

    if-eqz p0, :cond_0

    .line 2246
    const-string p0, "revokedDetail"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " is REVOKED in Google CRL ("

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2247
    :cond_0
    const-string p0, "expired"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 2248
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " expired ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2249
    :cond_1
    const-string p0, "valid"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 2250
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " verified VALID (Google CRL: 0 revoked, exp "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    return-void
.end method

.method synthetic lambda$verifyKeyboxVaultCrlAsync$43$com-android-settings-spoof-SpoofSettingsFragment(Landroid/os/Handler;Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 2238
    invoke-static {}, Lcom/android/settings/spoof/SpoofSettingsFragment;->vaultVerifyCurrent()Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2240
    :cond_0
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$9;

    invoke-direct {v1, p0, v0, p2, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment$9;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lorg/json/JSONObject;Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1709
    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_9

    if-eqz p3, :cond_9

    .line 1710
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 1714
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 1715
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    if-nez p3, :cond_1

    goto :goto_2

    :cond_1
    const/4 v0, 0x1

    .line 1719
    :try_start_0
    invoke-direct {p0, p3, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readUriToString(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    if-eqz p2, :cond_8

    .line 1720
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 1725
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

    .line 1733
    :cond_5
    invoke-direct {p0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->savePifContent(Ljava/lang/String;)V

    return-void

    :cond_6
    :goto_0
    if-eqz v1, :cond_7

    .line 1728
    invoke-direct {p0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveKeyboxContent(Ljava/lang/String;)V

    return-void

    .line 1730
    :cond_7
    const-string p0, "File does not contain valid Keybox XML"

    invoke-static {p3, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1721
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

    .line 1737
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

    .line 203
    invoke-super {p0, p1}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 205
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 208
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

    .line 210
    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->addPreferencesFromResource(I)V

    .line 214
    :cond_1
    const-string v0, "persist.sys.spoof.master"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 216
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 217
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$28;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$28;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 243
    :cond_2
    const-string v0, "persist.sys.spoof.pif_gms"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_3

    .line 245
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 246
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$36;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$36;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 254
    :cond_3
    const-string v0, "persist.sys.spoof.pif_vending"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_4

    .line 256
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 257
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$37;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$37;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 265
    :cond_4
    const-string v0, "persist.sys.spoof.photos"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_5

    .line 267
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 268
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$38;

    invoke-direct {v1, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$38;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 280
    :cond_5
    const-string v0, "persist.sys.spoof.disable_secure_window"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_6

    .line 282
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 283
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$39;

    invoke-direct {v1, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$39;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 292
    :cond_6
    const-string v0, "fetch_pif_profile"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchPifPref:Landroidx/preference/Preference;

    if-eqz v0, :cond_7

    .line 294
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$40;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$40;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 300
    :cond_7
    const-string v0, "select_pif_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_8

    .line 302
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$41;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$41;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 308
    :cond_8
    const-string v0, "clear_pif_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 310
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$42;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$42;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 316
    :cond_9
    const-string v0, "persist.sys.spoof.spoof_sdk"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSpoofSdkPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_a

    .line 318
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 319
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSpoofSdkPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$43;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$43;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 330
    :cond_a
    const-string v0, "persist.sys.spoof.auto_keybox"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mAutoKeyboxPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_b

    .line 332
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 333
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mAutoKeyboxPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$44;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$44;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 355
    :cond_b
    const-string v0, "fetch_keybox"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mFetchKeyboxPref:Landroidx/preference/Preference;

    if-eqz v0, :cond_c

    .line 357
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$29;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$29;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 363
    :cond_c
    const-string v0, "select_keybox_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_d

    .line 365
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$30;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$30;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 371
    :cond_d
    const-string v0, "clear_keybox_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 373
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$31;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$31;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 379
    :cond_e
    const-string v0, "persist.sys.spoof.tee_all_apps"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mTeeAllAppsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_f

    .line 381
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 382
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mTeeAllAppsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$32;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$32;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 392
    :cond_f
    const-string v0, "manage_app_spoof"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_10

    .line 394
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$33;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$33;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 400
    :cond_10
    const-string v0, "manage_custom_profiles"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_11

    .line 402
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$34;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$34;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 409
    :cond_11
    const-string v0, "kill_spoofed_apps"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 411
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$35;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$35;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 418
    :cond_12
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->syncPreferenceStates()V

    .line 419
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 451
    invoke-super {p0}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onResume()V

    .line 452
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->syncPreferenceStates()V

    .line 453
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    return-void
.end method
