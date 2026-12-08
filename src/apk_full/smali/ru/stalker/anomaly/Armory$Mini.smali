.class final Lru/stalker/anomaly/Armory$Mini;
.super Landroid/view/View;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Mini"
.end annotation


# instance fields
.field private final it:Lru/stalker/anomaly/ShopPage$Item;

.field final synthetic this$0:Lru/stalker/anomaly/Armory;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/Armory;Landroid/content/Context;Lru/stalker/anomaly/ShopPage$Item;)V
    .locals 0

    .line 2231
    iput-object p1, p0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    .line 2232
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2229
    new-instance p1, Landroid/text/TextPaint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$Mini;->tp:Landroid/text/TextPaint;

    .line 2233
    iput-object p3, p0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2237
    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$Mini;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$Mini;->getHeight()I

    move-result v3

    .line 2238
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 2239
    new-instance v6, Landroid/graphics/RectF;

    int-to-float v7, v2

    int-to-float v8, v3

    const/4 v9, 0x0

    invoke-direct {v6, v9, v9, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v8, 0xaffffff

    .line 2240
    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 2241
    iget-object v8, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v8, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v11, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v1, v6, v8, v11, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2242
    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2243
    iget-object v8, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v8, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v8, 0x1cffffff

    .line 2244
    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 2245
    iget-object v8, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v8, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v11, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v1, v6, v8, v11, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2246
    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2247
    iget-object v6, v0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v6, v6, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    const/high16 v8, 0x40000000    # 2.0f

    if-eqz v6, :cond_0

    .line 2248
    iget-object v6, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v6, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    sub-int v6, v2, v6

    int-to-float v6, v6

    iget-object v11, v0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v11, v11, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v6, v11

    iget-object v11, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v12, 0x42000000    # 32.0f

    invoke-static {v11, v12}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    iget-object v13, v0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v13, v13, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v11, v13

    invoke-static {v6, v11}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 2249
    iget-object v11, v0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v11, v11, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v6

    iget-object v13, v0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v13, v13, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v6

    .line 2250
    iget-object v6, v0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v6, v6, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    new-instance v14, Landroid/graphics/RectF;

    sub-float v15, v7, v11

    div-float/2addr v15, v8

    move/from16 v16, v8

    iget-object v8, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v8, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v9, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v9, v12}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v9, v13

    div-float v9, v9, v16

    add-float/2addr v8, v9

    add-float/2addr v11, v7

    div-float v11, v11, v16

    iget-object v9, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v9, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v9

    int-to-float v9, v9

    iget-object v10, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v10, v12}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v13

    div-float v10, v10, v16

    add-float/2addr v9, v10

    invoke-direct {v14, v15, v8, v11, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v8, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v8}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetpaint(Lru/stalker/anomaly/Armory;)Landroid/graphics/Paint;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v1, v6, v9, v14, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move/from16 v16, v8

    .line 2252
    :goto_0
    iget-object v6, v0, Lru/stalker/anomaly/Armory$Mini;->tp:Landroid/text/TextPaint;

    sget-object v8, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2253
    iget-object v6, v0, Lru/stalker/anomaly/Armory$Mini;->tp:Landroid/text/TextPaint;

    iget-object v8, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v9, 0x41280000    # 10.5f

    invoke-static {v8, v9}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2254
    iget-object v6, v0, Lru/stalker/anomaly/Armory$Mini;->tp:Landroid/text/TextPaint;

    const v8, -0x29334b

    invoke-virtual {v6, v8}, Landroid/text/TextPaint;->setColor(I)V

    .line 2255
    iget-object v6, v0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v6, v6, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    iget-object v8, v0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v8, v8, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    iget-object v9, v0, Lru/stalker/anomaly/Armory$Mini;->tp:Landroid/text/TextPaint;

    iget-object v10, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v10, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v10

    sub-int/2addr v2, v10

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v5, 0x0

    invoke-static {v6, v5, v8, v9, v2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const/4 v6, 0x2

    .line 2256
    invoke-virtual {v2, v6}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v6}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v6, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {v2, v6}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const v6, 0x3f666666    # 0.9f

    const/4 v8, 0x0

    .line 2257
    invoke-virtual {v2, v8, v6}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v2

    .line 2258
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2259
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x40400000    # 3.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v8, 0x42180000    # 38.0f

    invoke-static {v6, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2260
    invoke-virtual {v2, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 2261
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2262
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Mini;->tp:Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2263
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Mini;->tp:Landroid/text/TextPaint;

    const/16 v5, -0x5092

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 2264
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Mini;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v2, v2, Lru/stalker/anomaly/ShopPage$Item;->price:I

    int-to-long v5, v2

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    .line 2265
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Mini;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    sub-float/2addr v7, v5

    div-float v7, v7, v16

    .line 2266
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v5, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v7, v5

    .line 2267
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    sub-int v5, v3, v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Mini;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v7, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2268
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {v2, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v7, v2

    iget-object v2, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v2, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    sub-int/2addr v3, v2

    int-to-float v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Mini;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v4, v7, v2, v3}, Lru/stalker/anomaly/ShopPage;->drawToken(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    return-void
.end method
