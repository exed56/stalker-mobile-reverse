.class Lru/stalker/anomaly/SocialPage$9;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->hubContract()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field final synthetic val$k01:F


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/content/Context;F)V
    .locals 0

    .line 1871
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$9;->this$0:Lru/stalker/anomaly/SocialPage;

    iput p3, p0, Lru/stalker/anomaly/SocialPage$9;->val$k01:F

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1872
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$9;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 1874
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$9;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$9;->getHeight()I

    move-result v0

    int-to-float v5, v0

    .line 1875
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$9;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1876
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$9;->p:Landroid/graphics/Paint;

    const v1, 0x33ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40000000    # 2.0f

    div-float v6, v5, v0

    .line 1877
    iget-object v8, p0, Lru/stalker/anomaly/SocialPage$9;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v7, v6

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move v9, v5

    move v10, v6

    .line 1878
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$9;->p:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const v7, -0x54981

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const v6, -0x65abe6

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1879
    iget v0, p0, Lru/stalker/anomaly/SocialPage$9;->val$k01:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    mul-float/2addr v4, v0

    invoke-static {v9, v4}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget-object v12, p0, Lru/stalker/anomaly/SocialPage$9;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v11, v10

    move-object v5, p1

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method
