.class Lru/stalker/soc/SocialPage$5;
.super Landroid/graphics/drawable/LayerDrawable;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/SocialPage;->airTab(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/soc/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/soc/SocialPage;[Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 1417
    iput-object p1, p0, Lru/stalker/soc/SocialPage$5;->this$0:Lru/stalker/soc/SocialPage;

    invoke-direct {p0, p2}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 1418
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$5;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 1420
    iget-object v0, p0, Lru/stalker/soc/SocialPage$5;->p:Landroid/graphics/Paint;

    const v1, -0x7d0fcc

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1421
    invoke-virtual {p0}, Lru/stalker/soc/SocialPage$5;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1422
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Lru/stalker/soc/SocialPage$5;->this$0:Lru/stalker/soc/SocialPage;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v2, v4}, Lru/stalker/soc/SocialPage;->-$$Nest$mpx(Lru/stalker/soc/SocialPage;F)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lru/stalker/soc/SocialPage$5;->p:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method
