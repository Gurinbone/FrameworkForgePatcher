.class public final synthetic Lcom/android/settings/spoof/SpoofSettingsFragment$24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/android/settings/spoof/SpoofSettingsFragment;"
    method = "lambda$onCreate$4"
    proto = "(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$24;->f$0:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/android/settings/spoof/SpoofSettingsFragment;->lambda$onCreate$4(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
