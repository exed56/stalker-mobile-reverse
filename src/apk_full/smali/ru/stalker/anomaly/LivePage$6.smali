.class Lru/stalker/anomaly/LivePage$6;
.super Landroid/view/View;
.source "LivePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LivePage;->legendBanner(Lorg/json/JSONObject;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/LivePage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LivePage;Landroid/content/Context;)V
    .locals 0

    .line 3459
    iput-object p1, p0, Lru/stalker/anomaly/LivePage$6;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3460
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$6;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 3462
    invoke-virtual {p0}, Lru/stalker/anomaly/LivePage$6;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/LivePage$6;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, Lru/stalker/anomaly/LivePage$6;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v0}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v6

    .line 3463
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const/4 v3, 0x0

    .line 3464
    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    move v7, v6

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 3465
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 3466
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 3467
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$6;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v0}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "legend_card"

    invoke-static {v0, v1}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3468
    new-instance v1, Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x3f000000    # 0.5f

    iget-object v3, p0, Lru/stalker/anomaly/LivePage$6;->p:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1, v2, v3}, Lru/stalker/anomaly/LiveArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    const v0, -0xd5e3f0

    .line 3469
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 3470
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 3471
    new-instance v13, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v13, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 3472
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3473
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$6;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v0}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v0, v1}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v0

    invoke-virtual {v13, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, -0x220d67b2

    .line 3474
    invoke-virtual {v13, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v9, v4, v0

    sub-float v10, v5, v0

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    move v12, v6

    move v11, v6

    move-object v6, p1

    .line 3475
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method
