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
.field private static final DEFAULT_BRAND:Ljava/lang/String; = "Google"

.field private static final DEFAULT_DEVICE:Ljava/lang/String; = "bluejay"

.field private static final DEFAULT_FP:Ljava/lang/String; = "google/bluejay_beta/bluejay:CANARY/ZP11.260918.007/16484274:user/release-keys"

.field private static final DEFAULT_MANUF:Ljava/lang/String; = "Google"

.field private static final DEFAULT_MODEL:Ljava/lang/String; = "Pixel 6a"

.field private static final DEFAULT_PATCH:Ljava/lang/String; = "2026-10-05"

.field private static final DEFAULT_PRODUCT:Ljava/lang/String; = "bluejay_beta"

.field private static final DEFAULT_SDK:Ljava/lang/String; = "32"

.field private static final KEYBOX_TMP_PATH:Ljava/lang/String; = "/data/local/tmp/keybox.xml"

.field private static final KEYBOX_XML_PATH:Ljava/lang/String; = "/data/system/keybox.xml"

.field private static final PIF_JSON_PATH:Ljava/lang/String; = "/data/system/pif.json"

.field private static final PIF_TMP_PATH:Ljava/lang/String; = "/data/local/tmp/pif.json"

.field private static final PRESETS:[[Ljava/lang/String;

.field private static final PROP_MASTER:Ljava/lang/String; = "persist.sys.spoof.master"

.field private static final PROP_PHOTOS_SWITCH:Ljava/lang/String; = "persist.sys.spoof.photos"

.field private static final PROP_PIF_GMS:Ljava/lang/String; = "persist.sys.spoof.pif_gms"

.field private static final PROP_PIF_VENDING:Ljava/lang/String; = "persist.sys.spoof.pif_vending"

.field private static final PROP_SPOOF_BRAND:Ljava/lang/String; = "persist.sys.spoof.brand"

.field private static final PROP_SPOOF_DEVICE:Ljava/lang/String; = "persist.sys.spoof.device"

.field private static final PROP_SPOOF_FP:Ljava/lang/String; = "persist.sys.spoof.fingerprint"

.field private static final PROP_SPOOF_MANUF:Ljava/lang/String; = "persist.sys.spoof.manuf"

.field private static final PROP_SPOOF_MODEL:Ljava/lang/String; = "persist.sys.spoof.model"

.field private static final PROP_SPOOF_PATCH:Ljava/lang/String; = "persist.sys.spoof.patch"

.field private static final PROP_SPOOF_PRODUCT:Ljava/lang/String; = "persist.sys.spoof.product"

.field private static final PROP_SPOOF_SDK:Ljava/lang/String; = "persist.sys.spoof.sdk"

.field private static final REQ_PICK_KEYBOX:I = 0x3ea

.field private static final REQ_PICK_PIF:I = 0x3e9

.field private static final SETTINGS_GLOBAL_APPS_KEY:Ljava/lang/String; = "sys_spoof_apps_json"

.field private static final SETTINGS_GLOBAL_CUSTOM_PROFILES_KEY:Ljava/lang/String; = "sys_spoof_custom_profiles_json"


# instance fields
.field private mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

.field private mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;


# direct methods
.method public static synthetic $r8$lambda$5HYIIbptjHdqpdsaloXX_dqT2PA(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showProfileChooserDialog$16(Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BDogoiHxCGPgHBuEzkVN-YAP1f0(Lcom/android/settings/spoof/SpoofSettingsFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfilesManagerDialog$20()V

    return-void
.end method

.method public static synthetic $r8$lambda$Be93v-q_g0h9ARAlbD1lbxzDBzw(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$1(Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$CIyVFFkUE2vb65C0QWJwsJof1mY(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfilesManagerDialog$21(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FMXVnsfI5Z-bbMV4W3euMRJvQfI(Lcom/android/settings/spoof/SpoofSettingsFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showProfileChooserDialog$18()V

    return-void
.end method

.method public static synthetic $r8$lambda$IEpUYvulSR6ccystNe2rhk_otcE(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$4(Landroidx/preference/Preference;)Z

    move-result p0

    return p0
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

.method public static synthetic $r8$lambda$OZP6Hk1NyVxJ1xnHXas0doaDPGQ(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showAppManagerDialog$15(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$PJOBNnAXIF3RvsJcxqs2HIJvuPI(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showEditCustomProfileDialog$26(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$UAsqG30tGNKDBqbONClr-Zh29G0(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$8(Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$UYQ64PxvCHrG9-Awywz7zbfbOFI(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfileActionsDialog$23(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$VfWYw6N3cI7wXLvqgta7QbmPiG0(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showCustomProfileActionsDialog$24(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Xazfzv7_dNXpXMGTPxY4uw9nwTY(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$0(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$XwyCgqpbch7omr240Sr6knJ8yck(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$10(Landroid/content/Context;Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$csqJPjE2wZOM8URi5wznFOk19mc(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showAppManagerDialog$14(Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$p37vz7Y4nNEVWTVK_qQUtr5aECI(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showProfileChooserDialog$17(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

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

.method public static synthetic $r8$lambda$xAxYdy56VdfKhflxX5Jcnn9VJOs(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p10}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$showEditCustomProfileDialog$25(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V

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

    .line 116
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

    .line 373
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 374
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/pif.json"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 375
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/pif.json"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 377
    const-string v1, "persist.sys.spoof.fingerprint"

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    const-string v1, "persist.sys.spoof.model"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    const-string v1, "persist.sys.spoof.brand"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    const-string v1, "persist.sys.spoof.manuf"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    const-string v1, "persist.sys.spoof.device"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    const-string v1, "persist.sys.spoof.product"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    const-string v1, "persist.sys.spoof.patch"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    const-string v1, "persist.sys.spoof.sdk"

    invoke-static {v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 387
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 388
    const-string v1, "Reverted to default Pixel 6a profile"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 389
    return-void
.end method

.method private createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 2

    .line 961
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 962
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 963
    const/4 p3, 0x2

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, p3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 964
    const p3, -0x777778

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 965
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr p3, v1

    float-to-int p3, p3

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 966
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 968
    new-instance p3, Landroid/widget/EditText;

    invoke-direct {p3, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 969
    invoke-virtual {p3, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 970
    const/4 p1, 0x1

    invoke-virtual {p3, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 971
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 972
    return-object p3
.end method

.method private deleteCustomProfile(Ljava/lang/String;)V
    .locals 8

    .line 498
    const-string v0, "sys_spoof_apps_json"

    const-string v1, "sys_spoof_custom_profiles_json"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 499
    if-eqz v2, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 501
    :cond_0
    :try_start_0
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 502
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 503
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 504
    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 505
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v1, v4}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 509
    :cond_1
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 510
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 511
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 512
    nop

    .line 513
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    .line 514
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 515
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 516
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 517
    if-eqz v5, :cond_2

    const-string v6, "profile_id"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 518
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 519
    const/4 v4, 0x1

    .line 521
    :cond_2
    goto :goto_0

    .line 522
    :cond_3
    if-eqz v4, :cond_4

    .line 523
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 526
    :cond_4
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 527
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 528
    :catchall_0
    move-exception p1

    :goto_1
    nop

    .line 529
    return-void

    .line 499
    :cond_5
    :goto_2
    return-void
.end method

.method private getConfiguredAppCount()I
    .locals 3

    .line 305
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 306
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 308
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "sys_spoof_apps_json"

    invoke-static {v0, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 309
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 310
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 311
    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 313
    :catchall_0
    move-exception v0

    :cond_1
    nop

    .line 314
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

    .line 571
    const-string v0, "Default (No Spoof)"

    if-nez p1, :cond_0

    return-object v0

    .line 572
    :cond_0
    const-string v1, "mode"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 573
    const-string v3, "pif"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 574
    const-string p1, "Play Integrity (Pixel 6a)"

    return-object p1

    .line 576
    :cond_1
    const-string v3, "preset"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 577
    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 578
    sget-object p2, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p2, v2

    .line 579
    aget-object v4, v3, v1

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 p1, 0x1

    aget-object p1, v3, p1

    return-object p1

    .line 578
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 581
    :cond_3
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 583
    :cond_4
    const-string v3, "custom"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 584
    const-string v0, "profile_id"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 585
    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "Custom: "

    if-eqz v1, :cond_5

    .line 586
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

    .line 588
    :cond_5
    const-string p2, "name"

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 589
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

    .line 590
    :cond_6
    const-string p2, "MODEL"

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 591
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

    .line 593
    :cond_8
    return-object v0
.end method

.method static synthetic lambda$loadCustomProfiles$11(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)I
    .locals 0

    .line 476
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private synthetic lambda$onCreate$0(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    .line 162
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 163
    const-string p3, "true"

    const-string v0, "false"

    if-eqz p2, :cond_0

    move-object v1, p3

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const-string v2, "persist.sys.spoof.master"

    invoke-static {v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    if-eqz p2, :cond_1

    const-string v1, "Enabled"

    goto :goto_1

    :cond_1
    const-string v1, "Disabled"

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Master spoof switch: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 165
    if-eqz p2, :cond_3

    .line 166
    const-string p1, "persist.sys.spoof.pif_gms"

    const-string p2, ""

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 167
    invoke-static {p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    :cond_2
    const-string p1, "persist.sys.spoof.pif_vending"

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 170
    invoke-static {p1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    :cond_3
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 174
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 175
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$1(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 184
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 185
    if-eqz p1, :cond_0

    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    const-string p2, "persist.sys.spoof.pif_gms"

    invoke-static {p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 187
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$10(Landroid/content/Context;Landroidx/preference/Preference;)Z
    .locals 1

    .line 272
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 273
    const-string p2, "Restarted configured applications"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 274
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$2(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 195
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 196
    if-eqz p1, :cond_0

    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    const-string p2, "persist.sys.spoof.pif_vending"

    invoke-static {p2, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 198
    const/4 p1, 0x1

    return p1
.end method

.method static synthetic lambda$onCreate$3(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 206
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 207
    if-eqz p1, :cond_0

    const-string p2, "true"

    goto :goto_0

    :cond_0
    const-string p2, "false"

    :goto_0
    const-string v0, "persist.sys.spoof.photos"

    invoke-static {v0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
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

    .line 210
    :try_start_0
    const-string p1, "activity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 211
    if-eqz p0, :cond_2

    const-string p1, "com.google.android.apps.photos"

    invoke-virtual {p0, p1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 212
    :catchall_0
    move-exception p0

    :cond_2
    :goto_2
    nop

    .line 213
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$onCreate$4(Landroidx/preference/Preference;)Z
    .locals 0

    .line 221
    const/16 p1, 0x3e9

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->launchFilePicker(I)V

    .line 222
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$5(Landroidx/preference/Preference;)Z
    .locals 0

    .line 229
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->clearCustomPifProfile()V

    .line 230
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$6(Landroidx/preference/Preference;)Z
    .locals 0

    .line 238
    const/16 p1, 0x3ea

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->launchFilePicker(I)V

    .line 239
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$7(Landroidx/preference/Preference;)Z
    .locals 0

    .line 246
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->removeKeyboxFile()V

    .line 247
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$8(Landroidx/preference/Preference;)Z
    .locals 0

    .line 255
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showAppManagerDialog()V

    .line 256
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$onCreate$9(Landroidx/preference/Preference;)Z
    .locals 0

    .line 263
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    .line 264
    const/4 p1, 0x1

    return p1
.end method

.method static synthetic lambda$showAppManagerDialog$12(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;)I
    .locals 0

    .line 645
    iget-object p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$showAppManagerDialog$13(Landroid/widget/BaseAdapter;)V
    .locals 0

    .line 787
    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 788
    return-void
.end method

.method private synthetic lambda$showAppManagerDialog$14(Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 785
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    .line 786
    new-instance p4, Lcom/android/settings/spoof/SpoofSettingsFragment$8;

    invoke-direct {p4, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment$8;-><init>(Landroid/widget/BaseAdapter;)V

    invoke-direct {p0, p1, p2, p4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showProfileChooserDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/util/List;Ljava/lang/Runnable;)V

    .line 789
    return-void
.end method

.method private synthetic lambda$showAppManagerDialog$15(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 795
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartConfiguredProcesses()V

    .line 796
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 797
    return-void
.end method

.method private synthetic lambda$showCustomProfileActionsDialog$23(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 899
    if-nez p4, :cond_0

    .line 900
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    goto :goto_0

    .line 901
    :cond_0
    const/4 p3, 0x1

    if-ne p4, p3, :cond_1

    .line 902
    iget-object p3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-direct {p0, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->deleteCustomProfile(Ljava/lang/String;)V

    .line 903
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

    .line 904
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    goto :goto_0

    .line 905
    :cond_1
    const/4 p1, 0x2

    if-ne p4, p1, :cond_2

    .line 906
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 908
    :cond_2
    :goto_0
    return-void
.end method

.method private synthetic lambda$showCustomProfileActionsDialog$24(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 910
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    .line 911
    return-void
.end method

.method private synthetic lambda$showCustomProfilesManagerDialog$20()V
    .locals 1

    .line 868
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 869
    return-void
.end method

.method private synthetic lambda$showCustomProfilesManagerDialog$21(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    .line 874
    invoke-direct {p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfileActionsDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 875
    return-void
.end method

.method static synthetic lambda$showCustomProfilesManagerDialog$22(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 883
    if-ltz p2, :cond_0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge p2, p1, :cond_0

    .line 884
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 886
    :cond_0
    return-void
.end method

.method private synthetic lambda$showEditCustomProfileDialog$25(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/DialogInterface;I)V
    .locals 9

    .line 935
    move-object/from16 v0, p7

    move-object/from16 v1, p8

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 936
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 937
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 938
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 939
    invoke-virtual {p5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 940
    invoke-virtual {p6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 942
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    move-object v3, v5

    goto :goto_0

    :cond_0
    move-object v3, p1

    .line 943
    :goto_0
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 944
    const-string p1, "Model or profile name cannot be empty"

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 945
    return-void

    .line 948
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

    .line 949
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    invoke-direct/range {v1 .. v8}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 950
    invoke-direct {p0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveCustomProfile(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 951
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

    .line 952
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    .line 953
    return-void
.end method

.method private synthetic lambda$showEditCustomProfileDialog$26(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 955
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showCustomProfilesManagerDialog()V

    .line 956
    return-void
.end method

.method private synthetic lambda$showProfileChooserDialog$16(Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V
    .locals 3

    .line 812
    const-string v0, "none"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 813
    iget-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 814
    const-string p1, "Default (No Spoof)"

    iput-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    goto :goto_0

    .line 815
    :cond_0
    const-string v0, "pif"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 816
    iget-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 817
    const-string p1, "Play Integrity (Pixel 6a)"

    iput-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    goto :goto_0

    .line 819
    :cond_1
    iget-object v0, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    const-string v1, "preset"

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 820
    const/4 p1, 0x1

    aget-object p1, p3, p1

    iput-object p1, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    .line 822
    :goto_0
    return-void
.end method

.method private synthetic lambda$showProfileChooserDialog$17(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 3

    .line 829
    iget-object v0, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    const-string v1, "custom"

    iget-object v2, p2, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 830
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

    .line 831
    return-void
.end method

.method private synthetic lambda$showProfileChooserDialog$18()V
    .locals 1

    .line 836
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 837
    return-void
.end method

.method static synthetic lambda$showProfileChooserDialog$19(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 844
    if-ltz p5, :cond_0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p4

    if-ge p5, p4, :cond_0

    .line 845
    invoke-interface {p0, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 846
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

    .line 847
    if-eqz p3, :cond_0

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 849
    :cond_0
    return-void
.end method

.method private launchFilePicker(I)V
    .locals 5

    .line 989
    const-string v0, "*/*"

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 991
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 992
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 993
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 994
    invoke-virtual {p0, v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1004
    goto :goto_0

    .line 995
    :catchall_0
    move-exception v3

    .line 997
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.GET_CONTENT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 998
    invoke-virtual {v3, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 999
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1000
    invoke-virtual {p0, v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1003
    goto :goto_0

    .line 1001
    :catchall_1
    move-exception p1

    .line 1002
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

    .line 1005
    :goto_0
    return-void
.end method

.method private loadAppConfigs()Lorg/json/JSONObject;
    .locals 2

    .line 532
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 533
    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0

    .line 535
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "sys_spoof_apps_json"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 536
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 537
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 539
    :catchall_0
    move-exception v0

    :cond_1
    nop

    .line 540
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

    .line 458
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 459
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 460
    if-nez v1, :cond_0

    return-object v0

    .line 462
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "sys_spoof_custom_profiles_json"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 463
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 464
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 465
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 466
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 467
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 468
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 469
    if-eqz v3, :cond_1

    .line 470
    invoke-static {v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->fromJson(Lorg/json/JSONObject;)Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    move-result-object v3

    .line 471
    if-eqz v3, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 473
    :cond_1
    goto :goto_0

    .line 475
    :catchall_0
    move-exception v1

    :cond_2
    nop

    .line 476
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$13;

    invoke-direct {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment$13;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 477
    return-object v0
.end method

.method private loadKeyboxValueString()Ljava/lang/String;
    .locals 4

    .line 345
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/keybox.xml"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 346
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

    .line 347
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 348
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    .line 349
    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    .line 350
    invoke-virtual {v1, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object v0

    .line 351
    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v1}, Lorg/w3c/dom/Element;->normalize()V

    .line 353
    const-string v1, "Certificate"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v1

    .line 354
    invoke-interface {v1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    .line 356
    const-string v2, "Custom"

    .line 357
    const-string v3, "Keybox"

    invoke-interface {v0, v3}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 358
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v3

    if-lez v3, :cond_2

    .line 359
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Element;

    .line 360
    const-string v3, "DeviceID"

    invoke-interface {v0, v3}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 361
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    move-object v2, v0

    .line 364
    :cond_2
    if-lez v1, :cond_3

    .line 365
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

    .line 368
    :catchall_0
    move-exception v0

    :cond_3
    nop

    .line 369
    const-string v0, "Device Hardware TEE"

    return-object v0
.end method

.method private loadPifValueString()Ljava/lang/String;
    .locals 5

    .line 319
    const-string v0, ""

    :try_start_0
    const-string v1, "persist.sys.spoof.fingerprint"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 320
    const-string v2, "disabled"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 321
    const-string v0, "Disabled"

    return-object v0

    .line 323
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, " (Custom)"

    if-nez v1, :cond_2

    .line 324
    :try_start_1
    const-string v1, "persist.sys.spoof.model"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 325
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

    .line 328
    :cond_2
    new-instance v1, Ljava/io/File;

    const-string v3, "/data/local/tmp/pif.json"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 329
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/system/pif.json"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 330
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

    .line 331
    :goto_0
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 332
    invoke-static {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 333
    invoke-static {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 334
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 335
    const-string v3, "MODEL"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 336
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

    .line 339
    :catchall_0
    move-exception v0

    :cond_5
    nop

    .line 340
    const-string v0, "Pixel 6a (Default)"

    return-object v0
.end method

.method private static parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 1188
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1189
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1190
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1192
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1193
    :catchall_0
    move-exception v0

    .line 1195
    :cond_1
    invoke-static {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static parsePropString(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 8

    .line 1200
    const-string v0, "\'"

    const-string v1, "\""

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1201
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/StringReader;

    invoke-direct {v5, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1203
    :cond_0
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 1204
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1205
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "#"

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 1206
    :cond_1
    const/16 v5, 0x3d

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 1207
    if-lez v5, :cond_5

    .line 1208
    const/4 v6, 0x0

    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1209
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1210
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

    .line 1211
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    sub-int/2addr v5, v7

    invoke-virtual {p0, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1213
    :cond_4
    invoke-virtual {v3, v6, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1215
    :cond_5
    goto :goto_0

    .line 1216
    :cond_6
    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p0, :cond_7

    move-object v2, v3

    :cond_7
    return-object v2

    .line 1217
    :catchall_0
    move-exception p0

    .line 1218
    return-object v2
.end method

.method private static readFileToString(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 1223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1224
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1226
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1227
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1229
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1230
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1229
    return-object p0

    .line 1224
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

    .line 1230
    :catchall_2
    move-exception p0

    .line 1231
    const/4 p0, 0x0

    return-object p0
.end method

.method private readUriToString(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 4

    .line 1118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1119
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1120
    :try_start_1
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1122
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1123
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1125
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1126
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_1

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1125
    :cond_1
    return-object v0

    .line 1119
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
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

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
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 1126
    :catchall_4
    move-exception p1

    .line 1128
    :try_start_9
    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1129
    new-instance p1, Ljava/io/File;

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1130
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1131
    invoke-static {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    return-object p1

    .line 1134
    :catchall_5
    move-exception p1

    :cond_3
    nop

    .line 1135
    const/4 p1, 0x0

    return-object p1
.end method

.method private removeKeyboxFile()V
    .locals 3

    .line 980
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 981
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/keybox.xml"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 982
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/keybox.xml"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 983
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 984
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 985
    const-string v1, "Custom keybox removed. Using device hardware TEE."

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 986
    return-void
.end method

.method private restartConfiguredProcesses()V
    .locals 8

    .line 1158
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1159
    if-nez v0, :cond_0

    return-void

    .line 1161
    :cond_0
    :try_start_0
    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 1162
    if-nez v0, :cond_1

    return-void

    .line 1164
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1165
    const-string v2, "com.google.android.gms"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1166
    const-string v2, "com.android.vending"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1167
    const-string v2, "com.google.android.apps.photos"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1169
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v2

    .line 1170
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 1171
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1172
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1173
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1174
    :cond_2
    goto :goto_0

    .line 1176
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

    .line 1178
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "forceStopPackage"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1179
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1182
    goto :goto_2

    .line 1180
    :catchall_0
    move-exception v3

    .line 1181
    :try_start_2
    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1183
    :goto_2
    goto :goto_1

    .line 1184
    :catchall_1
    move-exception v0

    :cond_4
    nop

    .line 1185
    return-void
.end method

.method private restartGmsProcesses()V
    .locals 8

    .line 1140
    const-string v0, "com.android.vending"

    const-string v1, "com.google.android.gms"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 1141
    if-nez v2, :cond_0

    return-void

    .line 1143
    :cond_0
    :try_start_0
    const-string v3, "activity"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1144
    if-eqz v2, :cond_1

    .line 1146
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "forceStopPackage"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1147
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1148
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1152
    goto :goto_0

    .line 1149
    :catchall_0
    move-exception v3

    .line 1150
    :try_start_2
    invoke-virtual {v2, v1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    .line 1151
    invoke-virtual {v2, v0}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 1154
    :catchall_1
    move-exception v0

    :cond_1
    :goto_0
    nop

    .line 1155
    return-void
.end method

.method private saveAppConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 7

    .line 544
    const-string v0, "custom"

    const-string v1, "pif"

    const-string v2, "preset"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 545
    if-eqz v3, :cond_5

    if-nez p1, :cond_0

    goto :goto_3

    .line 547
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v4

    .line 548
    const-string v5, "none"

    invoke-virtual {v5, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 549
    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_1

    .line 550
    :cond_1
    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "mode"

    if-eqz v5, :cond_2

    .line 551
    :try_start_1
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 552
    invoke-virtual {p2, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 553
    invoke-virtual {v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 554
    goto :goto_1

    :cond_2
    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 555
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 556
    invoke-virtual {p2, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 557
    invoke-virtual {p2, v2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 558
    invoke-virtual {v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 559
    :cond_3
    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    if-eqz p4, :cond_4

    .line 560
    invoke-virtual {p4}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object p2

    .line 561
    invoke-virtual {p2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 562
    const-string p3, "profile_id"

    iget-object p4, p4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 563
    invoke-virtual {v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 559
    :cond_4
    :goto_0
    nop

    .line 565
    :goto_1
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "sys_spoof_apps_json"

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 566
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 567
    :catchall_0
    move-exception p1

    :goto_2
    nop

    .line 568
    return-void

    .line 545
    :cond_5
    :goto_3
    return-void
.end method

.method private saveCustomProfile(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 4

    .line 481
    const-string v0, "sys_spoof_custom_profiles_json"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 482
    if-eqz v1, :cond_2

    if-nez p1, :cond_0

    goto :goto_2

    .line 485
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 486
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 487
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 489
    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 491
    :goto_0
    iget-object v2, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->toJson()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v3, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 492
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 493
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 494
    :catchall_0
    move-exception p1

    :goto_1
    nop

    .line 495
    return-void

    .line 482
    :cond_2
    :goto_2
    return-void
.end method

.method private saveKeyboxContent(Ljava/lang/String;)V
    .locals 6

    .line 1087
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1089
    const/4 v1, 0x1

    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v2

    .line 1090
    invoke-virtual {v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v2

    .line 1091
    new-instance v3, Ljava/io/ByteArrayInputStream;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v2, v3}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v2

    .line 1092
    invoke-interface {v2}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/Element;->normalize()V

    .line 1094
    const-string v3, "Certificate"

    invoke-interface {v2, v3}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v2

    .line 1095
    invoke-interface {v2}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v3

    if-nez v3, :cond_0

    .line 1096
    const-string p1, "No <Certificate> elements found in XML"

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1097
    return-void

    .line 1100
    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/system/keybox.xml"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1101
    invoke-static {v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1102
    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1104
    new-instance v3, Ljava/io/File;

    const-string v5, "/data/local/tmp/keybox.xml"

    invoke-direct {v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1105
    invoke-static {v3, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1106
    invoke-virtual {v3, v1, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1108
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1109
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 1110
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

    .line 1114
    goto :goto_0

    .line 1112
    :catchall_0
    move-exception p1

    .line 1113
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

    .line 1115
    :goto_0
    return-void
.end method

.method private savePifContent(Ljava/lang/String;)V
    .locals 12

    .line 1042
    const-string v0, "Google"

    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1044
    const/4 v2, 0x0

    :try_start_0
    invoke-static {p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->parseJsonOrProp(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1045
    const/4 v3, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_0

    .line 1050
    :cond_0
    const-string v4, "FINGERPRINT"

    const-string v5, "google/bluejay_beta/bluejay:CANARY/ZP11.260918.007/16484274:user/release-keys"

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1051
    const-string v5, "MODEL"

    const-string v6, "Pixel 6a"

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1052
    const-string v6, "BRAND"

    invoke-virtual {p1, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1053
    const-string v7, "MANUFACTURER"

    invoke-virtual {p1, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1054
    const-string v7, "DEVICE"

    const-string v8, "bluejay"

    invoke-virtual {p1, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1055
    const-string v8, "PRODUCT"

    const-string v9, "bluejay_beta"

    invoke-virtual {p1, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1056
    const-string v9, "SECURITY_PATCH"

    const-string v10, "2026-10-05"

    invoke-virtual {p1, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1057
    const-string v10, "DEVICE_INITIAL_SDK_INT"

    const-string v11, "32"

    invoke-virtual {p1, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1059
    const-string v11, "persist.sys.spoof.fingerprint"

    invoke-static {v11, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1060
    const-string v4, "persist.sys.spoof.model"

    invoke-static {v4, v5}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1061
    const-string v4, "persist.sys.spoof.brand"

    invoke-static {v4, v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1062
    const-string v4, "persist.sys.spoof.manuf"

    invoke-static {v4, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1063
    const-string v0, "persist.sys.spoof.device"

    invoke-static {v0, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1064
    const-string v0, "persist.sys.spoof.product"

    invoke-static {v0, v8}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1065
    const-string v0, "persist.sys.spoof.patch"

    invoke-static {v0, v9}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1066
    const-string v0, "persist.sys.spoof.sdk"

    invoke-static {v0, v10}, Lcom/android/settings/spoof/SpoofSettingsFragment;->setPropSafe(Ljava/lang/String;Ljava/lang/String;)V

    .line 1068
    new-instance v0, Ljava/io/File;

    const-string v4, "/data/system/pif.json"

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1069
    const/4 v4, 0x2

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1070
    invoke-virtual {v0, v3, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1072
    new-instance v0, Ljava/io/File;

    const-string v6, "/data/local/tmp/pif.json"

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1073
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->writeStringToFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1074
    invoke-virtual {v0, v3, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 1076
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->restartGmsProcesses()V

    .line 1077
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 1079
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Profile loaded: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1083
    goto :goto_1

    .line 1046
    :cond_1
    :goto_0
    const-string p1, "Invalid JSON or PROP format"

    invoke-static {v1, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1047
    return-void

    .line 1081
    :catchall_0
    move-exception p1

    .line 1082
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed saving profile: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1084
    :goto_1
    return-void
.end method

.method private static setPropSafe(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 139
    :try_start_0
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    goto :goto_0

    .line 140
    :catchall_0
    move-exception p1

    .line 141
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

    .line 143
    :goto_0
    return-void
.end method

.method private showAppManagerDialog()V
    .locals 15

    .line 597
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 598
    if-nez v0, :cond_0

    return-void

    .line 600
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 601
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v2

    .line 602
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 603
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    .line 604
    iget-object v6, v5, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->id:Ljava/lang/String;

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    goto :goto_0

    .line 607
    :cond_1
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadAppConfigs()Lorg/json/JSONObject;

    move-result-object v4

    .line 610
    new-instance v5, Landroid/content/Intent;

    const-string v6, "android.intent.action.MAIN"

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 611
    const-string v6, "android.intent.category.LAUNCHER"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 612
    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v5

    .line 614
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 615
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 617
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/pm/ResolveInfo;

    .line 618
    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v10, :cond_3

    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    .line 619
    iget-object v10, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 620
    invoke-virtual {v9, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v10

    .line 621
    invoke-virtual {v9, v1}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    .line 622
    iget-object v12, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v12, v12, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 623
    invoke-direct {p0, v12, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    .line 624
    new-instance v13, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    iget-object v14, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v14, v14, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz v10, :cond_2

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    iget-object v9, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v9, v9, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    :goto_2
    invoke-direct {v13, v14, v9, v11, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 626
    :cond_3
    goto :goto_1

    .line 629
    :cond_4
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    .line 630
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 631
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 632
    invoke-interface {v7, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    .line 634
    :try_start_0
    invoke-virtual {v1, v9, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v10

    .line 635
    invoke-virtual {v10, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v11

    .line 636
    invoke-virtual {v10, v1}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    .line 637
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 638
    invoke-direct {p0, v12, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getProfileDisplayName(Lorg/json/JSONObject;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    .line 639
    new-instance v13, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    if-eqz v11, :cond_5

    invoke-interface {v11}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_4

    :cond_5
    move-object v11, v9

    :goto_4
    invoke-direct {v13, v9, v11, v10, v12}, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 640
    invoke-interface {v7, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    .line 641
    :catchall_0
    move-exception v9

    :goto_5
    nop

    .line 643
    :cond_6
    goto :goto_3

    .line 645
    :cond_7
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$5;

    invoke-direct {v1}, Lcom/android/settings/spoof/SpoofSettingsFragment$5;-><init>()V

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 648
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 649
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 650
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 651
    div-int/lit8 v5, v4, 0x2

    invoke-virtual {v1, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 653
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 654
    const-string v6, "Search applications..."

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 655
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 656
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 658
    new-instance v6, Landroid/widget/ListView;

    invoke-direct {v6, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 659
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

    .line 660
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 661
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 662
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setFastScrollEnabled(Z)V

    .line 663
    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setNestedScrollingEnabled(Z)V

    .line 664
    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$1;

    invoke-direct {v3, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$1;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v6, v3}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 676
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 678
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 680
    new-instance v7, Lcom/android/settings/spoof/SpoofSettingsFragment$2;

    invoke-direct {v7, p0, v3, v0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment$2;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Landroid/content/Context;I)V

    .line 759
    invoke-virtual {v6, v7}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 762
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$3;

    invoke-direct {v4, p0, v3, v8, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$3;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v5, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 784
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$6;

    invoke-direct {v4, p0, v3, v2, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$6;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v6, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 791
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 792
    const-string v0, "Application Device Profiles"

    invoke-virtual {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 793
    invoke-virtual {v0, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$7;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$7;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 794
    const-string v2, "Done"

    invoke-virtual {v0, v2, v1}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 798
    invoke-virtual {v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 799
    return-void
.end method

.method private showCustomProfileActionsDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 4

    .line 892
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 893
    if-nez v0, :cond_0

    return-void

    .line 895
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

    .line 896
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    .line 897
    invoke-virtual {v2, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$0;

    invoke-direct {v3, p0, p1, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment$0;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Landroid/content/Context;)V

    .line 898
    invoke-virtual {v2, v1, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$4;

    invoke-direct {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$4;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 909
    const-string v1, "Cancel"

    invoke-virtual {p1, v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 912
    invoke-virtual {p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 913
    return-void
.end method

.method private showCustomProfilesManagerDialog()V
    .locals 9

    .line 859
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 860
    if-nez v0, :cond_0

    return-void

    .line 862
    :cond_0
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v1

    .line 863
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 864
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 866
    const-string v4, "Add new device profile"

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 867
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$14;

    invoke-direct {v4, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$14;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 871
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    .line 872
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

    .line 873
    new-instance v5, Lcom/android/settings/spoof/SpoofSettingsFragment$15;

    invoke-direct {v5, p0, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment$15;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 876
    goto :goto_0

    .line 878
    :cond_1
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/CharSequence;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    .line 880
    new-instance v2, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 881
    const-string v0, "Custom Device Profiles"

    invoke-virtual {v2, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/android/settings/spoof/SpoofSettingsFragment$16;

    invoke-direct {v2, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$16;-><init>(Ljava/util/List;)V

    .line 882
    invoke-virtual {v0, v1, v2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 887
    const-string v1, "Close"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 888
    invoke-virtual {v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 889
    return-void
.end method

.method private showEditCustomProfileDialog(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 11

    .line 916
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v8

    .line 917
    if-nez v8, :cond_0

    return-void

    .line 919
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 920
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 921
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 922
    div-int/lit8 v2, v1, 0x2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 924
    if-eqz p1, :cond_1

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->name:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    const-string v2, "Profile Name"

    invoke-direct {p0, v8, v0, v2, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 925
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

    .line 926
    if-eqz p1, :cond_3

    iget-object v4, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->model:Ljava/lang/String;

    goto :goto_2

    :cond_3
    const-string v4, "ASUS_AI2401_A"

    :goto_2
    const-string v5, "Model (ro.product.model)"

    invoke-direct {p0, v8, v0, v5, v4}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    .line 927
    if-eqz p1, :cond_4

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->brand:Ljava/lang/String;

    :cond_4
    const-string v5, "Brand (ro.product.brand)"

    invoke-direct {p0, v8, v0, v5, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v5

    .line 928
    if-eqz p1, :cond_5

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->device:Ljava/lang/String;

    goto :goto_3

    :cond_5
    const-string v1, "AI2401_A"

    :goto_3
    const-string v6, "Device (ro.product.device)"

    invoke-direct {p0, v8, v0, v6, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v6

    .line 929
    if-eqz p1, :cond_6

    iget-object v1, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;->product:Ljava/lang/String;

    goto :goto_4

    :cond_6
    const-string v1, "WW_AI2401_A"

    :goto_4
    const-string v7, "Product (ro.product.name)"

    invoke-direct {p0, v8, v0, v7, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->createLabeledInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v7

    .line 931
    new-instance v1, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v8}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 932
    if-eqz p1, :cond_7

    const-string v9, "Edit Profile"

    goto :goto_5

    :cond_7
    const-string v9, "New Device Profile"

    :goto_5
    invoke-virtual {v1, v9}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 933
    invoke-virtual {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v10

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$28;

    move-object v1, p0

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, Lcom/android/settings/spoof/SpoofSettingsFragment$28;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    .line 934
    const-string p1, "Save"

    invoke-virtual {v10, p1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$29;

    invoke-direct {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$29;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    .line 954
    const-string v1, "Cancel"

    invoke-virtual {p1, v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 957
    invoke-virtual {p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 958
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

    .line 802
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 803
    if-nez v0, :cond_0

    return-void

    .line 805
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 806
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 808
    sget-object v3, Lcom/android/settings/spoof/SpoofSettingsFragment;->PRESETS:[[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_1

    aget-object v7, v3, v6

    .line 809
    const/4 v8, 0x1

    aget-object v8, v7, v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 810
    aget-object v8, v7, v5

    .line 811
    new-instance v9, Lcom/android/settings/spoof/SpoofSettingsFragment$9;

    invoke-direct {v9, p0, v8, p1, v7}, Lcom/android/settings/spoof/SpoofSettingsFragment$9;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Ljava/lang/String;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;[Ljava/lang/String;)V

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 808
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 826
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

    .line 827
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

    .line 828
    new-instance v4, Lcom/android/settings/spoof/SpoofSettingsFragment$10;

    invoke-direct {v4, p0, p1, v3}, Lcom/android/settings/spoof/SpoofSettingsFragment$10;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 832
    goto :goto_1

    .line 834
    :cond_2
    const-string p2, "Create new custom profile..."

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 835
    new-instance p2, Lcom/android/settings/spoof/SpoofSettingsFragment$11;

    invoke-direct {p2, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$11;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 839
    new-array p2, v5, [Ljava/lang/CharSequence;

    invoke-interface {v1, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/CharSequence;

    .line 841
    new-instance v1, Lmiuix/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Lmiuix/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p1, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    .line 842
    invoke-virtual {v1, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/android/settings/spoof/SpoofSettingsFragment$12;

    invoke-direct {v3, v2, v0, p1, p3}, Lcom/android/settings/spoof/SpoofSettingsFragment$12;-><init>(Ljava/util/List;Landroid/content/Context;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Ljava/lang/Runnable;)V

    .line 843
    invoke-virtual {v1, p2, v3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 850
    const-string p2, "Cancel"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lmiuix/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lmiuix/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 851
    invoke-virtual {p1}, Lmiuix/appcompat/app/AlertDialog$Builder;->show()Lmiuix/appcompat/app/AlertDialog;

    .line 852
    return-void
.end method

.method private updateSummaries()V
    .locals 4

    .line 288
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_0

    .line 289
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadPifValueString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_1

    .line 292
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadKeyboxValueString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setValue(Ljava/lang/String;)V

    .line 294
    :cond_1
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    const-string v1, "None"

    if-eqz v0, :cond_3

    .line 295
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getConfiguredAppCount()I

    move-result v0

    .line 296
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

    .line 298
    :cond_3
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_5

    .line 299
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->loadCustomProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 300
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

    .line 302
    :cond_5
    return-void
.end method

.method private static writeStringToFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 1237
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1238
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1239
    :cond_0
    new-instance v0, Ljava/io/FileWriter;

    invoke-direct {v0, p0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1240
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1241
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    .line 1242
    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 1239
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
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1243
    :catchall_2
    move-exception p0

    :goto_1
    nop

    .line 1244
    return-void
.end method


# virtual methods
.method public getMetricsCategory()I
    .locals 1

    .line 134
    const/4 v0, 0x0

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1009
    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 1010
    const/4 v0, -0x1

    if-ne p2, v0, :cond_9

    if-eqz p3, :cond_9

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 1014
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 1015
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    .line 1016
    if-nez p3, :cond_1

    return-void

    .line 1019
    :cond_1
    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0, p3, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->readUriToString(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 1020
    const/4 v1, 0x0

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    .line 1025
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

    .line 1026
    :cond_4
    if-nez v1, :cond_6

    const/16 v2, 0x3ea

    if-ne p1, v2, :cond_5

    goto :goto_0

    .line 1033
    :cond_5
    invoke-direct {p0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->savePifContent(Ljava/lang/String;)V

    goto :goto_1

    .line 1027
    :cond_6
    :goto_0
    if-eqz v1, :cond_7

    .line 1028
    invoke-direct {p0, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->saveKeyboxContent(Ljava/lang/String;)V

    goto :goto_1

    .line 1030
    :cond_7
    const-string p1, "File does not contain valid Keybox XML"

    invoke-static {p3, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1038
    :goto_1
    goto :goto_3

    .line 1021
    :cond_8
    :goto_2
    const-string p1, "Selected file is empty"

    invoke-static {p3, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1022
    return-void

    .line 1036
    :catchall_0
    move-exception p1

    .line 1037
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

    .line 1039
    :goto_3
    return-void

    .line 1011
    :cond_9
    :goto_4
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 147
    invoke-super {p0, p1}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 149
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 150
    if-nez p1, :cond_0

    return-void

    .line 152
    :cond_0
    invoke-virtual {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "xml"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "device_spoof_pif_settings"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 153
    if-eqz v0, :cond_1

    .line 154
    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->addPreferencesFromResource(I)V

    .line 158
    :cond_1
    const-string v0, "persist.sys.spoof.master"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 159
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 160
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 161
    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$17;

    invoke-direct {v0, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$17;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 180
    :cond_2
    const-string v0, "persist.sys.spoof.pif_gms"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 181
    if-eqz v1, :cond_3

    .line 182
    const/4 v3, 0x1

    invoke-static {v0, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 183
    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;

    invoke-direct {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$19;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 191
    :cond_3
    const-string v0, "persist.sys.spoof.pif_vending"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 192
    if-eqz v1, :cond_4

    .line 193
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 194
    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$20;

    invoke-direct {v0, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$20;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 202
    :cond_4
    const-string v0, "persist.sys.spoof.photos"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;

    .line 203
    if-eqz v1, :cond_5

    .line 204
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setChecked(Z)V

    .line 205
    new-instance v0, Lcom/android/settings/spoof/SpoofSettingsFragment$21;

    invoke-direct {v0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$21;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Lcom/android/settingslib/miuisettings/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 218
    :cond_5
    const-string v0, "select_pif_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    .line 219
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_6

    .line 220
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectPifPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$22;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$22;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 226
    :cond_6
    const-string v0, "clear_pif_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 227
    if-eqz v0, :cond_7

    .line 228
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$23;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$23;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 235
    :cond_7
    const-string v0, "select_keybox_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    .line 236
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_8

    .line 237
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mSelectKeyboxPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$24;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$24;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 243
    :cond_8
    const-string v0, "clear_keybox_file"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 244
    if-eqz v0, :cond_9

    .line 245
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$25;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$25;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 252
    :cond_9
    const-string v0, "manage_app_spoof"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    .line 253
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_a

    .line 254
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageAppsPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$26;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$26;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 260
    :cond_a
    const-string v0, "manage_custom_profiles"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    .line 261
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    if-eqz v0, :cond_b

    .line 262
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment;->mManageProfilesPref:Lcom/android/settingslib/miuisettings/preference/ValuePreference;

    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$27;

    invoke-direct {v1, p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$27;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V

    invoke-virtual {v0, v1}, Lcom/android/settingslib/miuisettings/preference/ValuePreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 269
    :cond_b
    const-string v0, "kill_spoofed_apps"

    invoke-virtual {p0, v0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 270
    if-eqz v0, :cond_c

    .line 271
    new-instance v1, Lcom/android/settings/spoof/SpoofSettingsFragment$18;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/spoof/SpoofSettingsFragment$18;-><init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 278
    :cond_c
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 279
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 283
    invoke-super {p0}, Lcom/android/settings/MiuiSettingsPreferenceFragment;->onResume()V

    .line 284
    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment;->updateSummaries()V

    .line 285
    return-void
.end method
