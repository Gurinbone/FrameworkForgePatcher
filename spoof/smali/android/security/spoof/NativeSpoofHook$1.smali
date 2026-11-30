.class Landroid/security/spoof/NativeSpoofHook$1;
.super Ljava/lang/ThreadLocal;
.source "NativeSpoofHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/security/spoof/NativeSpoofHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ThreadLocal<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected initialValue()Ljava/lang/Boolean;
    .locals 0

    .line 106
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method protected bridge synthetic initialValue()Ljava/lang/Object;
    .locals 0

    .line 103
    invoke-virtual {p0}, Landroid/security/spoof/NativeSpoofHook$1;->initialValue()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
