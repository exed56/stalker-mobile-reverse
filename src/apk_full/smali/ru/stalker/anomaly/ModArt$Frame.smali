.class final Lru/stalker/anomaly/ModArt$Frame;
.super Landroid/graphics/drawable/Drawable;
.source "ModArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Frame"
.end annotation


# instance fields
.field private final b:Landroid/graphics/Bitmap;

.field private final corner:F

.field private final dst:Landroid/graphics/RectF;

.field private final p:Landroid/graphics/Paint;

.field private final s:I

.field private final src:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;FF)V
    .locals 2

    .line 212
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 208
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ModArt$Frame;->p:Landroid/graphics/Paint;

    .line 209
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModArt$Frame;->src:Landroid/graphics/Rect;

    .line 210
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModArt$Frame;->dst:Landroid/graphics/RectF;

    .line 213
    iput-object p1, p0, Lru/stalker/anomaly/ModArt$Frame;->b:Landroid/graphics/Bitmap;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 214
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    :goto_0
    iput p1, p0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    .line 215
    iput p3, p0, Lru/stalker/anomaly/ModArt$Frame;->corner:F

    return-void
.end method

.method static of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 219
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_0

    .line 221
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 222
    invoke-virtual {p0, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 223
    invoke-virtual {p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object p0

    .line 226
    :cond_0
    new-instance p4, Lru/stalker/anomaly/ModArt$Frame;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p3, p0

    invoke-direct {p4, p1, p2, p3}, Lru/stalker/anomaly/ModArt$Frame;-><init>(Landroid/graphics/Bitmap;FF)V

    return-object p4
.end method

.method private part(Landroid/graphics/Canvas;IIIIFFFF)V
    .locals 1

    cmpg-float v0, p8, p6

    if-lez v0, :cond_1

    cmpg-float v0, p9, p7

    if-gtz v0, :cond_0

    goto :goto_0

    .line 231
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModArt$Frame;->src:Landroid/graphics/Rect;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/Rect;->set(IIII)V

    .line 232
    iget-object p2, p0, Lru/stalker/anomaly/ModArt$Frame;->dst:Landroid/graphics/RectF;

    invoke-virtual {p2, p6, p7, p8, p9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 233
    iget-object p2, p0, Lru/stalker/anomaly/ModArt$Frame;->b:Landroid/graphics/Bitmap;

    iget-object p3, p0, Lru/stalker/anomaly/ModArt$Frame;->src:Landroid/graphics/Rect;

    iget-object p4, p0, Lru/stalker/anomaly/ModArt$Frame;->dst:Landroid/graphics/RectF;

    iget-object p5, p0, Lru/stalker/anomaly/ModArt$Frame;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    .line 237
    iget-object v1, v0, Lru/stalker/anomaly/ModArt$Frame;->b:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    return-void

    .line 238
    :cond_0
    invoke-virtual {v0}, Lru/stalker/anomaly/ModArt$Frame;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 239
    iget-object v2, v0, Lru/stalker/anomaly/ModArt$Frame;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    iget-object v2, v0, Lru/stalker/anomaly/ModArt$Frame;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    .line 240
    iget v2, v0, Lru/stalker/anomaly/ModArt$Frame;->corner:F

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 241
    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v6, v2

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v7, v2

    iget v2, v1, Landroid/graphics/Rect;->right:I

    int-to-float v13, v2

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v14, v1

    .line 242
    iget v4, v0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    add-float v8, v6, v12

    add-float v9, v7, v12

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v5, v4

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModArt$Frame;->part(Landroid/graphics/Canvas;IIIIFFFF)V

    move v15, v6

    move/from16 v16, v8

    .line 243
    iget v5, v0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    sub-int v2, v10, v5

    sub-float v6, v13, v12

    move v4, v10

    move v8, v13

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModArt$Frame;->part(Landroid/graphics/Canvas;IIIIFFFF)V

    move/from16 v19, v6

    move v13, v7

    move/from16 v17, v8

    move/from16 v18, v9

    .line 244
    iget v4, v0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    sub-int v3, v11, v4

    sub-float v7, v14, v12

    const/4 v2, 0x0

    move v5, v11

    move v9, v14

    move v6, v15

    move/from16 v8, v16

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModArt$Frame;->part(Landroid/graphics/Canvas;IIIIFFFF)V

    .line 245
    iget v1, v0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    sub-int v2, v10, v1

    sub-int v3, v5, v1

    move-object/from16 v1, p1

    move v4, v10

    move/from16 v8, v17

    move/from16 v6, v19

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModArt$Frame;->part(Landroid/graphics/Canvas;IIIIFFFF)V

    move v14, v7

    move v12, v9

    .line 246
    iget v2, v0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    const/4 v3, 0x0

    sub-int v4, v10, v2

    move v5, v2

    move v8, v6

    move v7, v13

    move/from16 v6, v16

    move/from16 v9, v18

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModArt$Frame;->part(Landroid/graphics/Canvas;IIIIFFFF)V

    .line 247
    iget v2, v0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    sub-int v3, v11, v2

    sub-int v4, v10, v2

    move v5, v11

    move v9, v12

    move v7, v14

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModArt$Frame;->part(Landroid/graphics/Canvas;IIIIFFFF)V

    move/from16 v19, v8

    .line 248
    iget v3, v0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    sub-int v5, v11, v3

    const/4 v2, 0x0

    move v4, v3

    move v8, v6

    move v9, v7

    move v6, v15

    move/from16 v7, v18

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModArt$Frame;->part(Landroid/graphics/Canvas;IIIIFFFF)V

    move/from16 v16, v9

    move v9, v7

    move/from16 v7, v16

    move/from16 v16, v8

    .line 249
    iget v3, v0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    sub-int v2, v10, v3

    sub-int v5, v11, v3

    move v1, v9

    move v9, v7

    move v7, v1

    move-object/from16 v1, p1

    move v4, v10

    move/from16 v8, v17

    move/from16 v6, v19

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModArt$Frame;->part(Landroid/graphics/Canvas;IIIIFFFF)V

    move/from16 v20, v9

    move v9, v7

    move/from16 v7, v20

    .line 250
    iget v2, v0, Lru/stalker/anomaly/ModArt$Frame;->s:I

    sub-int/2addr v4, v2

    sub-int v5, v11, v2

    move v3, v2

    move v1, v9

    move v9, v7

    move v7, v1

    move-object/from16 v1, p1

    move v8, v6

    move/from16 v6, v16

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModArt$Frame;->part(Landroid/graphics/Canvas;IIIIFFFF)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 253
    iget-object v0, p0, Lru/stalker/anomaly/ModArt$Frame;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 255
    iget-object v0, p0, Lru/stalker/anomaly/ModArt$Frame;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
