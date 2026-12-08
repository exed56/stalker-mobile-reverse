.class final Lru/stalker/anomaly/LiveArt$Portrait;
.super Landroid/view/View;
.source "LiveArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Portrait"
.end annotation


# instance fields
.field avatar:I

.field gold:Z

.field private final p:Landroid/graphics/Paint;

.field red:Z

.field stamp:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 231
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 226
    iput p1, p0, Lru/stalker/anomaly/LiveArt$Portrait;->avatar:I

    .line 229
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Portrait;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method of(Lorg/json/JSONObject;)Lru/stalker/anomaly/LiveArt$Portrait;
    .locals 2

    const/4 v0, 0x1

    if-nez p1, :cond_0

    goto :goto_0

    .line 234
    :cond_0
    const-string v1, "portrait"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_0
    iput v0, p0, Lru/stalker/anomaly/LiveArt$Portrait;->avatar:I

    .line 235
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Portrait;->invalidate()V

    return-object p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 240
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Portrait;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Portrait;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 241
    new-instance v3, Landroid/graphics/RectF;

    sub-float v4, v0, v2

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float v6, v1, v2

    div-float/2addr v6, v5

    add-float/2addr v0, v2

    div-float/2addr v0, v5

    add-float/2addr v1, v2

    div-float/2addr v1, v5

    invoke-direct {v3, v4, v6, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 242
    iget-boolean v0, p0, Lru/stalker/anomaly/LiveArt$Portrait;->red:Z

    if-eqz v0, :cond_0

    .line 243
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 244
    new-instance v6, Landroid/graphics/RadialGradient;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    const v1, 0x3f333333    # 0.7f

    mul-float v9, v2, v1

    const v11, 0xe0322b

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v10, -0x661fcdd5

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 245
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {p1, v1, v4, v9, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_0
    const v0, 0x3d8f5c29    # 0.07f

    mul-float/2addr v0, v2

    .line 248
    new-instance v1, Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v0

    iget v6, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v6, v0

    iget v7, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v7, v0

    iget v8, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v8, v0

    invoke-direct {v1, v4, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 249
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Portrait;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v4, p0, Lru/stalker/anomaly/LiveArt$Portrait;->avatar:I

    invoke-static {v0, v4}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    const v4, 0x3e4ccccd    # 0.2f

    .line 250
    iget-object v6, p0, Lru/stalker/anomaly/LiveArt$Portrait;->p:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1, v4, v6}, Lru/stalker/anomaly/LiveArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 251
    :cond_1
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 252
    new-instance v6, Landroid/graphics/LinearGradient;

    iget v8, v1, Landroid/graphics/RectF;->top:F

    iget v10, v1, Landroid/graphics/RectF;->bottom:F

    iget-boolean v4, p0, Lru/stalker/anomaly/LiveArt$Portrait;->red:Z

    if-eqz v4, :cond_2

    const/high16 v4, -0x77c00000

    goto :goto_0

    :cond_2
    const/high16 v4, 0x66000000

    :goto_0
    move v12, v4

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 253
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 254
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Portrait;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-boolean v1, p0, Lru/stalker/anomaly/LiveArt$Portrait;->gold:Z

    if-eqz v1, :cond_3

    const-string v1, "frame_gold"

    goto :goto_1

    :cond_3
    const-string v1, "frame_portrait"

    :goto_1
    invoke-static {v0, v1}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 255
    iget-object v4, p0, Lru/stalker/anomaly/LiveArt$Portrait;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 256
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$Portrait;->stamp:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 257
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Portrait;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v4, p0, Lru/stalker/anomaly/LiveArt$Portrait;->stamp:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "stamp_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_5

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v4, v2

    .line 259
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    .line 260
    new-instance v7, Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    div-float/2addr v4, v5

    sub-float/2addr v8, v4

    iget v5, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v6

    const v6, 0x3d75c28f    # 0.06f

    mul-float/2addr v2, v6

    sub-float/2addr v5, v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    add-float/2addr v6, v4

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v2

    invoke-direct {v7, v8, v5, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, p0, Lru/stalker/anomaly/LiveArt$Portrait;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v7, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_5
    return-void
.end method
