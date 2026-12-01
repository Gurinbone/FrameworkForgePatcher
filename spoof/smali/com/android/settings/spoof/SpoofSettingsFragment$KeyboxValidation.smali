.class final Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;
.super Ljava/lang/Object;
.source "SpoofSettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/spoof/SpoofSettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KeyboxValidation"
.end annotation


# instance fields
.field certCount:I

.field crlChecked:Z

.field deviceId:Ljava/lang/String;

.field earliestExpiry:Ljava/lang/String;

.field error:Ljava/lang/String;

.field expired:Z

.field hasEcKey:Z

.field notYetValid:Z

.field revoked:Z

.field revokedDetail:Ljava/lang/String;

.field structureOk:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1978
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1986
    const-string v0, ""

    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->deviceId:Ljava/lang/String;

    .line 1987
    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->earliestExpiry:Ljava/lang/String;

    .line 1988
    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revokedDetail:Ljava/lang/String;

    .line 1989
    iput-object v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->error:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/spoof/SpoofSettingsFragment-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;-><init>()V

    return-void
.end method


# virtual methods
.method isValidForUse()Z
    .locals 1

    .line 1992
    iget-boolean v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->structureOk:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->hasEcKey:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    if-lez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->notYetValid:Z

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revoked:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method statusCode()Ljava/lang/String;
    .locals 1

    .line 1996
    iget-boolean v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->structureOk:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->hasEcKey:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->certCount:I

    if-nez v0, :cond_0

    goto :goto_1

    .line 1997
    :cond_0
    iget-boolean v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->revoked:Z

    if-eqz v0, :cond_1

    const-string p0, "revoked"

    return-object p0

    .line 1998
    :cond_1
    iget-boolean v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->expired:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->notYetValid:Z

    if-eqz v0, :cond_2

    goto :goto_0

    .line 1999
    :cond_2
    iget-boolean p0, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$KeyboxValidation;->crlChecked:Z

    if-eqz p0, :cond_3

    const-string p0, "valid"

    return-object p0

    :cond_3
    const-string p0, "unverified"

    return-object p0

    .line 1998
    :cond_4
    :goto_0
    const-string p0, "expired"

    return-object p0

    .line 1996
    :cond_5
    :goto_1
    const-string p0, "invalid"

    return-object p0
.end method
