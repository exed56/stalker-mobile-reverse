.class Lru/stalker/soc/SocialPage$16;
.super Landroid/widget/ImageView;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/SocialPage;->guideBanner(Lorg/json/JSONObject;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final clip:Landroid/graphics/Path;

.field final synthetic this$0:Lru/stalker/soc/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/soc/SocialPage;Landroid/content/Context;)V
    .locals 0

    .line 3540
    iput-object p1, p0, Lru/stalker/soc/SocialPage$16;->this$0:Lru/stalker/soc/SocialPage;

    invoke-direct {p0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 3541
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$16;->clip:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 3543
    iget-object v0, p0, Lru/stalker/soc/SocialPage$16;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 3544
    iget-object v1, p0, Lru/stalker/soc/SocialPage$16;->clip:Landroid/graphics/Path;

    invoke-virtual {p0}, Lru/stalker/soc/SocialPage$16;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/soc/SocialPage$16;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, Lru/stalker/soc/SocialPage$16;->this$0:Lru/stalker/soc/SocialPage;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v0, v2}, Lru/stalker/soc/SocialPage;->-$$Nest$mpx(Lru/stalker/soc/SocialPage;F)I

    move-result v0

    int-to-float v6, v0

    iget-object v0, p0, Lru/stalker/soc/SocialPage$16;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0, v2}, Lru/stalker/soc/SocialPage;->-$$Nest$mpx(Lru/stalker/soc/SocialPage;F)I

    move-result v0

    int-to-float v7, v0

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 3545
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 3546
    iget-object v0, p0, Lru/stalker/soc/SocialPage$16;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 3547
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 3548
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
