.class Lru/stalker/anomaly/WarPage$5;
.super Landroid/graphics/drawable/Drawable;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/WarPage;->chipRow(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;ZLru/stalker/anomaly/WarPage$PickS;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final rr:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/anomaly/WarPage;

.field final synthetic val$ac:I

.field final synthetic val$modes:Z

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lru/stalker/anomaly/WarPage;ZIZ)V
    .locals 0

    .line 1285
    iput-object p1, p0, Lru/stalker/anomaly/WarPage$5;->this$0:Lru/stalker/anomaly/WarPage;

    iput-boolean p2, p0, Lru/stalker/anomaly/WarPage$5;->val$on:Z

    iput p3, p0, Lru/stalker/anomaly/WarPage$5;->val$ac:I

    iput-boolean p4, p0, Lru/stalker/anomaly/WarPage$5;->val$modes:Z

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1286
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$5;->p:Landroid/graphics/Paint;

    .line 1287
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$5;->rr:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 1290
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$5;->rr:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$5;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 1291
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$5;->rr:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$5;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$5;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v3, v2}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RectF;->inset(FF)V

    .line 1292
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$5;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v0

    int-to-float v0, v0

    .line 1293
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$5;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1294
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$5;->p:Landroid/graphics/Paint;

    iget-boolean v3, p0, Lru/stalker/anomaly/WarPage$5;->val$on:Z

    const v4, 0xffffff

    if-eqz v3, :cond_0

    iget v3, p0, Lru/stalker/anomaly/WarPage$5;->val$ac:I

    and-int/2addr v3, v4

    const/high16 v5, 0x40000000    # 2.0f

    or-int/2addr v3, v5

    goto :goto_0

    :cond_0
    const v3, -0x3ff5f2ef

    :goto_0
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1295
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$5;->rr:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$5;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1296
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$5;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1297
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$5;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$5;->this$0:Lru/stalker/anomaly/WarPage;

    iget-boolean v5, p0, Lru/stalker/anomaly/WarPage$5;->val$on:Z

    if-eqz v5, :cond_1

    const/high16 v2, 0x3fc00000    # 1.5f

    :cond_1
    invoke-static {v3, v2}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1298
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$5;->p:Landroid/graphics/Paint;

    iget-boolean v2, p0, Lru/stalker/anomaly/WarPage$5;->val$on:Z

    if-eqz v2, :cond_2

    iget v2, p0, Lru/stalker/anomaly/WarPage$5;->val$ac:I

    goto :goto_1

    :cond_2
    iget-boolean v2, p0, Lru/stalker/anomaly/WarPage$5;->val$modes:Z

    if-eqz v2, :cond_3

    iget v2, p0, Lru/stalker/anomaly/WarPage$5;->val$ac:I

    and-int/2addr v2, v4

    const/high16 v3, 0x60000000

    or-int/2addr v2, v3

    goto :goto_1

    :cond_3
    const v2, 0x30ffffff

    :goto_1
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1299
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$5;->rr:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$5;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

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
