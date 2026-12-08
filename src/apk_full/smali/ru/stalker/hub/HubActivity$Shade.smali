.class final Lru/stalker/hub/HubActivity$Shade;
.super Landroid/view/View;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shade"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private strong:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1453
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1448
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/HubActivity$Shade;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    .line 1463
    invoke-virtual {v0}, Lru/stalker/hub/HubActivity$Shade;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lru/stalker/hub/HubActivity$Shade;->getHeight()I

    move-result v2

    .line 1464
    iget-object v3, v0, Lru/stalker/hub/HubActivity$Shade;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    int-to-float v1, v1

    const v5, 0x3f0ccccd    # 0.55f

    mul-float v7, v1, v5

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/high16 v9, -0x1a000000

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v10, v2

    .line 1465
    iget-object v11, v0, Lru/stalker/hub/HubActivity$Shade;->p:Landroid/graphics/Paint;

    move v9, v7

    const/4 v7, 0x0

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1466
    iget-boolean v2, v0, Lru/stalker/hub/HubActivity$Shade;->strong:Z

    if-eqz v2, :cond_0

    .line 1467
    iget-object v2, v0, Lru/stalker/hub/HubActivity$Shade;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const v3, 0x3f2e147b    # 0.68f

    mul-float v14, v1, v3

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/high16 v16, -0x34000000    # -3.3554432E7f

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move v9, v10

    const/4 v10, 0x0

    .line 1468
    iget-object v13, v0, Lru/stalker/hub/HubActivity$Shade;->p:Landroid/graphics/Paint;

    move v12, v9

    const/4 v9, 0x0

    move-object/from16 v8, p1

    move v11, v14

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v10, v12

    .line 1470
    :cond_0
    iget-object v2, v0, Lru/stalker/hub/HubActivity$Shade;->p:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    const v3, 0x3f1eb852    # 0.62f

    mul-float v7, v10, v3

    const/4 v14, 0x0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/high16 v13, -0xe000000

    move v12, v7

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v6, 0x0

    move v9, v10

    .line 1471
    iget-object v10, v0, Lru/stalker/hub/HubActivity$Shade;->p:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    move v8, v1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v10, v9

    .line 1472
    iget-object v1, v0, Lru/stalker/hub/HubActivity$Shade;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const v2, 0x3e4ccccd    # 0.2f

    mul-float v15, v10, v2

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v16, -0x50000000

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v7, 0x0

    .line 1473
    iget-object v10, v0, Lru/stalker/hub/HubActivity$Shade;->p:Landroid/graphics/Paint;

    move v9, v15

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method setStrong(Z)V
    .locals 1

    .line 1456
    iget-boolean v0, p0, Lru/stalker/hub/HubActivity$Shade;->strong:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 1457
    :cond_0
    iput-boolean p1, p0, Lru/stalker/hub/HubActivity$Shade;->strong:Z

    .line 1458
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$Shade;->invalidate()V

    return-void
.end method
