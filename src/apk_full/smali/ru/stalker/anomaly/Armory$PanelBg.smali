.class final Lru/stalker/anomaly/Armory$PanelBg;
.super Landroid/graphics/drawable/Drawable;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PanelBg"
.end annotation


# instance fields
.field private final accent:I

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/Armory;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/Armory;I)V
    .locals 1

    .line 2294
    iput-object p1, p0, Lru/stalker/anomaly/Armory$PanelBg;->this$0:Lru/stalker/anomaly/Armory;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 2291
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    .line 2294
    iput p2, p0, Lru/stalker/anomaly/Armory$PanelBg;->accent:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2297
    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$PanelBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 2298
    iget-object v3, v0, Lru/stalker/anomaly/Armory$PanelBg;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v7, v3

    iget-object v3, v0, Lru/stalker/anomaly/Armory$PanelBg;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v8, v3

    iget-object v3, v0, Lru/stalker/anomaly/Armory$PanelBg;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    .line 2299
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 2300
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2301
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    iget v10, v2, Landroid/graphics/Rect;->top:I

    int-to-float v11, v10

    iget v10, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v13, v10

    const v15, -0x19f4f5f8

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    const v14, -0x27e7eaef

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2302
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v7, v7, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2303
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    iget v10, v2, Landroid/graphics/Rect;->top:I

    int-to-float v11, v10

    iget v10, v2, Landroid/graphics/Rect;->top:I

    iget-object v12, v0, Lru/stalker/anomaly/Armory$PanelBg;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v13, 0x42700000    # 60.0f

    invoke-static {v12, v13}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v12

    add-int/2addr v10, v12

    int-to-float v13, v10

    iget v10, v0, Lru/stalker/anomaly/Armory$PanelBg;->accent:I

    const v12, 0x3dcccccd    # 0.1f

    invoke-static {v10, v12}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v14

    const/4 v15, 0x0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2304
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v7, v7, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2305
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2306
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2307
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    iget-object v9, v0, Lru/stalker/anomaly/Armory$PanelBg;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v9, v10}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v9

    invoke-static {v4, v9}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2308
    iget-object v4, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    iget v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->accent:I

    const v9, 0x3e6147ae    # 0.22f

    invoke-static {v6, v9}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x3f000000    # 0.5f

    .line 2309
    invoke-virtual {v5, v4, v4}, Landroid/graphics/RectF;->inset(FF)V

    .line 2310
    iget-object v4, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v7, v7, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2311
    iget-object v4, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2312
    iget-object v4, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    iget v5, v0, Lru/stalker/anomaly/Armory$PanelBg;->accent:I

    const v6, 0x3f59999a    # 0.85f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 2313
    iget v4, v2, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    add-float/2addr v4, v3

    iget v5, v2, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float v9, v5, v3

    iget v5, v2, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    sub-float v10, v5, v3

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    sub-float v11, v2, v3

    add-float v3, v9, v8

    add-float v5, v9, v7

    .line 2314
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v12, v2

    move v13, v3

    move v14, v5

    add-float v2, v12, v7

    add-float v4, v12, v8

    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    move v5, v9

    move v3, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v9, v2

    move v15, v4

    sub-float v2, v10, v8

    sub-float v4, v10, v7

    .line 2315
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v16, v2

    move/from16 v17, v4

    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    move v4, v10

    move v2, v10

    move v5, v13

    move v3, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v3, v11, v8

    sub-float v5, v11, v7

    .line 2316
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    move v4, v12

    move v2, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v7, v3

    move v8, v5

    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    move v5, v11

    move v2, v9

    move v3, v11

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2317
    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    move v5, v3

    move/from16 v2, v16

    move/from16 v4, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    move v4, v10

    move v5, v7

    move v3, v8

    move v2, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 2320
    iget-object v0, p0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 2321
    iget-object v0, p0, Lru/stalker/anomaly/Armory$PanelBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
