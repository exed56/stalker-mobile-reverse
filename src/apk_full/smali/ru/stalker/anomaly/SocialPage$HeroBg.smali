.class final Lru/stalker/anomaly/SocialPage$HeroBg;
.super Landroid/graphics/drawable/Drawable;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "HeroBg"
.end annotation


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private final clip:Landroid/graphics/Path;

.field private final dst:Landroid/graphics/RectF;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 10506
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 10502
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    .line 10503
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->r:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->dst:Landroid/graphics/RectF;

    .line 10504
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->clip:Landroid/graphics/Path;

    .line 10506
    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->bmp:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 10509
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$HeroBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 10510
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->r:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 10511
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    .line 10512
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 10513
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 10514
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->clip:Landroid/graphics/Path;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->r:Landroid/graphics/RectF;

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v1, v1, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 10515
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 10516
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    const v3, -0xf4f4f7

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 10517
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 10518
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->bmp:Landroid/graphics/Bitmap;

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 10519
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v2, v5

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v5, v6

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 10520
    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v2

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v5

    div-float/2addr v7, v3

    add-float/2addr v2, v7

    .line 10521
    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->dst:Landroid/graphics/RectF;

    iget v8, v0, Landroid/graphics/Rect;->top:I

    int-to-float v8, v8

    add-float/2addr v5, v2

    iget v9, v0, Landroid/graphics/Rect;->top:I

    int-to-float v9, v9

    add-float/2addr v9, v6

    invoke-virtual {v7, v2, v8, v5, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 10522
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->bmp:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->dst:Landroid/graphics/RectF;

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 10524
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v7

    int-to-float v7, v7

    const v8, 0x3e4ccccd    # 0.2f

    mul-float/2addr v7, v8

    add-float/2addr v7, v6

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v8

    int-to-float v8, v8

    const v9, 0x3f28f5c3    # 0.66f

    mul-float/2addr v8, v9

    add-float v9, v6, v8

    const v11, -0xaf4f4f7

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    const v10, 0xb0b09

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 10525
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 10526
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v6

    iget v6, v0, Landroid/graphics/Rect;->top:I

    iget-object v8, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v9, 0x42200000    # 40.0f

    invoke-static {v8, v9}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v8

    add-int/2addr v6, v8

    int-to-float v9, v6

    const/4 v11, 0x0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/high16 v10, -0x78000000

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 10527
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 10528
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 10529
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 10530
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 10531
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 10532
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    const v5, 0x2effffff

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 10533
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v6, 0x3f000000    # 0.5f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v7, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v2, v5, v6}, Landroid/graphics/RectF;->inset(FF)V

    .line 10534
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 10535
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 10536
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    iget v6, v0, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    iget v7, v0, Landroid/graphics/Rect;->right:I

    int-to-float v8, v7

    const v7, -0x1776c4

    const/4 v9, 0x0

    filled-new-array {v9, v7, v9}, [I

    move-result-object v10

    const/4 v11, 0x0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 10537
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    add-float v6, v2, v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v2

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float v8, v2, v1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v9, v0

    iget-object v10, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 10538
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$HeroBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
