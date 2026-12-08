.class final Lru/stalker/anomaly/SettingsWidgets$TileBg;
.super Landroid/graphics/drawable/Drawable;
.source "SettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TileBg"
.end annotation


# instance fields
.field accent:Z

.field private final edge:Landroid/graphics/Paint;

.field private final fill:Landroid/graphics/Paint;

.field private final hi:Landroid/graphics/Paint;

.field private final r:F

.field private final rect:Landroid/graphics/RectF;

.field private final w:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 69
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 63
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->edge:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->hi:Landroid/graphics/Paint;

    .line 66
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    const/high16 v1, 0x40e00000    # 7.0f

    .line 70
    invoke-static {p1, v1}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v1

    iput v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->r:F

    const/high16 v1, 0x3f800000    # 1.0f

    .line 71
    invoke-static {p1, v1}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->w:F

    .line 72
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 73
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 74
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 75
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 79
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$TileBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 80
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->w:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v1, v2

    div-float/2addr v1, v2

    invoke-virtual {v0, v3, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 81
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->fill:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->bottom:F

    const v2, -0xe2e3ea

    const v4, 0x3f70a3d7    # 0.94f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    const v2, -0xf6f1ee

    invoke-static {v2, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v7

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 82
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->r:F

    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 83
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->edge:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->accent:Z

    if-eqz v1, :cond_0

    const v1, -0x267fc9

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v1

    goto :goto_0

    :cond_0
    const v1, -0xd3d5df

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->r:F

    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 86
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->hi:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->accent:Z

    if-eqz v1, :cond_1

    const v1, 0x55ec9e5e

    goto :goto_1

    :cond_1
    const v1, 0x22f0d8fd

    :goto_1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 87
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->r:F

    add-float v3, v0, v1

    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->w:F

    add-float v4, v0, v1

    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->r:F

    sub-float v5, v0, v1

    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->w:F

    add-float v6, v0, v1

    iget-object v7, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->hi:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 90
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TileBg;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
