.class final Lru/stalker/soc/ShopPage$Stage;
.super Landroid/view/View;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Stage"
.end annotation


# instance fields
.field final it:Lru/stalker/soc/ShopPage$Item;

.field final synthetic this$0:Lru/stalker/soc/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/soc/ShopPage;Landroid/content/Context;Lru/stalker/soc/ShopPage$Item;)V
    .locals 0

    .line 2891
    iput-object p1, p0, Lru/stalker/soc/ShopPage$Stage;->this$0:Lru/stalker/soc/ShopPage;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lru/stalker/soc/ShopPage$Stage;->it:Lru/stalker/soc/ShopPage$Item;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 2894
    iget-object v0, p0, Lru/stalker/soc/ShopPage$Stage;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$mfresh(Lru/stalker/soc/ShopPage;)V

    .line 2895
    invoke-virtual {p0}, Lru/stalker/soc/ShopPage$Stage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/soc/ShopPage$Stage;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 2896
    iget-object v2, p0, Lru/stalker/soc/ShopPage$Stage;->this$0:Lru/stalker/soc/ShopPage;

    iget-object v4, p0, Lru/stalker/soc/ShopPage$Stage;->it:Lru/stalker/soc/ShopPage$Item;

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-static {v2, v3}, Lru/stalker/soc/ShopPage;->-$$Nest$mpx(Lru/stalker/soc/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/soc/ShopPage$Stage;->this$0:Lru/stalker/soc/ShopPage;

    const/high16 v7, 0x41b00000    # 22.0f

    invoke-static {v6, v7}, Lru/stalker/soc/ShopPage;->-$$Nest$mpx(Lru/stalker/soc/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lru/stalker/soc/ShopPage$Stage;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v7, v3}, Lru/stalker/soc/ShopPage;->-$$Nest$mpx(Lru/stalker/soc/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v7, v0, v3

    iget-object v3, p0, Lru/stalker/soc/ShopPage$Stage;->this$0:Lru/stalker/soc/ShopPage;

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v3, v8}, Lru/stalker/soc/ShopPage;->-$$Nest$mpx(Lru/stalker/soc/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v8, v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3f0ccccd    # 0.55f

    mul-float v9, v0, v1

    const/high16 v10, 0x40a00000    # 5.0f

    const/4 v11, 0x1

    move-object v3, p1

    invoke-static/range {v2 .. v11}, Lru/stalker/soc/ShopPage;->-$$Nest$mdrawItem(Lru/stalker/soc/ShopPage;Landroid/graphics/Canvas;Lru/stalker/soc/ShopPage$Item;FFFFFFZ)V

    return-void
.end method
