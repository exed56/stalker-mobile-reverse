.class final Lru/stalker/anomaly/LiveArt$Plate;
.super Landroid/view/View;
.source "LiveArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Plate"
.end annotation


# instance fields
.field badge:I

.field private bg:Landroid/graphics/Bitmap;

.field private coin:Landroid/graphics/Bitmap;

.field private down:Z

.field private ic:Landroid/graphics/Bitmap;

.field kind:Ljava/lang/String;

.field label:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field price:I

.field pulse:Z

.field sub:Ljava/lang/String;

.field private textDp:F

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 122
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, -0x1

    .line 113
    iput v0, p0, Lru/stalker/anomaly/LiveArt$Plate;->price:I

    .line 115
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$Plate;->p:Landroid/graphics/Paint;

    .line 116
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    const/high16 v2, 0x41880000    # 17.0f

    .line 119
    iput v2, p0, Lru/stalker/anomaly/LiveArt$Plate;->textDp:F

    .line 123
    iput-object p2, p0, Lru/stalker/anomaly/LiveArt$Plate;->kind:Ljava/lang/String;

    .line 124
    iput-object p3, p0, Lru/stalker/anomaly/LiveArt$Plate;->label:Ljava/lang/String;

    .line 125
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "btn_"

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/LiveArt$Plate;->bg:Landroid/graphics/Bitmap;

    .line 126
    const-string p2, "coin"

    invoke-static {p1, p2}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Plate;->coin:Landroid/graphics/Bitmap;

    .line 127
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LiveArt$Plate;->setClickable(Z)V

    .line 128
    sget-object p1, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method private static dark()Landroid/graphics/ColorMatrix;
    .locals 5

    .line 218
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    const v1, 0x3d4ccccd    # 0.05f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3df5c28f    # 0.12f

    const v4, 0x3da3d70a    # 0.08f

    .line 219
    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/graphics/ColorMatrix;->setScale(FFFF)V

    return-object v0
.end method


