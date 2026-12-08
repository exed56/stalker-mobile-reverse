.class final Lru/stalker/anomaly/Armory$IconStage;
.super Landroid/view/View;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "IconStage"
.end annotation


# instance fields
.field private bag:Landroid/graphics/Bitmap;

.field private it:Lru/stalker/anomaly/ShopPage$Item;

.field private popT:F

.field private final start:J

.field final synthetic this$0:Lru/stalker/anomaly/Armory;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/Armory;Landroid/content/Context;)V
    .locals 0

    .line 1947
    iput-object p1, p0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 1944
    iput p1, p0, Lru/stalker/anomaly/Armory$IconStage;->popT:F

    .line 1945
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/anomaly/Armory$IconStage;->start:J

    return-void
.end method

.method private drawCard(Landroid/graphics/Canvas;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1962
    iget-object v2, v0, Lru/stalker/anomaly/Armory$IconStage;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v2, v2, Lru/stalker/anomaly/ShopPage$Item;->art:Landroid/graphics/Bitmap;

    .line 1963
    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$IconStage;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$IconStage;->getHeight()I

    move-result v4

    if-eqz v2, :cond_8

    if-lez v3, :cond_8

    if-lez v4, :cond_8

    .line 1964
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    if-lez v5, :cond_8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-gtz v5, :cond_0

    goto/16 :goto_4

    .line 1965
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, v0, Lru/stalker/anomaly/Armory$IconStage;->start:J

    sub-long/2addr v5, v7

    long-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    .line 1966
    iget v6, v0, Lru/stalker/anomaly/Armory$IconStage;->popT:F

    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v8, v6, v7

    const v9, 0x3d75c28f    # 0.06f

    if-gez v8, :cond_1

    add-float/2addr v6, v9

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iput v6, v0, Lru/stalker/anomaly/Armory$IconStage;->popT:F

    .line 1967
    :cond_1
    iget v6, v0, Lru/stalker/anomaly/Armory$IconStage;->popT:F

    sub-float v8, v7, v6

    sub-float v6, v7, v6

    mul-float/2addr v8, v6

    sub-float v6, v7, v8

    const v8, 0x3f99999a    # 1.2f

    mul-float/2addr v5, v8

    float-to-double v10, v5

    .line 1968
    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v5, v10

    iget-object v8, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v8, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v5, v8

    int-to-float v3, v3

    const v8, 0x3f28f5c3    # 0.66f

    mul-float/2addr v8, v3

    .line 1969
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v8, v11

    int-to-float v11, v4

    const v12, 0x3f333333    # 0.7f

    mul-float/2addr v11, v12

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v11, v12

    invoke-static {v8, v11}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const v11, 0x3f70a3d7    # 0.94f

    mul-float/2addr v6, v9

    add-float/2addr v6, v11

    mul-float/2addr v8, v6

    .line 1970
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v8

    cmpg-float v8, v6, v7

    if-ltz v8, :cond_8

    cmpg-float v8, v9, v7

    if-gez v8, :cond_2

    goto/16 :goto_4

    :cond_2
    const/high16 v8, 0x40000000    # 2.0f

    div-float v12, v3, v8

    .line 1972
    iget-object v3, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v11, 0x42780000    # 62.0f

    invoke-static {v3, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    sub-int/2addr v4, v3

    int-to-float v3, v4

    .line 1973
    new-instance v4, Landroid/graphics/RectF;

    div-float v11, v6, v8

    sub-float v13, v12, v11

    sub-float v14, v3, v9

    add-float/2addr v14, v5

    add-float/2addr v11, v12

    add-float/2addr v5, v3

    invoke-direct {v4, v13, v14, v11, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1974
    iget-object v5, v0, Lru/stalker/anomaly/Armory$IconStage;->it:Lru/stalker/anomaly/ShopPage$Item;

    invoke-static {v5}, Lru/stalker/anomaly/Armory;->-$$Nest$smaccent(Lru/stalker/anomaly/ShopPage$Item;)I

    move-result v5

    .line 1975
    new-instance v11, Landroid/graphics/Paint;

    const/4 v13, 0x1

    invoke-direct {v11, v13}, Landroid/graphics/Paint;-><init>(I)V

    move-object v14, v11

    .line 1976
    new-instance v11, Landroid/graphics/RadialGradient;

    iget-object v15, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    move/from16 v18, v8

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-static {v15, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v15

    int-to-float v15, v15

    add-float/2addr v15, v3

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v16, v16, v6

    move-object/from16 v17, v14

    move/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v19, v17

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v20, v13

    move v13, v15

    const/high16 v15, -0x50000000

    move-object/from16 v10, v19

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1977
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1978
    iget-object v11, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v3

    const v13, 0x3e23d70a    # 0.16f

    invoke-virtual {v1, v7, v13, v12, v11}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 1979
    iget-object v11, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v3, v8

    invoke-virtual {v1, v12, v3, v14, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1980
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1981
    new-instance v3, Landroid/graphics/Paint;

    const/4 v8, 0x1

    invoke-direct {v3, v8}, Landroid/graphics/Paint;-><init>(I)V

    .line 1982
    invoke-static {v6, v9}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const v10, 0x3f3851ec    # 0.72f

    mul-float v14, v6, v10

    .line 1983
    new-instance v11, Landroid/graphics/RadialGradient;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    const v6, 0x3e851eb8    # 0.26f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v15

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1984
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-virtual {v1, v12, v6, v14, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1985
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 1986
    iget-object v6, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v6, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v11, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v4, v6, v11, v12}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1987
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1988
    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1989
    iget-object v3, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetpaint(Lru/stalker/anomaly/Armory;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v11, 0x0

    invoke-virtual {v1, v2, v11, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1990
    iget-object v2, v0, Lru/stalker/anomaly/Armory$IconStage;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v12, v2, Lru/stalker/anomaly/ShopPage$Item;->offer:Lru/stalker/anomaly/ShopHome$Offer;

    const/high16 v13, 0x3fc00000    # 1.5f

    if-eqz v12, :cond_6

    .line 1991
    iget v2, v12, Lru/stalker/anomaly/ShopHome$Offer;->kind:I

    if-nez v2, :cond_6

    iget-object v2, v12, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 1993
    iget-object v2, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v3, 0x42580000    # 54.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3eae147b    # 0.34f

    mul-float/2addr v9, v3

    invoke-static {v2, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 1994
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    .line 1995
    new-instance v21, Landroid/graphics/LinearGradient;

    iget v2, v4, Landroid/graphics/RectF;->bottom:F

    mul-float v3, v9, v13

    sub-float v23, v2, v3

    iget v2, v4, Landroid/graphics/RectF;->bottom:F

    const v27, -0x17f4f5f8

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    move/from16 v25, v2

    invoke-direct/range {v21 .. v28}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v21

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1996
    iget v2, v4, Landroid/graphics/RectF;->left:F

    iget v14, v4, Landroid/graphics/RectF;->bottom:F

    sub-float v3, v14, v3

    iget v14, v4, Landroid/graphics/RectF;->right:F

    move v15, v5

    iget v5, v4, Landroid/graphics/RectF;->bottom:F

    move/from16 v29, v14

    move-object v14, v4

    move/from16 v4, v29

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v2, 0x3f933333    # 1.15f

    mul-float/2addr v2, v9

    .line 1997
    iget v3, v14, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    .line 1998
    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v8}, Landroid/text/TextPaint;-><init>(I)V

    .line 1999
    sget-object v6, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v6, 0x3e8f5c29    # 0.28f

    mul-float/2addr v6, v9

    .line 2000
    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    const/16 v6, -0x2b50

    .line 2001
    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 2002
    iget-object v6, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v6, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v10, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v10, v7}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v7

    int-to-float v7, v7

    const/high16 v10, -0x1000000

    const/4 v13, 0x0

    invoke-virtual {v4, v6, v13, v7, v10}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    const/4 v6, 0x0

    .line 2003
    :goto_0
    iget-object v7, v12, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_7

    add-float v7, v3, v2

    iget v10, v14, Landroid/graphics/RectF;->right:F

    iget-object v13, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v13, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v13

    int-to-float v13, v13

    sub-float/2addr v10, v13

    cmpg-float v10, v7, v10

    if-gtz v10, :cond_7

    .line 2004
    iget-object v10, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v10}, Lru/stalker/anomaly/Armory;->-$$Nest$fgethost(Lru/stalker/anomaly/Armory;)Lru/stalker/anomaly/Armory$Host;

    move-result-object v10

    iget-object v13, v12, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v13, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-interface {v10, v13}, Lru/stalker/anomaly/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v10

    if-eqz v10, :cond_5

    .line 2005
    iget-object v13, v10, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    if-nez v13, :cond_3

    goto/16 :goto_2

    .line 2006
    :cond_3
    iget-object v10, v10, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    .line 2007
    iget-object v13, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v13, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v13

    int-to-float v13, v13

    sub-float v13, v2, v13

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v13, v11

    iget-object v11, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    sub-float v11, v9, v11

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v11, v5

    invoke-static {v13, v11}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 2008
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v5

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v5

    .line 2009
    iget v5, v14, Landroid/graphics/RectF;->bottom:F

    move/from16 v21, v2

    iget-object v2, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v2, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v5, v2

    sub-float/2addr v5, v13

    .line 2010
    new-instance v2, Landroid/graphics/RectF;

    sub-float v22, v21, v11

    div-float v22, v22, v18

    add-float v8, v3, v22

    add-float v11, v21, v11

    div-float v11, v11, v18

    add-float/2addr v3, v11

    add-float/2addr v13, v5

    invoke-direct {v2, v8, v5, v3, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetpaint(Lru/stalker/anomaly/Armory;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v1, v10, v5, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2011
    iget-object v2, v12, Lru/stalker/anomaly/ShopHome$Offer;->itemN:Ljava/util/List;

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v8, 0x1

    if-le v2, v8, :cond_4

    .line 2012
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v8, "\u00d7"

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float v2, v7, v2

    iget-object v8, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    move/from16 v10, v18

    invoke-static {v8, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v2, v8

    iget v8, v14, Landroid/graphics/RectF;->bottom:F

    iget-object v11, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v11, v13}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v8, v11

    invoke-virtual {v1, v3, v2, v8, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_4
    move/from16 v10, v18

    :goto_1
    move v3, v7

    goto :goto_3

    :cond_5
    :goto_2
    move/from16 v21, v2

    move-object v5, v11

    move/from16 v10, v18

    :goto_3
    add-int/lit8 v6, v6, 0x1

    move-object v11, v5

    move/from16 v18, v10

    move/from16 v2, v21

    const/high16 v5, 0x41200000    # 10.0f

    const/4 v8, 0x1

    goto/16 :goto_0

    :cond_6
    move-object v14, v4

    move v15, v5

    .line 2016
    :cond_7
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2017
    new-instance v2, Landroid/graphics/Paint;

    const/4 v8, 0x1

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    .line 2018
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2019
    iget-object v3, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v3, 0x3f59999a    # 0.85f

    .line 2020
    invoke-static {v15, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2021
    iget-object v3, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v5, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v14, v3, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_8
    :goto_4
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2025
    iget-object v2, v0, Lru/stalker/anomaly/Armory$IconStage;->it:Lru/stalker/anomaly/ShopPage$Item;

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 2026
    :cond_0
    iget-object v2, v2, Lru/stalker/anomaly/ShopPage$Item;->art:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    .line 2027
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/Armory$IconStage;->drawCard(Landroid/graphics/Canvas;)V

    .line 2028
    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$IconStage;->postInvalidateOnAnimation()V

    return-void

    .line 2031
    :cond_1
    iget-object v2, v0, Lru/stalker/anomaly/Armory$IconStage;->bag:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v2, v0, Lru/stalker/anomaly/Armory$IconStage;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v2, v2, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    :goto_0
    if-nez v2, :cond_3

    goto/16 :goto_5

    .line 2033
    :cond_3
    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$IconStage;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$IconStage;->getHeight()I

    move-result v4

    .line 2034
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, v0, Lru/stalker/anomaly/Armory$IconStage;->start:J

    sub-long/2addr v5, v7

    long-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    .line 2035
    iget v6, v0, Lru/stalker/anomaly/Armory$IconStage;->popT:F

    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v8, v6, v7

    if-gez v8, :cond_4

    const v8, 0x3d75c28f    # 0.06f

    add-float/2addr v6, v8

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iput v6, v0, Lru/stalker/anomaly/Armory$IconStage;->popT:F

    .line 2036
    :cond_4
    iget v6, v0, Lru/stalker/anomaly/Armory$IconStage;->popT:F

    sub-float v8, v7, v6

    sub-float v6, v7, v6

    mul-float/2addr v8, v6

    sub-float v6, v7, v8

    const v8, 0x3fcccccd    # 1.6f

    mul-float/2addr v5, v8

    float-to-double v8, v5

    .line 2037
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v5, v8

    iget-object v8, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v8, v9}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v5, v8

    .line 2038
    iget-object v8, v0, Lru/stalker/anomaly/Armory$IconStage;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v8, v8, Lru/stalker/anomaly/ShopPage$Item;->cat:I

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-eq v8, v9, :cond_6

    iget-object v8, v0, Lru/stalker/anomaly/Armory$IconStage;->bag:Landroid/graphics/Bitmap;

    if-eqz v8, :cond_5

    goto :goto_1

    :cond_5
    const/4 v8, 0x0

    goto :goto_2

    :cond_6
    :goto_1
    move v8, v10

    :goto_2
    int-to-float v9, v3

    if-eqz v8, :cond_7

    const v11, 0x3ed70a3d    # 0.42f

    goto :goto_3

    :cond_7
    const v11, 0x3f3851ec    # 0.72f

    :goto_3
    mul-float/2addr v11, v9

    int-to-float v12, v4

    if-eqz v8, :cond_8

    const v8, 0x3f3d70a4    # 0.74f

    goto :goto_4

    :cond_8
    const v8, 0x3f051eb8    # 0.52f

    :goto_4
    mul-float/2addr v12, v8

    .line 2040
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v11, v8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v12, v8

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const v11, 0x3dcccccd    # 0.1f

    mul-float/2addr v6, v11

    const v11, 0x3f666666    # 0.9f

    add-float/2addr v6, v11

    mul-float/2addr v8, v6

    .line 2041
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v8

    if-lez v3, :cond_a

    if-lez v4, :cond_a

    cmpg-float v3, v6, v7

    if-ltz v3, :cond_a

    cmpg-float v3, v11, v7

    if-gez v3, :cond_9

    goto/16 :goto_5

    :cond_9
    const/high16 v3, 0x40000000    # 2.0f

    div-float v13, v9, v3

    .line 2045
    iget-object v8, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v9, 0x42380000    # 46.0f

    invoke-static {v8, v9}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    sub-int/2addr v4, v8

    int-to-float v4, v4

    .line 2047
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v10}, Landroid/graphics/Paint;-><init>(I)V

    .line 2048
    new-instance v12, Landroid/graphics/RadialGradient;

    iget-object v9, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v14, 0x41000000    # 8.0f

    invoke-static {v9, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v4

    const/high16 v15, 0x3f000000    # 0.5f

    mul-float/2addr v15, v6

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v16, -0x50000000

    move/from16 v20, v14

    move v14, v9

    move/from16 v9, v20

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2049
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2050
    iget-object v12, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v12, v9}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v12, v4

    const v14, 0x3e23d70a    # 0.16f

    invoke-virtual {v1, v7, v14, v13, v12}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 2051
    iget-object v7, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v7, v9}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v4

    invoke-virtual {v1, v13, v7, v15, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2052
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2054
    sget-object v7, Lru/stalker/anomaly/ShopPage;->TIER_COLOR:[I

    iget-object v8, v0, Lru/stalker/anomaly/Armory$IconStage;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v8, v8, Lru/stalker/anomaly/ShopPage$Item;->tier:I

    aget v7, v7, v8

    .line 2055
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v10}, Landroid/graphics/Paint;-><init>(I)V

    div-float v9, v11, v3

    sub-float v9, v4, v9

    .line 2056
    iget-object v10, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v10, v12}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v9, v10

    add-float v14, v9, v5

    move v9, v12

    .line 2057
    new-instance v12, Landroid/graphics/RadialGradient;

    invoke-static {v6, v11}, Ljava/lang/Math;->max(FF)F

    move-result v10

    const v19, 0x3f1eb852    # 0.62f

    mul-float v15, v10, v19

    const v10, 0x3e6147ae    # 0.22f

    invoke-static {v7, v10}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v16

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2058
    invoke-static {v6, v11}, Ljava/lang/Math;->max(FF)F

    move-result v7

    mul-float v7, v7, v19

    invoke-virtual {v1, v13, v14, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2059
    new-instance v7, Landroid/graphics/RectF;

    div-float/2addr v6, v3

    sub-float v3, v13, v6

    sub-float v8, v4, v11

    iget-object v10, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v10, v9}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v8, v10

    add-float/2addr v8, v5

    add-float/2addr v13, v6

    iget-object v6, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v6, v9}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v4, v6

    add-float/2addr v4, v5

    invoke-direct {v7, v3, v8, v13, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2060
    iget-object v3, v0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetpaint(Lru/stalker/anomaly/Armory;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v7, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2061
    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$IconStage;->postInvalidateOnAnimation()V

    :cond_a
    :goto_5
    return-void
.end method

.method pop()V
    .locals 1

    const/4 v0, 0x0

    .line 1956
    iput v0, p0, Lru/stalker/anomaly/Armory$IconStage;->popT:F

    .line 1957
    invoke-virtual {p0}, Lru/stalker/anomaly/Armory$IconStage;->invalidate()V

    return-void
.end method

.method set(Lru/stalker/anomaly/ShopPage$Item;)V
    .locals 3

    .line 1950
    iput-object p1, p0, Lru/stalker/anomaly/Armory$IconStage;->it:Lru/stalker/anomaly/ShopPage$Item;

    if-eqz p1, :cond_0

    .line 1951
    iget-object v0, p1, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    const-string v1, "pack:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/Armory$IconStage;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v0}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetctx(Lru/stalker/anomaly/Armory;)Landroid/content/Context;

    move-result-object v0

    iget-object p1, p1, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sh_bp"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lru/stalker/anomaly/Armory$IconStage;->bag:Landroid/graphics/Bitmap;

    .line 1952
    invoke-virtual {p0}, Lru/stalker/anomaly/Armory$IconStage;->invalidate()V

    return-void
.end method
