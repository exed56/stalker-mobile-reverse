.class final Lru/stalker/soc/LauncherActivity$MetalPanel;
.super Landroid/graphics/drawable/Drawable;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/LauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MetalPanel"
.end annotation


# instance fields
.field private final dark:Landroid/graphics/Paint;

.field private final edge:Landroid/graphics/Paint;

.field private final hi:Landroid/graphics/Paint;

.field private final r:F

.field private final rect:Landroid/graphics/RectF;

.field private final tex:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;FF)V
    .locals 6

    .line 2787
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 2782
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->tex:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->dark:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->edge:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->hi:Landroid/graphics/Paint;

    .line 2785
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    .line 2788
    iput p2, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->r:F

    .line 2789
    new-instance p2, Landroid/graphics/BitmapShader;

    sget-object v2, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    invoke-direct {p2, p1, v2, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 2790
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    const v2, 0x3f19999a    # 0.6f

    .line 2791
    invoke-virtual {p1, v2, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 2792
    invoke-virtual {p2, p1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 2793
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 p1, 0x73000000

    .line 2794
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2795
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2796
    invoke-virtual {v3, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p1, -0xb5b8c6

    .line 2797
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    const p1, 0x22ffffff

    .line 2798
    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 2802
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity$MetalPanel;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 2803
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->r:F

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->tex:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2804
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->r:F

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->dark:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2805
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->r:F

    add-float v3, v0, v1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->edge:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    add-float v4, v0, v1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget v1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->r:F

    sub-float v5, v0, v1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->edge:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v1, v8

    add-float v6, v0, v1

    iget-object v7, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->hi:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2806
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->edge:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    div-float/2addr v0, v8

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->edge:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    div-float/2addr v1, v8

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 2807
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->rect:Landroid/graphics/RectF;

    iget v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->r:F

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->edge:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 2809
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$MetalPanel;->tex:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
