.class final Lru/stalker/anomaly/SocialPage$LeftBar;
.super Landroid/graphics/drawable/Drawable;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LeftBar"
.end annotation


# instance fields
.field final color:I

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;I)V
    .locals 0

    .line 10748
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$LeftBar;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 10746
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$LeftBar;->p:Landroid/graphics/Paint;

    .line 10748
    iput p2, p0, Lru/stalker/anomaly/SocialPage$LeftBar;->color:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 10751
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$LeftBar;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 10752
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$LeftBar;->p:Landroid/graphics/Paint;

    iget v2, p0, Lru/stalker/anomaly/SocialPage$LeftBar;->color:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 10753
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$LeftBar;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v2, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$LeftBar;->p:Landroid/graphics/Paint;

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
