.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    check-cast p2, Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    invoke-static {p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$loadCustomProfiles$18(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)I

    move-result p0

    return p0
.end method
