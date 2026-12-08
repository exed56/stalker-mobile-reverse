.class final Lru/stalker/anomaly/SocialArt$Nine;
.super Landroid/graphics/drawable/Drawable;
.source "SocialArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Nine"
.end annotation


# instance fields
.field private final b:Landroid/graphics/Bitmap;

.field private final k:F

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final spec:[I

.field private tint:I


# direct methods
.method constructor <init>(Landroid/content/Context;[IF)V
    .locals 2

    .line 313
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 309
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->p:Landroid/graphics/Paint;

    .line 310
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->r:Landroid/graphics/RectF;

    const/4 v0, 0x0

    .line 314
    aget v0, p2, v0

    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->b:Landroid/graphics/Bitmap;

    .line 315
    iput-object p2, p0, Lru/stalker/anomaly/SocialArt$Nine;->spec:[I

    .line 316
    invoke-static {p1, p3}, Lru/stalker/anomaly/SocialArt;->dp(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SocialArt$Nine;->k:F

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 326
    iget-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialArt$Nine;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 327
    iget-object v3, p0, Lru/stalker/anomaly/SocialArt$Nine;->b:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lru/stalker/anomaly/SocialArt$Nine;->spec:[I

    iget-object v5, p0, Lru/stalker/anomaly/SocialArt$Nine;->r:Landroid/graphics/RectF;

    iget v6, p0, Lru/stalker/anomaly/SocialArt$Nine;->k:F

    iget-object v7, p0, Lru/stalker/anomaly/SocialArt$Nine;->p:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/SocialArt;->nine(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;[ILandroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 328
    iget p1, p0, Lru/stalker/anomaly/SocialArt$Nine;->tint:I

    if-eqz p1, :cond_0

    .line 329
    iget-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 330
    iget-object p1, p0, Lru/stalker/anomaly/SocialArt$Nine;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->spec:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    int-to-float v0, v0

    iget v1, p0, Lru/stalker/anomaly/SocialArt$Nine;->k:F

    mul-float/2addr v0, v1

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v1

    add-float v9, p1, v0

    iget-object p1, p0, Lru/stalker/anomaly/SocialArt$Nine;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->spec:[I

    const/4 v3, 0x2

    aget v0, v0, v3

    int-to-float v0, v0

    iget v3, p0, Lru/stalker/anomaly/SocialArt$Nine;->k:F

    mul-float/2addr v0, v3

    mul-float/2addr v0, v1

    add-float v10, p1, v0

    iget-object p1, p0, Lru/stalker/anomaly/SocialArt$Nine;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->spec:[I

    const/4 v3, 0x3

    aget v0, v0, v3

    int-to-float v0, v0

    iget v3, p0, Lru/stalker/anomaly/SocialArt$Nine;->k:F

    mul-float/2addr v0, v3

    mul-float/2addr v0, v1

    sub-float v11, p1, v0

    iget-object p1, p0, Lru/stalker/anomaly/SocialArt$Nine;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    iget-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->spec:[I

    const/4 v3, 0x4

    aget v0, v0, v3

    int-to-float v0, v0

    iget v3, p0, Lru/stalker/anomaly/SocialArt$Nine;->k:F

    mul-float/2addr v0, v3

    mul-float/2addr v0, v1

    sub-float v12, p1, v0

    iget-object v13, p0, Lru/stalker/anomaly/SocialArt$Nine;->p:Landroid/graphics/Paint;

    move-object v8, v2

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 334
    iget-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 335
    iget-object v0, p0, Lru/stalker/anomaly/SocialArt$Nine;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method tint(I)Lru/stalker/anomaly/SocialArt$Nine;
    .locals 0

    .line 320
    iput p1, p0, Lru/stalker/anomaly/SocialArt$Nine;->tint:I

    .line 321
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialArt$Nine;->invalidateSelf()V

    return-object p0
.end method
