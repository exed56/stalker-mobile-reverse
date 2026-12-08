.class final Lru/stalker/anomaly/Stage;
.super Ljava/lang/Object;
.source "Stage.java"


# static fields
.field static final STAGE_H:I = 0x190

.field static final STAGE_W:I = 0x320


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static config(Landroid/content/Context;)Landroid/content/res/Configuration;
    .locals 4

    const/4 v0, 0x0

    .line 23
    :try_start_0
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 24
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 25
    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    .line 26
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 27
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    goto :goto_0

    .line 29
    :cond_0
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 30
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 31
    iget p0, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 32
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    move v3, v1

    move v1, p0

    move p0, v3

    .line 34
    :goto_0
    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    if-lez v2, :cond_2

    if-gtz p0, :cond_1

    goto :goto_1

    :cond_1
    int-to-float p0, p0

    const/high16 v1, 0x43c80000    # 400.0f

    div-float/2addr p0, v1

    int-to-float v1, v2

    const/high16 v2, 0x44480000    # 800.0f

    div-float/2addr v1, v2

    .line 36
    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 37
    new-instance v1, Landroid/content/res/Configuration;

    invoke-direct {v1}, Landroid/content/res/Configuration;-><init>()V

    const/high16 v2, 0x43200000    # 160.0f

    mul-float/2addr p0, v2

    float-to-int p0, p0

    const/16 v2, 0x50

    .line 38
    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v1, Landroid/content/res/Configuration;->densityDpi:I

    const/high16 p0, 0x3f800000    # 1.0f

    .line 39
    iput p0, v1, Landroid/content/res/Configuration;->fontScale:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    :cond_2
    :goto_1
    return-object v0
.end method
