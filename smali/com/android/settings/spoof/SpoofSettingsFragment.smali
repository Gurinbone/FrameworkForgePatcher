.class public Lcom/android/settings/spoof/SpoofSettingsFragment;
.super Lcom/android/settings/MiuiSettingsPreferenceFragment;
.source "SpoofSettingsFragment.java"

# interfaces
.implements Lcom/android/settings/core/OnActivityResultListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;,
        Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;
    }
.end annotation


# static fields
.field private static final DEFAULT_FP:Ljava/lang/String; = "google/bluejay_beta/bluejay:CANARY/ZP11.261016.008/16754936:user/release-keys"

.field private static final DEFAULT_MANUF:Ljava/lang/String; = "Google"

.field private static final DEFAULT_MODEL:Ljava/lang/String; = "Pixel 6a"

.field private static final DEFAULT_PATCH:Ljava/lang/String; = "2026-11-05"

.field private static final DEFAULT_SDK:Ljava/lang/String; = "32"

.field private static final KEYBOX_TMP_PATH:Ljava/lang/String; = "/data/local/tmp/keybox.xml"

.field private static final KEYBOX_XML_PATH:Ljava/lang/String; = "/data/system/keybox.xml"

.field private static final PIF_JSON_PATH:Ljava/lang/String; = "/data/system/pif.json"

.field private static final PIF_TMP_PATH:Ljava/lang/String; = "/data/local/tmp/pif.json"

