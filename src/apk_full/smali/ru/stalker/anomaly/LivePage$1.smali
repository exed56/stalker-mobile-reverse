.class Lru/stalker/anomaly/LivePage$1;
.super Landroid/view/View;
.source "LivePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LivePage;->rankBar(Lorg/json/JSONObject;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/LivePage;

.field final synthetic val$k:F


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LivePage;Landroid/content/Context;F)V
    .locals 0

    .line 404
    iput-object p1, p0, Lru/stalker/anomaly/LivePage$1;->this$0:Lru/stalker/anomaly/LivePage;

    iput p3, p0, Lru/stalker/anomaly/LivePage$1;->val$k:F

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 406
    invoke-virtual {p0}, Lru/stalker/anomaly/LivePage$1;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/LivePage$1;->getHeight()I

    move-result v0

    int-to-float v5, v0

    .line 407
    new-instance v8, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v8, v0}, Landroid/graphics/Paint;-><init>(I)V

    const v0, -0xd5e0ea

    .line 408
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40000000    # 2.0f

    div-float v6, v5, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v7, v6

    move-object v1, p1

    .line 409
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move v9, v5

    move v10, v6

    move-object v12, v8

    .line 410
    new-instance v1, Landroid/graphics/LinearGradient;

    const/16 v7, -0x64b6

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const v6, -0x479ee6

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 411
    iget v1, p0, Lru/stalker/anomaly/LivePage$1;->val$k:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v4, v0

    invoke-static {v9, v4}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v11, v10

    move-object v5, p1

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method
