.class final Lru/stalker/soc/InvOverlay$BigIcon;
.super Landroid/view/View;
.source "InvOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/InvOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BigIcon"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private spec:Ljava/lang/String;

.field final synthetic this$0:Lru/stalker/soc/InvOverlay;


# direct methods
.method constructor <init>(Lru/stalker/soc/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 1309
    iput-object p1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1308
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    .line 1309
    iput-object p3, p0, Lru/stalker/soc/InvOverlay$BigIcon;->spec:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 1312
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$BigIcon;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$BigIcon;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1313
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$BigIcon;->getHeight()I

    move-result v3

    int-to-float v6, v3

    const v8, -0xf1f2f6

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v7, -0xdddfe6

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1314
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v3, v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1315
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1316
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->spec:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v1}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgeticons(Lru/stalker/soc/InvOverlay;)Ljava/util/Map;

    move-result-object v1

    iget-object v3, p0, Lru/stalker/soc/InvOverlay$BigIcon;->spec:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/graphics/Bitmap;

    .line 1317
    :goto_0
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    if-eqz v3, :cond_1

    .line 1318
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    new-instance v4, Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/RectF;->left:F

    iget-object v6, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v6, v7}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    iget v6, v0, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v8, v7}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v6, v8

    iget v8, v0, Landroid/graphics/RectF;->right:F

    iget-object v9, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v9, v7}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v8, v9

    iget v9, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v10, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v10, v7}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v9, v7

    invoke-direct {v4, v5, v6, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    invoke-static {v1, p1, v3, v4, v5}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdrawFit(Lru/stalker/soc/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1319
    :cond_1
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1320
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1321
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    const v3, -0x77a5afc0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1322
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v1, v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lru/stalker/soc/InvOverlay$BigIcon;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v3, v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1323
    iget-object p1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method setSpec(Ljava/lang/String;)V
    .locals 0

    .line 1310
    iput-object p1, p0, Lru/stalker/soc/InvOverlay$BigIcon;->spec:Ljava/lang/String;

    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$BigIcon;->invalidate()V

    return-void
.end method
