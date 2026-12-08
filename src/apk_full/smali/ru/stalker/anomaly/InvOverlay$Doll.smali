.class final Lru/stalker/anomaly/InvOverlay$Doll;
.super Landroid/view/View;
.source "InvOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/InvOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Doll"
.end annotation


# instance fields
.field private belt:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/InvOverlay$Item;",
            ">;"
        }
    .end annotation
.end field

.field private final beltRects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private down:Ljava/lang/String;

.field private final fig:Landroid/graphics/RectF;

.field private figure:Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field private final slots:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final t:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/InvOverlay;

.field private worn:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/InvOverlay$Item;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;)V
    .locals 1

    .line 685
    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    .line 686
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 676
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->worn:Ljava/util/Map;

    .line 677
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->belt:Ljava/util/List;

    .line 678
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    .line 679
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->t:Landroid/graphics/Paint;

    .line 681
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->slots:Ljava/util/Map;

    .line 682
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->beltRects:Ljava/util/List;

    .line 693
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    .line 687
    invoke-static {}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$sfgetCOND()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 688
    const-string p1, "inv_doll"

    invoke-static {p2, p1}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->figure:Landroid/graphics/Bitmap;

    return-void
.end method

.method private drawSlot(Landroid/graphics/Canvas;Landroid/graphics/RectF;Lru/stalker/anomaly/InvOverlay$Item;Z)V
    .locals 8

    .line 769
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    const v1, -0x26eff1f5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 770
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v0

    int-to-float v0, v0

    iget-object v2, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v2, v1}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 771
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 772
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz p4, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_0
    invoke-static {v2, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 773
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    if-eqz p4, :cond_1

    const p4, -0x174dc6

    goto :goto_1

    :cond_1
    const p4, -0x77a5afc0

    :goto_1
    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 774
    iget-object p4, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {p4, v1}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result p4

    int-to-float p4, p4

    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v0, v1}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 775
    iget-object p4, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-nez p3, :cond_2

    goto/16 :goto_3

    .line 777
    :cond_2
    iget-object p4, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    const/16 v0, 0xff

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 778
    iget-object p4, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {p4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$fgeticons(Lru/stalker/anomaly/InvOverlay;)Ljava/util/Map;

    move-result-object p4

    iget-object v0, p3, Lru/stalker/anomaly/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-interface {p4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/graphics/Bitmap;

    .line 779
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v5, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v2, v5

    iget v5, p2, Landroid/graphics/RectF;->right:F

    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v6, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v5, v4

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v4, v6

    invoke-direct {v0, v1, v2, v5, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz p4, :cond_3

    .line 780
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v4, 0x3fa66666    # 1.3f

    mul-float/2addr v2, v4

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v4

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    .line 782
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 783
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v4, -0x3d4c0000    # -90.0f

    invoke-virtual {p1, v4, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 784
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v3

    sub-float/2addr v4, v5

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v3

    sub-float/2addr v5, v6

    .line 785
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr v7, v3

    add-float/2addr v6, v7

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float/2addr v0, v3

    add-float/2addr v7, v0

    invoke-direct {v2, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    .line 784
    invoke-static {v1, p1, p4, v2, v0}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdrawFit(Lru/stalker/anomaly/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 786
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_2

    :cond_3
    if-eqz p4, :cond_4

    .line 787
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    iget-object v2, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    invoke-static {v1, p1, p4, v0, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdrawFit(Lru/stalker/anomaly/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 788
    :cond_4
    :goto_2
    iget p4, p3, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    if-ltz p4, :cond_5

    iget-object p4, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    iget p3, p3, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    invoke-static {p4, p1, p2, p3, v0}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdrawCond(Lru/stalker/anomaly/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    :cond_5
    :goto_3
    return-void
.end method

.method private frac(FFFF)Landroid/graphics/RectF;
    .locals 3

    .line 696
    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$Doll;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$Doll;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 697
    new-instance v2, Landroid/graphics/RectF;

    mul-float/2addr p1, v0

    mul-float/2addr p2, v1

    mul-float/2addr v0, p3

    mul-float/2addr v1, p4

    invoke-direct {v2, p1, p2, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v2
.end method

.method private layoutSlots()V
    .locals 13

    .line 702
    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$Doll;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$Doll;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v1

    .line 703
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->figure:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay$Doll;->figure:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    goto :goto_0

    :cond_0
    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v2

    .line 704
    :goto_0
    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v0, v5

    div-float/2addr v3, v5

    sub-float v5, v6, v3

    const/4 v7, 0x0

    add-float/2addr v6, v3

    invoke-virtual {v4, v5, v7, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 705
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->slots:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 711
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->slots:Ljava/util/Map;

    const/high16 v4, 0x3e800000    # 0.25f

    const v5, 0x3d0f5c29    # 0.035f

    const v6, 0x3ccccccd    # 0.025f

    const v7, 0x3e970a3d    # 0.295f

    invoke-direct {p0, v5, v6, v7, v4}, Lru/stalker/anomaly/InvOverlay$Doll;->frac(FFFF)Landroid/graphics/RectF;

    move-result-object v4

    const-string v8, "s2"

    invoke-interface {v3, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 712
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->slots:Ljava/util/Map;

    const v4, 0x3ea8f5c3    # 0.33f

    const v8, 0x3ef0a3d7    # 0.47f

    invoke-direct {p0, v5, v4, v7, v8}, Lru/stalker/anomaly/InvOverlay$Doll;->frac(FFFF)Landroid/graphics/RectF;

    move-result-object v4

    const-string v7, "s1"

    invoke-interface {v3, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 714
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->slots:Ljava/util/Map;

    const v4, 0x3edc28f6    # 0.43f

    const v7, 0x3f347ae1    # 0.705f

    const v8, 0x3f770a3d    # 0.965f

    invoke-direct {p0, v7, v6, v8, v4}, Lru/stalker/anomaly/InvOverlay$Doll;->frac(FFFF)Landroid/graphics/RectF;

    move-result-object v4

    const-string v6, "s3"

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 715
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->slots:Ljava/util/Map;

    const v4, 0x3efae148    # 0.49f

    const v6, 0x3f31eb85    # 0.695f

    invoke-direct {p0, v7, v4, v8, v6}, Lru/stalker/anomaly/InvOverlay$Doll;->frac(FFFF)Landroid/graphics/RectF;

    move-result-object v4

    const-string v6, "s6"

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 717
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->slots:Ljava/util/Map;

    new-instance v4, Landroid/graphics/RectF;

    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget-object v7, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    const v9, 0x3e2e147b    # 0.17f

    mul-float/2addr v7, v9

    add-float/2addr v6, v7

    iget-object v7, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v9, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    const v10, 0x3e51eb85    # 0.205f

    mul-float/2addr v9, v10

    add-float/2addr v7, v9

    iget-object v9, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    iget-object v10, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    .line 718
    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v10

    const v11, 0x3f451eb8    # 0.77f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    iget-object v10, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    iget-object v11, p0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    const v12, 0x3f028f5c    # 0.51f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    invoke-direct {v4, v6, v7, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 717
    const-string v6, "s4"

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 719
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->beltRects:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    mul-float/2addr v5, v0

    mul-float/2addr v0, v8

    .line 721
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v0, v5

    const/4 v4, 0x4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    sub-float/2addr v0, v4

    const/4 v4, 0x5

    int-to-float v6, v4

    div-float/2addr v0, v6

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v4, :cond_1

    int-to-float v7, v6

    add-float v8, v0, v3

    mul-float/2addr v7, v8

    add-float/2addr v7, v5

    .line 725
    iget-object v8, p0, Lru/stalker/anomaly/InvOverlay$Doll;->beltRects:Ljava/util/List;

    new-instance v9, Landroid/graphics/RectF;

    add-float v10, v7, v0

    const v11, 0x3f6f5c29    # 0.935f

    mul-float/2addr v11, v1

    invoke-direct {v9, v7, v2, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 730
    invoke-direct {v0}, Lru/stalker/anomaly/InvOverlay$Doll;->layoutSlots()V

    .line 731
    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay$Doll;->getWidth()I

    move-result v2

    int-to-float v7, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay$Doll;->getHeight()I

    move-result v2

    int-to-float v12, v2

    .line 732
    new-instance v2, Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, v7, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 733
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    const v14, -0xf4f5f8

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const v13, -0xe3e5eb

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 734
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v5, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 735
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 736
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->figure:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->fig:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 737
    :cond_0
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 738
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 739
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    const v5, 0x553a3428

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 740
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v3, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v5, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 741
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 742
    const-string v2, "s5"

    const-string v3, "\u0413\u041e\u041b\u041e\u0412\u0410"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v13

    const-string v2, "s3"

    const-string v3, "\u041e\u0420\u0423\u0416\u0418\u0415"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v14

    const-string v2, "s2"

    const-string v3, "\u041f\u0418\u0421\u0422\u041e\u041b\u0415\u0422"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v15

    const-string v2, "s1"

    const-string v3, "\u041d\u041e\u0416"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v16

    const-string v2, "s6"

    const-string v3, "\u0414\u0415\u0422\u0415\u041a\u0422\u041e\u0420"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v17

    const-string v2, "\u041a\u041e\u0421\u0422\u042e\u041c"

    const-string v9, "s4"

    filled-new-array {v9, v2}, [Ljava/lang/String;

    move-result-object v18

    filled-new-array/range {v13 .. v18}, [[Ljava/lang/String;

    move-result-object v10

    .line 743
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay$Doll;->t:Landroid/graphics/Paint;

    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v11, 0x0

    move v13, v11

    :goto_0
    const/4 v4, 0x6

    if-ge v13, v4, :cond_7

    .line 744
    aget-object v15, v10, v13

    .line 745
    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay$Doll;->slots:Ljava/util/Map;

    aget-object v5, v15, v11

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    if-nez v4, :cond_1

    goto/16 :goto_5

    .line 747
    :cond_1
    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->worn:Ljava/util/Map;

    aget-object v6, v15, v11

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/InvOverlay$Item;

    .line 748
    aget-object v6, v15, v11

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 749
    new-instance v8, Landroid/graphics/RectF;

    iget v11, v4, Landroid/graphics/RectF;->left:F

    const/16 v18, 0x1

    iget v14, v4, Landroid/graphics/RectF;->top:F

    iget v3, v4, Landroid/graphics/RectF;->right:F

    iget v2, v4, Landroid/graphics/RectF;->bottom:F

    move/from16 v20, v2

    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    move/from16 v21, v6

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {v2, v6}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v20, v2

    invoke-direct {v8, v11, v14, v3, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_1

    :cond_2
    move/from16 v21, v6

    const/16 v18, 0x1

    move-object v8, v4

    :goto_1
    if-eqz v5, :cond_3

    .line 750
    iget v2, v5, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v3}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$fgetselectedId(Lru/stalker/anomaly/InvOverlay;)I

    move-result v3

    if-ne v2, v3, :cond_3

    move/from16 v2, v18

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    invoke-direct {v0, v1, v8, v5, v2}, Lru/stalker/anomaly/InvOverlay$Doll;->drawSlot(Landroid/graphics/Canvas;Landroid/graphics/RectF;Lru/stalker/anomaly/InvOverlay$Item;Z)V

    .line 751
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay$Doll;->t:Landroid/graphics/Paint;

    if-eqz v5, :cond_4

    const v3, -0xd1528

    goto :goto_3

    :cond_4
    const v3, -0x4f5768

    :goto_3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 752
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay$Doll;->t:Landroid/graphics/Paint;

    if-eqz v21, :cond_5

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_4

    :cond_5
    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_4
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-eqz v21, :cond_6

    .line 754
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    const v3, -0x19f2f3f6

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 755
    iget v2, v4, Landroid/graphics/RectF;->left:F

    iget v3, v4, Landroid/graphics/RectF;->bottom:F

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v3, v5

    iget v5, v4, Landroid/graphics/RectF;->right:F

    move v6, v5

    iget v5, v4, Landroid/graphics/RectF;->bottom:F

    move-object v8, v4

    move v4, v6

    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay$Doll;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 756
    aget-object v2, v15, v18

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget v4, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v6, 0x40400000    # 3.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->t:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_6
    move-object v8, v4

    .line 757
    aget-object v2, v15, v18

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v3, v8, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget v4, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay$Doll;->t:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_5
    add-int/lit8 v13, v13, 0x1

    const/4 v8, 0x0

    const/4 v11, 0x0

    goto/16 :goto_0

    :cond_7
    const/16 v18, 0x1

    const/4 v2, 0x0

    .line 759
    :goto_6
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->beltRects:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_a

    .line 760
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->belt:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_8

    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->belt:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/InvOverlay$Item;

    goto :goto_7

    :cond_8
    const/4 v3, 0x0

    .line 761
    :goto_7
    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay$Doll;->beltRects:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    if-eqz v3, :cond_9

    iget v5, v3, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v6}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$fgetselectedId(Lru/stalker/anomaly/InvOverlay;)I

    move-result v6

    if-ne v5, v6, :cond_9

    move/from16 v5, v18

    goto :goto_8

    :cond_9
    const/4 v5, 0x0

    :goto_8
    invoke-direct {v0, v1, v4, v3, v5}, Lru/stalker/anomaly/InvOverlay$Doll;->drawSlot(Landroid/graphics/Canvas;Landroid/graphics/RectF;Lru/stalker/anomaly/InvOverlay$Item;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 763
    :cond_a
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay$Doll;->t:Landroid/graphics/Paint;

    const v3, -0x4f5768

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 764
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay$Doll;->t:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 765
    const-string v2, "\u0410\u0420\u0422\u0415\u0424\u0410\u041a\u0422\u042b"

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v19, 0x40000000    # 2.0f

    div-float v7, v7, v19

    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v12, v3

    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay$Doll;->t:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v12, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 793
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->slots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 794
    :goto_1
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->beltRects:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "b"

    if-ge v0, v3, :cond_3

    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Doll;->beltRects:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    invoke-virtual {v3, v5, v6}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 795
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x1

    if-nez v0, :cond_4

    iput-object v2, p0, Lru/stalker/anomaly/InvOverlay$Doll;->down:Ljava/lang/String;

    return v3

    .line 796
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v3, :cond_7

    if-eqz v2, :cond_7

    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->down:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 797
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Doll;->belt:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_6

    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->belt:Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_2

    :cond_5
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->worn:Ljava/util/Map;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_2
    move-object v1, p1

    check-cast v1, Lru/stalker/anomaly/InvOverlay$Item;

    :cond_6
    if-eqz v1, :cond_7

    .line 798
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {p1, v1}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mselect(Lru/stalker/anomaly/InvOverlay;Lru/stalker/anomaly/InvOverlay$Item;)V

    :cond_7
    return v3
.end method

.method set(Ljava/util/Map;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/InvOverlay$Item;",
            ">;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/InvOverlay$Item;",
            ">;)V"
        }
    .end annotation

    .line 691
    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Doll;->worn:Ljava/util/Map;

    iput-object p2, p0, Lru/stalker/anomaly/InvOverlay$Doll;->belt:Ljava/util/List;

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$Doll;->invalidate()V

    return-void
.end method
