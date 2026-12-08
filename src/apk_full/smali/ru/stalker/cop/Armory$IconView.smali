.class final Lru/stalker/cop/Armory$IconView;
.super Landroid/view/View;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "IconView"
.end annotation


# instance fields
.field private final it:Lru/stalker/cop/ShopPage$Item;

.field final synthetic this$0:Lru/stalker/cop/Armory;


# direct methods
.method constructor <init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Item;)V
    .locals 0

    .line 2277
    iput-object p1, p0, Lru/stalker/cop/Armory$IconView;->this$0:Lru/stalker/cop/Armory;

    .line 2278
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2279
    iput-object p3, p0, Lru/stalker/cop/Armory$IconView;->it:Lru/stalker/cop/ShopPage$Item;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 2283
    iget-object v0, p0, Lru/stalker/cop/Armory$IconView;->it:Lru/stalker/cop/ShopPage$Item;

    iget-object v0, v0, Lru/stalker/cop/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 2284
    :cond_0
    invoke-virtual {p0}, Lru/stalker/cop/Armory$IconView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lru/stalker/cop/Armory$IconView;->it:Lru/stalker/cop/ShopPage$Item;

    iget-object v1, v1, Lru/stalker/cop/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lru/stalker/cop/Armory$IconView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lru/stalker/cop/Armory$IconView;->it:Lru/stalker/cop/ShopPage$Item;

    iget-object v2, v2, Lru/stalker/cop/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 2285
    iget-object v1, p0, Lru/stalker/cop/Armory$IconView;->it:Lru/stalker/cop/ShopPage$Item;

    iget-object v1, v1, Lru/stalker/cop/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    iget-object v2, p0, Lru/stalker/cop/Armory$IconView;->it:Lru/stalker/cop/ShopPage$Item;

    iget-object v2, v2, Lru/stalker/cop/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 2286
    iget-object v0, p0, Lru/stalker/cop/Armory$IconView;->it:Lru/stalker/cop/ShopPage$Item;

    iget-object v0, v0, Lru/stalker/cop/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/cop/Armory$IconView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    invoke-virtual {p0}, Lru/stalker/cop/Armory$IconView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v2

    div-float/2addr v6, v5

    invoke-virtual {p0}, Lru/stalker/cop/Armory$IconView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v1

    div-float/2addr v7, v5

    invoke-virtual {p0}, Lru/stalker/cop/Armory$IconView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v2

    div-float/2addr v1, v5

    invoke-direct {v3, v4, v6, v7, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lru/stalker/cop/Armory$IconView;->this$0:Lru/stalker/cop/Armory;

    invoke-static {v1}, Lru/stalker/cop/Armory;->-$$Nest$fgetpaint(Lru/stalker/cop/Armory;)Landroid/graphics/Paint;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method
