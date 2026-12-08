.class final Lru/stalker/anomaly/PlateDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "PlateDrawable.java"


# static fields
.field static final BRASS:Landroid/graphics/ColorFilter;

.field private static final BRASS_PRESSED:Landroid/graphics/ColorFilter;

.field private static final PRESSED:Landroid/graphics/ColorFilter;


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private final brass:Z

.field private final capFrac:F

.field private final dst:Landroid/graphics/RectF;

.field private final paint:Landroid/graphics/Paint;

.field private pressed:Z

.field private final src:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 19
    new-instance v0, Landroid/graphics/LightingColorFilter;

    const v1, -0x1e5404

    const/16 v2, 0x1626

    invoke-direct {v0, v1, v2}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    sput-object v0, Lru/stalker/anomaly/PlateDrawable;->PRESSED:Landroid/graphics/ColorFilter;

    .line 22
    new-instance v0, Landroid/graphics/LightingColorFilter;

    const v1, -0x3da808

    const v2, 0x32643

    invoke-direct {v0, v1, v2}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    sput-object v0, Lru/stalker/anomaly/PlateDrawable;->BRASS:Landroid/graphics/ColorFilter;

    .line 23
    new-instance v0, Landroid/graphics/LightingColorFilter;

    const v1, -0x2e8006

    const v2, 0x460b57

    invoke-direct {v0, v1, v2}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    sput-object v0, Lru/stalker/anomaly/PlateDrawable;->BRASS_PRESSED:Landroid/graphics/ColorFilter;

    return-void
.end method

.method constructor <init>(Landroid/graphics/Bitmap;F)V
    .locals 1

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1, p2, v0}, Lru/stalker/anomaly/PlateDrawable;-><init>(Landroid/graphics/Bitmap;FZ)V

    return-void
.end method

.method constructor <init>(Landroid/graphics/Bitmap;FZ)V
    .locals 2

    .line 36
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/PlateDrawable;->paint:Landroid/graphics/Paint;

    .line 29
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/PlateDrawable;->src:Landroid/graphics/Rect;

    .line 30
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/PlateDrawable;->dst:Landroid/graphics/RectF;

    .line 37
    iput-object p1, p0, Lru/stalker/anomaly/PlateDrawable;->bmp:Landroid/graphics/Bitmap;

    .line 38
    iput p2, p0, Lru/stalker/anomaly/PlateDrawable;->capFrac:F

    .line 39
    iput-boolean p3, p0, Lru/stalker/anomaly/PlateDrawable;->brass:Z

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 44
    invoke-virtual {p0}, Lru/stalker/anomaly/PlateDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 45
    iget-object v1, p0, Lru/stalker/anomaly/PlateDrawable;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, p0, Lru/stalker/anomaly/PlateDrawable;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v3, v1

    .line 46
    iget v4, p0, Lru/stalker/anomaly/PlateDrawable;->capFrac:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v4, v3

    .line 48
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    int-to-float v6, v2

    div-float/2addr v5, v6

    mul-float/2addr v4, v5

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-float v4, v4

    .line 49
    iget-object v5, p0, Lru/stalker/anomaly/PlateDrawable;->paint:Landroid/graphics/Paint;

    iget-boolean v6, p0, Lru/stalker/anomaly/PlateDrawable;->brass:Z

    if-eqz v6, :cond_1

    iget-boolean v6, p0, Lru/stalker/anomaly/PlateDrawable;->pressed:Z

    if-eqz v6, :cond_0

    sget-object v6, Lru/stalker/anomaly/PlateDrawable;->BRASS_PRESSED:Landroid/graphics/ColorFilter;

    goto :goto_0

    :cond_0
    sget-object v6, Lru/stalker/anomaly/PlateDrawable;->BRASS:Landroid/graphics/ColorFilter;

    goto :goto_0

    :cond_1
    iget-boolean v6, p0, Lru/stalker/anomaly/PlateDrawable;->pressed:Z

    if-eqz v6, :cond_2

    sget-object v6, Lru/stalker/anomaly/PlateDrawable;->PRESSED:Landroid/graphics/ColorFilter;

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 50
    iget-object v5, p0, Lru/stalker/anomaly/PlateDrawable;->src:Landroid/graphics/Rect;

    const/4 v6, 0x0

    invoke-virtual {v5, v6, v6, v3, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 51
    iget-object v5, p0, Lru/stalker/anomaly/PlateDrawable;->dst:Landroid/graphics/RectF;

    iget v7, v0, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    iget v8, v0, Landroid/graphics/Rect;->top:I

    int-to-float v8, v8

    iget v9, v0, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    add-float/2addr v9, v4

    iget v10, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v10

    invoke-virtual {v5, v7, v8, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 52
    iget-object v5, p0, Lru/stalker/anomaly/PlateDrawable;->bmp:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lru/stalker/anomaly/PlateDrawable;->src:Landroid/graphics/Rect;

    iget-object v8, p0, Lru/stalker/anomaly/PlateDrawable;->dst:Landroid/graphics/RectF;

    iget-object v9, p0, Lru/stalker/anomaly/PlateDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v7, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 53
    iget-object v5, p0, Lru/stalker/anomaly/PlateDrawable;->src:Landroid/graphics/Rect;

    sub-int v7, v1, v3

    invoke-virtual {v5, v3, v6, v7, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 54
    iget-object v3, p0, Lru/stalker/anomaly/PlateDrawable;->dst:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    add-float/2addr v5, v4

    iget v8, v0, Landroid/graphics/Rect;->top:I

    int-to-float v8, v8

    iget v9, v0, Landroid/graphics/Rect;->right:I

    int-to-float v9, v9

    sub-float/2addr v9, v4

    iget v10, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v10

    invoke-virtual {v3, v5, v8, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 55
    iget-object v3, p0, Lru/stalker/anomaly/PlateDrawable;->bmp:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lru/stalker/anomaly/PlateDrawable;->src:Landroid/graphics/Rect;

    iget-object v8, p0, Lru/stalker/anomaly/PlateDrawable;->dst:Landroid/graphics/RectF;

    iget-object v9, p0, Lru/stalker/anomaly/PlateDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 56
    iget-object v3, p0, Lru/stalker/anomaly/PlateDrawable;->src:Landroid/graphics/Rect;

    invoke-virtual {v3, v7, v6, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 57
    iget-object v1, p0, Lru/stalker/anomaly/PlateDrawable;->dst:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float/2addr v2, v4

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 58
    iget-object v0, p0, Lru/stalker/anomaly/PlateDrawable;->bmp:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lru/stalker/anomaly/PlateDrawable;->src:Landroid/graphics/Rect;

    iget-object v2, p0, Lru/stalker/anomaly/PlateDrawable;->dst:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/PlateDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected onStateChange([I)Z
    .locals 7

    .line 67
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v2, v0, :cond_1

    aget v5, p1, v2

    const v6, 0x10100a7

    if-ne v5, v6, :cond_0

    move v3, v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 68
    :cond_1
    iget-boolean p1, p0, Lru/stalker/anomaly/PlateDrawable;->pressed:Z

    if-ne v3, p1, :cond_2

    return v1

    .line 69
    :cond_2
    iput-boolean v3, p0, Lru/stalker/anomaly/PlateDrawable;->pressed:Z

    .line 70
    invoke-virtual {p0}, Lru/stalker/anomaly/PlateDrawable;->invalidateSelf()V

    return v4
.end method

.method public setAlpha(I)V
    .locals 1

    .line 74
    iget-object v0, p0, Lru/stalker/anomaly/PlateDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Lru/stalker/anomaly/PlateDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
