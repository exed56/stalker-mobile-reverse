.class final Lru/stalker/anomaly/ShopHome$Tile;
.super Landroid/view/View;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Tile"
.end annotation


# instance fields
.field accent:I

.field art:Landroid/graphics/Bitmap;

.field artFocusX:F

.field badge:Ljava/lang/String;

.field private final bp:Landroid/text/TextPaint;

.field final heightDp:I

.field hit:Z

.field item:Lru/stalker/anomaly/ShopPage$Item;

.field private layoutW:I

.field private nameLayout:Landroid/text/StaticLayout;

.field private final np:Landroid/text/TextPaint;

.field offer:Lru/stalker/anomaly/ShopHome$Offer;

.field old:I

.field private final pp:Landroid/text/TextPaint;

.field price:I

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;

.field title:Ljava/lang/String;

.field final widthDp:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;II)V
    .locals 3

    .line 787
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    .line 788
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p2, 0x3f000000    # 0.5f

    .line 777
    iput p2, p0, Lru/stalker/anomaly/ShopHome$Tile;->artFocusX:F

    const/4 p2, -0x1

    .line 783
    iput p2, p0, Lru/stalker/anomaly/ShopHome$Tile;->layoutW:I

    .line 784
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$Tile;->np:Landroid/text/TextPaint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/ShopHome$Tile;->pp:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    .line 789
    iput p3, p0, Lru/stalker/anomaly/ShopHome$Tile;->widthDp:I

    .line 790
    iput p4, p0, Lru/stalker/anomaly/ShopHome$Tile;->heightDp:I

    .line 791
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ShopHome$Tile;->setClickable(Z)V

    .line 792
    sget-object p3, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p3, 0x41600000    # 14.0f

    .line 793
    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    const p3, -0xe1906

    .line 794
    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setColor(I)V

    const p4, 0x3ca3d70a    # 0.02f

    .line 795
    invoke-virtual {p2, p4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 796
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41900000    # 18.0f

    .line 797
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 798
    invoke-virtual {v1, p3}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 p2, 0x40000000    # 2.0f

    .line 799
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p3

    int-to-float p3, p3

    const/high16 p4, -0x40000000    # -2.0f

    const/4 v0, 0x0

    invoke-virtual {v1, p2, v0, p3, p4}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 800
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41300000    # 11.0f

    .line 801
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0xebf4e4

    .line 802
    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setColor(I)V

    const p1, 0x3dcccccd    # 0.1f

    .line 803
    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 804
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 813
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopHome;)V

    .line 814
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$Tile;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$Tile;->getHeight()I

    move-result v2

    int-to-float v5, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v2, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    .line 815
    sget-object v3, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v4

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v2, v6}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v3

    sget-object v4, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v9, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v9}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v9

    const/4 v10, 0x2

    invoke-virtual {v4, v9, v2, v10}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v4

    sget-object v9, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v11, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v11}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v11

    const/4 v12, 0x3

    invoke-virtual {v9, v11, v2, v12}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v9

    .line 817
    sget-object v11, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v13, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v13}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v13

    const/4 v14, 0x4

    invoke-virtual {v11, v13, v2, v14}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v11

    const v13, 0x3f5eb852    # 0.87f

    mul-float v17, v11, v13

    .line 818
    iget-object v11, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v13, 0x42080000    # 34.0f

    invoke-static {v11, v13}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v11

    int-to-float v11, v11

    sub-float v18, v5, v17

    sub-float v13, v18, v11

    .line 820
    new-instance v14, Landroid/graphics/RectF;

    const v15, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v15

    mul-float/2addr v4, v15

    mul-float/2addr v9, v15

    sub-float v9, v8, v9

    sub-float v15, v5, v4

    invoke-direct {v14, v3, v4, v9, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 821
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    new-instance v9, Landroid/graphics/LinearGradient;

    const v15, -0xf0f4ed

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v4, v10

    const/4 v10, 0x0

    move/from16 v19, v11

    const/4 v11, 0x0

    move/from16 v20, v12

    const/4 v12, 0x0

    move-object/from16 v21, v14

    const v14, -0xcfdae4

    move v4, v13

    move/from16 v6, v20

    move v13, v5

    move-object/from16 v5, v21

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 822
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v5, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 823
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v9, 0x0

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 824
    new-instance v3, Landroid/graphics/RectF;

    iget v10, v5, Landroid/graphics/RectF;->left:F

    iget v11, v5, Landroid/graphics/RectF;->top:F

    iget v12, v5, Landroid/graphics/RectF;->right:F

    invoke-direct {v3, v10, v11, v12, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 825
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 826
    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    move v10, v2

    .line 827
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->art:Landroid/graphics/Bitmap;

    const/4 v11, 0x0

    if-eqz v2, :cond_0

    move v12, v4

    .line 828
    iget v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->artFocusX:F

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v21, v5

    const v5, 0x3ee66666    # 0.45f

    move-object/from16 v14, v21

    const/4 v15, 0x1

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 829
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v22, Landroid/graphics/LinearGradient;

    iget v4, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v24, v4, v5

    iget v4, v3, Landroid/graphics/RectF;->bottom:F

    const v28, -0x3ff0f4ed

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    move/from16 v26, v4

    invoke-direct/range {v22 .. v29}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v22

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 830
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 831
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_0

    :cond_0
    move v12, v4

    move-object v14, v5

    const/4 v15, 0x1

    .line 832
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->item:Lru/stalker/anomaly/ShopPage$Item;

    if-eqz v2, :cond_1

    .line 834
    sget-object v2, Lru/stalker/anomaly/ShopPage;->TIER_COLOR:[I

    sget-object v4, Lru/stalker/anomaly/ShopPage;->TIER_COLOR:[I

    array-length v4, v4

    sub-int/2addr v4, v15

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->item:Lru/stalker/anomaly/ShopPage$Item;

    iget v5, v5, Lru/stalker/anomaly/ShopPage$Item;->tier:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v11, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    aget v2, v2, v4

    .line 835
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v4

    new-instance v22, Landroid/graphics/RadialGradient;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v23

    iget v5, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v16

    const v20, 0x3ecccccd    # 0.4f

    mul-float v16, v16, v20

    add-float v24, v5, v16

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v5

    const v16, 0x3f4ccccd    # 0.8f

    mul-float v25, v5, v16

    const v5, 0x3ed70a3d    # 0.42f

    .line 836
    invoke-static {v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    move/from16 v20, v15

    const v15, 0x3df5c28f    # 0.12f

    invoke-static {v2, v15}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v2

    filled-new-array {v5, v2, v11}, [I

    move-result-object v26

    new-array v2, v6, [F

    fill-array-data v2, :array_0

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v27, v2

    invoke-direct/range {v22 .. v28}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v22

    .line 835
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 838
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 839
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v22, Landroid/graphics/RadialGradient;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v23

    iget v4, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v24, v4, v5

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v4

    const v5, 0x3ee66666    # 0.45f

    mul-float v25, v4, v5

    const/16 v27, 0x0

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v26, 0x70000000

    invoke-direct/range {v22 .. v28}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v22

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 841
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 842
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 843
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopHome;)Lru/stalker/anomaly/ShopHome$Host;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->item:Lru/stalker/anomaly/ShopPage$Item;

    new-instance v5, Landroid/graphics/RectF;

    iget v15, v3, Landroid/graphics/RectF;->left:F

    iget-object v7, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v7, v9}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v15, v7

    iget v7, v3, Landroid/graphics/RectF;->top:F

    iget-object v11, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v11, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v7, v6

    iget v6, v3, Landroid/graphics/RectF;->right:F

    iget-object v11, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v11, v9}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v6, v11

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v11, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v11, v9}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v3, v9

    invoke-direct {v5, v15, v7, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v2, v1, v4, v5}, Lru/stalker/anomaly/ShopHome$Host;->drawItem(Landroid/graphics/Canvas;Lru/stalker/anomaly/ShopPage$Item;Landroid/graphics/RectF;)V

    goto :goto_1

    :cond_1
    :goto_0
    move/from16 v20, v15

    .line 845
    :goto_1
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 846
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->item:Lru/stalker/anomaly/ShopPage$Item;

    if-eqz v2, :cond_2

    sget-object v2, Lru/stalker/anomaly/ShopPage;->TIER_COLOR:[I

    sget-object v3, Lru/stalker/anomaly/ShopPage;->TIER_COLOR:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->item:Lru/stalker/anomaly/ShopPage$Item;

    iget v4, v4, Lru/stalker/anomaly/ShopPage$Item;->tier:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget v2, v2, v3

    :goto_2
    move v7, v2

    goto :goto_3

    :cond_2
    iget v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->accent:I

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    const v2, -0x837a0

    goto :goto_2

    .line 847
    :goto_3
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    const v3, -0x5f3f6f0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 848
    iget v2, v14, Landroid/graphics/RectF;->left:F

    iget v4, v14, Landroid/graphics/RectF;->right:F

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    move v3, v12

    move/from16 v5, v18

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v9, v5

    .line 849
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    new-instance v23, Landroid/graphics/LinearGradient;

    iget v2, v14, Landroid/graphics/RectF;->left:F

    iget v4, v14, Landroid/graphics/RectF;->right:F

    const/4 v11, 0x0

    invoke-static {v7, v11}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-static {v7, v11}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    filled-new-array {v5, v7, v6}, [I

    move-result-object v28

    const/16 v29, 0x0

    sget-object v30, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v25, 0x0

    const/16 v27, 0x0

    move/from16 v24, v2

    move/from16 v26, v4

    invoke-direct/range {v23 .. v30}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v23

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 851
    iget v2, v14, Landroid/graphics/RectF;->left:F

    iget v4, v14, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v1, v12}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v1, v1

    add-float v5, v3, v1

    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v18, v3

    .line 852
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 853
    sget-object v1, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v11, v11, v8, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v3, p1

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    move-object v1, v3

    .line 854
    invoke-virtual {v14}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    float-to-int v2, v2

    .line 855
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->title:Ljava/lang/String;

    if-nez v3, :cond_4

    const-string v3, ""

    goto :goto_4

    :cond_4
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->item:Lru/stalker/anomaly/ShopPage$Item;

    if-nez v4, :cond_5

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 856
    :cond_5
    :goto_4
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->nameLayout:Landroid/text/StaticLayout;

    if-eqz v4, :cond_6

    iget v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->layoutW:I

    if-eq v4, v2, :cond_7

    .line 857
    :cond_6
    iput v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->layoutW:I

    .line 858
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->np:Landroid/text/TextPaint;

    move/from16 v15, v20

    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v6, 0x0

    invoke-static {v3, v6, v4, v5, v2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 859
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const v3, 0x3f6147ae    # 0.88f

    .line 860
    invoke-virtual {v2, v11, v3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->nameLayout:Landroid/text/StaticLayout;

    .line 862
    :cond_7
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 863
    iget v2, v14, Landroid/graphics/RectF;->left:F

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v3, v10}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->nameLayout:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/StaticLayout;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float v11, v19, v3

    div-float/2addr v11, v12

    add-float v3, v18, v11

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 864
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->nameLayout:Landroid/text/StaticLayout;

    invoke-virtual {v2, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 865
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 866
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->pp:Landroid/text/TextPaint;

    div-float v4, v8, v12

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v17, v17, v2

    add-float v18, v9, v17

    invoke-virtual {v3}, Landroid/text/TextPaint;->descent()F

    move-result v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->pp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v2, v5

    div-float/2addr v2, v12

    sub-float v18, v18, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2, v12}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v5, v18, v2

    iget v6, v0, Lru/stalker/anomaly/ShopHome$Tile;->price:I

    iget v7, v0, Lru/stalker/anomaly/ShopHome$Tile;->old:I

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mdrawPriceCentered(Lru/stalker/anomaly/ShopHome;Landroid/graphics/Canvas;Landroid/text/TextPaint;FFII)V

    .line 867
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->badge:Ljava/lang/String;

    const/16 v7, -0xb1c

    const/high16 v2, 0x40e00000    # 7.0f

    if-eqz v1, :cond_8

    .line 868
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v1, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    .line 869
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v9, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v9, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v1

    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v3

    invoke-direct {v4, v5, v6, v9, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 870
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BADGE:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3, v10}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v5, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v3, p1

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    move-object v1, v3

    .line 871
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 872
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->badge:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v12

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_5

    :cond_8
    move-object/from16 v1, p1

    .line 873
    iget-boolean v3, v0, Lru/stalker/anomaly/ShopHome$Tile;->hit:Z

    if-eqz v3, :cond_9

    .line 874
    const-string v3, "\u0425\u0418\u0422"

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 875
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    .line 876
    new-instance v6, Landroid/graphics/RectF;

    iget-object v9, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v9, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v9

    int-to-float v9, v9

    iget-object v10, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v10, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v10

    int-to-float v10, v10

    iget-object v11, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v11, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v4, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v5

    invoke-direct {v6, v9, v10, v11, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 877
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    const v4, -0x85c4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 878
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {v1, v6, v2, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 879
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 880
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v12

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Tile;->bp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 882
    :cond_9
    :goto_5
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$Tile;->isPressed()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 883
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    const v3, 0x22f5b27b

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 884
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v8

    move v5, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_a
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

    .line 808
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 809
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Tile;->animate()Landroid/view/ViewPropertyAnimator;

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

    return-void
.end method
