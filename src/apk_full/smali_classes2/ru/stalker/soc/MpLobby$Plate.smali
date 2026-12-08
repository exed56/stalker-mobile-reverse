.class final Lru/stalker/soc/MpLobby$Plate;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Plate"
.end annotation


# instance fields
.field align:I

.field private bmp:Landroid/graphics/Bitmap;

.field private final dst:Landroid/graphics/RectF;

.field icon:I

.field italic:Z

.field private final p:Landroid/graphics/Paint;

.field private press:F

.field private final src:Landroid/graphics/Rect;

.field sub:Ljava/lang/String;

.field textLeft:F

.field textSp:F

.field title:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .locals 1

    .line 2086
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 2077
    iput p1, p0, Lru/stalker/soc/MpLobby$Plate;->icon:I

    const/16 p1, 0x11

    iput p1, p0, Lru/stalker/soc/MpLobby$Plate;->align:I

    const/high16 p1, 0x41600000    # 14.0f

    .line 2078
    iput p1, p0, Lru/stalker/soc/MpLobby$Plate;->textSp:F

    const p1, 0x3dcccccd    # 0.1f

    iput p1, p0, Lru/stalker/soc/MpLobby$Plate;->textLeft:F

    .line 2081
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    .line 2082
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$Plate;->src:Landroid/graphics/Rect;

    .line 2083
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$Plate;->dst:Landroid/graphics/RectF;

    .line 2087
    iput-object p3, p0, Lru/stalker/soc/MpLobby$Plate;->title:Ljava/lang/String;

    .line 2088
    invoke-virtual {p0, p2}, Lru/stalker/soc/MpLobby$Plate;->setImage(I)V

    const/4 p1, 0x1

    .line 2089
    invoke-virtual {p0, p1}, Lru/stalker/soc/MpLobby$Plate;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2101
    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$Plate;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$Plate;->getHeight()I

    move-result v2

    int-to-float v9, v2

    .line 2102
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    const v7, 0x3f666666    # 0.9f

    const/4 v10, 0x3

    const/4 v11, 0x0

    if-eqz v2, :cond_0

    .line 2103
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v9, v2

    .line 2104
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    div-int/2addr v3, v10

    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v4, v3

    mul-float/2addr v4, v2

    const/high16 v2, 0x40400000    # 3.0f

    div-float v2, v8, v2

    .line 2105
    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 2106
    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2107
    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->src:Landroid/graphics/Rect;

    iget-object v5, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v6, v3, v5}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->dst:Landroid/graphics/RectF;

    invoke-virtual {v4, v11, v11, v2, v9}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lru/stalker/soc/MpLobby$Plate;->src:Landroid/graphics/Rect;

    iget-object v12, v0, Lru/stalker/soc/MpLobby$Plate;->dst:Landroid/graphics/RectF;

    iget-object v13, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v12, v13}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2108
    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->src:Landroid/graphics/Rect;

    iget-object v5, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    sub-int/2addr v5, v3

    iget-object v12, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    invoke-virtual {v4, v3, v6, v5, v12}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->dst:Landroid/graphics/RectF;

    sub-float v5, v8, v2

    invoke-virtual {v4, v2, v11, v5, v9}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->src:Landroid/graphics/Rect;

    iget-object v12, v0, Lru/stalker/soc/MpLobby$Plate;->dst:Landroid/graphics/RectF;

    iget-object v13, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v12, v13}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2109
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->src:Landroid/graphics/Rect;

    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    sub-int/2addr v4, v3

    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object v12, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    invoke-virtual {v2, v4, v6, v3, v12}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->dst:Landroid/graphics/RectF;

    invoke-virtual {v2, v5, v11, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->src:Landroid/graphics/Rect;

    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->dst:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2111
    :cond_0
    iget v2, v0, Lru/stalker/soc/MpLobby$Plate;->press:F

    cmpl-float v2, v2, v11

    const v12, 0x3df5c28f    # 0.12f

    if-lez v2, :cond_1

    .line 2112
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    const v3, 0x33ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr v2, v8

    mul-float v3, v9, v12

    const v4, 0x3f75c28f    # 0.96f

    mul-float/2addr v4, v8

    const v5, 0x3f6147ae    # 0.88f

    mul-float/2addr v5, v9

    .line 2113
    iget-object v6, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2115
    :cond_1
    iget v1, v0, Lru/stalker/soc/MpLobby$Plate;->textSp:F

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$Plate;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v13

    const v1, 0x3ed70a3d    # 0.42f

    mul-float v14, v9, v1

    .line 2117
    iget-object v1, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    iget-boolean v2, v0, Lru/stalker/soc/MpLobby$Plate;->italic:Z

    if-eqz v2, :cond_2

    sget-object v2, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-static {v2, v10}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    goto :goto_0

    :cond_2
    sget-object v2, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2118
    iget-object v1, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2119
    iget-object v1, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    const v10, 0x3d75c28f    # 0.06f

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 2120
    iget-object v1, v0, Lru/stalker/soc/MpLobby$Plate;->title:Ljava/lang/String;

    if-nez v1, :cond_3

    const-string v1, ""

    :cond_3
    move-object v15, v1

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v9

    mul-float/2addr v12, v8

    .line 2121
    invoke-static {v1, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 2122
    iget v1, v0, Lru/stalker/soc/MpLobby$Plate;->align:I

    const v2, 0x3fa66666    # 1.3f

    const v3, 0x800003

    const/high16 v16, 0x3e800000    # 0.25f

    const/high16 v17, 0x40000000    # 2.0f

    if-ne v1, v3, :cond_4

    const/high16 v1, 0x3f800000    # 1.0f

    iget v4, v0, Lru/stalker/soc/MpLobby$Plate;->textLeft:F

    sub-float/2addr v1, v4

    mul-float/2addr v1, v8

    sub-float/2addr v1, v12

    iget v4, v0, Lru/stalker/soc/MpLobby$Plate;->icon:I

    if-ltz v4, :cond_5

    mul-float v4, v14, v16

    goto :goto_1

    :cond_4
    mul-float v1, v12, v17

    sub-float v1, v8, v1

    .line 2123
    iget v4, v0, Lru/stalker/soc/MpLobby$Plate;->icon:I

    if-ltz v4, :cond_5

    mul-float v4, v14, v2

    goto :goto_1

    :cond_5
    move v4, v11

    :goto_1
    sub-float/2addr v1, v4

    .line 2124
    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-static {v4, v15, v1}, Lru/stalker/soc/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 2125
    iget-object v1, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 2126
    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->sub:Ljava/lang/String;

    if-nez v4, :cond_6

    div-float v4, v9, v17

    goto :goto_2

    :cond_6
    const v4, 0x3edc28f6    # 0.43f

    mul-float/2addr v4, v9

    :goto_2
    move/from16 v18, v4

    .line 2127
    iget v4, v0, Lru/stalker/soc/MpLobby$Plate;->align:I

    if-ne v4, v3, :cond_a

    .line 2128
    iget v2, v0, Lru/stalker/soc/MpLobby$Plate;->icon:I

    if-ltz v2, :cond_8

    iget v1, v0, Lru/stalker/soc/MpLobby$Plate;->textLeft:F

    mul-float/2addr v1, v8

    mul-float/2addr v7, v14

    sub-float v3, v1, v7

    div-float v4, v9, v17

    div-float v5, v14, v17

    iget v1, v0, Lru/stalker/soc/MpLobby$Plate;->press:F

    cmpl-float v1, v1, v11

    if-lez v1, :cond_7

    const/4 v1, -0x1

    goto :goto_3

    :cond_7
    const v1, -0x11092e

    :goto_3
    move v6, v1

    iget-object v7, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v7}, Lru/stalker/soc/MpLobby$Icons;->draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;)V

    .line 2129
    :cond_8
    iget v1, v0, Lru/stalker/soc/MpLobby$Plate;->textLeft:F

    mul-float/2addr v1, v8

    iget v2, v0, Lru/stalker/soc/MpLobby$Plate;->icon:I

    if-ltz v2, :cond_9

    mul-float v14, v14, v16

    goto :goto_4

    :cond_9
    move v14, v11

    :goto_4
    add-float/2addr v1, v14

    move v2, v1

    move-object/from16 v1, p1

    goto :goto_7

    :cond_a
    move v3, v2

    .line 2131
    iget v2, v0, Lru/stalker/soc/MpLobby$Plate;->icon:I

    if-ltz v2, :cond_b

    mul-float/2addr v3, v14

    goto :goto_5

    :cond_b
    move v3, v11

    :goto_5
    sub-float v1, v8, v1

    sub-float/2addr v1, v3

    div-float v1, v1, v17

    add-float v19, v1, v3

    if-ltz v2, :cond_c

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v1, v14

    sub-float v3, v19, v1

    div-float v4, v9, v17

    div-float v5, v14, v17

    const v6, -0x11092e

    .line 2133
    iget-object v7, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v7}, Lru/stalker/soc/MpLobby$Icons;->draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;)V

    goto :goto_6

    :cond_c
    move-object/from16 v1, p1

    :goto_6
    move/from16 v2, v19

    .line 2135
    :goto_7
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2136
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    mul-float v4, v13, v16

    mul-float/2addr v10, v13

    const/high16 v5, -0x34000000    # -3.3554432E7f

    invoke-virtual {v3, v4, v11, v10, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 2137
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    const v4, -0x17110e

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2138
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    add-float/2addr v3, v4

    div-float v3, v3, v17

    sub-float v3, v18, v3

    iget-object v4, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2139
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->sub:Ljava/lang/String;

    if-eqz v2, :cond_d

    .line 2140
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    sget-object v3, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2141
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v13, v3

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2142
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    const v3, 0x3e0f5c29    # 0.14f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 2143
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    const v3, -0x1d0f58

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2144
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->sub:Ljava/lang/String;

    mul-float v12, v12, v17

    sub-float v4, v8, v12

    invoke-static {v2, v3, v4}, Lru/stalker/soc/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 2145
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->sub:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 2146
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Plate;->sub:Ljava/lang/String;

    sub-float/2addr v8, v2

    div-float v8, v8, v17

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v9, v2

    iget-object v2, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v9, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2148
    :cond_d
    iget-object v1, v0, Lru/stalker/soc/MpLobby$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 2095
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lru/stalker/soc/MpLobby$Plate;->press:F

    invoke-virtual {p0}, Lru/stalker/soc/MpLobby$Plate;->invalidate()V

    goto :goto_0

    .line 2096
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lru/stalker/soc/MpLobby$Plate;->press:F

    invoke-virtual {p0}, Lru/stalker/soc/MpLobby$Plate;->invalidate()V

    .line 2097
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method setImage(I)V
    .locals 1

    .line 2092
    invoke-virtual {p0}, Lru/stalker/soc/MpLobby$Plate;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/soc/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/soc/MpLobby$Plate;->bmp:Landroid/graphics/Bitmap;

    return-void
.end method
