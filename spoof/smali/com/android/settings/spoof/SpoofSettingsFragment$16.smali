.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$showCustomProfilesManagerDialog$22"
    proto = "(Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$16;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    invoke-static {v0, v1}, Lcom/android/settings/spoof/SpoofSettingsFragment;->$r8$lambda$XxvmSbsPK5UidQoEglgTGXYbulA(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method
