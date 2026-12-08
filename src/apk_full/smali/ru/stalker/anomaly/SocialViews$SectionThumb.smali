.class final Lru/stalker/anomaly/SocialViews$SectionThumb;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SectionThumb"
.end annotation


# instance fields
.field private final clip:Landroid/graphics/Path;

.field final color:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final sec:Lru/stalker/anomaly/SocialViews$SectionMap$Sec;


# direct methods
.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/SocialViews$SectionMap$Sec;I)V
    .locals 1

    .line 1966
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1961
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    .line 1962
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    .line 1963
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->clip:Landroid/graphics/Path;

    .line 1967
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->sec:Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    .line 1968
    iput p3, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->color:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 1972
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionThumb;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1973
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->sec:Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    iget-object v1, v1, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->game:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sc_zmap_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1974
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionThumb;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionThumb;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1975
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1976
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->clip:Landroid/graphics/Path;

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v0, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    invoke-static {v0, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1977
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1978
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1979
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    const v3, -0xeaecf1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1980
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    if-eqz v1, :cond_2

    .line 1982
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->sec:Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    iget-object v2, v2, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v2, v3

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->sec:Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    iget-object v3, v3, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v3, v5

    .line 1983
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->sec:Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    iget-boolean v5, v5, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->point:Z

    const v6, 0x3df5c28f    # 0.12f

    if-eqz v5, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v6

    goto :goto_0

    :cond_0
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->sec:Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    iget-object v5, v5, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v5, v7

    :goto_0
    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->sec:Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    iget-boolean v7, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->point:Z

    if-eqz v7, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v6

    goto :goto_1

    :cond_1
    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->sec:Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    iget-object v6, v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v6

    .line 1984
    :goto_1
    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v5

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v7

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 1985
    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v5

    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr v7, v5

    .line 1986
    new-instance v5, Landroid/graphics/Rect;

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v6, v8

    sub-float v9, v2, v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    div-float/2addr v7, v8

    sub-float v8, v3, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    add-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v5, v9, v8, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1987
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1988
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v5, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1990
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1991
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1992
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    const v2, 0x3fcccccd    # 1.6f

    invoke-static {v0, v2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1993
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    iget v2, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->color:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1994
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->r:Landroid/graphics/RectF;

    invoke-static {v0, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v0, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v0

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1995
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionThumb;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method
