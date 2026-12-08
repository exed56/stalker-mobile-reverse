.class final Lru/stalker/anomaly/ShopPage$DetailBg;
.super Landroid/graphics/drawable/Drawable;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DetailBg"
.end annotation


# instance fields
.field final color:I

.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;I)V
    .locals 0

    .line 3582
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$DetailBg;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput p2, p0, Lru/stalker/anomaly/ShopPage$DetailBg;->color:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    .line 3585
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$DetailBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 3586
    new-instance v7, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v7, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 3587
    new-instance v8, Landroid/graphics/LinearGradient;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v10, v2

    iget v2, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v12, v2

    const v14, -0x3f5f6f9

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    const v13, -0x3e8eaf1

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move-object/from16 v2, p1

    .line 3588
    invoke-virtual {v2, v1, v7}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 3589
    new-instance v8, Landroid/graphics/LinearGradient;

    iget v3, v1, Landroid/graphics/Rect;->top:I

    int-to-float v10, v3

    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v12, v3

    const v3, -0x1168b1

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    const v6, 0x3f4ccccd    # 0.8f

    invoke-static {v3, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    .line 3590
    invoke-static {v3, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    filled-new-array {v5, v6, v3}, [I

    move-result-object v13

    const/4 v14, 0x0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 3589
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3591
    iget v3, v1, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v1, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    iget v5, v1, Landroid/graphics/Rect;->left:I

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$DetailBg;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v6, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    add-int/2addr v5, v6

    int-to-float v5, v5

    iget v6, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v2, 0x0

    .line 3592
    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3593
    sget-object v2, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$DetailBg;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v3

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$DetailBg;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v1, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v1

    int-to-float v6, v1

    move-object/from16 v4, p1

    invoke-virtual/range {v2 .. v7}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
