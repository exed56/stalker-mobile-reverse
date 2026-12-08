.class public final Lru/stalker/hub/Skin;
.super Ljava/lang/Object;
.source "Skin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/hub/Skin$Plate;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accent(Ljava/lang/String;)I
    .locals 2

    .line 31
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "gamma"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_1
    const-string v0, "cop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_2
    const-string v0, "ts"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_3
    const-string v0, "ns"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_4
    const-string v0, "cs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_5
    const-string v0, "anomaly"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    const p0, -0x7300c6

    return p0

    :pswitch_0
    const p0, -0x4636a1

    return p0

    :pswitch_1
    const p0, -0xc4d0

    return p0

    :pswitch_2
    const p0, -0x263e66

    return p0

    :pswitch_3
    const p0, -0xd3dd0

    return p0

    :pswitch_4
    const p0, -0xc05601

    return p0

    :pswitch_5
    const/16 p0, -0x75d6

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x32bf40fd -> :sswitch_5
        0xc70 -> :sswitch_4
        0xdc5 -> :sswitch_3
        0xe7f -> :sswitch_2
        0x18184 -> :sswitch_1
        0x5d933a7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static backdrop(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 172
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, -0x1000000

    .line 173
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 174
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 175
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 176
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x0

    .line 177
    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 179
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v4, 0x514

    if-ge v3, v4, :cond_0

    const/4 v3, 0x2

    iput v3, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 181
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-static {p1}, Lru/stalker/hub/Skin;->hero(Ljava/lang/String;)I

    move-result p1

    invoke-static {v3, p1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 182
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 185
    :catch_0
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance p1, Lru/stalker/hub/Skin$1;

    invoke-direct {p1, p0}, Lru/stalker/hub/Skin$1;-><init>(Landroid/content/Context;)V

    .line 197
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static blend(IIF)I
    .locals 5

    .line 55
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p2

    mul-float/2addr v1, v2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v1, v3

    float-to-int v1, v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    float-to-int v3, v3

    .line 56
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    float-to-int p0, p0

    .line 55
    invoke-static {v0, v1, v3, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static buttonText(Ljava/lang/String;ZZ)I
    .locals 0

    if-nez p2, :cond_1

    if-eqz p1, :cond_0

    const p0, -0x66474b58

    return p0

    :cond_0
    const p0, -0x7f575b68

    return p0

    :cond_1
    if-eqz p1, :cond_2

    .line 62
    invoke-static {p0}, Lru/stalker/hub/Skin;->accent(Ljava/lang/String;)I

    move-result p0

    const/4 p1, -0x1

    const p2, 0x3ee66666    # 0.45f

    invoke-static {p0, p1, p2}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result p0

    return p0

    :cond_2
    const p0, -0x171b28

    return p0
.end method

.method public static drawPlate(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZFLjava/lang/String;F)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p8

    .line 79
    invoke-static/range {p7 .. p7}, Lru/stalker/hub/Skin;->accent(Ljava/lang/String;)I

    move-result v5

    .line 80
    invoke-virtual {v1}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v6

    .line 81
    invoke-virtual {v1}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v7

    .line 82
    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v8

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    if-eqz p4, :cond_5

    .line 84
    invoke-static {v5}, Landroid/graphics/Color;->red(I)I

    move-result v13

    div-int/lit8 v13, v13, 0x5

    invoke-static {v5}, Landroid/graphics/Color;->green(I)I

    move-result v14

    div-int/lit8 v14, v14, 0x5

    invoke-static {v5}, Landroid/graphics/Color;->blue(I)I

    move-result v15

    div-int/lit8 v15, v15, 0x5

    const p7, 0xffffff

    const/16 v9, 0xf0

    invoke-static {v9, v13, v14, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    const/high16 v13, 0x40600000    # 3.5f

    mul-float/2addr v13, v4

    .line 87
    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 88
    sget-object v14, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v14, 0x40000000    # 2.0f

    if-eqz p5, :cond_0

    const/4 v15, 0x3

    const/16 v16, 0x0

    :goto_0
    const/4 v11, 0x1

    if-lt v15, v11, :cond_1

    int-to-float v11, v15

    mul-float/2addr v11, v13

    const/high16 v17, 0x40400000    # 3.0f

    div-float v11, v11, v17

    mul-float v17, v4, v14

    add-float v11, v11, v17

    .line 91
    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    and-int v11, v5, p7

    rsub-int/lit8 v17, v15, 0x4

    move/from16 p4, v14

    mul-int/lit8 v14, v17, 0x22

    int-to-float v14, v14

    const/high16 v17, 0x3f000000    # 0.5f

    mul-float v17, v17, p6

    add-float v17, v17, v10

    mul-float v14, v14, v17

    float-to-int v14, v14

    shl-int/lit8 v14, v14, 0x18

    or-int/2addr v11, v14

    .line 92
    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    invoke-virtual {v0, v2, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v15, v15, -0x1

    move/from16 v14, p4

    goto :goto_0

    :cond_0
    const/16 v16, 0x0

    :cond_1
    move/from16 p4, v14

    .line 96
    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move/from16 v11, v16

    .line 97
    new-instance v16, Landroid/graphics/LinearGradient;

    iget v10, v2, Landroid/graphics/RectF;->top:F

    iget v13, v2, Landroid/graphics/RectF;->bottom:F

    if-eqz p5, :cond_3

    cmpl-float v11, p6, v11

    if-lez v11, :cond_2

    const v11, 0x3f0ccccd    # 0.55f

    goto :goto_1

    :cond_2
    const v11, 0x3f333333    # 0.7f

    goto :goto_1

    :cond_3
    const v11, 0x3f666666    # 0.9f

    :goto_1
    invoke-static {v5, v9, v11}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result v21

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v19, 0x0

    move/from16 v22, v9

    move/from16 v18, v10

    move/from16 v20, v13

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v9, v16

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 98
    invoke-virtual {v0, v2, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 99
    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 100
    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v9, 0x3fc00000    # 1.5f

    mul-float v4, v4, p4

    .line 101
    invoke-static {v9, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-eqz p5, :cond_4

    goto :goto_2

    :cond_4
    const v4, -0xbfbfc0

    const v9, 0x3f19999a    # 0.6f

    .line 102
    invoke-static {v5, v4, v9}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result v5

    :goto_2
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    invoke-virtual {v0, v2, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_5
    const p7, 0xffffff

    const/4 v11, 0x0

    .line 105
    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 106
    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    cmpl-float v9, p6, v11

    if-lez v9, :cond_6

    const v11, -0x2fd9d5da

    goto :goto_3

    :cond_6
    const v11, -0x37f3f0f4

    .line 107
    :goto_3
    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 108
    invoke-virtual {v0, v2, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 109
    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 110
    invoke-static {v10, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-lez v9, :cond_7

    and-int v4, v5, p7

    const/high16 v5, -0x56000000

    or-int/2addr v4, v5

    goto :goto_4

    :cond_7
    const v4, 0x55ffffff    # 3.518437E13f

    .line 111
    :goto_4
    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 112
    invoke-virtual {v0, v2, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 114
    :goto_5
    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 115
    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 116
    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method static hero(Ljava/lang/String;)I
    .locals 2

    .line 43
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "gamma"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_1
    const-string v0, "cop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_2
    const-string v0, "ts"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_3
    const-string v0, "ns"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_4
    const-string v0, "cs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_5
    const-string v0, "anomaly"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    const p0, 0x7f010b50

    return p0

    :pswitch_0
    const p0, 0x7f010b4d

    return p0

    :pswitch_1
    const p0, 0x7f010b51

    return p0

    :pswitch_2
    const p0, 0x7f010b4f

    return p0

    :pswitch_3
    const p0, 0x7f010b4e

    return p0

    :pswitch_4
    const p0, 0x7f010b4c

    return p0

    :sswitch_data_0
    .sparse-switch
        -0x32bf40fd -> :sswitch_5
        0xc70 -> :sswitch_4
        0xdc5 -> :sswitch_3
        0xe7f -> :sswitch_2
        0x18184 -> :sswitch_1
        0x5d933a7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method public static styleButton(Landroid/widget/TextView;ZLjava/lang/String;)V
    .locals 2

    .line 67
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 68
    new-instance v1, Lru/stalker/hub/Skin$Plate;

    invoke-direct {v1, p2, p1, v0}, Lru/stalker/hub/Skin$Plate;-><init>(Ljava/lang/String;ZF)V

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x1

    .line 69
    invoke-static {p2, p1, v1}, Lru/stalker/hub/Skin;->buttonText(Ljava/lang/String;ZZ)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/high16 p1, 0x40c00000    # 6.0f

    mul-float/2addr v0, p1

    .line 70
    invoke-static {p2}, Lru/stalker/hub/Skin;->accent(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, v0, v1, v1, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-void

    :cond_0
    const/high16 p1, 0x40400000    # 3.0f

    mul-float/2addr v0, p1

    const/high16 p1, -0x34000000    # -3.3554432E7f

    .line 71
    invoke-virtual {p0, v0, v1, v1, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-void
.end method
