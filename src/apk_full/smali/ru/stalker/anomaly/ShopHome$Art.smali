.class final Lru/stalker/anomaly/ShopHome$Art;
.super Landroid/view/View;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Art"
.end annotation


# instance fields
.field final art:Landroid/graphics/Bitmap;

.field final fx:F

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Landroid/graphics/Bitmap;F)V
    .locals 0

    .line 1078
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Art;->this$0:Lru/stalker/anomaly/ShopHome;

    .line 1079
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1080
    iput-object p3, p0, Lru/stalker/anomaly/ShopHome$Art;->art:Landroid/graphics/Bitmap;

    .line 1081
    iput p4, p0, Lru/stalker/anomaly/ShopHome$Art;->fx:F

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 1085
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Art;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopHome;)V

    .line 1086
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Art;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Art;->getHeight()I

    move-result v1

    int-to-float v6, v1

    .line 1087
    new-instance v9, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v9, v1, v1, v0, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1088
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Art;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v0

    const v1, -0xe7ebe2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1089
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Art;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1, v9, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1090
    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$Art;->art:Landroid/graphics/Bitmap;

    if-eqz v8, :cond_0

    iget v10, p0, Lru/stalker/anomaly/ShopHome$Art;->fx:F

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Art;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v12

    const v11, 0x3ee66666    # 0.45f

    move-object v7, p1

    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_0
    move-object v0, v9

    .line 1091
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Art;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, 0x3ee66666    # 0.45f

    mul-float v4, v6, v3

    const v8, -0xff0f4ed

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1092
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Art;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1093
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$Art;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {p1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method
