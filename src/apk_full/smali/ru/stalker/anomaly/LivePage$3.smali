.class Lru/stalker/anomaly/LivePage$3;
.super Landroid/view/View;
.source "LivePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LivePage;->itemCard(Lorg/json/JSONObject;ZZ)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/LivePage;

.field final tp:Landroid/text/TextPaint;

.field final synthetic val$ic:Landroid/graphics/Bitmap;

.field final synthetic val$it:Lorg/json/JSONObject;

.field final synthetic val$own:Z

.field final synthetic val$sel:Z


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LivePage;Landroid/content/Context;ZLandroid/graphics/Bitmap;ZLorg/json/JSONObject;)V
    .locals 0

    .line 1926
    iput-object p1, p0, Lru/stalker/anomaly/LivePage$3;->this$0:Lru/stalker/anomaly/LivePage;

    iput-boolean p3, p0, Lru/stalker/anomaly/LivePage$3;->val$sel:Z

    iput-object p4, p0, Lru/stalker/anomaly/LivePage$3;->val$ic:Landroid/graphics/Bitmap;

    iput-boolean p5, p0, Lru/stalker/anomaly/LivePage$3;->val$own:Z

    iput-object p6, p0, Lru/stalker/anomaly/LivePage$3;->val$it:Lorg/json/JSONObject;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1927
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$3;->p:Landroid/graphics/Paint;

    .line 1928
    new-instance p1, Landroid/text/TextPaint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    .line 1930
    invoke-virtual {v0}, Lru/stalker/anomaly/LivePage$3;->getWidth()I

    move-result v1

    int-to-float v9, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/LivePage$3;->getHeight()I

    move-result v1

    int-to-float v10, v1

    iget-object v1, v0, Lru/stalker/anomaly/LivePage$3;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v1}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v1

    .line 1931
    iget-boolean v2, v0, Lru/stalker/anomaly/LivePage$3;->val$sel:Z

    const/16 v11, -0x4cb9

    const/4 v12, 0x1

    if-eqz v2, :cond_0

    .line 1932
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 1933
    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v2, 0xaa

    .line 1934
    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1935
    new-instance v2, Landroid/graphics/BlurMaskFilter;

    const/high16 v3, 0x41000000    # 8.0f

    mul-float v6, v1, v3

    sget-object v3, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v6, v3}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v2, v1

    sub-float v4, v9, v2

    sub-float v5, v10, v2

    move v3, v2

    move v7, v6

    move-object/from16 v1, p1

    .line 1936
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    .line 1938
    :goto_0
    new-instance v2, Lru/stalker/anomaly/LiveArt$PanelBg;

    iget-object v3, v0, Lru/stalker/anomaly/LivePage$3;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v3}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lru/stalker/anomaly/LiveArt$PanelBg;-><init>(Landroid/content/Context;)V

    float-to-int v3, v9

    float-to-int v4, v10

    const/4 v5, 0x0

    .line 1939
    invoke-virtual {v2, v5, v5, v3, v4}, Lru/stalker/anomaly/LiveArt$PanelBg;->setBounds(IIII)V

    .line 1940
    invoke-virtual {v2, v1}, Lru/stalker/anomaly/LiveArt$PanelBg;->draw(Landroid/graphics/Canvas;)V

    .line 1941
    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3e2e147b    # 0.17f

    mul-float/2addr v2, v3

    .line 1943
    new-instance v3, Landroid/graphics/RectF;

    const v4, 0x3f4ccccd    # 0.8f

    mul-float v6, v2, v4

    const/high16 v7, 0x3f400000    # 0.75f

    mul-float/2addr v7, v2

    sub-float v8, v9, v6

    const v13, 0x3f07ae14    # 0.53f

    mul-float/2addr v13, v10

    invoke-direct {v3, v6, v7, v8, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1944
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$3;->val$ic:Landroid/graphics/Bitmap;

    const/4 v7, 0x0

    const/16 v8, 0xff

    const/high16 v13, 0x40000000    # 2.0f

    if-eqz v6, :cond_2

    .line 1945
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v6, v0, Lru/stalker/anomaly/LivePage$3;->val$ic:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v4, v6

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v6

    iget-object v14, v0, Lru/stalker/anomaly/LivePage$3;->val$ic:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v6, v14

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 1946
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$3;->val$ic:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    iget-object v14, v0, Lru/stalker/anomaly/LivePage$3;->val$ic:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v4

    .line 1947
    iget-object v4, v0, Lru/stalker/anomaly/LivePage$3;->p:Landroid/graphics/Paint;

    iget-boolean v15, v0, Lru/stalker/anomaly/LivePage$3;->val$own:Z

    if-eqz v15, :cond_1

    move v15, v8

    goto :goto_1

    :cond_1
    const/16 v15, 0xc8

    :goto_1
    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1948
    iget-object v4, v0, Lru/stalker/anomaly/LivePage$3;->val$ic:Landroid/graphics/Bitmap;

    new-instance v15, Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v16

    div-float/2addr v6, v13

    sub-float v11, v16, v6

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v16

    div-float/2addr v14, v13

    move/from16 v17, v12

    sub-float v12, v16, v14

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v16

    add-float v6, v16, v6

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    add-float/2addr v3, v14

    invoke-direct {v15, v11, v12, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/LivePage$3;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v15, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1949
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$3;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_3

    :cond_2
    move/from16 v17, v12

    .line 1951
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$3;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v6}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v6

    iget-object v11, v0, Lru/stalker/anomaly/LivePage$3;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v11}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetkitTab(Lru/stalker/anomaly/LivePage;)I

    move-result v11

    if-nez v11, :cond_3

    const-string v11, "ic_aim"

    goto :goto_2

    :cond_3
    const-string v11, "ic_mask"

    :goto_2
    invoke-static {v6, v11}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 1953
    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v11

    mul-float/2addr v11, v4

    .line 1954
    iget-object v4, v0, Lru/stalker/anomaly/LivePage$3;->p:Landroid/graphics/Paint;

    const/16 v12, 0x6e

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1955
    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    div-float/2addr v11, v13

    sub-float/2addr v12, v11

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    sub-float/2addr v14, v11

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    add-float/2addr v15, v11

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    add-float/2addr v3, v11

    invoke-direct {v4, v12, v14, v15, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/LivePage$3;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v7, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1956
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$3;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1959
    :cond_4
    :goto_3
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1960
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1961
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    iget-boolean v4, v0, Lru/stalker/anomaly/LivePage$3;->val$sel:Z

    if-eqz v4, :cond_5

    const/16 v4, -0x4cb9

    goto :goto_4

    :cond_5
    const v4, -0xe1931

    :goto_4
    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 1962
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$3;->val$it:Lorg/json/JSONObject;

    const-string v4, "n"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1963
    iget-object v4, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    const v6, 0x3db43958    # 0.088f

    mul-float v8, v9, v6

    mul-float/2addr v6, v10

    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    mul-float v4, v2, v13

    sub-float v4, v9, v4

    .line 1966
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    cmpl-float v6, v6, v4

    const/4 v8, 0x2

    if-lez v6, :cond_7

    .line 1967
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    div-int/2addr v6, v8

    add-int/lit8 v6, v6, 0x4

    const/16 v11, 0x20

    invoke-virtual {v3, v11, v6}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v6

    if-gtz v6, :cond_6

    .line 1968
    invoke-virtual {v3, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    :cond_6
    if-lez v6, :cond_7

    .line 1969
    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v18, v7

    move-object v7, v3

    move-object/from16 v3, v18

    .line 1971
    :cond_7
    filled-new-array {v3, v7}, [Ljava/lang/String;

    move-result-object v6

    :goto_5
    if-ge v5, v8, :cond_a

    aget-object v11, v6, v5

    if-nez v11, :cond_8

    goto :goto_7

    .line 1973
    :cond_8
    :goto_6
    iget-object v12, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    invoke-virtual {v12, v11}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v12

    cmpl-float v12, v12, v4

    if-lez v12, :cond_9

    iget-object v12, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    invoke-virtual {v12}, Landroid/text/TextPaint;->getTextSize()F

    move-result v12

    const/high16 v14, 0x40e00000    # 7.0f

    cmpl-float v12, v12, v14

    if-lez v12, :cond_9

    iget-object v12, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    invoke-virtual {v12}, Landroid/text/TextPaint;->getTextSize()F

    move-result v14

    const v15, 0x3f6e147b    # 0.93f

    mul-float/2addr v14, v15

    invoke-virtual {v12, v14}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_6

    :cond_9
    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 1975
    :cond_a
    new-instance v4, Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    invoke-direct {v4, v5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 1976
    iget-boolean v5, v0, Lru/stalker/anomaly/LivePage$3;->val$sel:Z

    if-eqz v5, :cond_b

    const/16 v11, -0x4cb9

    goto :goto_8

    :cond_b
    iget-boolean v5, v0, Lru/stalker/anomaly/LivePage$3;->val$own:Z

    if-eqz v5, :cond_c

    const v11, -0x702b76

    goto :goto_8

    :cond_c
    const v11, -0xd3eb2

    :goto_8
    invoke-virtual {v4, v11}, Landroid/text/TextPaint;->setColor(I)V

    const v5, 0x3dc28f5c    # 0.095f

    mul-float v6, v9, v5

    mul-float/2addr v5, v10

    .line 1977
    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    const v5, 0x3f866666    # 1.05f

    mul-float/2addr v2, v5

    sub-float/2addr v10, v2

    .line 1979
    iget-object v2, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    const v5, 0x3f8a3d71    # 1.08f

    mul-float/2addr v2, v5

    .line 1980
    invoke-virtual {v4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v5

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float/2addr v5, v6

    sub-float v5, v10, v5

    if-eqz v7, :cond_d

    div-float v6, v9, v13

    sub-float v2, v5, v2

    .line 1982
    iget-object v8, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v6, v2, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1983
    iget-object v2, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v7, v6, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_9

    :cond_d
    div-float v2, v9, v13

    .line 1984
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$3;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1985
    :goto_9
    iget-boolean v2, v0, Lru/stalker/anomaly/LivePage$3;->val$sel:Z

    if-eqz v2, :cond_e

    const-string v2, "\u0412 \u041d\u0410\u0411\u041e\u0420\u0415"

    goto :goto_a

    :cond_e
    iget-boolean v2, v0, Lru/stalker/anomaly/LivePage$3;->val$own:Z

    if-eqz v2, :cond_f

    const-string v2, "\u0422\u0412\u041e\u0401"

    goto :goto_a

    :cond_f
    iget-object v2, v0, Lru/stalker/anomaly/LivePage$3;->val$it:Lorg/json/JSONObject;

    const-string v3, "p"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u043d\u0430\u0432\u0441\u0435\u0433\u0434\u0430"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_a
    div-float/2addr v9, v13

    invoke-virtual {v1, v2, v9, v10, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
