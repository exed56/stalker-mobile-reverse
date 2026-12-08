.class Lru/stalker/anomaly/SocialPage$22;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->renderSeasonHistory()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field final synthetic val$share:F


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/content/Context;F)V
    .locals 0

    .line 7118
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$22;->this$0:Lru/stalker/anomaly/SocialPage;

    iput p3, p0, Lru/stalker/anomaly/SocialPage$22;->val$share:F

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 7119
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$22;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 7121
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$22;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$22;->getHeight()I

    move-result v0

    int-to-float v5, v0

    .line 7122
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$22;->p:Landroid/graphics/Paint;

    const v1, 0x33ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40000000    # 2.0f

    div-float v6, v5, v0

    .line 7123
    iget-object v8, p0, Lru/stalker/anomaly/SocialPage$22;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v7, v6

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 7124
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$22;->p:Landroid/graphics/Paint;

    const v0, -0xf76cc

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 7125
    iget p1, p0, Lru/stalker/anomaly/SocialPage$22;->val$share:F

    mul-float/2addr v4, p1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget-object v12, p0, Lru/stalker/anomaly/SocialPage$22;->p:Landroid/graphics/Paint;

    move v10, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v11, v10

    move v9, v5

    move-object v5, v1

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method
