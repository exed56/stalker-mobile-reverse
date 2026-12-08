.class final Lru/stalker/anomaly/ShopPage$Card;
.super Landroid/view/View;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Card"
.end annotation


# instance fields
.field final it:Lru/stalker/anomaly/ShopPage$Item;

.field private layoutW:I

.field private nameLayout:Landroid/text/StaticLayout;

.field private final namePaint:Landroid/text/TextPaint;

.field private final oldPaint:Landroid/text/TextPaint;

.field private final pricePaint:Landroid/text/TextPaint;

.field private final smallPaint:Landroid/text/TextPaint;

.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;Landroid/content/Context;Lru/stalker/anomaly/ShopPage$Item;)V
    .locals 4

    .line 2993
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    .line 2994
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p2, -0x1

    .line 2989
    iput p2, p0, Lru/stalker/anomaly/ShopPage$Card;->layoutW:I

    .line 2990
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$Card;->namePaint:Landroid/text/TextPaint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/ShopPage$Card;->smallPaint:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    .line 2995
    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    .line 2996
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ShopPage$Card;->setClickable(Z)V

    .line 2997
    sget-object p3, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p3, 0x41580000    # 13.5f

    .line 2998
    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    const p3, -0xe1906

    .line 2999
    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 3000
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41900000    # 18.0f

    .line 3001
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p2

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 3002
    invoke-virtual {v1, p3}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 p2, 0x40000000    # 2.0f

    .line 3003
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result p3

    int-to-float p3, p3

    const/high16 v0, -0x40000000    # -2.0f

    const/4 v3, 0x0

    invoke-virtual {v1, p2, v3, p3, v0}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 3004
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41300000    # 11.0f

    .line 3005
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0x65705a

    .line 3006
    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 3007
    sget-object p1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 3017
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopPage;)V

    .line 3018
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$Card;->getWidth()I

    move-result v2

    int-to-float v11, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$Card;->getHeight()I

    move-result v2

    int-to-float v7, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v2, v12}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v13, v2

    .line 3019
    sget-object v2, Lru/stalker/anomaly/ShopPage;->TIER_COLOR:[I

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v3, Lru/stalker/anomaly/ShopPage$Item;->tier:I

    aget v14, v2, v3

    .line 3020
    sget-object v2, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v3

    const/4 v15, 0x1

    invoke-virtual {v2, v3, v13, v15}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v2

    sget-object v3, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v3, v4, v13, v5}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v3

    sget-object v4, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v6

    const/4 v8, 0x3

    invoke-virtual {v4, v6, v13, v8}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v4

    .line 3022
    sget-object v6, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v9

    const/4 v10, 0x4

    invoke-virtual {v6, v9, v13, v10}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v6

    const v9, 0x3f5eb852    # 0.87f

    mul-float v16, v6, v9

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v9, 0x42080000    # 34.0f

    invoke-static {v6, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v17, v7, v16

    sub-float v9, v17, v6

    .line 3024
    new-instance v10, Landroid/graphics/RectF;

    const v18, 0x3f0ccccd    # 0.55f

    mul-float v2, v2, v18

    mul-float v3, v3, v18

    mul-float v4, v4, v18

    sub-float v4, v11, v4

    sub-float v5, v7, v3

    invoke-direct {v10, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3025
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3026
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v3, Landroid/graphics/LinearGradient;

    move v4, v9

    const v9, -0xf0f4ed

    move-object v5, v10

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v19, v4

    const/4 v4, 0x0

    move-object/from16 v20, v5

    const/4 v5, 0x0

    move/from16 v21, v6

    const/4 v6, 0x0

    move/from16 v22, v8

    const v8, -0xcfdae4

    move/from16 v15, v19

    move-object/from16 v12, v20

    move/from16 v20, v13

    move/from16 v13, v22

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3027
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3028
    new-instance v2, Landroid/graphics/RectF;

    iget v3, v12, Landroid/graphics/RectF;->left:F

    iget v4, v12, Landroid/graphics/RectF;->top:F

    iget v5, v12, Landroid/graphics/RectF;->right:F

    invoke-direct {v2, v3, v4, v5, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3029
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v3

    new-instance v23, Landroid/graphics/RadialGradient;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v24

    iget v4, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v5

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v6

    add-float v25, v4, v5

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v4

    const v5, 0x3f4ccccd    # 0.8f

    mul-float v26, v4, v5

    const v4, 0x3ed70a3d    # 0.42f

    .line 3030
    invoke-static {v14, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    const v6, 0x3df5c28f    # 0.12f

    invoke-static {v14, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    const/4 v8, 0x0

    filled-new-array {v5, v6, v8}, [I

    move-result-object v27

    new-array v5, v13, [F

    fill-array-data v5, :array_0

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v28, v5

    invoke-direct/range {v23 .. v29}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v23

    .line 3029
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3031
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3032
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v13, 0x0

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3033
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 3034
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 3035
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v5, v2, Landroid/graphics/RectF;->left:F

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v6, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    iget v6, v2, Landroid/graphics/RectF;->top:F

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v10, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v6, v10

    iget v10, v2, Landroid/graphics/RectF;->right:F

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v10, v4

    iget v4, v2, Landroid/graphics/RectF;->bottom:F

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v9, v13}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v4, v9

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v11, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v25, 0x3f000000    # 0.5f

    mul-float v2, v2, v25

    const v9, 0x4059999a    # 3.4f

    move/from16 v26, v7

    move v7, v4

    move v4, v5

    move v5, v6

    move v6, v10

    const/4 v10, 0x0

    move/from16 v13, v26

    const v23, 0x3ed70a3d    # 0.42f

    move/from16 v26, v11

    move v11, v8

    move v8, v2

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mdrawItem(Lru/stalker/anomaly/ShopPage;Landroid/graphics/Canvas;Lru/stalker/anomaly/ShopPage$Item;FFFFFFZ)V

    .line 3036
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 3037
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    const v2, -0xdebefe6

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 3038
    iget v2, v12, Landroid/graphics/RectF;->left:F

    iget v4, v12, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v1, p1

    move v3, v15

    move/from16 v5, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v17, v3

    move v15, v5

    .line 3040
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    new-instance v3, Landroid/graphics/LinearGradient;

    const/4 v2, 0x0

    invoke-static {v14, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-static {v14, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    filled-new-array {v4, v14, v5}, [I

    move-result-object v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move/from16 v6, v26

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move v7, v6

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move v1, v2

    .line 3041
    iget v2, v12, Landroid/graphics/RectF;->left:F

    iget v4, v12, Landroid/graphics/RectF;->right:F

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v3, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    add-float v5, v17, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    move v9, v1

    move/from16 v3, v17

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 3042
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3043
    sget-object v1, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v2

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v9, v9, v7, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v3, p1

    move/from16 v5, v20

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    move-object v1, v3

    .line 3044
    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    float-to-int v2, v2

    .line 3045
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->nameLayout:Landroid/text/StaticLayout;

    if-eqz v3, :cond_0

    iget v3, v0, Lru/stalker/anomaly/ShopPage$Card;->layoutW:I

    if-eq v3, v2, :cond_1

    .line 3046
    :cond_0
    iput v2, v0, Lru/stalker/anomaly/ShopPage$Card;->layoutW:I

    .line 3047
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v3, v3, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v4, v4, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->namePaint:Landroid/text/TextPaint;

    const/4 v6, 0x1

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v3, v11, v4, v5, v2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const/4 v3, 0x2

    .line 3048
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 3049
    invoke-virtual {v2, v11}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const v3, 0x3f6147ae    # 0.88f

    invoke-virtual {v2, v9, v3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->nameLayout:Landroid/text/StaticLayout;

    .line 3051
    :cond_1
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 3052
    iget v2, v12, Landroid/graphics/RectF;->left:F

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v13, 0x40a00000    # 5.0f

    invoke-static {v3, v13}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->nameLayout:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/StaticLayout;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float v6, v21, v3

    div-float/2addr v6, v8

    add-float v3, v17, v6

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 3053
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->nameLayout:Landroid/text/StaticLayout;

    invoke-virtual {v2, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 3054
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    mul-float v16, v16, v25

    add-float v17, v15, v16

    .line 3055
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->ascent()F

    move-result v3

    add-float/2addr v2, v3

    div-float/2addr v2, v8

    sub-float v17, v17, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v14, v17, v2

    .line 3056
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    mul-float v15, v2, v23

    .line 3057
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v2, v2, Lru/stalker/anomaly/ShopPage$Item;->price:I

    if-nez v2, :cond_2

    .line 3058
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 3059
    const-string v2, "\u0411\u0435\u0441\u043f\u043b\u0430\u0442\u043d\u043e"

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    div-float v11, v7, v8

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v11, v14, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3060
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto/16 :goto_3

    .line 3062
    :cond_2
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v2, v2, Lru/stalker/anomaly/ShopPage$Item;->price:I

    int-to-long v2, v2

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    .line 3064
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v3, Lru/stalker/anomaly/ShopPage$Item;->old:I

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v4, v4, Lru/stalker/anomaly/ShopPage$Item;->price:I

    if-le v3, v4, :cond_3

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v3, Lru/stalker/anomaly/ShopPage$Item;->old:I

    int-to-long v3, v3

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v10

    :goto_0
    if-eqz v3, :cond_4

    .line 3067
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 3068
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    invoke-virtual {v4, v9, v9, v9, v11}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 3069
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v5

    const v6, 0x3f3851ec    # 0.72f

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 3070
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    const v5, -0x73798b

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 3071
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    goto :goto_1

    :cond_4
    move v4, v9

    :goto_1
    mul-float v9, v15, v8

    .line 3073
    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v5, v13}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v9

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    invoke-virtual {v6, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    add-float/2addr v5, v6

    div-float v11, v7, v8

    add-float/2addr v5, v4

    div-float/2addr v5, v8

    sub-float/2addr v11, v5

    if-eqz v3, :cond_5

    .line 3075
    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v11, v14, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3076
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    const v5, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v3, v5

    sub-float v3, v14, v3

    .line 3077
    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v5

    const v7, -0x1aacc3

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 3078
    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const v10, 0x3fb33333    # 1.4f

    invoke-static {v6, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3079
    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v11, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v3

    add-float/2addr v11, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4, v13}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v11, v4

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v10, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v3, v10

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v10

    move-object/from16 v30, v10

    move-object v10, v2

    move v2, v5

    move v5, v3

    move v3, v6

    move-object/from16 v6, v30

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 3081
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v2, v2, Lru/stalker/anomaly/ShopPage$Item;->old:I

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v3, Lru/stalker/anomaly/ShopPage$Item;->price:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v3, Lru/stalker/anomaly/ShopPage$Item;->old:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u2212"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3082
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 3083
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 3084
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    .line 3085
    new-instance v4, Landroid/graphics/RectF;

    iget v5, v12, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v5, v3

    iget v3, v12, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v3, v6

    iget v6, v12, Landroid/graphics/RectF;->right:F

    iget-object v13, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v13, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v13

    int-to-float v13, v13

    sub-float/2addr v6, v13

    iget v13, v12, Landroid/graphics/RectF;->top:F

    move/from16 v17, v8

    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {v8, v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v13, v7

    invoke-direct {v4, v5, v3, v6, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3086
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v3

    const v5, -0x1aacc3

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 3087
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v3, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual {v1, v4, v3, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3088
    iget v3, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v3, v5

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float v5, v5, v17

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$Card;->oldPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_5
    move-object v10, v2

    .line 3090
    :goto_2
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    add-float v3, v11, v15

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v4

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v4, v5

    sub-float v4, v14, v4

    invoke-static {v1, v2, v3, v4, v15}, Lru/stalker/anomaly/ShopPage;->drawToken(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 3091
    invoke-static {v10}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    add-float/2addr v11, v9

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v3, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v11, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Card;->pricePaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v11, v14, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3093
    :goto_3
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$Card;->isPressed()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 3094
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const v3, 0x22f5b27b

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 3095
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Card;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_6
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setPressed(Z)V
    .locals 4

    .line 3011
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 3012
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$Card;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f770a3d    # 0.965f

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_2

    const-wide/16 v1, 0x46

    goto :goto_2

    :cond_2
    const-wide/16 v1, 0xa0

    :goto_2
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 3013
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$Card;->invalidate()V

    return-void
.end method
