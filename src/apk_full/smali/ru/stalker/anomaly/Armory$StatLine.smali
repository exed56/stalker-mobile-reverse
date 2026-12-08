.class final Lru/stalker/anomaly/Armory$StatLine;
.super Landroid/view/View;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "StatLine"
.end annotation


# instance fields
.field private final color:I

.field private final other:F

.field private final r:Lru/stalker/anomaly/ShopPage$Row;

.field final synthetic this$0:Lru/stalker/anomaly/Armory;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/Armory;Landroid/content/Context;Lru/stalker/anomaly/ShopPage$Row;FI)V
    .locals 0

    .line 2185
    iput-object p1, p0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    .line 2186
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2183
    new-instance p1, Landroid/text/TextPaint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    .line 2187
    iput-object p3, p0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    .line 2188
    iput p4, p0, Lru/stalker/anomaly/Armory$StatLine;->other:F

    .line 2189
    iput p5, p0, Lru/stalker/anomaly/Armory$StatLine;->color:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2193
    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$StatLine;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$StatLine;->getHeight()I

    move-result v3

    .line 2194
    iget-object v4, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    sget-object v5, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2195
    iget-object v4, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2196
    iget-object v4, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    const v5, -0x566076

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 2197
    iget-object v4, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget-object v4, v4, Lru/stalker/anomaly/ShopPage$Row;->label:Ljava/lang/String;

    int-to-float v3, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    iget-object v6, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v3

    iget-object v8, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    const/4 v9, 0x0

    invoke-virtual {v1, v4, v9, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    int-to-float v2, v2

    const v4, 0x3ecccccd    # 0.4f

    mul-float v11, v2, v4

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v4, v2

    .line 2199
    iget-object v6, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget-object v6, v6, Lru/stalker/anomaly/ShopPage$Row;->value:Ljava/lang/String;

    .line 2200
    iget-object v8, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget v8, v8, Lru/stalker/anomaly/ShopPage$Row;->frac:F

    cmpl-float v8, v8, v9

    if-ltz v8, :cond_5

    .line 2201
    new-instance v8, Landroid/graphics/Paint;

    const/4 v12, 0x1

    invoke-direct {v8, v12}, Landroid/graphics/Paint;-><init>(I)V

    const v13, 0x14ffffff

    .line 2202
    invoke-virtual {v8, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 2203
    new-instance v13, Landroid/graphics/RectF;

    iget-object v14, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v15, 0x40400000    # 3.0f

    invoke-static {v14, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v14

    int-to-float v14, v14

    sub-float v14, v3, v14

    move/from16 v18, v9

    add-float v9, v11, v4

    iget-object v10, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v10, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v3

    invoke-direct {v13, v11, v14, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2204
    iget-object v10, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v10, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v10

    int-to-float v10, v10

    iget-object v14, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v14, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v1, v13, v10, v14, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2205
    iget v10, v0, Lru/stalker/anomaly/Armory$StatLine;->other:F

    cmpl-float v10, v10, v18

    const/high16 v14, 0x3f800000    # 1.0f

    if-ltz v10, :cond_0

    const v10, 0x55c8c8c8

    .line 2206
    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 2207
    new-instance v10, Landroid/graphics/RectF;

    iget v12, v13, Landroid/graphics/RectF;->top:F

    iget v7, v0, Lru/stalker/anomaly/Armory$StatLine;->other:F

    invoke-static {v14, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    mul-float/2addr v7, v4

    add-float/2addr v7, v11

    iget v14, v13, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v10, v11, v12, v7, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v7, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v12, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v12, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v1, v10, v7, v12, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2209
    :cond_0
    iget-object v7, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget v7, v7, Lru/stalker/anomaly/ShopPage$Row;->color:I

    if-eqz v7, :cond_1

    iget-object v7, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget v7, v7, Lru/stalker/anomaly/ShopPage$Row;->color:I

    const v10, -0x267fc9

    if-eq v7, v10, :cond_1

    iget-object v7, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget v7, v7, Lru/stalker/anomaly/ShopPage$Row;->color:I

    goto :goto_0

    :cond_1
    iget v7, v0, Lru/stalker/anomaly/Armory$StatLine;->color:I

    .line 2210
    :goto_0
    new-instance v10, Landroid/graphics/LinearGradient;

    const v12, 0x3f0ccccd    # 0.55f

    invoke-static {v7, v12}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v15

    const/4 v12, 0x1

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v14, v12

    const/4 v12, 0x0

    move/from16 v19, v14

    const/4 v14, 0x0

    move-object/from16 v16, v13

    move v13, v9

    move-object/from16 v9, v16

    move/from16 v16, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2211
    new-instance v10, Landroid/graphics/RectF;

    iget v12, v9, Landroid/graphics/RectF;->top:F

    iget-object v13, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v14, 0x3fc00000    # 1.5f

    invoke-static {v13, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v13

    int-to-float v13, v13

    add-float/2addr v12, v13

    iget-object v13, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget v13, v13, Lru/stalker/anomaly/ShopPage$Row;->frac:F

    invoke-static {v7, v13}, Ljava/lang/Math;->min(FF)F

    move-result v7

    mul-float/2addr v7, v4

    add-float/2addr v7, v11

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    iget-object v13, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v13, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v13

    int-to-float v13, v13

    sub-float/2addr v9, v13

    invoke-direct {v10, v11, v12, v7, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v7, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v9, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v9, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v1, v10, v7, v5, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2212
    iget v5, v0, Lru/stalker/anomaly/Armory$StatLine;->other:F

    cmpl-float v5, v5, v18

    if-ltz v5, :cond_6

    iget-object v5, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget v5, v5, Lru/stalker/anomaly/ShopPage$Row;->frac:F

    iget v7, v0, Lru/stalker/anomaly/Armory$StatLine;->other:F

    sub-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v7, 0x3ca3d70a    # 0.02f

    cmpl-float v5, v5, v7

    if-lez v5, :cond_6

    .line 2213
    iget-object v4, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget v4, v4, Lru/stalker/anomaly/ShopPage$Row;->frac:F

    iget v5, v0, Lru/stalker/anomaly/Armory$StatLine;->other:F

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    move/from16 v10, v19

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    :goto_1
    if-eqz v10, :cond_3

    .line 2214
    const-string v4, "\u25b2 "

    goto :goto_2

    :cond_3
    const-string v4, "\u25bc "

    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2215
    iget-object v5, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    if-eqz v10, :cond_4

    const v6, -0x702396

    goto :goto_3

    :cond_4
    const v6, -0x1799b1

    :goto_3
    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 2216
    iget-object v5, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    sub-float/2addr v2, v5

    iget-object v5, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v3, v5

    iget-object v5, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v2, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_5
    move/from16 v18, v9

    .line 2220
    :cond_6
    iget-object v5, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    const v7, -0x222c43

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 2221
    iget-object v5, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    iget-object v7, v0, Lru/stalker/anomaly/Armory$StatLine;->r:Lru/stalker/anomaly/ShopPage$Row;

    iget v7, v7, Lru/stalker/anomaly/ShopPage$Row;->frac:F

    cmpl-float v7, v7, v18

    if-ltz v7, :cond_7

    sub-float v7, v2, v11

    sub-float/2addr v7, v4

    iget-object v4, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v4, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v7, v4

    goto :goto_4

    :cond_7
    sub-float v7, v2, v11

    :goto_4
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v6, v5, v7, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 2222
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v6, v4, v8, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v6

    sub-float/2addr v2, v6

    iget-object v6, v0, Lru/stalker/anomaly/Armory$StatLine;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v3

    iget-object v7, v0, Lru/stalker/anomaly/Armory$StatLine;->tp:Landroid/text/TextPaint;

    const/4 v3, 0x0

    move/from16 v20, v5

    move v5, v2

    move-object v2, v4

    move/from16 v4, v20

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    return-void
.end method
