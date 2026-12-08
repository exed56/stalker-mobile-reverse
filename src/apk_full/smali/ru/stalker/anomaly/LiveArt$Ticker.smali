.class final Lru/stalker/anomaly/LiveArt$Ticker;
.super Landroid/view/View;
.source "LiveArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ticker"
.end annotation


# instance fields
.field private final faces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private last:J

.field private off:F

.field private final p:Landroid/graphics/Paint;

.field private total:F

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 565
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 556
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Ticker;->items:Ljava/util/List;

    .line 557
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Ticker;->faces:Ljava/util/List;

    .line 558
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    .line 559
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$Ticker;->p:Landroid/graphics/Paint;

    .line 566
    sget-object v0, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method add(Ljava/lang/String;I)V
    .locals 1

    .line 570
    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$Ticker;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 571
    iget-object p1, p0, Lru/stalker/anomaly/LiveArt$Ticker;->faces:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 572
    iput p1, p0, Lru/stalker/anomaly/LiveArt$Ticker;->total:F

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    .line 576
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Ticker;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Ticker;->getHeight()I

    move-result v1

    int-to-float v5, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Ticker;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v1, v13}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v14

    .line 577
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    move v9, v5

    .line 578
    new-instance v5, Landroid/graphics/LinearGradient;

    const v11, -0x1ff5f9fd

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const v10, -0x1febf3fa

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object v2, v5

    move v5, v9

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v6, v1

    move-object/from16 v1, p1

    .line 579
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 580
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    const v1, 0x66ff831e

    .line 581
    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    move-object/from16 v1, p1

    move v5, v14

    .line 582
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v7, v5

    sub-float v3, v9, v7

    move v5, v9

    .line 583
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v8, v4

    .line 585
    iget-object v1, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v5

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 586
    iget-object v1, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    const v2, -0xedf2f8

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 588
    iget-object v1, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    const-string v9, "\u25cf \u042d\u0424\u0418\u0420 \u0417\u041e\u041d\u042b"

    invoke-virtual {v1, v9}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const v10, 0x3f19999a    # 0.6f

    mul-float v2, v5, v10

    add-float v4, v1, v2

    .line 589
    new-instance v6, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    const v1, -0x1fcdd5

    .line 590
    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    .line 591
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 592
    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v5

    const v3, 0x3f28f5c3    # 0.66f

    mul-float/2addr v3, v5

    .line 593
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v9, v2, v3, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 594
    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$Ticker;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const v6, 0x3ecccccd    # 0.4f

    if-eqz v2, :cond_0

    .line 595
    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    const v7, -0x58637a

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->setColor(I)V

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 596
    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    const-string v5, "\u0422\u0438\u0445\u043e. \u0421\u043a\u043e\u0440\u043e \u0437\u0434\u0435\u0441\u044c \u0431\u0443\u0434\u0443\u0442 \u0433\u0440\u043e\u043c\u043a\u0438\u0435 \u0441\u043e\u0431\u044b\u0442\u0438\u044f \u0417\u043e\u043d\u044b."

    invoke-virtual {v1, v5, v4, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    .line 599
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 600
    iget-wide v14, v0, Lru/stalker/anomaly/LiveArt$Ticker;->last:J

    const-wide/16 v16, 0x0

    cmp-long v2, v14, v16

    const/4 v9, 0x0

    if-nez v2, :cond_1

    move v2, v9

    goto :goto_0

    :cond_1
    sub-long v14, v11, v14

    long-to-float v2, v14

    const/high16 v14, 0x447a0000    # 1000.0f

    div-float/2addr v2, v14

    const v14, 0x3d4ccccd    # 0.05f

    invoke-static {v14, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 601
    :goto_0
    iput-wide v11, v0, Lru/stalker/anomaly/LiveArt$Ticker;->last:J

    const v11, 0x3f99999a    # 1.2f

    mul-float/2addr v11, v5

    const v12, 0x3f47ae14    # 0.78f

    mul-float/2addr v12, v5

    .line 603
    iget v14, v0, Lru/stalker/anomaly/LiveArt$Ticker;->total:F

    cmpl-float v14, v14, v9

    const/high16 v15, 0x3e800000    # 0.25f

    if-nez v14, :cond_2

    iget-object v14, v0, Lru/stalker/anomaly/LiveArt$Ticker;->items:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_2

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/CharSequence;

    move/from16 v17, v6

    iget v6, v0, Lru/stalker/anomaly/LiveArt$Ticker;->total:F

    mul-float v18, v5, v15

    add-float v18, v12, v18

    move/from16 v19, v10

    iget-object v10, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    move/from16 v20, v15

    invoke-interface/range {v16 .. v16}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v15}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v10

    add-float v18, v18, v10

    add-float v18, v18, v11

    add-float v6, v6, v18

    iput v6, v0, Lru/stalker/anomaly/LiveArt$Ticker;->total:F

    move/from16 v6, v17

    move/from16 v10, v19

    move/from16 v15, v20

    goto :goto_1

    :cond_2
    move/from16 v17, v6

    move/from16 v19, v10

    move/from16 v20, v15

    .line 604
    iget v6, v0, Lru/stalker/anomaly/LiveArt$Ticker;->off:F

    const/high16 v10, 0x42700000    # 60.0f

    mul-float/2addr v2, v10

    mul-float/2addr v2, v7

    add-float/2addr v6, v2

    iget v2, v0, Lru/stalker/anomaly/LiveArt$Ticker;->total:F

    invoke-static {v13, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    rem-float/2addr v6, v2

    iput v6, v0, Lru/stalker/anomaly/LiveArt$Ticker;->off:F

    .line 605
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 606
    invoke-virtual {v1, v4, v9, v8, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    mul-float v2, v5, v17

    add-float/2addr v2, v4

    .line 607
    iget v6, v0, Lru/stalker/anomaly/LiveArt$Ticker;->off:F

    sub-float/2addr v2, v6

    :goto_2
    cmpg-float v6, v2, v8

    if-gez v6, :cond_a

    const/4 v6, 0x0

    .line 609
    :goto_3
    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$Ticker;->items:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_8

    cmpg-float v7, v2, v8

    if-gez v7, :cond_8

    .line 610
    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$Ticker;->items:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    mul-float v10, v5, v20

    add-float v13, v12, v10

    .line 611
    iget-object v14, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    invoke-virtual {v14, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v14

    add-float/2addr v13, v14

    add-float/2addr v13, v11

    add-float/2addr v13, v2

    cmpl-float v14, v13, v4

    if-lez v14, :cond_7

    .line 613
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Ticker;->getContext()Landroid/content/Context;

    move-result-object v14

    iget-object v15, v0, Lru/stalker/anomaly/LiveArt$Ticker;->faces:Ljava/util/List;

    invoke-interface {v15, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    invoke-static {v14, v15}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v14

    if-eqz v14, :cond_3

    .line 614
    new-instance v15, Landroid/graphics/RectF;

    sub-float v16, v5, v12

    const/high16 v17, 0x40000000    # 2.0f

    move/from16 v18, v9

    div-float v9, v16, v17

    move/from16 v16, v4

    add-float v4, v2, v12

    add-float v21, v5, v12

    move/from16 v22, v5

    div-float v5, v21, v17

    invoke-direct {v15, v2, v9, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v4, 0x3e4ccccd    # 0.2f

    iget-object v5, v0, Lru/stalker/anomaly/LiveArt$Ticker;->p:Landroid/graphics/Paint;

    invoke-static {v1, v14, v15, v4, v5}, Lru/stalker/anomaly/LiveArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    goto :goto_4

    :cond_3
    move/from16 v16, v4

    move/from16 v22, v5

    move/from16 v18, v9

    .line 615
    :goto_4
    iget-object v4, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    const-string v5, "\u043d\u0430\u0433\u0440\u0430"

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    const v5, -0xd3eb2

    goto :goto_6

    :cond_4
    const-string v5, "\u0443\u0431\u0438\u043b"

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "\u043e\u0442\u043e\u043c\u0441\u0442"

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_5

    :cond_5
    const v5, -0xe1931

    goto :goto_6

    :cond_6
    :goto_5
    const v5, -0xa5b8

    :goto_6
    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    add-float/2addr v2, v12

    add-float/2addr v2, v10

    .line 616
    iget-object v4, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v7, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 617
    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    const/16 v4, -0x75e2

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    mul-float v10, v11, v19

    sub-float v2, v13, v10

    .line 618
    iget-object v4, v0, Lru/stalker/anomaly/LiveArt$Ticker;->tp:Landroid/text/TextPaint;

    const-string v5, "\u2726"

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_7

    :cond_7
    move/from16 v16, v4

    move/from16 v22, v5

    move/from16 v18, v9

    :goto_7
    add-int/lit8 v6, v6, 0x1

    move v2, v13

    move/from16 v4, v16

    move/from16 v9, v18

    move/from16 v5, v22

    goto/16 :goto_3

    :cond_8
    move/from16 v16, v4

    move/from16 v22, v5

    move/from16 v18, v9

    .line 622
    iget v4, v0, Lru/stalker/anomaly/LiveArt$Ticker;->total:F

    cmpg-float v4, v4, v18

    if-gtz v4, :cond_9

    goto :goto_8

    :cond_9
    move/from16 v4, v16

    move/from16 v9, v18

    move/from16 v5, v22

    goto/16 :goto_2

    .line 624
    :cond_a
    :goto_8
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    const-wide/16 v1, 0x21

    .line 625
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/LiveArt$Ticker;->postInvalidateDelayed(J)V

    return-void
.end method