.field private static final PRESETS:[[Ljava/lang/String;

.field private static final PROP_APP_PREFIX:Ljava/lang/String; = "persist.sys.spoof.app."

.field private static final PROP_DISABLE_SECURE_WINDOW:Ljava/lang/String; = "persist.sys.spoof.disable_secure_window"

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

.field private static final PROP_SPOOF_TAGS:Ljava/lang/String; = "persist.sys.spoof.tags"

.field private static final PROP_SPOOF_TYPE:Ljava/lang/String; = "persist.sys.spoof.type"

.field private static final REQ_PICK_KEYBOX:I = 0x3ea

.field private static final REQ_PICK_PIF:I = 0x3e9

.field private static final SETTINGS_GLOBAL_APPS_KEY:Ljava/lang/String; = "sys_spoof_apps_json"

.field private static final SETTINGS_GLOBAL_CUSTOM_PROFILES_KEY:Ljava/lang/String; = "sys_spoof_custom_profiles_json"


# instance fields
.field private mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

.field private mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;


# direct methods
.method public static synthetic $r8$lambda$-HUVEAmvyTz6OTupsczOp3YaYok(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showProfileChooserDialog$18(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3N5w_E1JvhfbvLUSyvQJY50S8d8(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfileActionsDialog$24(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4VvuZGHvvZxkbPazvhG7MKA0kyc(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfileActionsDialog$25(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4awdM0DGd0Qs0MtAP4anEz4Gis4(Lcom/android/settings/spoof/SpoofSettingsFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfilesManagerDialog$21()V

    return-void
.end method

.method public static synthetic $r8$lambda$Be93v-q_g0h9ARAlbD1lbxzDBzw(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$1(Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$CPRuY5M0WbeUOw3lsWYKOCjxnoA(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showAppManagerDialog$15(Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$K9QI1hqbJSRP9xQ37jwsZhd_8RU(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$5(Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$NBBSxvU0IrYken4JeD8E4O4MApU(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$2(Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$UAsqG30tGNKDBqbONClr-Zh29G0(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$8(Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Xazfzv7_dNXpXMGTPxY4uw9nwTY(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$0(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$XxvmSbsPK5UidQoEglgTGXYbulA(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfilesManagerDialog$22(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method

.method public static synthetic $r8$lambda$c8oXybo-3LJZCFr_fJqx-xvR0UA(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p10}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showEditCustomProfileDialog$26(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$iZD2PUU9m-8i60f47e0K2MCgDBk(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$10(Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$mIVeNv8JqNnnz1cZn1InMiZwdqs(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showEditCustomProfileDialog$27(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$puR4VQ52iyX1CJKSAox3EclKqYk(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$7(Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$qUAnO9LvgjdBnLicRiqOlRuAgZQ(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$9(Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$sQKcEmn8zpANxx7lt0qXTIyQ1ME(Lcom/android/settings/spoof/SpoofSettingsFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showProfileChooserDialog$19()V

    return-void
.end method

.method public static synthetic $r8$lambda$snMGghGEMX85-nYi0jsy1fUoafM(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$11(Landroid/content/Context;Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$tF31ceYJ3eHimg2zpvLbOhssEwE(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showProfileChooserDialog$17(Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tRP-USA6O28GeW1xtdlieK-xFEM(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showAppManagerDialog$16(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ybOtovcznsLvu0rsXpaBlIEBQy0(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$6(Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 120
    const/16 v0, 0x8

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "none"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "Default (No Spoof)"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "pif"

    aput-object v3, v2, v4

    const-string v3, "Play Integrity (Pixel 6a)"

    aput-object v3, v2, v5

    aput-object v2, v0, v5

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "rog8"

    aput-object v3, v2, v4

    const-string v3, "ASUS ROG Phone 8 Pro (120 FPS)"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "mi14pro"

    aput-object v3, v2, v4

    const-string v3, "Xiaomi 14 Pro (120 FPS)"

    aput-object v3, v2, v5

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "s24u"

    aput-object v3, v2, v4

    const-string v3, "Samsung Galaxy S24 Ultra (Max Graphics)"

    aput-object v3, v2, v5

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "xperia1v"

    aput-object v3, v2, v4

    const-string v3, "Sony Xperia 1 V (120 FPS)"

    aput-object v3, v2, v5

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "op12"

    aput-object v3, v2, v4

    const-string v3, "OnePlus 12 (High Frame Rate)"

    aput-object v3, v2, v5

    const/4 v3, 0x6

    aput-object v2, v0, v3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "bs5"

    aput-object v2, v1, v4

    const-string v2, "Black Shark 5 Pro (Gaming Mode)"

    aput-object v2, v1, v5

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sput-object v0, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/android/settings/MiuiSettingsPreferenceFragment;-><init>()V

    return-void
.end method

.method private clearCustomPifProfile()V
    .locals 3

    .line 420
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 421
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/pif.json"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 422
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/pif.json"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 424
    const-string v1, "persist.sys.spoof.fingerprint"

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    const-string v1, "persist.sys.spoof.model"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    const-string v1, "persist.sys.spoof.brand"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 427
    const-string v1, "persist.sys.spoof.manuf"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    const-string v1, "persist.sys.spoof.device"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    const-string v1, "persist.sys.spoof.product"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    const-string v1, "persist.sys.spoof.patch"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    const-string v1, "persist.sys.spoof.sdk"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    const-string v1, "persist.sys.spoof.release"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    const-string v1, "persist.sys.spoof.id"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    const-string v1, "persist.sys.spoof.incremental"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    const-string v1, "persist.sys.spoof.type"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    const-string v1, "persist.sys.spoof.tags"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 439
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 440
    const-string v1, "Reverted to default Pixel 6a profile"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 441
    return-void
.end method

.method private createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 2

    .line 1017
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1018
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1019
    const/4 p3, 0x2

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, p3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1020
    const p3, -0x777778

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1021
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float p3, p3, v1

    float-to-int p3, p3

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1022
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1024
    new-instance p3, Landroid/widget/EditText;

    invoke-direct {p3, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1025
    invoke-virtual {p3, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1026
    const/4 p1, 0x1

    invoke-virtual {p3, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1027
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1028
    return-object p3
.end method

.method private deleteCustomProfile(Ljava/lang/String;)V
    .locals 8

    .line 550
    const-string v0, "sys_spoof_apps_json"

    const-string v1, "sys_spoof_custom_profiles_json"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 551
    if-eqz v2, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 553
    :cond_0
    :try_start_0
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 554
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 555
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 556
    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 557
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v1, v4}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 561
    :cond_1
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 562
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 563
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 564
    nop

    .line 565
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    .line 566
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 567
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 568
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 569
    if-eqz v5, :cond_2

    const-string v6, "profile_id"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 570
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 571
    const/4 v4, 0x1

    .line 573
    :cond_2
    goto :goto_0

    .line 574
    :cond_3
    if-eqz v4, :cond_4

    .line 575
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 578
    :cond_4
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 579
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 580
    :catchall_0
    move-exception p1

    :goto_1
    nop

    .line 581
    return-void

    .line 551
    :cond_5
    :goto_2
    return-void
.end method

.method private enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 20

    .line 1098
    move-object/from16 v1, p1

    const-string v0, "INCREMENTAL"

    const-string v2, "ID"

    const-string v3, "RELEASE"

    const-string v4, "MANUFACTURER"

    const-string v5, "/"

    const-string v6, ""

    const-string v7, "MODEL"

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1100
    :cond_0
    :try_start_0
    const-string v8, "FINGERPRINT"

    invoke-virtual {v1, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1101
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

    .line 1102
    :try_start_1
    const-string v9, ":"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 1103
    array-length v9, v8

    const/16 v17, 0x0

    const/4 v15, 0x3

    if-lt v9, v15, :cond_11

    .line 1104
    aget-object v9, v8, v17

    invoke-virtual {v9, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1105
    aget-object v15, v8, v16

    invoke-virtual {v15, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 1106
    move-object/from16 v18, v8

    const/16 v19, 0x2

    aget-object v8, v18, v19

    invoke-virtual {v8, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1107
    array-length v8, v9

    move-object/from16 v18, v9

    const/4 v9, 0x3

    if-lt v8, v9, :cond_6

    .line 1108
    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    :cond_1
    aget-object v8, v18, v17

    invoke-virtual {v1, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1109
    :cond_2
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    :cond_3
    aget-object v8, v18, v16

    invoke-virtual {v1, v11, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1110
    :cond_4
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    :cond_5
    aget-object v8, v18, v19

    invoke-virtual {v1, v12, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1112
    :cond_6
    array-length v8, v15

    const/4 v9, 0x3

    if-lt v8, v9, :cond_c

    .line 1113
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_8

    :cond_7
    aget-object v8, v15, v17

    invoke-virtual {v1, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1114
    :cond_8
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a

    :cond_9
    aget-object v3, v15, v16

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1115
    :cond_a
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_c

    :cond_b
    aget-object v2, v15, v19

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1117
    :cond_c
    array-length v0, v5

    const/4 v2, 0x2

    if-lt v0, v2, :cond_11

    .line 1118
    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_d
    aget-object v0, v5, v17

    invoke-virtual {v1, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1119
    :cond_e
    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_f
    aget-object v0, v5, v16

    invoke-virtual {v1, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1101
    :cond_10
    const/16 v17, 0x0

    .line 1124
    :cond_11
    :goto_0
    invoke-virtual {v1, v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1125
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    .line 1126
    invoke-virtual {v1, v11, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1127
    const-string v2, "_beta"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x5

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 1128
    :cond_12
    nop

    .line 1131
    :cond_13
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "32"

    const-string v5, "DEVICE_INITIAL_SDK_INT"

    if-nez v2, :cond_2c

    .line 1132
    :try_start_2
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v8, "lynx"

    const-string v9, "cheetah"

    const-string v11, "panther"

    const-string v12, "bluejay"

    if-eqz v2, :cond_14

    :try_start_3
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 1133
    :cond_14
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v2, "Pixel 6a"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_2

    .line 1134
    :cond_15
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v2, "Pixel 7"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_2

    .line 1135
    :cond_16
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const-string v2, "Pixel 7 Pro"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_2

    .line 1136
    :cond_17
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    const-string v2, "Pixel 7a"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_2

    .line 1137
    :cond_18
    const-string v2, "felix"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const-string v2, "Pixel Fold"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_2

    .line 1138
    :cond_19
    const-string v2, "tangorpro"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string v2, "Pixel Tablet"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1139
    :cond_1a
    const-string v2, "shiba"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const-string v2, "Pixel 8"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1140
    :cond_1b
    const-string v2, "husky"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    const-string v2, "Pixel 8 Pro"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1141
    :cond_1c
    const-string v2, "akita"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    const-string v2, "Pixel 8a"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1142
    :cond_1d
    const-string v2, "tokay"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const-string v2, "Pixel 9"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1143
    :cond_1e
    const-string v2, "caiman"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const-string v2, "Pixel 9 Pro"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1144
    :cond_1f
    const-string v2, "komodo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    const-string v2, "Pixel 9 Pro XL"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 1145
    :cond_20
    const-string v2, "comet"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    const-string v2, "Pixel 9 Pro Fold"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1147
    :cond_21
    :goto_2
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 1148
    :cond_22
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-virtual {v1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_7

    .line 1149
    :cond_23
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2b

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2b

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2b

    const-string v2, "felix"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2b

    const-string v2, "tangorpro"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    goto/16 :goto_6

    .line 1150
    :cond_24
    const-string v2, "shiba"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, "husky"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, "akita"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, "tokay"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, "caiman"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, "komodo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, "comet"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    goto :goto_5

    .line 1151
    :cond_25
    const-string v2, "tegu"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    const-string v2, "stallion"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    goto :goto_4

    .line 1152
    :cond_26
    const-string v2, "frankel"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    const-string v2, "blazer"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    const-string v2, "mustang"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    const-string v2, "rango"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_3

    .line 1153
    :cond_27
    invoke-virtual {v1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1152
    :cond_28
    :goto_3
    const-string v0, "36"

    invoke-virtual {v1, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1151
    :cond_29
    :goto_4
    const-string v0, "35"

    invoke-virtual {v1, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1150
    :cond_2a
    :goto_5
    const-string v0, "34"

    invoke-virtual {v1, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1149
    :cond_2b
    :goto_6
    const-string v0, "33"

    invoke-virtual {v1, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_7

    .line 1156
    :cond_2c
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 1157
    :cond_2d
    invoke-virtual {v1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1161
    :cond_2e
    :goto_7
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 1162
    :cond_2f
    const-string v0, "Google"

    invoke-virtual {v1, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1163
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v5, 0x1

    if-le v3, v5, :cond_30

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1165
    :cond_31
    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 1166
    :cond_32
    const-string v0, "user"

    invoke-virtual {v1, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1168
    :cond_33
    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_35

    .line 1169
    :cond_34
    const-string v0, "release-keys"

    invoke-virtual {v1, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_8

    .line 1171
    :catchall_0
    move-exception v0

    :cond_35
    :goto_8
    nop

    .line 1172
    return-object v1
.end method

.method private getConfiguredAppCount()I
    .locals 3

    .line 352
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 353
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 355
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "sys_spoof_apps_json"

    invoke-static {v0, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 356
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 357
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 358
    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 360
    :catchall_0
    move-exception v0

    :cond_1
    nop

    .line 361
    return v1
.end method

.method private getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;
    .locals 5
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

    .line 627
    const-string v0, "Default (No Spoof)"

    if-nez p1, :cond_0

    return-object v0

    .line 628
    :cond_0
    const-string v1, "mode"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 629
    const-string v3, "pif"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 630
    const-string p1, "Play Integrity (Pixel 6a)"

    return-object p1

    .line 632
    :cond_1
    const-string v3, "preset"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 633
    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 634
    sget-object p2, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    array-length v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p2, v2

    .line 635
    aget-object v4, v3, v1

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 p1, 0x1

    aget-object p1, v3, p1

    return-object p1

    .line 634
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 637
    :cond_3
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 639
    :cond_4
    const-string v3, "custom"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 640
    const-string v0, "profile_id"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 641
    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "Custom: "

    if-eqz v1, :cond_5

    .line 642
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 644
    :cond_5
    const-string p2, "name"

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 645
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 646
    :cond_6
    const-string p2, "MODEL"

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 647
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_7

    const-string p1, "Custom Device"

    goto :goto_1

    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    return-object p1

    .line 649
    :cond_8
    return-object v0
.end method

.method static synthetic lambda$loadCustomProfiles$12(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)I
    .locals 0

    .line 528
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private synthetic lambda$onCreate$0(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 3

    .line 172
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 173
    const-string p3, "true"

    if-eqz p2, :cond_0

    move-object v0, p3

    goto :goto_0

    :cond_0
    const-string v0, "false"

    :goto_0
    const-string v1, "persist.sys.spoof.master"

    invoke-static {v1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    if-eqz p2, :cond_1

    const-string v0, "Enabled"

    goto :goto_1

    :cond_1
    const-string v0, "Disabled"

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Master spoof switch: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 175
    if-eqz p2, :cond_5

    .line 176
    const-string p1, "persist.sys.spoof.pif_gms"

    const-string p2, ""

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 177
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    :cond_2
    const-string p1, "persist.sys.spoof.pif_vending"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 180
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    :cond_3
    const-string p1, "persist.sys.spoof.photos"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 183
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    :cond_4
    const-string p1, "persist.sys.spoof.disable_secure_window"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 186
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    :cond_5
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 190
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 191
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$1(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 200
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 201
    if-eqz p1, :cond_0

    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    const-string p2, "persist.sys.spoof.pif_gms"

    invoke-static {p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 203
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$10(Landroidx/preference/Preference;)Z
    .locals 0

    .line 290
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    .line 291
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$11(Landroid/content/Context;Landroidx/preference/Preference;)Z
    .locals 1

    .line 299
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 300
    const-string p2, "Restarted configured applications"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 301
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$2(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 211
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 212
    if-eqz p1, :cond_0

    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    const-string p2, "persist.sys.spoof.pif_vending"

    invoke-static {p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 214
    const/4 p1, 0x1

    return p1
.end method

.method static synthetic lambda$onCreate$3(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 222
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 223
    if-eqz p1, :cond_0

    const-string p2, "true"

    goto :goto_0

    :cond_0
    const-string p2, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.photos"

    invoke-static {v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    if-eqz p1, :cond_1

    const-string p1, "Pixel XL (Unlimited)"

    goto :goto_1

    :cond_1
    const-string p1, "Disabled"

    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Google Photos: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 226
    :try_start_0
    const-string p1, "activity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 227
    if-eqz p0, :cond_2

    const-string p1, "com.google.android.apps.photos"

    invoke-virtual {p0, p1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 228
    :catchall_0
    move-exception p0

    :cond_2
    :goto_2
    nop

    .line 229
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$onCreate$4(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 237
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 238
    if-eqz p1, :cond_0

    const-string p2, "true"

    goto :goto_0

    :cond_0
    const-string p2, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.disable_secure_window"

    invoke-static {v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    if-eqz p1, :cond_1

    const-string p1, "Disabled (Screenshots allowed)"

    goto :goto_1

    :cond_1
    const-string p1, "Enforced"

    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Secure window flag: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 240
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$onCreate$5(Landroidx/preference/Preference;)Z
    .locals 0

    .line 248
    const/16 p1, 0x3e9

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->launchFilePicker(I)V

    .line 249
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$6(Landroidx/preference/Preference;)Z
    .locals 0

    .line 256
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->clearCustomPifProfile()V

    .line 257
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$7(Landroidx/preference/Preference;)Z
    .locals 0

    .line 265
    const/16 p1, 0x3ea

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->launchFilePicker(I)V

    .line 266
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$8(Landroidx/preference/Preference;)Z
    .locals 0

    .line 273
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->removeKeyboxFile()V

    .line 274
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$9(Landroidx/preference/Preference;)Z
    .locals 0

    .line 282
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showAppManagerDialog()V

    .line 283
    const/4 p1, 0x1

    return p1
.end method

.method static synthetic lambda$showAppManagerDialog$13(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;)I
    .locals 0

    .line 701
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$showAppManagerDialog$14(Landroid/widget/BaseAdapter;)V
    .locals 0

    .line 843
    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 844
    return-void
.end method

.method private synthetic lambda$showAppManagerDialog$15(Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 841
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    .line 842
    new-instance p4, Lcom/android/settings/spoof/SpoofSettingsFragment$4;

    invoke-direct {p4, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment$4;-><init>(Landroid/widget/BaseAdapter;)V

    invoke-direct {p0, p1, p2, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showProfileChooserDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/util/List;Ljava/lang/Runnable;)V

    .line 845
    return-void
.end method

.method private synthetic lambda$showAppManagerDialog$16(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 851
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 852
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 853
    return-void
.end method

.method private synthetic lambda$showCustomProfileActionsDialog$24(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 955
    if-nez p4, :cond_0

    .line 956
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    goto :goto_0

    .line 957
    :cond_0
    const/4 p3, 0x1

    if-ne p4, p3, :cond_1

    .line 958
    iget-object p3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-direct {p0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->deleteCustomProfile(Ljava/lang/String;)V

    .line 959
    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Deleted profile "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 960
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    goto :goto_0

    .line 961
    :cond_1
    const/4 p1, 0x2

    if-ne p4, p1, :cond_2

    .line 962
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 964
    :cond_2
    :goto_0
    return-void
.end method

.method private synthetic lambda$showCustomProfileActionsDialog$25(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 966
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    .line 967
    return-void
.end method

.method private synthetic lambda$showCustomProfilesManagerDialog$21()V
    .locals 1

    .line 924
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 925
    return-void
.end method

.method private synthetic lambda$showCustomProfilesManagerDialog$22(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    .line 930
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfileActionsDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 931
    return-void
.end method

.method static synthetic lambda$showCustomProfilesManagerDialog$23(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 939
    if-ltz p2, :cond_0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge p2, p1, :cond_0

    .line 940
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 942
    :cond_0
    return-void
.end method

.method private synthetic lambda$showEditCustomProfileDialog$26(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V
    .locals 9

    .line 991
    move-object/from16 v0, p7

    move-object/from16 v1, p8

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 992
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 993
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 994
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 995
    invoke-virtual {p5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 996
    invoke-virtual {p6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 998
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    move-object v3, v5

    goto :goto_0

    :cond_0
    move-object v3, p1

    .line 999
    :goto_0
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 1000
    const-string p1, "Model or profile name cannot be empty"

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1001
    return-void

    .line 1004
    :cond_1
    if-eqz v1, :cond_2

    iget-object p1, v1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    goto :goto_1

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "custom_"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    move-object v2, p1

    .line 1005
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    invoke-direct/range {v1 .. v8}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1006
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveCustomProfile(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 1007
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Saved profile: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1008
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    .line 1009
    return-void
.end method

.method private synthetic lambda$showEditCustomProfileDialog$27(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1011
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    .line 1012
    return-void
.end method

.method private synthetic lambda$showProfileChooserDialog$17(Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V
    .locals 3

    .line 868
    const-string v0, "none"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 869
    iget-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 870
    const-string p1, "Default (No Spoof)"

    iput-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    goto :goto_0

    .line 871
    :cond_0
    const-string v0, "pif"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 872
    iget-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 873
    const-string p1, "Play Integrity (Pixel 6a)"

    iput-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    goto :goto_0

    .line 875
    :cond_1
    iget-object v0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    const-string v1, "preset"

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 876
    const/4 p1, 0x1

    aget-object p1, p3, p1

    iput-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    .line 878
    :goto_0
    return-void
.end method

.method private synthetic lambda$showProfileChooserDialog$18(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 3

    .line 885
    iget-object v0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    const-string v1, "custom"

    iget-object v2, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 886
    iget-object p2, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Custom: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    .line 887
    return-void
.end method

.method private synthetic lambda$showProfileChooserDialog$19()V
    .locals 1

    .line 892
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 893
    return-void
.end method

.method static synthetic lambda$showProfileChooserDialog$20(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 900
    if-ltz p5, :cond_0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p4

    if-ge p5, p4, :cond_0

    .line 901
    invoke-interface {p0, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 902
    iget-object p0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    iget-object p2, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "Set "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p4, " to "

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 903
    if-eqz p3, :cond_0

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 905
    :cond_0
    return-void
.end method

.method private launchFilePicker(I)V
    .locals 5

    .line 1045
    const-string v0, "*/*"

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 1047
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1048
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1049
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1050
    invoke-virtual {p0, v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1060
    goto :goto_0

    .line 1051
    :catchall_0
    move-exception v3

    .line 1053
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.GET_CONTENT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1054
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1055
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1056
    invoke-virtual {p0, v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1059
    goto :goto_0

    .line 1057
    :catchall_1
    move-exception p1

    .line 1058
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot open file manager: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1061
    :goto_0
    return-void
.end method

.method private loadAppConfigs()Lorg/json/JSONObject;
    .locals 2

    .line 584
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 585
    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0

    .line 587
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "sys_spoof_apps_json"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 588
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 589
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 591
    :catchall_0
    move-exception v0

    :cond_1
    nop

    .line 592
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method private loadCustomProfiles()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;",
            ">;"
        }
    .end annotation

    .line 510
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 511
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 512
    if-nez v1, :cond_0

    return-object v0

    .line 514
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "sys_spoof_custom_profiles_json"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 515
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 516
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 517
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 518
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 519
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 520
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 521
    if-eqz v3, :cond_1

    .line 522
    invoke-static {v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->fromJson(Lorg/json/JSONObject;)Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    move-result-object v3

    .line 523
    if-eqz v3, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 525
    :cond_1
    goto :goto_0

    .line 527
    :catchall_0
    move-exception v1

    :cond_2
    nop

    .line 528
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$14;

    invoke-direct {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment$14;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 529
    return-object v0
.end method

.method private loadKeyboxValueString()Ljava/lang/String;
    .locals 4

    .line 392
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/keybox.xml"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 393
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/keybox.xml"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 394
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 395
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    .line 396
    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    .line 397
    invoke-virtual {v1, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object v0

    .line 398
    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v1}, Lorg/w3c/dom/Element;->normalize()V

    .line 400
    const-string v1, "Certificate"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v1

    .line 401
    invoke-interface {v1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    .line 403
    const-string v2, "Custom"

    .line 404
    const-string v3, "Keybox"

    invoke-interface {v0, v3}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 405
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v3

    if-lez v3, :cond_2

    .line 406
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Element;

    .line 407
    const-string v3, "DeviceID"

    invoke-interface {v0, v3}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 408
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    move-object v2, v0

    .line 411
    :cond_2
    if-lez v1, :cond_3

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " certs)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 415
    :catchall_0
    move-exception v0

    :cond_3
    nop

    .line 416
    const-string v0, "Device Hardware TEE"

    return-object v0
.end method

.method private loadPifValueString()Ljava/lang/String;
    .locals 5

    .line 366
    const-string v0, ""

    :try_start_0
    const-string v1, "persist.sys.spoof.fingerprint"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 367
    const-string v2, "disabled"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 368
    const-string v0, "Disabled"

    return-object v0

    .line 370
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, " (Custom)"

    if-nez v1, :cond_2

    .line 371
    :try_start_1
    const-string v1, "persist.sys.spoof.model"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 372
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "Pixel 6a"

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 375
    :cond_2
    new-instance v1, Ljava/io/File;

    const-string v3, "/data/local/tmp/pif.json"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 376
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/system/pif.json"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 377
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    move-object v1, v3

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    .line 378
    :goto_0
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 379
    invoke-static {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 380
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 381
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 382
    const-string v3, "MODEL"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 383
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    .line 386
    :catchall_0
    move-exception v0

    :cond_5
    nop

    .line 387
    const-string v0, "Pixel 6a (Default)"

    return-object v0
.end method

.method private normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 21

    .line 1176
    move-object/from16 v1, p1

    const-string v0, "DEVICE_INITIAL_SDK_INT"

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

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1178
    :cond_0
    :try_start_0
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 1179
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v16

    .line 1180
    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1d

    .line 1181
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v18, v0

    move-object/from16 v0, v17

    check-cast v0, Ljava/lang/String;

    .line 1182
    move-object/from16 v17, v2

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1183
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

    .line 1184
    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v19

    const/4 v1, 0x1

    move-object/from16 v20, v13

    add-int/lit8 v13, v19, -0x1

    invoke-virtual {v2, v1, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 1183
    :cond_3
    move-object/from16 v20, v13

    .line 1186
    :goto_1
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1187
    const-string v1, "RO."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1188
    :cond_4
    const-string v1, "PRODUCT."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/16 v13, 0x8

    if-eqz v1, :cond_5

    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1189
    :cond_5
    const-string v1, "BUILD."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1190
    :cond_6
    const-string v1, "VERSION."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1192
    :cond_7
    const-string v1, "FP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v13, "FINGERPRINT"

    if-nez v1, :cond_1c

    :try_start_1
    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_8

    .line 1194
    :cond_8
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    const-string v1, "MANUF"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    goto/16 :goto_7

    .line 1196
    :cond_9
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1197
    invoke-virtual {v15, v11, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_9

    .line 1198
    :cond_a
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1199
    invoke-virtual {v15, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_9

    .line 1200
    :cond_b
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "NAME"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    goto/16 :goto_6

    .line 1202
    :cond_c
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1203
    invoke-virtual {v15, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_9

    .line 1204
    :cond_d
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "RELEASE_OR_CODENAME"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    goto/16 :goto_5

    .line 1206
    :cond_e
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "DISPLAY_ID"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    goto/16 :goto_4

    .line 1208
    :cond_f
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1209
    invoke-virtual {v15, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_9

    .line 1210
    :cond_10
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1211
    invoke-virtual {v15, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_9

    .line 1212
    :cond_11
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1213
    invoke-virtual {v15, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v1, v17

    move-object/from16 v17, v3

    goto/16 :goto_9

    .line 1214
    :cond_12
    move-object/from16 v1, v17

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_17

    const-string v13, "PATCH"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_13

    move-object/from16 v17, v3

    move-object/from16 v13, v18

    goto :goto_3

    .line 1216
    :cond_13
    move-object/from16 v13, v18

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_15

    move-object/from16 v17, v3

    const-string v3, "FIRST_API_LEVEL"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    const-string v3, "API_LEVEL"

    .line 1217
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    const-string v3, "SDK_INT"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_2

    :cond_14
    move-object/from16 v18, v13

    goto :goto_9

    .line 1216
    :cond_15
    move-object/from16 v17, v3

    .line 1218
    :cond_16
    :goto_2
    invoke-virtual {v15, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v18, v13

    goto :goto_9

    .line 1214
    :cond_17
    move-object/from16 v17, v3

    move-object/from16 v13, v18

    .line 1215
    :goto_3
    invoke-virtual {v15, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v18, v13

    goto :goto_9

    .line 1206
    :cond_18
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1207
    :goto_4
    invoke-virtual {v15, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v18, v13

    goto :goto_9

    .line 1204
    :cond_19
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1205
    :goto_5
    invoke-virtual {v15, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v18, v13

    goto :goto_9

    .line 1200
    :cond_1a
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1201
    :goto_6
    invoke-virtual {v15, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v18, v13

    goto :goto_9

    .line 1194
    :cond_1b
    move-object/from16 v1, v17

    move-object/from16 v13, v18

    move-object/from16 v17, v3

    .line 1195
    :goto_7
    invoke-virtual {v15, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v18, v13

    goto :goto_9

    .line 1192
    :cond_1c
    move-object/from16 v1, v17

    move-object/from16 v17, v3

    .line 1193
    :goto_8
    invoke-virtual {v15, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1220
    :goto_9
    move-object v2, v1

    move-object/from16 v3, v17

    move-object/from16 v0, v18

    move-object/from16 v13, v20

    move-object/from16 v1, p1

    goto/16 :goto_0

    .line 1221
    :cond_1d
    move-object/from16 v1, p0

    :try_start_2
    invoke-direct {v1, v15}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object v0

    .line 1222
    :catchall_0
    move-exception v0

    goto :goto_a

    :catchall_1
    move-exception v0

    move-object/from16 v1, p0

    .line 1223
    :goto_a
    return-object p1
.end method

.method private parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 1385
    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1386
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1387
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

    .line 1388
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1390
    :try_start_0
    const-string v2, "FINGERPRINT"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1391
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1392
    :catchall_0
    move-exception v1

    .line 1394
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1396
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1397
    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p1

    .line 1398
    :catchall_1
    move-exception v0

    .line 1400
    :cond_2
    invoke-static {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1401
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->normalizePif(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method private static parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 8

    .line 1406
    const-string v0, "\'"

    const-string v1, "\""

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1407
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/StringReader;

    invoke-direct {v5, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1409
    :cond_0
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 1410
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1411
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "#"

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 1412
    :cond_1
    const/16 v5, 0x3d

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 1413
    if-lez v5, :cond_5

    .line 1414
    const/4 v6, 0x0

    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1415
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1416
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

    .line 1417
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    sub-int/2addr v5, v7

    invoke-virtual {p0, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1419
    :cond_4
    invoke-virtual {v3, v6, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1421
    :cond_5
    goto :goto_0

    .line 1422
    :cond_6
    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p0, :cond_7

    move-object v2, v3

    :cond_7
    return-object v2

    .line 1423
    :catchall_0
    move-exception p0

    .line 1424
    return-object v2
.end method

.method private static readFileToString(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 1429
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1430
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1432
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1433
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1435
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1436
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1435
    return-object p0

    .line 1430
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
    invoke-static {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1436
    :catchall_2
    move-exception p0

    .line 1437
    const/4 p0, 0x0

    return-object p0
.end method

.method private readUriToString(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 4

    .line 1315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1316
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1317
    :try_start_1
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1319
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1320
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1322
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1323
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_1

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1322
    :cond_1
    return-object v0

    .line 1316
    :catchall_0
    move-exception v0

    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-static {v0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-static {v0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 1323
    :catchall_4
    move-exception p1

    .line 1325
    :try_start_9
    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1326
    new-instance p1, Ljava/io/File;

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1327
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1328
    invoke-static {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    return-object p1

    .line 1331
    :catchall_5
    move-exception p1

    :cond_3
    nop

    .line 1332
    const/4 p1, 0x0

    return-object p1
.end method

.method private removeKeyboxFile()V
    .locals 3

    .line 1036
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1037
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/keybox.xml"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1038
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/keybox.xml"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1039
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1040
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 1041
    const-string v1, "Custom keybox removed. Using device hardware TEE."

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1042
    return-void
.end method

.method private restartConfiguredProcesses()V
    .locals 9

    .line 1355
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1356
    if-nez v0, :cond_0

    return-void

    .line 1358
    :cond_0
    :try_start_0
    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 1359
    if-nez v0, :cond_1

    return-void

    .line 1361
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1362
    const-string v2, "com.google.android.gms"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1363
    const-string v2, "com.android.vending"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1364
    const-string v2, "com.google.android.apps.photos"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1366
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v2

    .line 1367
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 1368
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1369
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1370
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1371
    :cond_2
    goto :goto_0

    .line 1373
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1375
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "forceStopPackage"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1376
    new-array v4, v5, [Ljava/lang/Object;

    aput-object v2, v4, v8

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1379
    goto :goto_2

    .line 1377
    :catchall_0
    move-exception v3

    .line 1378
    :try_start_2
    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1380
    :goto_2
    goto :goto_1

    .line 1381
    :catchall_1
    move-exception v0

    :cond_4
    nop

    .line 1382
    return-void
.end method

.method private restartGmsProcesses()V
    .locals 9

    .line 1337
    const-string v0, "com.android.vending"

    const-string v1, "com.google.android.gms"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 1338
    if-nez v2, :cond_0

    return-void

    .line 1340
    :cond_0
    :try_start_0
    const-string v3, "activity"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1341
    if-eqz v2, :cond_1

    .line 1343
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "forceStopPackage"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1344
    new-array v4, v5, [Ljava/lang/Object;

    aput-object v1, v4, v8

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1345
    new-array v4, v5, [Ljava/lang/Object;

    aput-object v0, v4, v8

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1349
    goto :goto_0

    .line 1346
    :catchall_0
    move-exception v3

    .line 1347
    :try_start_2
    invoke-virtual {v2, v1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    .line 1348
    invoke-virtual {v2, v0}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 1351
    :catchall_1
    move-exception v0

    :cond_1
    :goto_0
    nop

    .line 1352
    return-void
.end method

.method private saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 9

    .line 596
    const-string v0, "custom"

    const-string v1, "preset"

    const-string v2, "pif"

    const-string v3, "|"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 597
    if-eqz v4, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 599
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v5

    .line 600
    const-string v6, "none"

    invoke-virtual {v6, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "persist.sys.spoof.app."

    if-eqz v6, :cond_1

    .line 601
    :try_start_1
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 602
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 603
    :cond_1
    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v8, "mode"

    if-eqz v6, :cond_2

    .line 604
    :try_start_2
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 605
    invoke-virtual {p2, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 606
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 607
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 608
    goto/16 :goto_1

    :cond_2
    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 609
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 610
    invoke-virtual {p2, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 611
    invoke-virtual {p2, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 612
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 613
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 614
    :cond_3
    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    if-eqz p4, :cond_4

    .line 615
    invoke-virtual {p4}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object p2

    .line 616
    invoke-virtual {p2, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 617
    const-string p3, "profile_id"

    iget-object v0, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 618
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 619
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->manufacturer:Ljava/lang/String;

    iget-object p3, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    iget-object v0, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->device:Ljava/lang/String;

    iget-object v1, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->brand:Ljava/lang/String;

    iget-object p4, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->product:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 614
    :cond_4
    :goto_0
    nop

    .line 621
    :goto_1
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "sys_spoof_apps_json"

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 622
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 623
    :catchall_0
    move-exception p1

    :goto_2
    nop

    .line 624
    return-void

    .line 597
    :cond_5
    :goto_3
    return-void
.end method

.method private saveCustomProfile(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 4

    .line 533
    const-string v0, "sys_spoof_custom_profiles_json"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 534
    if-eqz v1, :cond_2

    if-nez p1, :cond_0

    goto :goto_2

    .line 537
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 538
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 539
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 541
    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 543
    :goto_0
    iget-object v2, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v3, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 544
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 545
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 546
    :catchall_0
    move-exception p1

    :goto_1
    nop

    .line 547
    return-void

    .line 534
    :cond_2
    :goto_2
    return-void
.end method

.method private saveKeyboxContent(Ljava/lang/String;)V
    .locals 6

    .line 1284
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1286
    const/4 v1, 0x1

    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v2

    .line 1287
    invoke-virtual {v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v2

    .line 1288
    new-instance v3, Ljava/io/ByteArrayInputStream;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v2, v3}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v2

    .line 1289
    invoke-interface {v2}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/Element;->normalize()V

    .line 1291
    const-string v3, "Certificate"

    invoke-interface {v2, v3}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v2

    .line 1292
    invoke-interface {v2}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v3

    if-nez v3, :cond_0

    .line 1293
    const-string p1, "No <Certificate> elements found in XML"

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1294
    return-void

    .line 1297
    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/system/keybox.xml"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1298
    invoke-static {v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1299
    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1301
    new-instance v3, Ljava/io/File;

    const-string v5, "/data/local/tmp/keybox.xml"

    invoke-direct {v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1302
    invoke-static {v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1303
    invoke-virtual {v3, v1, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1305
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1306
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 1307
    invoke-interface {v2}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Keybox imported ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " certs)"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1311
    goto :goto_0

    .line 1309
    :catchall_0
    move-exception p1

    .line 1310
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed parsing keybox XML: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1312
    :goto_0
    return-void
.end method

.method private savePifContent(Ljava/lang/String;)V
    .locals 16

    .line 1228
    const-string v0, ""

    invoke-virtual/range {p0 .. p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1230
    :try_start_0
    invoke-direct/range {p0 .. p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 1231
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result v5

    if-nez v5, :cond_0

    goto/16 :goto_0

    .line 1235
    :cond_0
    move-object/from16 v5, p0

    invoke-direct {v5, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->enrichPifJson(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    .line 1237
    const-string v6, "FINGERPRINT"

    const-string v7, "google/bluejay_beta/bluejay:CANARY/ZP11.261016.008/16754936:user/release-keys"

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1238
    const-string v7, "MODEL"

    const-string v8, "Pixel 6a"

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1239
    const-string v8, "MANUFACTURER"

    const-string v9, "Google"

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1240
    const-string v9, "BRAND"

    const-string v10, "google"

    invoke-virtual {v3, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1241
    const-string v10, "DEVICE"

    const-string v11, "bluejay"

    invoke-virtual {v3, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1242
    const-string v11, "PRODUCT"

    const-string v12, "bluejay_beta"

    invoke-virtual {v3, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1243
    const-string v12, "SECURITY_PATCH"

    const-string v13, "2026-11-05"

    invoke-virtual {v3, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1244
    const-string v13, "DEVICE_INITIAL_SDK_INT"

    const-string v14, "32"

    invoke-virtual {v3, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 1245
    const-string v14, "RELEASE"

    invoke-virtual {v3, v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 1246
    const-string v15, "ID"

    invoke-virtual {v3, v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 1247
    const-string v2, "INCREMENTAL"

    invoke-virtual {v3, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1248
    const-string v2, "TYPE"

    const-string v4, "user"

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1249
    const-string v4, "TAGS"

    const-string v5, "release-keys"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1251
    const-string v5, "persist.sys.spoof.fingerprint"

    invoke-static {v5, v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1252
    const-string v5, "persist.sys.spoof.model"

    invoke-static {v5, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1253
    const-string v5, "persist.sys.spoof.manuf"

    invoke-static {v5, v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1254
    const-string v5, "persist.sys.spoof.brand"

    invoke-static {v5, v9}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1255
    const-string v5, "persist.sys.spoof.device"

    invoke-static {v5, v10}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1256
    const-string v5, "persist.sys.spoof.product"

    invoke-static {v5, v11}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1257
    const-string v5, "persist.sys.spoof.patch"

    invoke-static {v5, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1258
    const-string v5, "persist.sys.spoof.sdk"

    invoke-static {v5, v13}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1259
    const-string v5, "persist.sys.spoof.release"

    invoke-static {v5, v14}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1260
    const-string v5, "persist.sys.spoof.id"

    invoke-static {v5, v15}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1261
    const-string v5, "persist.sys.spoof.incremental"

    invoke-static {v5, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1262
    const-string v0, "persist.sys.spoof.type"

    invoke-static {v0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1263
    const-string v0, "persist.sys.spoof.tags"

    invoke-static {v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1265
    new-instance v0, Ljava/io/File;

    const-string v2, "/data/system/pif.json"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1266
    const/4 v2, 0x2

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1267
    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1269
    new-instance v0, Ljava/io/File;

    const-string v4, "/data/local/tmp/pif.json"

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1270
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1271
    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1273
    invoke-direct/range {p0 .. p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1274
    invoke-direct/range {p0 .. p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 1276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Profile loaded: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v1, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1280
    goto :goto_1

    .line 1232
    :cond_1
    :goto_0
    const-string v0, "Invalid JSON or PROP format"

    const/4 v4, 0x1

    invoke-static {v1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1233
    return-void

    .line 1278
    :catchall_0
    move-exception v0

    .line 1279
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed saving profile: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v1, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1281
    :goto_1
    return-void
.end method

.method private static setPropSafe(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 149
    :try_start_0
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    goto :goto_0

    .line 150
    :catchall_0
    move-exception p1

    .line 151
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed setting prop "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SpoofSettings"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    :goto_0
    return-void
.end method

.method private showAppManagerDialog()V
    .locals 15

    .line 653
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 654
    if-nez v0, :cond_0

    return-void

    .line 656
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 657
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v2

    .line 658
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 659
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    .line 660
    iget-object v6, v5, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 661
    goto :goto_0

    .line 663
    :cond_1
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v4

    .line 666
    new-instance v5, Landroid/content/Intent;

    const-string v6, "android.intent.action.MAIN"

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 667
    const-string v6, "android.intent.category.LAUNCHER"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 668
    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v5

    .line 670
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 671
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 673
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/pm/ResolveInfo;

    .line 674
    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v10, :cond_3

    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    .line 675
    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 676
    invoke-virtual {v9, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v10

    .line 677
    invoke-virtual {v9, v1}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    .line 678
    iget-object v12, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v12, v12, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 679
    invoke-direct {p0, v12, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    .line 680
    new-instance v13, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    iget-object v14, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v14, v14, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz v10, :cond_2

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    iget-object v9, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v9, v9, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    :goto_2
    invoke-direct {v13, v14, v9, v11, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 682
    :cond_3
    goto :goto_1

    .line 685
    :cond_4
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    .line 686
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 687
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 688
    invoke-interface {v7, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    .line 690
    :try_start_0
    invoke-virtual {v1, v9, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v10

    .line 691
    invoke-virtual {v10, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v11

    .line 692
    invoke-virtual {v10, v1}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    .line 693
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 694
    invoke-direct {p0, v12, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    .line 695
    new-instance v13, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    if-eqz v11, :cond_5

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_4

    :cond_5
    move-object v11, v9

    :goto_4
    invoke-direct {v13, v9, v11, v10, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 696
    invoke-interface {v7, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    .line 697
    :catchall_0
    move-exception v9

    :goto_5
    nop

    .line 699
    :cond_6
    goto :goto_3

    .line 701
    :cond_7
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$7;

    invoke-direct {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment$7;-><init>()V

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 704
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 705
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 706
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41800000    # 16.0f

    mul-float v4, v4, v5

    float-to-int v4, v4

    .line 707
    div-int/lit8 v5, v4, 0x2

    invoke-virtual {v1, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 709
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 710
    const-string v6, "Search applications..."

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 711
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 712
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 714
    new-instance v6, Landroid/widget/ListView;

    invoke-direct {v6, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 715
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->density:F

    const/high16 v10, 0x43c80000    # 400.0f

    mul-float v9, v9, v10

    float-to-int v9, v9

    const/4 v10, -0x1

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 716
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 717
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 718
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setFastScrollEnabled(Z)V

    .line 719
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setNestedScrollingEnabled(Z)V

    .line 720
    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$1;

    invoke-direct {v3, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$1;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 732
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 734
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 736
    new-instance v7, Lcom/android/settings/spoof/SpoofSettingsFragment$2;

    invoke-direct {v7, p0, v3, v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment$2;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Landroid/content/Context;I)V

    .line 815
    invoke-virtual {v6, v7}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 818
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$3;

    invoke-direct {v4, p0, v3, v8, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$3;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v5, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 840
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$8;

    invoke-direct {v4, p0, v3, v2, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$8;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v6, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 847
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 848
    const-string v0, "Application Device Profiles"

    invoke-virtual {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 849
    invoke-virtual {v0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$9;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$9;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 850
    const-string v2, "Done"

    invoke-virtual {v0, v2, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 854
    invoke-virtual {v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 855
    return-void
.end method

.method private showCustomProfileActionsDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 4

    .line 948
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 949
    if-nez v0, :cond_0

    return-void

    .line 951
    :cond_0
    const/4 v1, 0x3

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

    .line 952
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    .line 953
    invoke-virtual {v2, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$5;

    invoke-direct {v3, p0, p1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment$5;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;)V

    .line 954
    invoke-virtual {v2, v1, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$6;

    invoke-direct {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$6;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 965
    const-string v1, "Cancel"

    invoke-virtual {p1, v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 968
    invoke-virtual {p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 969
    return-void
.end method

.method private showCustomProfilesManagerDialog()V
    .locals 9

    .line 915
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 916
    if-nez v0, :cond_0

    return-void

    .line 918
    :cond_0
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v1

    .line 919
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 920
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 922
    const-string v4, "Add new device profile"

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 923
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$15;

    invoke-direct {v4, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$15;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 927
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    .line 928
    iget-object v5, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    iget-object v6, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->manufacturer:Ljava/lang/String;

    iget-object v7, v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "\n"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u2022 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 929
    new-instance v5, Lcom/android/settings/spoof/SpoofSettingsFragment$16;

    invoke-direct {v5, p0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment$16;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 932
    goto :goto_0

    .line 934
    :cond_1
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/CharSequence;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    .line 936
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 937
    const-string v0, "Custom Device Profiles"

    invoke-virtual {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/android/settings/spoof/SpoofSettingsFragment$17;

    invoke-direct {v2, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$17;-><init>(Ljava/util/List;)V

    .line 938
    invoke-virtual {v0, v1, v2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 943
    const-string v1, "Close"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 944
    invoke-virtual {v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 945
    return-void
.end method

.method private showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 11

    .line 972
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v8

    .line 973
    if-nez v8, :cond_0

    return-void

    .line 975
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 976
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 977
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    .line 978
    div-int/lit8 v2, v1, 0x2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 980
    if-eqz p1, :cond_1

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    const-string v2, "Profile Name"

    invoke-direct {p0, v8, v0, v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 981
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

    .line 982
    if-eqz p1, :cond_3

    iget-object v4, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    goto :goto_2

    :cond_3
    const-string v4, "ASUS_AI2401_A"

    :goto_2
    const-string v5, "Model (ro.product.model)"

    invoke-direct {p0, v8, v0, v5, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    .line 983
    if-eqz p1, :cond_4

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->brand:Ljava/lang/String;

    :cond_4
    const-string v5, "Brand (ro.product.brand)"

    invoke-direct {p0, v8, v0, v5, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v5

    .line 984
    if-eqz p1, :cond_5

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->device:Ljava/lang/String;

    goto :goto_3

    :cond_5
    const-string v1, "AI2401_A"

    :goto_3
    const-string v6, "Device (ro.product.device)"

    invoke-direct {p0, v8, v0, v6, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v6

    .line 985
    if-eqz p1, :cond_6

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->product:Ljava/lang/String;

    goto :goto_4

    :cond_6
    const-string v1, "WW_AI2401_A"

    :goto_4
    const-string v7, "Product (ro.product.name)"

    invoke-direct {p0, v8, v0, v7, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v7

    .line 987
    new-instance v1, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v8}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 988
    if-eqz p1, :cond_7

    const-string v9, "Edit Profile"

    goto :goto_5

    :cond_7
    const-string v9, "New Device Profile"

    :goto_5
    invoke-virtual {v1, v9}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 989
    invoke-virtual {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v10

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$30;

    move-object v1, p0

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, Lcom/android/settings/spoof/SpoofSettingsFragment$30;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 990
    const-string p1, "Save"

    invoke-virtual {v10, p1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$31;

    invoke-direct {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$31;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 1010
    const-string v1, "Cancel"

    invoke-virtual {p1, v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1013
    invoke-virtual {p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 1014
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

    .line 858
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 859
    if-nez v0, :cond_0

    return-void

    .line 861
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 862
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 864
    sget-object v3, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_1

    aget-object v7, v3, v6

    .line 865
    const/4 v8, 0x1

    aget-object v8, v7, v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 866
    aget-object v8, v7, v5

    .line 867
    new-instance v9, Lcom/android/settings/spoof/SpoofSettingsFragment$10;

    invoke-direct {v9, p0, v8, p1, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$10;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 864
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 882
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

    .line 883
    iget-object v4, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    iget-object v6, v3, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Custom: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " ("

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ")"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 884
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$11;

    invoke-direct {v4, p0, p1, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$11;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 888
    goto :goto_1

    .line 890
    :cond_2
    const-string p2, "Create new custom profile..."

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 891
    new-instance p2, Lcom/android/settings/spoof/SpoofSettingsFragment$12;

    invoke-direct {p2, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$12;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 895
    new-array p2, v5, [Ljava/lang/CharSequence;

    invoke-interface {v1, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/CharSequence;

    .line 897
    new-instance v1, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    .line 898
    invoke-virtual {v1, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$13;

    invoke-direct {v3, v2, v0, p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment$13;-><init>(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;)V

    .line 899
    invoke-virtual {v1, p2, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 906
    const-string p2, "Cancel"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 907
    invoke-virtual {p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 908
    return-void
.end method

.method private syncPreferenceStates()V
    .locals 3

    .line 310
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 311
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const-string v2, "persist.sys.spoof.master"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 313
    :cond_0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_1

    .line 314
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const-string v2, "persist.sys.spoof.pif_gms"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 316
    :cond_1
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_2

    .line 317
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const-string v2, "persist.sys.spoof.pif_vending"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 319
    :cond_2
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_3

    .line 320
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const-string v2, "persist.sys.spoof.photos"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 322
    :cond_3
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v0, :cond_4

    .line 323
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const-string v2, "persist.sys.spoof.disable_secure_window"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 325
    :cond_4
    return-void
.end method

.method private updateSummaries()V
    .locals 4

    .line 335
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_0

    .line 336
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadPifValueString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 338
    :cond_0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_1

    .line 339
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadKeyboxValueString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 341
    :cond_1
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    const-string v1, "None"

    if-eqz v0, :cond_3

    .line 342
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getConfiguredAppCount()I

    move-result v0

    .line 343
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-nez v0, :cond_2

    move-object v0, v1

    goto :goto_0

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " apps configured"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v2, v0}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 345
    :cond_3
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_5

    .line 346
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 347
    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " saved"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v2, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 349
    :cond_5
    return-void
.end method

.method private static writeStringToFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 1443
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1444
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1445
    :cond_0
    new-instance v0, Ljava/io/FileWriter;

    invoke-direct {v0, p0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1446
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1447
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    .line 1448
    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 1445
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-static {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1449
    :catchall_2
    move-exception p0

    :goto_1
    nop

    .line 1450
    return-void
.end method


# virtual methods
.method public getMetricsCategory()I
    .locals 1

    .line 144
    const/4 v0, 0x0

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1065
    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 1066
    const/4 v0, -0x1

    if-ne p2, v0, :cond_9

    if-eqz p3, :cond_9

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 1070
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 1071
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    .line 1072
    if-nez p3, :cond_1

    return-void

    .line 1075
    :cond_1
    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0, p3, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readUriToString(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 1076
    const/4 v1, 0x0

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    .line 1081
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
    const/4 v1, 0x1

    .line 1082
    :cond_4
    if-nez v1, :cond_6

    const/16 v2, 0x3ea

    if-ne p1, v2, :cond_5

    goto :goto_0

    .line 1089
    :cond_5
    invoke-direct {p0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->savePifContent(Ljava/lang/String;)V

    goto :goto_1

    .line 1083
    :cond_6
    :goto_0
    if-eqz v1, :cond_7

    .line 1084
    invoke-direct {p0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveKeyboxContent(Ljava/lang/String;)V

    goto :goto_1

    .line 1086
    :cond_7
    const-string p1, "File does not contain valid Keybox XML"

    invoke-static {p3, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1094
    :goto_1
    goto :goto_3

    .line 1077
    :cond_8
    :goto_2
    const-string p1, "Selected file is empty"

    invoke-static {p3, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1078
    return-void

    .line 1092
    :catchall_0
    move-exception p1

    .line 1093
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error importing file: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1095
    :goto_3
    return-void

    .line 1067
    :cond_9
    :goto_4
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 157
    invoke-super {p0, p1}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 159
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 160
    if-nez p1, :cond_0

    return-void

    .line 162
    :cond_0
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "xml"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "device_spoof_pif_settings"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 163
    if-eqz v0, :cond_1

    .line 164
    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->addPreferencesFromResource(I)V

    .line 168
    :cond_1
    const-string v0, "persist.sys.spoof.master"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 169
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 170
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 171
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mMasterPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$18;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$18;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 196
    :cond_2
    const-string v0, "persist.sys.spoof.pif_gms"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 197
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_3

    .line 198
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 199
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mGmsPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$21;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$21;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 207
    :cond_3
    const-string v0, "persist.sys.spoof.pif_vending"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 208
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_4

    .line 209
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 210
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mVendingPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$22;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$22;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 218
    :cond_4
    const-string v0, "persist.sys.spoof.photos"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 219
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_5

    .line 220
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 221
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mPhotosPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$23;

    invoke-direct {v1, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$23;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 233
    :cond_5
    const-string v0, "persist.sys.spoof.disable_secure_window"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    iput-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 234
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    if-eqz v1, :cond_6

    .line 235
    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 236
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSecureWindowPref:Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$24;

    invoke-direct {v1, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$24;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 245
    :cond_6
    const-string v0, "select_pif_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    .line 246
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_7

    .line 247
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$25;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$25;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 253
    :cond_7
    const-string v0, "clear_pif_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 254
    if-eqz v0, :cond_8

    .line 255
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$26;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$26;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 262
    :cond_8
    const-string v0, "select_keybox_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    .line 263
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_9

    .line 264
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$27;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$27;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 270
    :cond_9
    const-string v0, "clear_keybox_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 271
    if-eqz v0, :cond_a

    .line 272
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$28;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$28;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 279
    :cond_a
    const-string v0, "manage_app_spoof"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    .line 280
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_b

    .line 281
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$29;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$29;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 287
    :cond_b
    const-string v0, "manage_custom_profiles"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    .line 288
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_c

    .line 289
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$19;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$19;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 296
    :cond_c
    const-string v0, "kill_spoofed_apps"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 297
    if-eqz v0, :cond_d

    .line 298
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$20;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$20;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 305
    :cond_d
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->syncPreferenceStates()V

    .line 306
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 307
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 329
    invoke-super {p0}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onResume()V

    .line 330
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->syncPreferenceStates()V

    .line 331
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 332
    return-void
.end method
