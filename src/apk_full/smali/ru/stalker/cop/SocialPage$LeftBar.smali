.class final Lru/stalker/cop/SocialPage$LeftBar;
.super Landroid/graphics/drawable/Drawable;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LeftBar"
.end annotation


# instance fields
.field final color:I

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/cop/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/cop/SocialPage;I)V
    .locals 0

    .line 11024
    iput-object p1, p0, Lru/stalker/cop/SocialPage$LeftBar;->this$0:Lru/stalker/cop/SocialPage;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 11022
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$LeftBar;->p:Landroid/graphics/Paint;

    .line 11024
    iput p2, p0, Lru/stalker/cop/SocialPage$LeftBar;->color:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 11027
    invoke-virtual {p0}, Lru/stalker/cop/SocialPage$LeftBar;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 11028
    iget-object v1, p0, Lru/stalker/cop/SocialPage$LeftBar;->p:Landroid/graphics/Paint;

    iget v2, p0, Lru/stalker/cop/SocialPage$LeftBar;->color:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 11029
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lru/stalker/cop/SocialPage$LeftBar;->this$0:Lru/stalker/cop/SocialPage;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v2, v5}, Lru/stalker/cop/SocialPage;->-$$Nest$mpx(Lru/stalker/cop/SocialPage;F)I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lru/stalker/cop/SocialPage$LeftBar;->p:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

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
