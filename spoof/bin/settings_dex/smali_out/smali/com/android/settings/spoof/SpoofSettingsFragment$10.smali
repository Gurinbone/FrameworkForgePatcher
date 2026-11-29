.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$showProfileChooserDialog$17"
    proto = "(Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

.field public final synthetic f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

.field public final synthetic f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$10;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$10;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$10;->f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$10;->f$0:Lcom/android/settings/spoof/SpoofSettingsFragment;

    iget-object v1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$10;->f$1:Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;

    iget-object v2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$10;->f$2:Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;

    invoke-static {v0, v1, v2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->$r8$lambda$p37vz7Y4nNEVWTVK_qQUtr5aECI(Lcom/android/settings/spoof/SpoofSettingsFragment;Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;Lcom/android/settings/spoof/SpoofSettingsFragment$CustomDeviceProfile;)V

    return-void
.end method
