.class final Lru/stalker/anomaly/ShopHome$BunkerBg;
.super Landroid/graphics/drawable/Drawable;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BunkerBg"
.end annotation


# instance fields
.field private final art:Landroid/graphics/Bitmap;

.field private final overGame:Z

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    .line 159
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 155
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    .line 156
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->r:Landroid/graphics/RectF;

    .line 160
    const-string v0, "sh_bg"

    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->art:Landroid/graphics/Bitmap;

    .line 161
    iput-boolean p2, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->overGame:Z

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 165
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$BunkerBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 166
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->r:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 167
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 168
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    const v3, -0xf4f6f2

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 169
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 170
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->art:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    .line 171
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    iget-boolean v3, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->overGame:Z

    if-eqz v3, :cond_0

    const/16 v3, 0xaa

    goto :goto_0

    :cond_0
    const/16 v3, 0xc8

    :goto_0
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 172
    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->art:Landroid/graphics/Bitmap;

    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->r:Landroid/graphics/RectF;

    const v8, 0x3ee66666    # 0.45f

    iget-object v9, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x3f000000    # 0.5f

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 173
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_1

    :cond_1
    move-object v4, p1

    .line 175
    :goto_1
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v9, v1

    const/high16 v1, 0x30000000

    const/high16 v3, -0x60000000

    const/high16 v6, 0x70000000

    filled-new-array {v6, v1, v3}, [I

    move-result-object v10

    const/4 v11, 0x0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 176
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, p1, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 177
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RadialGradient;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v6

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v7

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f333333    # 0.7f

    mul-float v8, v0, v1

    const/high16 v0, -0x70000000

    const/4 v1, 0x0

    filled-new-array {v1, v1, v0}, [I

    move-result-object v9

    const/4 v0, 0x3

    new-array v10, v0, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 179
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->r:Landroid/graphics/RectF;

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 180
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$BunkerBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x1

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
