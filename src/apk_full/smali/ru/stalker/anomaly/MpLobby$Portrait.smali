.class final Lru/stalker/anomaly/MpLobby$Portrait;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Portrait"
.end annotation


# instance fields
.field private bmp:Landroid/graphics/Bitmap;

.field online:Z

.field private final p:Landroid/graphics/Paint;

.field private sel:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1531
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1530
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$Portrait;->p:Landroid/graphics/Paint;

    const/4 p1, 0x1

    .line 1531
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/MpLobby$Portrait;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 1534
    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$Portrait;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$Portrait;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float/2addr v0, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v5, v0, v3

    sub-float/2addr v1, v2

    div-float v6, v1, v3

    .line 1535
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$Portrait;->bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    new-instance v1, Landroid/graphics/RectF;

    add-float v3, v5, v2

    add-float v4, v6, v2

    invoke-direct {v1, v5, v6, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby$Portrait;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {p1, v0, v4, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1536
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$Portrait;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1537
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$Portrait;->p:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lru/stalker/anomaly/MpLobby$Portrait;->sel:Z

    if-eqz v1, :cond_1

    const v1, 0x3da3d70a    # 0.08f

    goto :goto_0

    :cond_1
    const v1, 0x3d23d70a    # 0.04f

    :goto_0
    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1538
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$Portrait;->p:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lru/stalker/anomaly/MpLobby$Portrait;->sel:Z

    if-eqz v1, :cond_2

    const/16 v1, -0x4076

    goto :goto_1

    :cond_2
    const v1, -0x1168b1

    const/16 v3, 0xaa

    invoke-static {v1, v3}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v1

    :goto_1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    add-float v7, v5, v2

    add-float v8, v6, v2

    .line 1539
    iget-object v9, p0, Lru/stalker/anomaly/MpLobby$Portrait;->p:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1540
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$Portrait;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1541
    iget-boolean p1, p0, Lru/stalker/anomaly/MpLobby$Portrait;->online:Z

    if-eqz p1, :cond_3

    .line 1542
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$Portrait;->p:Landroid/graphics/Paint;

    const v0, -0xb3269c

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const p1, 0x3f5c28f6    # 0.86f

    mul-float/2addr p1, v2

    add-float/2addr v5, p1

    add-float/2addr v6, p1

    const p1, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, p1

    .line 1543
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$Portrait;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v5, v6, v2, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_3
    return-void
.end method

.method set(Landroid/graphics/Bitmap;Z)V
    .locals 0

    .line 1532
    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$Portrait;->bmp:Landroid/graphics/Bitmap;

    iput-boolean p2, p0, Lru/stalker/anomaly/MpLobby$Portrait;->sel:Z

    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$Portrait;->invalidate()V

    return-void
.end method
