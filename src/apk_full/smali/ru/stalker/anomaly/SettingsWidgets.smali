.class final Lru/stalker/anomaly/SettingsWidgets;
.super Ljava/lang/Object;
.source "SettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/SettingsWidgets$PresetCard;,
        Lru/stalker/anomaly/SettingsWidgets$TabView;,
        Lru/stalker/anomaly/SettingsWidgets$LoadMeter;,
        Lru/stalker/anomaly/SettingsWidgets$CostView;,
        Lru/stalker/anomaly/SettingsWidgets$SliderView;,
        Lru/stalker/anomaly/SettingsWidgets$OnSlide;,
        Lru/stalker/anomaly/SettingsWidgets$SwitchView;,
        Lru/stalker/anomaly/SettingsWidgets$OnToggle;,
        Lru/stalker/anomaly/SettingsWidgets$SegView;,
        Lru/stalker/anomaly/SettingsWidgets$OnPick;,
        Lru/stalker/anomaly/SettingsWidgets$TileBg;
    }
.end annotation


# static fields
.field static final ACCENT:I = -0x267fc9

.field static final ACCENT_HI:I = -0x1361a2

.field static final ACCENT_LO:I = -0x55a1e0

.field static final COND:Landroid/graphics/Typeface;

.field static final COND_REG:Landroid/graphics/Typeface;

.field static final CREAM:I = -0x161d13

.field static final DIM:I = -0x72655f

.field static final IC_FX:I = 0x2

.field static final IC_IMAGE:I = 0x3

.field static final IC_LIGHT:I = 0x1

.field static final IC_OTHER:I = 0x5

.field static final IC_QUALITY:I = 0x0

.field static final IC_TOUCH:I = 0x4

.field static final INK:I = -0xefe8e4

.field static final TEXT:I = -0x231b19

.field static final TILE_BOT:I = -0xf6f1ee

.field static final TILE_TOP:I = -0xe2e3ea

.field static final TRACK:I = -0xeaebf1

.field static final TRACK_EDGE:I = -0xc5c7d4


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    .line 29
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    .line 30
    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static alpha(IF)I
    .locals 1

    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, p1

    .line 56
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method static dp(Landroid/content/Context;F)F
    .locals 1

    .line 35
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method static loadColor(F)I
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    .line 44
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v1, p0, v0

    const/high16 v2, 0x40000000    # 2.0f

    const v3, -0x267fc9

    if-gez v1, :cond_0

    mul-float/2addr p0, v2

    const v0, -0x8241a6

    .line 46
    invoke-static {v0, v3, p0}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result p0

    return p0

    :cond_0
    sub-float/2addr p0, v0

    mul-float/2addr p0, v2

    const v0, -0x1fa9c6

    invoke-static {v3, v0, p0}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result p0

    return p0
.end method

.method static mix(IIF)I
    .locals 5

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 p1, p1, 0xff

    int-to-float v4, v0

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v4, v0

    .line 52
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    const/high16 v2, -0x1000000

    or-int/2addr v0, v2

    int-to-float v2, v1

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    int-to-float v1, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method static sp(Landroid/content/Context;F)F
    .locals 1

    .line 39
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method