# virtual methods
.method icon(Ljava/lang/String;)Lru/stalker/anomaly/LiveArt$Plate;
    .locals 3

    .line 131
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Plate;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ic_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Plate;->ic:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 146
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Plate;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Plate;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 147
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Plate;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v4

    .line 148
    iget-object v5, v0, Lru/stalker/anomaly/LiveArt$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Plate;->isEnabled()Z

    move-result v6

    if-eqz v6, :cond_1

    iget-boolean v6, v0, Lru/stalker/anomaly/LiveArt$Plate;->down:Z

    if-eqz v6, :cond_0

    const/16 v6, 0xc8

    goto :goto_0

    :cond_0
    const/16 v6, 0xff

    goto :goto_0

    :cond_1
    const/16 v6, 0x78

    :goto_0
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 149
    iget-boolean v5, v0, Lru/stalker/anomaly/LiveArt$Plate;->pulse:Z

    const v6, -0x1fcdd5

    const/4 v7, 0x1

    if-eqz v5, :cond_2

    .line 150
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-wide/16 v10, 0x578

    rem-long/2addr v8, v10

    long-to-float v5, v8

    const/high16 v8, 0x44af0000    # 1400.0f

    div-float/2addr v5, v8

    float-to-double v8, v5

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v8, v10

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double/2addr v8, v10

    .line 151
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v8, v10

    add-double/2addr v8, v10

    double-to-float v5, v8

    .line 152
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v7}, Landroid/graphics/Paint;-><init>(I)V

    .line 153
    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v9, 0x42a00000    # 80.0f

    mul-float/2addr v5, v9

    const/high16 v9, 0x42700000    # 60.0f

    add-float/2addr v5, v9

    float-to-int v5, v5

    .line 154
    invoke-virtual {v8, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 155
    new-instance v5, Landroid/graphics/BlurMaskFilter;

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Plate;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v9, v10}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v9

    sget-object v10, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v5, v9, v10}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v8, v5}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 156
    new-instance v5, Landroid/graphics/RectF;

    const/high16 v9, 0x40800000    # 4.0f

    mul-float/2addr v9, v4

    sub-float v10, v2, v9

    sub-float v11, v3, v9

    invoke-direct {v5, v9, v9, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v9, 0x40c00000    # 6.0f

    mul-float/2addr v9, v4

    invoke-virtual {v1, v5, v9, v9, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const-wide/16 v8, 0x32

    .line 157
    invoke-virtual {v0, v8, v9}, Lru/stalker/anomaly/LiveArt$Plate;->postInvalidateDelayed(J)V

    .line 159
    :cond_2
    new-instance v5, Landroid/graphics/RectF;

    iget-boolean v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->down:Z

    const/4 v9, 0x0

    if-eqz v8, :cond_3

    move v10, v4

    goto :goto_1

    :cond_3
    move v10, v9

    :goto_1
    if-eqz v8, :cond_4

    move v8, v4

    goto :goto_2

    :cond_4
    move v8, v9

    :goto_2
    add-float/2addr v8, v3

    invoke-direct {v5, v9, v10, v2, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 160
    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->bg:Landroid/graphics/Bitmap;

    const v10, 0x3db851ec    # 0.09f

    iget-object v11, v0, Lru/stalker/anomaly/LiveArt$Plate;->p:Landroid/graphics/Paint;

    invoke-static {v1, v8, v5, v10, v11}, Lru/stalker/anomaly/LiveArt;->plate(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 161
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Plate;->getContext()Landroid/content/Context;

    move-result-object v5

    iget v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->textDp:F

    invoke-static {v5, v8}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v5

    .line 162
    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v8, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 163
    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    const-string v10, "steel"

    iget-object v11, v0, Lru/stalker/anomaly/LiveArt$Plate;->kind:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "amber"

    if-eqz v10, :cond_5

    const/16 v10, -0x4cb9

    goto :goto_3

    :cond_5
    iget-object v10, v0, Lru/stalker/anomaly/LiveArt$Plate;->kind:Ljava/lang/String;

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    const v10, -0xedf2f8

    goto :goto_3

    :cond_6
    const v10, -0xe1931

    :goto_3
    invoke-virtual {v8, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 164
    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    const/high16 v10, 0x40000000    # 2.0f

    mul-float v12, v4, v10

    iget-object v13, v0, Lru/stalker/anomaly/LiveArt$Plate;->kind:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7

    const v13, 0x66ffffff

    goto :goto_4

    :cond_7
    const/high16 v13, -0x34000000    # -3.3554432E7f

    :goto_4
    invoke-virtual {v8, v12, v9, v4, v13}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 165
    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    const v12, 0x3d23d70a    # 0.04f

    invoke-virtual {v8, v12}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 167
    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->ic:Landroid/graphics/Bitmap;

    const/high16 v12, 0x41000000    # 8.0f

    const v13, 0x3ed70a3d    # 0.42f

    if-eqz v8, :cond_8

    mul-float v8, v3, v13

    mul-float v14, v4, v12

    add-float/2addr v8, v14

    goto :goto_5

    :cond_8
    move v8, v9

    .line 168
    :goto_5
    iget-object v14, v0, Lru/stalker/anomaly/LiveArt$Plate;->label:Ljava/lang/String;

    .line 169
    iget-object v15, v0, Lru/stalker/anomaly/LiveArt$Plate;->sub:Ljava/lang/String;

    const v16, 0x3e4ccccd    # 0.2f

    if-nez v15, :cond_a

    iget v15, v0, Lru/stalker/anomaly/LiveArt$Plate;->price:I

    if-ltz v15, :cond_9

    goto :goto_6

    :cond_9
    move v15, v9

    goto :goto_7

    :cond_a
    :goto_6
    mul-float v15, v3, v16

    :goto_7
    const v17, 0x3f47ae14    # 0.78f

    mul-float v17, v17, v2

    sub-float v18, v17, v8

    cmpl-float v19, v15, v9

    if-lez v19, :cond_b

    const v19, 0x3eb851ec    # 0.36f

    goto :goto_8

    :cond_b
    move/from16 v19, v13

    :goto_8
    mul-float v9, v3, v19

    .line 172
    invoke-static {v5, v9}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 173
    iget-object v9, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v9, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 174
    :goto_9
    iget-object v9, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v9, v14}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v9

    cmpl-float v9, v9, v18

    const v19, 0x3f70a3d7    # 0.94f

    if-lez v9, :cond_c

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Plate;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v12}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v9

    cmpl-float v9, v5, v9

    if-lez v9, :cond_c

    mul-float v5, v5, v19

    iget-object v9, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v9, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_9

    .line 175
    :cond_c
    iget-object v9, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v9, v14}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v9

    sub-float v9, v2, v9

    sub-float/2addr v9, v8

    div-float/2addr v9, v10

    add-float/2addr v9, v8

    div-float v12, v3, v10

    const v18, 0x3ee66666    # 0.45f

    mul-float v15, v15, v18

    sub-float v18, v12, v15

    const v21, 0x3eb33333    # 0.35f

    mul-float v21, v21, v5

    add-float v18, v18, v21

    move/from16 v21, v10

    .line 177
    iget-boolean v10, v0, Lru/stalker/anomaly/LiveArt$Plate;->down:Z

    if-eqz v10, :cond_d

    goto :goto_a

    :cond_d
    const/4 v4, 0x0

    :goto_a
    add-float v4, v18, v4

    .line 178
    iget-object v10, v0, Lru/stalker/anomaly/LiveArt$Plate;->ic:Landroid/graphics/Bitmap;

    move/from16 v18, v13

    const/4 v13, 0x0

    if-eqz v10, :cond_f

    mul-float v10, v3, v18

    .line 180
    new-instance v6, Landroid/graphics/RectF;

    sub-float v8, v9, v8

    div-float v22, v10, v21

    sub-float v23, v12, v22

    sub-float v7, v23, v15

    add-float/2addr v10, v8

    add-float v12, v12, v22

    sub-float/2addr v12, v15

    invoke-direct {v6, v8, v7, v10, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 181
    new-instance v7, Landroid/graphics/Paint;

    const/4 v8, 0x3

    invoke-direct {v7, v8}, Landroid/graphics/Paint;-><init>(I)V

    .line 182
    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->kind:Ljava/lang/String;

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    new-instance v8, Landroid/graphics/ColorMatrixColorFilter;

    invoke-static {}, Lru/stalker/anomaly/LiveArt$Plate;->dark()Landroid/graphics/ColorMatrix;

    move-result-object v10

    invoke-direct {v8, v10}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 183
    :cond_e
    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->ic:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v8, v13, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 185
    :cond_f
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v14, v9, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 186
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$Plate;->sub:Ljava/lang/String;

    if-nez v6, :cond_10

    iget v6, v0, Lru/stalker/anomaly/LiveArt$Plate;->price:I

    if-ltz v6, :cond_18

    .line 187
    :cond_10
    new-instance v6, Landroid/text/TextPaint;

    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$Plate;->tp:Landroid/text/TextPaint;

    invoke-direct {v6, v7}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v7, v5

    .line 189
    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    const v7, 0x3ca3d70a    # 0.02f

    .line 190
    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 191
    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$Plate;->kind:Ljava/lang/String;

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11

    const v7, -0xf5f9fe

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->setColor(I)V

    invoke-virtual {v6}, Landroid/text/TextPaint;->clearShadowLayer()V

    sget-object v7, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 192
    :cond_11
    iget v7, v0, Lru/stalker/anomaly/LiveArt$Plate;->price:I

    if-ltz v7, :cond_13

    int-to-long v7, v7

    invoke-static {v7, v8}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$Plate;->sub:Ljava/lang/String;

    if-eqz v8, :cond_12

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "  "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_b

    :cond_12
    const-string v8, ""

    :goto_b
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_c

    :cond_13
    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$Plate;->sub:Ljava/lang/String;

    .line 193
    :goto_c
    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    iget v9, v0, Lru/stalker/anomaly/LiveArt$Plate;->price:I

    const v10, 0x3f4ccccd    # 0.8f

    if-ltz v9, :cond_14

    mul-float v9, v5, v10

    goto :goto_d

    :cond_14
    const/4 v9, 0x0

    :goto_d
    add-float/2addr v8, v9

    cmpl-float v8, v8, v17

    if-lez v8, :cond_15

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v8

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Plate;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v11, 0x40e00000    # 7.0f

    invoke-static {v9, v11}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v9

    cmpl-float v8, v8, v9

    if-lez v8, :cond_15

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v8

    mul-float v8, v8, v19

    invoke-virtual {v6, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_c

    .line 194
    :cond_15
    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    iget v9, v0, Lru/stalker/anomaly/LiveArt$Plate;->price:I

    if-ltz v9, :cond_16

    mul-float v11, v5, v10

    move/from16 v20, v11

    goto :goto_e

    :cond_16
    const/16 v20, 0x0

    :goto_e
    add-float v8, v8, v20

    sub-float v8, v2, v8

    div-float v8, v8, v21

    const v11, 0x3f59999a    # 0.85f

    mul-float v12, v5, v11

    add-float/2addr v4, v12

    if-ltz v9, :cond_17

    .line 196
    iget-object v9, v0, Lru/stalker/anomaly/LiveArt$Plate;->coin:Landroid/graphics/Bitmap;

    if-eqz v9, :cond_17

    const v12, 0x3f28f5c3    # 0.66f

    mul-float/2addr v12, v5

    .line 198
    new-instance v14, Landroid/graphics/RectF;

    mul-float/2addr v11, v12

    sub-float v11, v4, v11

    add-float v15, v8, v12

    const v17, 0x3e19999a    # 0.15f

    mul-float v12, v12, v17

    add-float/2addr v12, v4

    invoke-direct {v14, v8, v11, v15, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v11, v0, Lru/stalker/anomaly/LiveArt$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v13, v14, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    mul-float/2addr v5, v10

    add-float/2addr v8, v5

    .line 201
    :cond_17
    invoke-virtual {v1, v7, v8, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 203
    :cond_18
    iget v4, v0, Lru/stalker/anomaly/LiveArt$Plate;->badge:I

    if-lez v4, :cond_19

    mul-float v3, v3, v16

    .line 205
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    const v6, -0x1fcdd5

    .line 206
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    const v6, 0x3fb33333    # 1.4f

    mul-float/2addr v6, v3

    sub-float/2addr v2, v6

    const v6, 0x3fa66666    # 1.3f

    mul-float/2addr v6, v3

    .line 207
    invoke-virtual {v1, v2, v6, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 208
    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v5}, Landroid/text/TextPaint;-><init>(I)V

    .line 209
    sget-object v5, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/4 v5, -0x1

    .line 210
    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    const v5, 0x3f99999a    # 1.2f

    mul-float/2addr v5, v3

    .line 211
    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 212
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/16 v5, 0x63

    .line 213
    iget v7, v0, Lru/stalker/anomaly/LiveArt$Plate;->badge:I

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    mul-float v3, v3, v18

    add-float/2addr v6, v3

    invoke-virtual {v1, v5, v2, v6, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_19
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 138
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Plate;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 139
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 140
    iput-boolean v2, p0, Lru/stalker/anomaly/LiveArt$Plate;->down:Z

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Plate;->invalidate()V

    goto :goto_0

    :cond_1
    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    .line 141
    :cond_2
    iput-boolean v1, p0, Lru/stalker/anomaly/LiveArt$Plate;->down:Z

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Plate;->invalidate()V

    .line 142
    :cond_3
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method price(I)Lru/stalker/anomaly/LiveArt$Plate;
    .locals 0

    .line 135
    iput p1, p0, Lru/stalker/anomaly/LiveArt$Plate;->price:I

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Plate;->invalidate()V

    return-object p0
.end method

.method reload()V
    .locals 4

    .line 133
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Plate;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/LiveArt$Plate;->kind:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "btn_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$Plate;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Plate;->invalidate()V

    return-void
.end method

.method size(F)Lru/stalker/anomaly/LiveArt$Plate;
    .locals 0

    .line 134
    iput p1, p0, Lru/stalker/anomaly/LiveArt$Plate;->textDp:F

    return-object p0
.end method
