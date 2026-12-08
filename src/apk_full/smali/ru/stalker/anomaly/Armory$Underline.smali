.class final Lru/stalker/anomaly/Armory$Underline;
.super Landroid/graphics/drawable/Drawable;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Underline"
.end annotation


# instance fields
.field private final hh:I

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(II)V
    .locals 2

    .line 2410
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 2407
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/Armory$Underline;->p:Landroid/graphics/Paint;

    .line 2411
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2412
    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/Armory$Underline;->hh:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 2416
    invoke-virtual {p0}, Lru/stalker/anomaly/Armory$Underline;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 2417
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v3

    add-float v5, v1, v2

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v2, p0, Lru/stalker/anomaly/Armory$Underline;->hh:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v4

    sub-float v6, v1, v2

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v3

    sub-float v7, v1, v2

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v4

    sub-float v8, v1, v0

    iget-object v9, p0, Lru/stalker/anomaly/Armory$Underline;->p:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 2420
    iget-object v0, p0, Lru/stalker/anomaly/Armory$Underline;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 2421
    iget-object v0, p0, Lru/stalker/anomaly/Armory$Underline;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
