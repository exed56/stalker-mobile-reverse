.class final Lru/stalker/cs/MpLobby$MapCard;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "MapCard"
.end annotation


# instance fields
.field private bmp:Landroid/graphics/Bitmap;

.field private final clip:Landroid/graphics/Path;

.field private download:Z

.field private name:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/cs/MpLobby;


# direct methods
.method constructor <init>(Lru/stalker/cs/MpLobby;Landroid/content/Context;)V
    .locals 0

    .line 2180
    iput-object p1, p0, Lru/stalker/cs/MpLobby$MapCard;->this$0:Lru/stalker/cs/MpLobby;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2175
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/cs/MpLobby$MapCard;->name:Ljava/lang/String;

    .line 2177
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    .line 2178
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/MpLobby$MapCard;->clip:Landroid/graphics/Path;

    const/4 p1, 0x1

    .line 2180
    invoke-virtual {p0, p1}, Lru/stalker/cs/MpLobby$MapCard;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2190
    invoke-virtual {v0}, Lru/stalker/cs/MpLobby$MapCard;->getWidth()I

    move-result v2

    int-to-float v4, v2

    invoke-virtual {v0}, Lru/stalker/cs/MpLobby$MapCard;->getHeight()I

    move-result v2

    int-to-float v5, v2

    const v2, 0x3e3851ec    # 0.18f

    mul-float v13, v5, v2

    .line 2191
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2192
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->clip:Landroid/graphics/Path;

    const/4 v14, 0x0

    invoke-virtual {v2, v13, v14}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->clip:Landroid/graphics/Path;

    sub-float v3, v4, v13

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v14, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 2193
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2194
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 2195
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->bmp:Landroid/graphics/Bitmap;

    const/4 v15, 0x0

    const v3, 0x3ecccccd    # 0.4f

    if-eqz v2, :cond_0

    .line 2196
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v4, v2

    iget-object v6, v0, Lru/stalker/cs/MpLobby$MapCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v5, v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 2197
    iget-object v6, v0, Lru/stalker/cs/MpLobby$MapCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v2

    iget-object v7, v0, Lru/stalker/cs/MpLobby$MapCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v2

    .line 2198
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->bmp:Landroid/graphics/Bitmap;

    new-instance v8, Landroid/graphics/RectF;

    sub-float v9, v4, v6

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v9, v10

    sub-float v11, v5, v7

    mul-float/2addr v11, v3

    add-float/2addr v6, v4

    div-float/2addr v6, v10

    add-float/2addr v7, v11

    invoke-direct {v8, v9, v11, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v15, v8, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2200
    :cond_0
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    move v9, v5

    new-instance v5, Landroid/graphics/LinearGradient;

    mul-float v7, v9, v3

    const/high16 v11, -0x20000000

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 2201
    iget-object v6, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move v5, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2202
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2203
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2204
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2205
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    const v3, 0x3ccccccd    # 0.025f

    mul-float v5, v9, v3

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2206
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    const v3, -0xb04712

    const/16 v5, 0x88

    invoke-static {v3, v5}, Lru/stalker/cs/MpLobby;->tint(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2207
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->clip:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2208
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2209
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    sget-object v3, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2210
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    const v3, 0x3e4ccccd    # 0.2f

    mul-float v5, v9, v3

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2211
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    const v3, 0x3d23d70a    # 0.04f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 2212
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    const v3, -0x17110e

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2213
    iget-object v2, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    const v3, 0x3d4ccccd    # 0.05f

    mul-float v5, v9, v3

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v5, v14, v14, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 2214
    iget-boolean v2, v0, Lru/stalker/cs/MpLobby$MapCard;->download:Z

    if-eqz v2, :cond_1

    const-string v2, "\u2193 "

    goto :goto_0

    :cond_1
    const-string v2, ""

    :goto_0
    iget-object v3, v0, Lru/stalker/cs/MpLobby$MapCard;->name:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2215
    iget-object v3, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v5

    const v5, 0x3f666666    # 0.9f

    mul-float/2addr v13, v5

    sub-float/2addr v4, v13

    invoke-static {v3, v2, v4}, Lru/stalker/cs/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const v3, 0x3f5c28f6    # 0.86f

    mul-float v5, v9, v3

    .line 2216
    iget-object v3, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v5, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2217
    iget-object v1, v0, Lru/stalker/cs/MpLobby$MapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    return-void
.end method

.method set(ILjava/lang/String;Z)V
    .locals 1

    .line 2183
    invoke-virtual {p0}, Lru/stalker/cs/MpLobby$MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/cs/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cs/MpLobby$MapCard;->bmp:Landroid/graphics/Bitmap;

    .line 2184
    iput-object p2, p0, Lru/stalker/cs/MpLobby$MapCard;->name:Ljava/lang/String;

    .line 2185
    iput-boolean p3, p0, Lru/stalker/cs/MpLobby$MapCard;->download:Z

    .line 2186
    invoke-virtual {p0}, Lru/stalker/cs/MpLobby$MapCard;->invalidate()V

    return-void
.end method
