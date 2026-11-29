.class public Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;
.super Ljava/lang/Object;
.source "SpoofSettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/spoof/SpoofSettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppItem"
.end annotation


# instance fields
.field public assignedProfileName:Ljava/lang/String;

.field public final icon:Landroid/graphics/drawable/Drawable;

.field public final label:Ljava/lang/String;

.field public final packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V
    .locals 0

    .line 453
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 454
    iput-object p1, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->packageName:Ljava/lang/String;

    .line 455
    iput-object p2, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->label:Ljava/lang/String;

    .line 456
    iput-object p3, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 457
    iput-object p4, p0, Lcom/android/settings/spoof/SpoofSettingsFragment$AppItem;->assignedProfileName:Ljava/lang/String;

    .line 458
    return-void
.end method
