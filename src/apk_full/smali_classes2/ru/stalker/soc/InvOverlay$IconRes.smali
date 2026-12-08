.class final Lru/stalker/soc/InvOverlay$IconRes;
.super Landroid/view/View;
.source "InvOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/InvOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "IconRes"
.end annotation


# instance fields
.field private final b:Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/soc/InvOverlay;


# direct methods
.method constructor <init>(Lru/stalker/soc/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 1331
    iput-object p1, p0, Lru/stalker/soc/InvOverlay$IconRes;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1330
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/InvOverlay$IconRes;->p:Landroid/graphics/Paint;

    .line 1331
    invoke-static {p2, p3}, Lru/stalker/soc/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/soc/InvOverlay$IconRes;->b:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 1333
    iget-object v0, p0, Lru/stalker/soc/InvOverlay$IconRes;->b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lru/stalker/soc/InvOverlay$IconRes;->this$0:Lru/stalker/soc/InvOverlay;

    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$IconRes;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$IconRes;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-direct {v2, v5, v5, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lru/stalker/soc/InvOverlay$IconRes;->p:Landroid/graphics/Paint;

    invoke-static {v1, p1, v0, v2, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdrawFit(Lru/stalker/soc/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method
