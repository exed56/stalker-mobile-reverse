.class Lru/stalker/cop/SocialPage$8;
.super Landroid/widget/ImageView;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/SocialPage;->hubArt()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final clip:Landroid/graphics/Path;

.field final synthetic this$0:Lru/stalker/cop/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/cop/SocialPage;Landroid/content/Context;)V
    .locals 0

    .line 1827
    iput-object p1, p0, Lru/stalker/cop/SocialPage$8;->this$0:Lru/stalker/cop/SocialPage;

    invoke-direct {p0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1828
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$8;->clip:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 1830
    iget-object v0, p0, Lru/stalker/cop/SocialPage$8;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1831
    iget-object v1, p0, Lru/stalker/cop/SocialPage$8;->clip:Landroid/graphics/Path;

    invoke-virtual {p0}, Lru/stalker/cop/SocialPage$8;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/cop/SocialPage$8;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, Lru/stalker/cop/SocialPage$8;->this$0:Lru/stalker/cop/SocialPage;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v0, v2}, Lru/stalker/cop/SocialPage;->-$$Nest$mpx(Lru/stalker/cop/SocialPage;F)I

    move-result v0

    int-to-float v6, v0

    iget-object v0, p0, Lru/stalker/cop/SocialPage$8;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0, v2}, Lru/stalker/cop/SocialPage;->-$$Nest$mpx(Lru/stalker/cop/SocialPage;F)I

    move-result v0

    int-to-float v7, v0

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 1832
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1833
    iget-object v0, p0, Lru/stalker/cop/SocialPage$8;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1834
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 1835
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
