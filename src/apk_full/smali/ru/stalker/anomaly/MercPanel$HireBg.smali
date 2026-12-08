.class final Lru/stalker/anomaly/MercPanel$HireBg;
.super Landroid/graphics/drawable/Drawable;
.source "MercPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MercPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "HireBg"
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/MercPanel;


# direct methods
.method private constructor <init>(Lru/stalker/anomaly/MercPanel;)V
    .locals 1

    .line 907
    iput-object p1, p0, Lru/stalker/anomaly/MercPanel$HireBg;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 908
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MercPanel$HireBg;->p:Landroid/graphics/Paint;

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/MercPanel;Lru/stalker/anomaly/MercPanel-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel$HireBg;-><init>(Lru/stalker/anomaly/MercPanel;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 910
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$HireBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 911
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 912
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 913
    iget-object v4, p0, Lru/stalker/anomaly/MercPanel$HireBg;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgethireButton(Lru/stalker/anomaly/MercPanel;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/TextView;->isPressed()Z

    move-result v4

    .line 914
    iget-object v5, p0, Lru/stalker/anomaly/MercPanel$HireBg;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    iget v7, v0, Landroid/graphics/Rect;->top:I

    int-to-float v8, v7

    iget v7, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v7

    if-eqz v4, :cond_0

    const v7, -0x2783d0

    goto :goto_0

    :cond_0
    const v7, -0x1361a2

    :goto_0
    move v11, v7

    if-eqz v4, :cond_1

    const v4, -0x57a5e6

    goto :goto_1

    :cond_1
    const v4, -0x3795e2

    :goto_1
    move v12, v4

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 915
    iget-object v4, p0, Lru/stalker/anomaly/MercPanel$HireBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 916
    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    sub-float/2addr v4, v5

    iget-object v5, p0, Lru/stalker/anomaly/MercPanel$HireBg;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetphase(Lru/stalker/anomaly/MercPanel;)F

    move-result v5

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    rem-float/2addr v5, v6

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v5, v6

    mul-float/2addr v5, v2

    add-float v7, v4, v5

    .line 917
    iget-object v2, p0, Lru/stalker/anomaly/MercPanel$HireBg;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v4

    add-float v9, v7, v0

    const v0, 0x55ffffff    # 3.518437E13f

    const v4, 0xffffff

    filled-new-array {v4, v0, v4}, [I

    move-result-object v11

    const/4 v12, 0x0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 919
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 920
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 921
    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v3, v1, v1, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 922
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 923
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel$HireBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 924
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 925
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel$HireBg;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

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
    .locals 0

    .line 930
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$HireBg;->invalidateSelf()V

    const/4 p1, 0x1

    return p1
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
