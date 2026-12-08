.class final Lru/stalker/anomaly/ShopHome$ShelfBg;
.super Landroid/graphics/drawable/Drawable;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ShelfBg"
.end annotation


# instance fields
.field final accent:I

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;I)V
    .locals 1

    .line 701
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 699
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    .line 701
    iput p2, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->accent:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 704
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$ShelfBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 705
    new-instance v1, Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    add-int/2addr v3, v5

    int-to-float v3, v3

    iget v5, v0, Landroid/graphics/Rect;->right:I

    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    sub-int/2addr v5, v6

    int-to-float v5, v5

    iget v6, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v7, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v7, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    sub-int/2addr v6, v4

    int-to-float v4, v6

    invoke-direct {v1, v2, v3, v5, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 706
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    .line 707
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 708
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v5

    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v5

    const v10, -0x14f9faf8

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    const v9, -0x1fedf1e9

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 709
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 710
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v5

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x42700000    # 60.0f

    invoke-static {v5, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    add-int/2addr v0, v5

    int-to-float v8, v0

    iget v0, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->accent:I

    const v5, 0x3e23d70a    # 0.16f

    invoke-static {v0, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v9

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 711
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 712
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 713
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 714
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->this$0:Lru/stalker/anomaly/ShopHome;

    const v4, 0x3f99999a    # 1.2f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 715
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    iget v3, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->accent:I

    const v4, 0x3ee66666    # 0.45f

    invoke-static {v3, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 716
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$ShelfBg;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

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
