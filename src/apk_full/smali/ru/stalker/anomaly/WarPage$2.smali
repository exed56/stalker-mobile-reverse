.class Lru/stalker/anomaly/WarPage$2;
.super Landroid/view/View;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/WarPage;->bar(FII)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/anomaly/WarPage;

.field final synthetic val$color:I

.field final synthetic val$frac:F


# direct methods
.method constructor <init>(Lru/stalker/anomaly/WarPage;Landroid/content/Context;FI)V
    .locals 0

    .line 249
    iput-object p1, p0, Lru/stalker/anomaly/WarPage$2;->this$0:Lru/stalker/anomaly/WarPage;

    iput p3, p0, Lru/stalker/anomaly/WarPage$2;->val$frac:F

    iput p4, p0, Lru/stalker/anomaly/WarPage$2;->val$color:I

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 250
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$2;->p:Landroid/graphics/Paint;

    .line 251
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$2;->r:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 254
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$2;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$2;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$2;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 255
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$2;->p:Landroid/graphics/Paint;

    const v1, 0x30ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 256
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$2;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$2;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$2;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    iget-object v5, p0, Lru/stalker/anomaly/WarPage$2;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 257
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$2;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$2;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget v4, p0, Lru/stalker/anomaly/WarPage$2;->val$frac:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v1, v3

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 258
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$2;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$2;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v9

    iget v1, p0, Lru/stalker/anomaly/WarPage$2;->val$color:I

    invoke-static {v1}, Lru/stalker/anomaly/WarPage;->darker(I)I

    move-result v11

    iget v12, p0, Lru/stalker/anomaly/WarPage$2;->val$color:I

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 259
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$2;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$2;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$2;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$2;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 260
    iget-object p1, p0, Lru/stalker/anomaly/WarPage$2;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method
