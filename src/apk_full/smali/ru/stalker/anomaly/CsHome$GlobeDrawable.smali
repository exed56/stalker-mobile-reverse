.class final Lru/stalker/anomaly/CsHome$GlobeDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GlobeDrawable"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final size:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 3

    .line 937
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 934
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41500000    # 13.0f

    .line 938
    invoke-static {p1, v1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->size:I

    .line 939
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x3f99999a    # 1.2f

    .line 940
    invoke-static {p1, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 941
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x0

    .line 942
    invoke-virtual {p0, p1, p1, v1, v1}, Lru/stalker/anomaly/CsHome$GlobeDrawable;->setBounds(IIII)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 947
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GlobeDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 948
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    iget-object v2, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    sub-float/2addr v0, v2

    .line 949
    iget-object v2, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 950
    new-instance v2, Landroid/graphics/RectF;

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v0

    sub-float v5, v1, v3

    sub-float v6, v4, v0

    add-float/2addr v3, v1

    add-float v7, v4, v0

    invoke-direct {v2, v5, v6, v3, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    sub-float v3, v1, v0

    add-float v5, v1, v0

    .line 951
    iget-object v7, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->p:Landroid/graphics/Paint;

    move v6, v4

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object v8, v2

    const p1, 0x3f5c28f6    # 0.86f

    mul-float/2addr p1, v0

    sub-float v9, v1, p1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    sub-float v10, v4, v0

    add-float v11, v1, p1

    .line 952
    iget-object v13, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->p:Landroid/graphics/Paint;

    move v12, v10

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v10, v4, v0

    .line 953
    iget-object v13, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->p:Landroid/graphics/Paint;

    move v12, v10

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 957
    iget v0, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 956
    iget v0, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->size:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 958
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 959
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$GlobeDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
