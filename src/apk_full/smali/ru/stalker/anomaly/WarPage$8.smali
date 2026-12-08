.class Lru/stalker/anomaly/WarPage$8;
.super Landroid/view/View;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/WarPage;->mercPick(Lorg/json/JSONObject;[ZILjava/lang/Runnable;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final pa:Landroid/graphics/Path;

.field final synthetic this$0:Lru/stalker/anomaly/WarPage;

.field final synthetic val$k:I

.field final synthetic val$on:[Z


# direct methods
.method constructor <init>(Lru/stalker/anomaly/WarPage;Landroid/content/Context;[ZI)V
    .locals 0

    .line 1926
    iput-object p1, p0, Lru/stalker/anomaly/WarPage$8;->this$0:Lru/stalker/anomaly/WarPage;

    iput-object p3, p0, Lru/stalker/anomaly/WarPage$8;->val$on:[Z

    iput p4, p0, Lru/stalker/anomaly/WarPage$8;->val$k:I

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1927
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    .line 1928
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$8;->pa:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 1931
    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$8;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$8;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v4, p0, Lru/stalker/anomaly/WarPage$8;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    .line 1932
    iget-object v4, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    iget-object v5, p0, Lru/stalker/anomaly/WarPage$8;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v6, 0x3fc00000    # 1.5f

    invoke-static {v5, v6}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1933
    iget-object v4, p0, Lru/stalker/anomaly/WarPage$8;->val$on:[Z

    iget v5, p0, Lru/stalker/anomaly/WarPage$8;->val$k:I

    aget-boolean v4, v4, v5

    if-eqz v4, :cond_0

    .line 1934
    iget-object v4, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1935
    iget-object v4, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    const v5, -0xb02974

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    div-float v4, v0, v3

    div-float v5, v1, v3

    .line 1936
    iget-object v6, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v2, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1937
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1938
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    iget-object v4, p0, Lru/stalker/anomaly/WarPage$8;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v4, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1939
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    const v3, -0xf5f2f0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1940
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$8;->pa:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1941
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$8;->pa:Landroid/graphics/Path;

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, v0

    const v4, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1942
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$8;->pa:Landroid/graphics/Path;

    const v3, 0x3ee147ae    # 0.44f

    mul-float/2addr v3, v0

    const v4, 0x3f2e147b    # 0.68f

    mul-float/2addr v4, v1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1943
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$8;->pa:Landroid/graphics/Path;

    const v3, 0x3f3d70a4    # 0.74f

    mul-float/2addr v0, v3

    const v3, 0x3eae147b    # 0.34f

    mul-float/2addr v1, v3

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1944
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$8;->pa:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    .line 1946
    :cond_0
    iget-object v4, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1947
    iget-object v4, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    const v5, -0x716b65

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    div-float/2addr v0, v3

    div-float/2addr v1, v3

    .line 1948
    iget-object v3, p0, Lru/stalker/anomaly/WarPage$8;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method
