.class final Lru/stalker/anomaly/CopWidgets;
.super Ljava/lang/Object;
.source "CopWidgets.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/CopWidgets$PdaCard;,
        Lru/stalker/anomaly/CopWidgets$ChannelBadge;,
        Lru/stalker/anomaly/CopWidgets$DonateBadge;,
        Lru/stalker/anomaly/CopWidgets$SocialTile;,
        Lru/stalker/anomaly/CopWidgets$MenuTile;,
        Lru/stalker/anomaly/CopWidgets$MenuLink;,
        Lru/stalker/anomaly/CopWidgets$PlayButton;
    }
.end annotation


# static fields
.field static final AMBER:I = -0x1776c4

.field static final AMBER_DEEP:I = -0x4ea2e7

.field static final AMBER_HI:I = -0x54981

.field static final CREAM:I = -0x141b11

.field static final DIM:I = -0x636879

.field static final GLASS:I = -0x33f5f4f3

.field static final GREEN:I = -0x741f86

.field static final RED:I = -0x95ab

.field static final TEAL:I = -0x3561


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dp(Landroid/content/Context;F)F
    .locals 1

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method static mix(IIF)I
    .locals 7

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v2, p0, 0xff

    ushr-int/lit8 p0, p0, 0x18

    shr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    and-int/lit16 v5, p1, 0xff

    ushr-int/lit8 p1, p1, 0x18

    int-to-float v6, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v6, p0

    .line 859
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result p0

    shl-int/lit8 p0, p0, 0x18

    int-to-float p1, v0

    sub-int/2addr v3, v0

    int-to-float v0, v3

    mul-float/2addr v0, p2

    add-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    int-to-float p1, v1

    sub-int/2addr v4, v1

    int-to-float v0, v4

    mul-float/2addr v0, p2

    add-float/2addr p1, v0

    .line 860
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    int-to-float p1, v2

    sub-int/2addr v5, v2

    int-to-float v0, v5

    mul-float/2addr v0, p2

    add-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    or-int/2addr p0, p1

    return p0
.end method
