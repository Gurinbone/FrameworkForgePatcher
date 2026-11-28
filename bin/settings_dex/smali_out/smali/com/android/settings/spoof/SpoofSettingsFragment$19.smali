.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$onCreate$1"
    proto = "(Landroidx/preference/Preference;Ljava/lang/Object;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    return-void
.end method


# virtual methods
.method public final onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$19;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    invoke-static {v0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->$r8$lambda$Be93v-q_g0h9ARAlbD1lbxzDBzw(Lcom/android/settings/spoof/SpoofSettingsFragment;Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
