.class final Lru/stalker/anomaly/Armory$Row;
.super Landroid/view/View;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Row"
.end annotation


# instance fields
.field final it:Lru/stalker/anomaly/ShopPage$Item;

.field private on:Z

.field rank:I

.field final synthetic this$0:Lru/stalker/anomaly/Armory;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/Armory;Landroid/content/Context;Lru/stalker/anomaly/ShopPage$Item;)V
    .locals 0

    .line 2073
    iput-object p1, p0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    .line 2074
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2071
    new-instance p1, Landroid/text/TextPaint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    .line 2075
    iput-object p3, p0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2084
    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$Row;->getWidth()I

    move-result v7

    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$Row;->getHeight()I

    move-result v8

    .line 2085
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    invoke-static {v2}, Lru/stalker/anomaly/Armory;->-$$Nest$smaccent(Lru/stalker/anomaly/ShopPage$Item;)I

    move-result v9

    .line 2086
    new-instance v10, Landroid/graphics/Paint;

    const/4 v11, 0x1

    invoke-direct {v10, v11}, Landroid/graphics/Paint;-><init>(I)V

    .line 2087
    new-instance v2, Landroid/graphics/RectF;

    int-to-float v12, v7

    int-to-float v13, v8

    const/4 v14, 0x0

    invoke-direct {v2, v14, v14, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2088
    iget-boolean v3, v0, Lru/stalker/anomaly/Armory$Row;->on:Z

    const/high16 v15, 0x40a00000    # 5.0f

    if-eqz v3, :cond_0

    const v3, 0x29e28940

    .line 2089
    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2090
    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v4, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v2, v3, v4, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2091
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2092
    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v3, -0x731d76c0

    .line 2093
    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2094
    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v4, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v2, v3, v4, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2095
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2097
    :cond_0
    invoke-virtual {v10, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 2098
    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x40400000    # 3.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v6, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    sub-int v6, v8, v6

    int-to-float v6, v6

    invoke-direct {v2, v14, v3, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v3, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v6, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v1, v2, v3, v6, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2099
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v2, v2, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    const-string v3, "pack:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v2}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetctx(Lru/stalker/anomaly/Armory;)Landroid/content/Context;

    move-result-object v2

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v6, v6, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    const/4 v5, 0x5

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v15, "sh_bp"

    invoke-direct {v6, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_0

    :cond_1
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v2, v2, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    :goto_0
    move-object v15, v2

    .line 2100
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v5, 0x42b80000    # 92.0f

    invoke-static {v2, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    .line 2102
    new-instance v5, Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v6, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v14, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v14, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v14

    int-to-float v14, v14

    iget-object v11, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v2

    iget-object v4, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    move/from16 v17, v2

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v4, v2}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    sub-int v2, v8, v4

    int-to-float v2, v2

    invoke-direct {v5, v6, v14, v11, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2103
    new-instance v6, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v6, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 2104
    new-instance v18, Landroid/graphics/RadialGradient;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v19

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v20

    const v2, 0x3f1eb852    # 0.62f

    mul-float v21, v17, v2

    iget-boolean v2, v0, Lru/stalker/anomaly/Armory$Row;->on:Z

    if-eqz v2, :cond_2

    const v2, 0x3e99999a    # 0.3f

    goto :goto_1

    :cond_2
    const v2, 0x3e23d70a    # 0.16f

    :goto_1
    invoke-static {v9, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v22

    const v23, -0x1feff1f5

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v18 .. v24}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v18

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2105
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v11, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v4, v11

    invoke-virtual {v1, v5, v2, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v11, 0x0

    .line 2106
    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v2, 0x10ffffff

    .line 2107
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2108
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const v4, 0x3f333333    # 0.7f

    invoke-static {v2, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    const/4 v4, 0x1

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2109
    iget v2, v5, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v4, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    :goto_2
    iget v4, v5, Landroid/graphics/RectF;->right:F

    cmpg-float v4, v2, v4

    if-gez v4, :cond_3

    move-object v4, v3

    iget v3, v5, Landroid/graphics/RectF;->top:F

    move-object v11, v5

    iget v5, v11, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v19, v4

    move v4, v2

    move-object/from16 v25, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v1, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v2, v1

    move-object/from16 v1, p1

    move-object v5, v11

    move-object/from16 v3, v25

    const/4 v11, 0x0

    goto :goto_2

    :cond_3
    move-object/from16 v25, v3

    move-object v11, v5

    .line 2110
    iget v1, v11, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v2, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    move v3, v1

    :goto_3
    iget v1, v11, Landroid/graphics/RectF;->bottom:F

    cmpg-float v1, v3, v1

    if-gez v1, :cond_4

    iget v2, v11, Landroid/graphics/RectF;->left:F

    iget v4, v11, Landroid/graphics/RectF;->right:F

    move v5, v3

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v2, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v3, v2

    goto :goto_3

    :cond_4
    move-object/from16 v1, p1

    .line 2111
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2112
    iget-boolean v2, v0, Lru/stalker/anomaly/Armory$Row;->on:Z

    if-eqz v2, :cond_5

    const/high16 v2, 0x3f400000    # 0.75f

    goto :goto_4

    :cond_5
    const v2, 0x3e8f5c29    # 0.28f

    :goto_4
    invoke-static {v9, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2113
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v11, v2, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2114
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v2, v2, Lru/stalker/anomaly/ShopPage$Item;->art:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_6

    .line 2115
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v3, v3, Lru/stalker/anomaly/ShopPage$Item;->art:Landroid/graphics/Bitmap;

    invoke-static {v2, v1, v3, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mdrawArtCell(Lru/stalker/anomaly/Armory;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 2116
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v2, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v11, v2, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v15, 0x0

    :cond_6
    if-eqz v15, :cond_7

    .line 2120
    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v17, v2

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    sub-int v3, v8, v3

    int-to-float v3, v3

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 2121
    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v3, v2

    mul-float/2addr v5, v2

    .line 2124
    new-instance v2, Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v6, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v11, v17, v3

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v11, v14

    add-float/2addr v6, v11

    sub-float v11, v13, v5

    div-float/2addr v11, v14

    move/from16 v16, v14

    iget-object v14, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v14, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v14

    int-to-float v14, v14

    add-float v3, v17, v3

    div-float v3, v3, v16

    add-float/2addr v14, v3

    add-float/2addr v5, v13

    div-float v5, v5, v16

    invoke-direct {v2, v6, v11, v14, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetpaint(Lru/stalker/anomaly/Armory;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v1, v15, v5, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_5

    :cond_7
    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v16, 0x40000000    # 2.0f

    .line 2126
    :goto_5
    iget v2, v0, Lru/stalker/anomaly/Armory$Row;->rank:I

    const v6, -0xe2ebfb

    const v11, -0x166cb4

    if-nez v2, :cond_9

    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v2}, Lru/stalker/anomaly/Armory;->-$$Nest$fgethost(Lru/stalker/anomaly/Armory;)Lru/stalker/anomaly/Armory$Host;

    move-result-object v2

    iget-object v14, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v14, v14, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v2, v14}, Lru/stalker/anomaly/Armory$Host;->pop(Ljava/lang/String;)I

    move-result v2

    const/16 v14, 0xa

    if-ge v2, v14, :cond_8

    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v2, v2, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v14, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v14}, Lru/stalker/anomaly/Armory;->-$$Nest$fgethost(Lru/stalker/anomaly/Armory;)Lru/stalker/anomaly/Armory$Host;

    move-result-object v14

    invoke-interface {v14}, Lru/stalker/anomaly/Armory$Host;->hit()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 2127
    :cond_8
    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 2128
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    sget-object v14, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v14}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2129
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    iget-object v14, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v15, 0x41080000    # 8.5f

    invoke-static {v14, v15}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v2, v14}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2130
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 2131
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    const-string v14, "\u0425\u0418\u0422"

    invoke-virtual {v2, v14}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 2132
    new-instance v15, Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v6, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v4, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v4, v3}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v5, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v2

    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v2, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v5, v2

    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v2, v3}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v11, 0x41300000    # 11.0f

    invoke-static {v3, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    invoke-direct {v15, v6, v4, v5, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    move/from16 v3, v16

    invoke-static {v2, v3}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v4, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v4, v3}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v3, v4

    invoke-virtual {v1, v15, v2, v3, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2133
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v3, 0x41100000    # 9.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v14, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2135
    :cond_9
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    add-float v2, v2, v17

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    .line 2136
    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v3, v3, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    move-object/from16 v4, v25

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v3, Lru/stalker/anomaly/ShopPage$Item;->price:I

    if-gtz v3, :cond_a

    const-string v3, "\u0435\u0441\u0442\u044c"

    goto :goto_6

    :cond_a
    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v3, Lru/stalker/anomaly/ShopPage$Item;->price:I

    int-to-long v5, v3

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    .line 2137
    :goto_6
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    sget-object v6, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2138
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v6, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2139
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v14, 0x41900000    # 18.0f

    invoke-static {v6, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    sub-float/2addr v12, v2

    sub-float/2addr v12, v5

    .line 2140
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v12, v5

    .line 2141
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    const v6, -0x1c263e

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 2142
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v14, 0x41500000    # 13.0f

    invoke-static {v6, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2143
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v5, v5, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    const/high16 v16, 0x40000000    # 2.0f

    mul-float v14, v12, v16

    iget-object v15, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v15, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v15

    int-to-float v15, v15

    sub-float/2addr v14, v15

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v5, v6, v14, v15}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 2144
    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v6

    iget-object v14, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    float-to-int v12, v12

    const/4 v15, 0x1

    invoke-static {v15, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    const/4 v15, 0x0

    invoke-static {v5, v15, v6, v14, v12}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v5

    const/4 v6, 0x2

    .line 2145
    invoke-virtual {v5, v6}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v5

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v5

    const v6, 0x3f6b851f    # 0.92f

    const/4 v12, 0x0

    invoke-virtual {v5, v12, v6}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v5

    invoke-virtual {v5, v15}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v5

    .line 2146
    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v12, 0x41300000    # 11.0f

    invoke-static {v6, v12}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    .line 2147
    invoke-virtual {v5}, Landroid/text/StaticLayout;->getHeight()I

    move-result v12

    sub-int/2addr v8, v12

    int-to-float v8, v8

    sub-float/2addr v8, v6

    iget-object v12, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v14, 0x40000000    # 2.0f

    invoke-static {v12, v14}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v12

    int-to-float v12, v12

    sub-float/2addr v8, v12

    div-float/2addr v8, v14

    .line 2148
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2149
    invoke-virtual {v1, v2, v8}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2150
    invoke-virtual {v5, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 2151
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2152
    iget-object v12, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    iget-object v14, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v14, v11}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v12, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2153
    iget-object v11, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11}, Lru/stalker/anomaly/Armory;->-$$Nest$fgethost(Lru/stalker/anomaly/Armory;)Lru/stalker/anomaly/Armory$Host;

    move-result-object v11

    iget-object v12, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v12, v12, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v11, v12}, Lru/stalker/anomaly/Armory$Host;->pop(Ljava/lang/String;)I

    move-result v11

    .line 2154
    iget v12, v0, Lru/stalker/anomaly/Armory$Row;->rank:I

    if-lez v12, :cond_b

    if-lez v11, :cond_b

    .line 2155
    iget-object v9, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    const v12, -0x1665a6

    invoke-virtual {v9, v12}, Landroid/text/TextPaint;->setColor(I)V

    .line 2156
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, "\ud83d\udd25 \u0432\u0437\u044f\u043b\u0438 "

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Landroid/text/StaticLayout;->getHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v8, v5

    add-float/2addr v8, v6

    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v9, v2, v8, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_7

    .line 2158
    :cond_b
    iget-object v11, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    invoke-virtual {v11, v9}, Landroid/text/TextPaint;->setColor(I)V

    .line 2159
    iget-object v9, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    invoke-static {v9}, Lru/stalker/anomaly/Armory;->-$$Nest$smtagOf(Lru/stalker/anomaly/ShopPage$Item;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Landroid/text/StaticLayout;->getHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v8, v5

    add-float/2addr v8, v6

    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v9, v2, v8, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2161
    :goto_7
    iget v2, v0, Lru/stalker/anomaly/Armory$Row;->rank:I

    if-lez v2, :cond_e

    .line 2162
    new-instance v2, Landroid/graphics/Paint;

    const/4 v15, 0x1

    invoke-direct {v2, v15}, Landroid/graphics/Paint;-><init>(I)V

    .line 2163
    iget v5, v0, Lru/stalker/anomaly/Armory$Row;->rank:I

    if-ne v5, v15, :cond_c

    const v11, -0x166cb4

    goto :goto_8

    :cond_c
    const/high16 v11, -0x34000000    # -3.3554432E7f

    :goto_8
    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 2164
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v6, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v8, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v8, v9}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v1, v5, v6, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2165
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2166
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    iget v5, v0, Lru/stalker/anomaly/Armory$Row;->rank:I

    const/4 v15, 0x1

    if-ne v5, v15, :cond_d

    const v6, -0xe2ebfb

    goto :goto_9

    :cond_d
    const v6, -0x16203a

    :goto_9
    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 2167
    iget v2, v0, Lru/stalker/anomaly/Armory$Row;->rank:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v8, 0x41780000    # 15.5f

    invoke-static {v6, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v8, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v5, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2168
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2170
    :cond_e
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2171
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    const/16 v5, -0x5092

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 2172
    iget-object v2, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v2, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    sub-int/2addr v7, v2

    int-to-float v2, v7

    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    sub-float/2addr v2, v5

    const/high16 v16, 0x40000000    # 2.0f

    div-float v13, v13, v16

    .line 2173
    iget-object v5, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v13

    iget-object v6, v0, Lru/stalker/anomaly/Armory$Row;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2174
    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v3, v3, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v3, Lru/stalker/anomaly/ShopPage$Item;->price:I

    if-lez v3, :cond_f

    goto :goto_a

    :cond_f
    return-void

    :cond_10
    :goto_a
    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/Armory$Row;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v10, v2, v13, v3}, Lru/stalker/anomaly/ShopPage;->drawToken(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    return-void
.end method

.method setOn(Z)V
    .locals 0

    .line 2079
    iput-boolean p1, p0, Lru/stalker/anomaly/Armory$Row;->on:Z

    .line 2080
    invoke-virtual {p0}, Lru/stalker/anomaly/Armory$Row;->invalidate()V

    return-void
.end method
