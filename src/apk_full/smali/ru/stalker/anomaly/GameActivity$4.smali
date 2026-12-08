.class Lru/stalker/anomaly/GameActivity$4;
.super Landroid/view/View;
.source "GameActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GameActivity;->hideUiForShot()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/GameActivity;

.field final synthetic val$at:J

.field final synthetic val$d:F


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameActivity;Landroid/content/Context;JF)V
    .locals 0

    .line 337
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$4;->this$0:Lru/stalker/anomaly/GameActivity;

    iput-wide p3, p0, Lru/stalker/anomaly/GameActivity$4;->val$at:J

    iput p5, p0, Lru/stalker/anomaly/GameActivity$4;->val$d:F

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 338
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$4;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    .line 340
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lru/stalker/anomaly/GameActivity$4;->val$at:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x7d0

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    return-void

    :cond_0
    const-wide/16 v3, 0x5dc

    cmp-long v5, v1, v3

    const/high16 v6, 0x3f800000    # 1.0f

    if-gez v5, :cond_1

    goto :goto_0

    :cond_1
    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x43fa0000    # 500.0f

    div-float/2addr v1, v2

    sub-float/2addr v6, v1

    .line 344
    :goto_0
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$4;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x41600000    # 14.0f

    iget v3, v0, Lru/stalker/anomaly/GameActivity$4;->val$d:F

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 345
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$4;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 346
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$4;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 347
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$4;->p:Landroid/graphics/Paint;

    const-string v2, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441 \u0441\u043a\u0440\u044b\u0442. \u041a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u044d\u043a\u0440\u0430\u043d\u0430, \u0447\u0442\u043e\u0431\u044b \u0432\u0435\u0440\u043d\u0443\u0442\u044c"

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v3, 0x42100000    # 36.0f

    iget v4, v0, Lru/stalker/anomaly/GameActivity$4;->val$d:F

    mul-float/2addr v4, v3

    add-float/2addr v1, v4

    invoke-virtual {v0}, Lru/stalker/anomaly/GameActivity$4;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    const/high16 v5, 0x41f00000    # 30.0f

    iget v7, v0, Lru/stalker/anomaly/GameActivity$4;->val$d:F

    mul-float/2addr v7, v5

    .line 348
    iget-object v5, v0, Lru/stalker/anomaly/GameActivity$4;->p:Landroid/graphics/Paint;

    const/high16 v8, 0x43580000    # 216.0f

    mul-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    shl-int/lit8 v8, v8, 0x18

    const v9, 0xc0b08

    or-int/2addr v8, v9

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    div-float/2addr v1, v4

    sub-float v9, v3, v1

    .line 349
    iget v4, v0, Lru/stalker/anomaly/GameActivity$4;->val$d:F

    const/high16 v5, 0x41b00000    # 22.0f

    mul-float/2addr v5, v4

    sub-float v10, v7, v5

    add-float v11, v3, v1

    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, v4

    add-float v12, v7, v1

    const/high16 v1, 0x41880000    # 17.0f

    mul-float v13, v4, v1

    mul-float v14, v4, v1

    iget-object v15, v0, Lru/stalker/anomaly/GameActivity$4;->p:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 350
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$4;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v4

    shl-int/lit8 v4, v4, 0x18

    const v5, 0xece7da

    or-int/2addr v4, v5

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v2, v3, v7, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 352
    invoke-virtual {v0}, Lru/stalker/anomaly/GameActivity$4;->postInvalidateOnAnimation()V

    return-void
.end method
