.class Lru/stalker/anomaly/GameActivity$10;
.super Landroid/view/ViewOutlineProvider;
.source "GameActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GameActivity;->makeShopButton()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/GameActivity;

.field final synthetic val$d:F

.field final synthetic val$inset:F


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameActivity;FF)V
    .locals 0

    .line 1065
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$10;->this$0:Lru/stalker/anomaly/GameActivity;

    iput p2, p0, Lru/stalker/anomaly/GameActivity$10;->val$inset:F

    iput p3, p0, Lru/stalker/anomaly/GameActivity$10;->val$d:F

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 7

    .line 1067
    iget v0, p0, Lru/stalker/anomaly/GameActivity$10;->val$inset:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v0, p0, Lru/stalker/anomaly/GameActivity$10;->val$inset:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lru/stalker/anomaly/GameActivity$10;->val$inset:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lru/stalker/anomaly/GameActivity$10;->val$inset:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 p1, 0x40c00000    # 6.0f

    iget v0, p0, Lru/stalker/anomaly/GameActivity$10;->val$d:F

    mul-float v6, v0, p1

    move-object v1, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
