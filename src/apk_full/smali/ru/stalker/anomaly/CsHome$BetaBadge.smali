.class final Lru/stalker/anomaly/CsHome$BetaBadge;
.super Landroid/view/View;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BetaBadge"
.end annotation


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private final dst:Landroid/graphics/RectF;

.field private final paint:Landroid/graphics/Paint;

.field private final shine:Landroid/graphics/Paint;

.field private final t0:J


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 3

    .line 60
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 54
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$BetaBadge;->paint:Landroid/graphics/Paint;

    .line 55
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$BetaBadge;->shine:Landroid/graphics/Paint;

    .line 56
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/CsHome$BetaBadge;->dst:Landroid/graphics/RectF;

    .line 57
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/anomaly/CsHome$BetaBadge;->t0:J

    .line 61
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/CsHome$BetaBadge;->bmp:Landroid/graphics/Bitmap;

    .line 62
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    .line 66
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->bmp:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 67
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->t0:J

    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float v7, v1, v2

    const v1, 0x40266666    # 2.6f

    mul-float/2addr v1, v7

    float-to-double v1, v1

    .line 68
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    add-float v8, v1, v2

    .line 69
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$BetaBadge;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$BetaBadge;->getHeight()I

    move-result v1

    int-to-float v5, v1

    .line 70
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v4, v1

    iget-object v2, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v5, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f8a3d71    # 1.08f

    div-float/2addr v1, v2

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v2, v8

    const/high16 v9, 0x3f800000    # 1.0f

    add-float/2addr v2, v9

    mul-float/2addr v1, v2

    .line 71
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v10, v2, v1

    iget-object v2, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    const v1, 0x3fa66666    # 1.3f

    mul-float/2addr v1, v7

    float-to-double v11, v1

    .line 72
    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v1, v11

    mul-float/2addr v1, v5

    const v3, 0x3cf5c28f    # 0.03f

    mul-float/2addr v1, v3

    .line 73
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->dst:Landroid/graphics/RectF;

    sub-float v6, v4, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v6, v11

    sub-float v12, v5, v2

    div-float/2addr v12, v11

    add-float/2addr v12, v1

    add-float v13, v4, v10

    div-float/2addr v13, v11

    add-float/2addr v2, v5

    div-float/2addr v2, v11

    add-float/2addr v2, v1

    invoke-virtual {v3, v6, v12, v13, v2}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object/from16 v1, p1

    .line 74
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v2

    .line 75
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x42480000    # 50.0f

    mul-float/2addr v8, v4

    const/high16 v4, 0x434d0000    # 205.0f

    add-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 76
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->bmp:Landroid/graphics/Bitmap;

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->dst:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const v3, 0x4059999a    # 3.4f

    rem-float/2addr v7, v3

    const v3, 0x3f8ccccd    # 1.1f

    div-float/2addr v7, v3

    cmpg-float v3, v7, v9

    if-gez v3, :cond_1

    .line 79
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->dst:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v10

    sub-float/2addr v3, v4

    const v4, 0x3fcccccd    # 1.6f

    mul-float/2addr v4, v10

    mul-float/2addr v4, v7

    add-float/2addr v3, v4

    .line 80
    iget-object v4, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->shine:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const v5, 0x3e23d70a    # 0.16f

    mul-float/2addr v10, v5

    sub-float v12, v3, v10

    add-float v14, v3, v10

    const v3, -0x5f000001

    const v5, 0xffffff

    filled-new-array {v5, v3, v5}, [I

    move-result-object v16

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 82
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->dst:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$BetaBadge;->shine:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 84
    :cond_1
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 85
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$BetaBadge;->isShown()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$BetaBadge;->postInvalidateOnAnimation()V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 89
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 90
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$BetaBadge;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$BetaBadge;->invalidate()V

    :cond_0
    return-void
.end method
