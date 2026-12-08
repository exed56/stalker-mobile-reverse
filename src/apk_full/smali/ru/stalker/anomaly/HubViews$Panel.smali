.class final Lru/stalker/anomaly/HubViews$Panel;
.super Landroid/graphics/drawable/Drawable;
.source "HubViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/HubViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Panel"
.end annotation


# instance fields
.field private final accent:Z

.field private final bottom:I

.field private final line:F

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final rad:F

.field private tint:I

.field private final top:I


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    const v0, -0x17ededf0

    const v1, -0xdf7f7f9

    .line 78
    invoke-direct {p0, p1, p2, v0, v1}, Lru/stalker/anomaly/HubViews$Panel;-><init>(Landroid/content/Context;ZII)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;ZII)V
    .locals 2

    .line 80
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 64
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    .line 65
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$Panel;->r:Landroid/graphics/RectF;

    const/high16 v0, 0x40c00000    # 6.0f

    .line 81
    invoke-static {p1, v0}, Lru/stalker/anomaly/HubViews;->px(Landroid/content/Context;F)F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/HubViews$Panel;->rad:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 82
    invoke-static {p1, v0}, Lru/stalker/anomaly/HubViews;->px(Landroid/content/Context;F)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/HubViews$Panel;->line:F

    .line 83
    iput-boolean p2, p0, Lru/stalker/anomaly/HubViews$Panel;->accent:Z

    .line 84
    iput p3, p0, Lru/stalker/anomaly/HubViews$Panel;->top:I

    .line 85
    iput p4, p0, Lru/stalker/anomaly/HubViews$Panel;->bottom:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 89
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$Panel;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 90
    iget-object v1, p0, Lru/stalker/anomaly/HubViews$Panel;->r:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, p0, Lru/stalker/anomaly/HubViews$Panel;->line:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v5, p0, Lru/stalker/anomaly/HubViews$Panel;->line:F

    div-float/2addr v5, v4

    add-float/2addr v3, v5

    iget v5, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    iget v6, p0, Lru/stalker/anomaly/HubViews$Panel;->line:F

    div-float/2addr v6, v4

    sub-float/2addr v5, v6

    iget v6, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    iget v7, p0, Lru/stalker/anomaly/HubViews$Panel;->line:F

    div-float/2addr v7, v4

    sub-float/2addr v6, v7

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 91
    iget-object v1, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 92
    iget-object v1, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v3

    iget v7, p0, Lru/stalker/anomaly/HubViews$Panel;->top:I

    iget v8, p0, Lru/stalker/anomaly/HubViews$Panel;->bottom:I

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 93
    iget-object v1, p0, Lru/stalker/anomaly/HubViews$Panel;->r:Landroid/graphics/RectF;

    iget v2, p0, Lru/stalker/anomaly/HubViews$Panel;->rad:F

    iget-object v3, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 94
    iget v1, p0, Lru/stalker/anomaly/HubViews$Panel;->tint:I

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 95
    iget-object v1, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 96
    iget-object v1, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    iget v3, p0, Lru/stalker/anomaly/HubViews$Panel;->tint:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 97
    iget-object v1, p0, Lru/stalker/anomaly/HubViews$Panel;->r:Landroid/graphics/RectF;

    iget v3, p0, Lru/stalker/anomaly/HubViews$Panel;->rad:F

    iget-object v4, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 99
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v4

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v4, p0, Lru/stalker/anomaly/HubViews$Panel;->rad:F

    const/high16 v6, 0x40800000    # 4.0f

    mul-float/2addr v4, v6

    add-float v7, v0, v4

    const v9, 0xffffff

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v6, 0x0

    const v8, 0x18ffffff

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 100
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$Panel;->r:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/anomaly/HubViews$Panel;->rad:F

    iget-object v3, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 101
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 102
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 103
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    iget v1, p0, Lru/stalker/anomaly/HubViews$Panel;->line:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 104
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lru/stalker/anomaly/HubViews$Panel;->accent:Z

    if-eqz v1, :cond_1

    const v1, -0x331776c4

    goto :goto_0

    :cond_1
    iget v1, p0, Lru/stalker/anomaly/HubViews$Panel;->tint:I

    if-eqz v1, :cond_2

    const v1, -0x771776c4

    goto :goto_0

    :cond_2
    const v1, 0x40e8dcc0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 105
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$Panel;->r:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/anomaly/HubViews$Panel;->rad:F

    iget-object v2, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 106
    iget-object p1, p0, Lru/stalker/anomaly/HubViews$Panel;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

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

.method tint(I)Lru/stalker/anomaly/HubViews$Panel;
    .locals 0

    .line 73
    iput p1, p0, Lru/stalker/anomaly/HubViews$Panel;->tint:I

    .line 74
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$Panel;->invalidateSelf()V

    return-object p0
.end method
