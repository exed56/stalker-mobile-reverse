.class final Lru/stalker/soc/InvOverlay$Shelf;
.super Landroid/view/View;
.source "InvOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/InvOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Shelf"
.end annotation


# instance fields
.field private columns:I

.field private downX:F

.field private downY:F

.field private left:Z

.field private final longPress:Ljava/lang/Runnable;

.field private final maxColumns:I

.field private final p:Landroid/graphics/Paint;

.field private pressed:I

.field private final t:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/soc/InvOverlay;

.field private final tiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/InvOverlay$Tile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lru/stalker/soc/InvOverlay;Landroid/content/Context;IZ)V
    .locals 0

    .line 828
    iput-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    .line 829
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 813
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    .line 814
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    .line 815
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    const/4 p2, -0x1

    .line 816
    iput p2, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    .line 818
    new-instance p2, Lru/stalker/soc/InvOverlay$Shelf$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lru/stalker/soc/InvOverlay$Shelf$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/InvOverlay$Shelf;)V

    iput-object p2, p0, Lru/stalker/soc/InvOverlay$Shelf;->longPress:Ljava/lang/Runnable;

    .line 830
    iput p3, p0, Lru/stalker/soc/InvOverlay$Shelf;->maxColumns:I

    .line 831
    iput p3, p0, Lru/stalker/soc/InvOverlay$Shelf;->columns:I

    .line 832
    iput-boolean p4, p0, Lru/stalker/soc/InvOverlay$Shelf;->left:Z

    .line 833
    invoke-static {}, Lru/stalker/soc/InvOverlay;->-$$Nest$sfgetCOND()Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method private cell()F
    .locals 2

    .line 843
    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$Shelf;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->columns:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method private drawQuestMark(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .locals 8

    .line 924
    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-static {v0, v1}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 925
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v0

    iget-object v3, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v3, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget v3, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v0

    iget-object v5, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v5, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v3, v5

    sub-float/2addr v3, p3

    iget v5, p2, Landroid/graphics/RectF;->right:F

    iget-object v6, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v6, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v6, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr p2, v4

    sub-float/2addr p2, p3

    invoke-direct {v1, v2, v3, v5, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 926
    iget-object p2, p0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    const p3, -0xe5ebf6

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 927
    new-instance p2, Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v5, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v3, v5

    iget v5, v1, Landroid/graphics/RectF;->right:F

    iget-object v6, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v6, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    iget v6, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v7, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v7, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v6, v4

    invoke-direct {p2, v2, v3, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v4, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v4, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v2, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 928
    iget-object p2, p0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    const v2, -0x173fe0

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 929
    iget-object p2, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {p2, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result p2

    int-to-float p2, p2

    iget-object v2, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v2, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, p2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 930
    iget-object p2, p0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 931
    iget-object p2, p0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    const p3, 0x3f59999a    # 0.85f

    mul-float/2addr p3, v0

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 932
    iget-object p2, p0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 933
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    iget p3, v1, Landroid/graphics/RectF;->bottom:F

    const v1, 0x3e3851ec    # 0.18f

    mul-float/2addr v0, v1

    sub-float/2addr p3, v0

    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    const-string v1, "!"

    invoke-virtual {p1, v1, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-soc-InvOverlay$Shelf()V
    .locals 3

    .line 819
    iget v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    if-ltz v0, :cond_1

    iget-object v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 820
    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    iget v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/soc/InvOverlay$Tile;

    const/4 v1, -0x1

    .line 821
    iput v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    .line 822
    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$Shelf;->invalidate()V

    const/4 v1, 0x0

    .line 823
    invoke-virtual {p0, v1}, Lru/stalker/soc/InvOverlay$Shelf;->performHapticFeedback(I)Z

    .line 824
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v1}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    iget-object v0, v0, Lru/stalker/soc/InvOverlay$Tile;->item:Lru/stalker/soc/InvOverlay$Item;

    invoke-static {v1, v0}, Lru/stalker/soc/InvOverlay;->-$$Nest$mselect(Lru/stalker/soc/InvOverlay;Lru/stalker/soc/InvOverlay$Item;)V

    return-void

    :cond_0
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    iget-boolean v2, p0, Lru/stalker/soc/InvOverlay$Shelf;->left:Z

    invoke-static {v1, v0, v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$mshowDetail(Lru/stalker/soc/InvOverlay;Lru/stalker/soc/InvOverlay$Tile;Z)V

    :cond_1
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 858
    invoke-direct {v0}, Lru/stalker/soc/InvOverlay$Shelf;->cell()F

    move-result v2

    const v3, 0x3f5c28f6    # 0.86f

    mul-float/2addr v3, v2

    iget-object v4, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v4, v5}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v4

    int-to-float v4, v4

    .line 859
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v0}, Lru/stalker/soc/InvOverlay$Shelf;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v3

    float-to-int v7, v7

    iget v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->columns:I

    mul-int/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 860
    iget-object v7, v0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    :goto_0
    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v10, 0x40a00000    # 5.0f

    if-ge v7, v6, :cond_0

    .line 861
    iget v11, v0, Lru/stalker/soc/InvOverlay$Shelf;->columns:I

    rem-int v12, v7, v11

    int-to-float v12, v12

    mul-float/2addr v12, v2

    div-float v9, v4, v9

    add-float/2addr v12, v9

    div-int v11, v7, v11

    int-to-float v11, v11

    mul-float/2addr v11, v3

    add-float/2addr v11, v9

    .line 862
    new-instance v9, Landroid/graphics/RectF;

    add-float v13, v12, v2

    sub-float/2addr v13, v4

    add-float v14, v11, v3

    sub-float/2addr v14, v4

    invoke-direct {v9, v12, v11, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 863
    iget-object v11, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    const v12, -0x66f3f4f7

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 864
    iget-object v11, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v11, v10}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v11

    int-to-float v11, v11

    iget-object v12, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v12, v10}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v12

    int-to-float v12, v12

    iget-object v13, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v11, v12, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 865
    iget-object v11, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 866
    iget-object v11, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    iget-object v12, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v12, v8}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 867
    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    const v11, 0x402f2a20

    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 868
    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v8, v10}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v11, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v11, v10}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v10

    int-to-float v10, v10

    iget-object v11, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v8, v10, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 869
    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    .line 871
    :goto_1
    iget-object v11, v0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_19

    .line 872
    iget-object v11, v0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {v11, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lru/stalker/soc/InvOverlay$Tile;

    .line 873
    iget-object v12, v11, Lru/stalker/soc/InvOverlay$Tile;->item:Lru/stalker/soc/InvOverlay$Item;

    .line 874
    iget v13, v0, Lru/stalker/soc/InvOverlay$Shelf;->columns:I

    rem-int v14, v7, v13

    int-to-float v14, v14

    mul-float/2addr v14, v2

    div-float v15, v4, v9

    add-float/2addr v14, v15

    div-int v13, v7, v13

    int-to-float v13, v13

    mul-float/2addr v13, v3

    add-float/2addr v13, v15

    .line 875
    new-instance v15, Landroid/graphics/RectF;

    add-float v16, v14, v2

    sub-float v6, v16, v4

    add-float v16, v13, v3

    sub-float v8, v16, v4

    invoke-direct {v15, v14, v13, v6, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 876
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v6}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v6

    const/4 v8, 0x1

    if-ne v6, v8, :cond_1

    iget v6, v12, Lru/stalker/soc/InvOverlay$Item;->id:I

    iget-object v13, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v13}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetselectedId(Lru/stalker/soc/InvOverlay;)I

    move-result v13

    if-ne v6, v13, :cond_1

    move v6, v8

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    .line 877
    :goto_2
    iget v13, v11, Lru/stalker/soc/InvOverlay$Tile;->deal:I

    if-lez v13, :cond_2

    move v13, v8

    goto :goto_3

    :cond_2
    const/4 v13, 0x0

    .line 878
    :goto_3
    iget-object v14, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v14}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v14

    const/4 v9, 0x2

    if-ne v14, v9, :cond_3

    iget-boolean v14, v0, Lru/stalker/soc/InvOverlay$Shelf;->left:Z

    if-nez v14, :cond_3

    iget v14, v12, Lru/stalker/soc/InvOverlay$Item;->price:I

    if-gtz v14, :cond_3

    if-nez v13, :cond_3

    move v14, v8

    goto :goto_4

    :cond_3
    const/4 v14, 0x0

    .line 879
    :goto_4
    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/LinearGradient;

    iget v5, v15, Landroid/graphics/RectF;->top:F

    iget v9, v15, Landroid/graphics/RectF;->bottom:F

    iget v10, v0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    if-ne v7, v10, :cond_4

    const v18, -0xf95afe0

    :goto_5
    move/from16 v22, v18

    goto :goto_6

    :cond_4
    if-eqz v13, :cond_5

    const v18, -0xfbacbec

    goto :goto_5

    :cond_5
    const v18, -0xfe1e3e9

    goto :goto_5

    :goto_6
    if-ne v7, v10, :cond_6

    const v10, -0xfbfd0ee

    :goto_7
    move/from16 v23, v10

    goto :goto_8

    :cond_6
    if-eqz v13, :cond_7

    const v10, -0xfd7e1f4

    goto :goto_7

    :cond_7
    const v10, -0xff0f1f5

    goto :goto_7

    .line 880
    :goto_8
    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v20, 0x0

    move/from16 v19, v5

    move/from16 v21, v9

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v17

    .line 879
    invoke-virtual {v8, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 881
    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-static {v5, v8}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v9, v8}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v9

    int-to-float v8, v9

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v5, v8, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 882
    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 883
    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 884
    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    if-nez v6, :cond_9

    if-eqz v13, :cond_8

    goto :goto_9

    :cond_8
    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_9
    :goto_9
    const/high16 v9, 0x40000000    # 2.0f

    :goto_a
    invoke-static {v8, v9}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 885
    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    const/16 v8, 0x71

    if-nez v6, :cond_c

    if-eqz v13, :cond_a

    goto :goto_b

    :cond_a
    invoke-virtual {v12, v8}, Lru/stalker/soc/InvOverlay$Item;->has(C)Z

    move-result v6

    if-eqz v6, :cond_b

    const v6, -0x334f75c6

    goto :goto_c

    :cond_b
    const v6, -0x7fa5afc0

    goto :goto_c

    :cond_c
    :goto_b
    const v6, -0x174dc6

    :goto_c
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 886
    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v10, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v10, v6}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v10

    int-to-float v6, v10

    iget-object v10, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v5, v6, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 887
    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 888
    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v5}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgeticons(Lru/stalker/soc/InvOverlay;)Ljava/util/Map;

    move-result-object v5

    iget-object v6, v12, Lru/stalker/soc/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 889
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v6}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v6

    const/4 v10, 0x2

    if-ne v6, v10, :cond_d

    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v10, 0x41500000    # 13.0f

    goto :goto_d

    :cond_d
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v10, 0x40e00000    # 7.0f

    :goto_d
    invoke-static {v6, v10}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v6

    int-to-float v6, v6

    .line 890
    iget-object v10, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    if-eqz v14, :cond_e

    const/16 v14, 0x5a

    goto :goto_e

    :cond_e
    const/16 v14, 0xff

    :goto_e
    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    if-eqz v5, :cond_f

    .line 891
    iget-object v10, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    new-instance v14, Landroid/graphics/RectF;

    iget v9, v15, Landroid/graphics/RectF;->left:F

    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    move/from16 v20, v2

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v8, v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v9, v8

    iget v8, v15, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    move/from16 v21, v3

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v2, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v8, v2

    iget v2, v15, Landroid/graphics/RectF;->right:F

    iget-object v3, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    move/from16 v22, v2

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v3, v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v3

    int-to-float v2, v3

    sub-float v2, v22, v2

    iget v3, v15, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v6

    invoke-direct {v14, v9, v8, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    invoke-static {v10, v1, v5, v14, v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdrawFit(Lru/stalker/soc/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_f

    :cond_f
    move/from16 v20, v2

    move/from16 v21, v3

    .line 892
    :goto_f
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 893
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v2

    const/4 v10, 0x2

    if-ne v2, v10, :cond_10

    iget v2, v11, Lru/stalker/soc/InvOverlay$Tile;->free:I

    iget v3, v11, Lru/stalker/soc/InvOverlay$Tile;->deal:I

    add-int/2addr v2, v3

    goto :goto_10

    :cond_10
    iget v2, v11, Lru/stalker/soc/InvOverlay$Tile;->free:I

    :goto_10
    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v5, 0x40800000    # 4.0f

    const/4 v6, 0x1

    if-gt v2, v6, :cond_11

    .line 894
    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v8}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v8

    if-ne v8, v6, :cond_13

    iget v8, v12, Lru/stalker/soc/InvOverlay$Item;->count:I

    if-le v8, v6, :cond_13

    .line 895
    :cond_11
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    const v8, -0xd1528

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 896
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v8, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 897
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 898
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v6}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v6

    const/4 v8, 0x1

    if-ne v6, v8, :cond_12

    iget v2, v12, Lru/stalker/soc/InvOverlay$Item;->count:I

    :cond_12
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "x"

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v6, v15, Landroid/graphics/RectF;->right:F

    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v8, v5}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v6, v8

    iget v8, v15, Landroid/graphics/RectF;->top:F

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v9, v10}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v8, v9

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_13
    if-eqz v13, :cond_14

    .line 901
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    const v6, -0xe5ebf6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 902
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v8, 0x41100000    # 9.0f

    invoke-static {v6, v8}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 903
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 904
    new-instance v2, Landroid/graphics/RectF;

    iget v6, v15, Landroid/graphics/RectF;->left:F

    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v9, 0x40400000    # 3.0f

    invoke-static {v8, v9}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v6, v8

    iget v8, v15, Landroid/graphics/RectF;->top:F

    iget-object v10, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v10, v9}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v10

    int-to-float v9, v10

    add-float/2addr v8, v9

    iget v9, v15, Landroid/graphics/RectF;->left:F

    iget-object v10, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v13, 0x41d00000    # 26.0f

    invoke-static {v10, v13}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v9, v10

    iget v10, v15, Landroid/graphics/RectF;->top:F

    iget-object v13, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v14, 0x41700000    # 15.0f

    invoke-static {v13, v14}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v13

    int-to-float v13, v13

    add-float/2addr v10, v13

    invoke-direct {v2, v6, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 905
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    const v8, -0x174dc6

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 906
    iget-object v6, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v6, v8}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v9, v8}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v8, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 907
    iget v6, v11, Lru/stalker/soc/InvOverlay$Tile;->deal:I

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "+"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v9, v10}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v2, v9

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v8, v2, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_11

    :cond_14
    const/high16 v10, 0x40400000    # 3.0f

    .line 909
    :goto_11
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v2

    const/4 v6, 0x0

    const/4 v8, 0x2

    if-ne v2, v8, :cond_15

    iget v2, v12, Lru/stalker/soc/InvOverlay$Item;->price:I

    if-lez v2, :cond_15

    .line 910
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    const v8, -0x174dc6

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 911
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    iget-object v8, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v8, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 912
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 913
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    iget-object v3, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v3, v8}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v9, v11}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v9

    int-to-float v9, v9

    const/high16 v13, -0x1000000

    invoke-virtual {v2, v3, v6, v9, v13}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 914
    iget v2, v12, Lru/stalker/soc/InvOverlay$Item;->price:I

    invoke-static {v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$smrub(I)Ljava/lang/String;

    move-result-object v2

    iget v3, v15, Landroid/graphics/RectF;->right:F

    iget-object v9, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v9, v5}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v3, v9

    iget v9, v15, Landroid/graphics/RectF;->bottom:F

    iget-object v13, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v13, v5}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v9, v5

    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v9, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 915
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->t:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_12

    :cond_15
    const/high16 v8, 0x40000000    # 2.0f

    const/high16 v11, 0x3f800000    # 1.0f

    .line 917
    :goto_12
    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_16

    iget v2, v12, Lru/stalker/soc/InvOverlay$Item;->cond:I

    if-ltz v2, :cond_16

    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    iget v3, v12, Lru/stalker/soc/InvOverlay$Item;->cond:I

    iget-object v5, v0, Lru/stalker/soc/InvOverlay$Shelf;->p:Landroid/graphics/Paint;

    invoke-static {v2, v1, v15, v3, v5}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdrawCond(Lru/stalker/soc/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    :cond_16
    const/16 v2, 0x71

    .line 919
    invoke-virtual {v12, v2}, Lru/stalker/soc/InvOverlay$Item;->has(C)Z

    move-result v2

    if-eqz v2, :cond_18

    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_17

    iget v2, v12, Lru/stalker/soc/InvOverlay$Item;->price:I

    if-lez v2, :cond_17

    iget-object v2, v0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v2

    int-to-float v6, v2

    :cond_17
    invoke-direct {v0, v1, v15, v6}, Lru/stalker/soc/InvOverlay$Shelf;->drawQuestMark(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    :cond_18
    add-int/lit8 v7, v7, 0x1

    move v9, v8

    move v5, v10

    move v8, v11

    move/from16 v2, v20

    move/from16 v3, v21

    const/high16 v10, 0x40a00000    # 5.0f

    goto/16 :goto_1

    :cond_19
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 846
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 848
    iget v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->maxColumns:I

    int-to-float v1, p1

    iget-object v2, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v3, 0x42580000    # 54.0f

    invoke-static {v2, v3}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    div-float v2, v1, v2

    float-to-int v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->columns:I

    int-to-float v0, v0

    div-float/2addr v1, v0

    .line 850
    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v2, p0, Lru/stalker/soc/InvOverlay$Shelf;->columns:I

    add-int/2addr v0, v2

    const/4 v3, 0x1

    sub-int/2addr v0, v3

    div-int/2addr v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v1

    const v1, 0x3f5c28f6    # 0.86f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 851
    iget-object v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v1

    add-int/2addr v0, v1

    .line 853
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    if-ne v1, v2, :cond_0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 854
    :cond_0
    invoke-virtual {p0, p1, v0}, Lru/stalker/soc/InvOverlay$Shelf;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 937
    invoke-direct {p0}, Lru/stalker/soc/InvOverlay$Shelf;->cell()F

    move-result v0

    const v1, 0x3f5c28f6    # 0.86f

    mul-float/2addr v1, v0

    .line 938
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    div-float/2addr v2, v1

    float-to-int v1, v2

    iget v2, p0, Lru/stalker/soc/InvOverlay$Shelf;->columns:I

    mul-int/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    div-float/2addr v2, v0

    float-to-int v0, v2

    add-int/2addr v1, v0

    .line 939
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eqz v0, :cond_7

    if-eq v0, v3, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    return v3

    .line 963
    :cond_0
    iget-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {p1}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgeth(Lru/stalker/soc/InvOverlay;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 964
    iput v2, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    .line 965
    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$Shelf;->invalidate()V

    return v3

    .line 947
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->downY:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v1, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->downX:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v0, v4}, Lru/stalker/soc/InvOverlay;->-$$Nest$mdp(Lru/stalker/soc/InvOverlay;F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3

    .line 948
    :cond_2
    iget-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {p1}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgeth(Lru/stalker/soc/InvOverlay;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 949
    iput v2, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    .line 950
    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$Shelf;->invalidate()V

    :cond_3
    return v3

    .line 954
    :cond_4
    iget-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {p1}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgeth(Lru/stalker/soc/InvOverlay;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 955
    iget p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    if-ltz p1, :cond_6

    if-ne p1, v1, :cond_6

    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_6

    .line 956
    iget-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    iget v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/soc/InvOverlay$Tile;

    .line 957
    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {v0}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgetmode(Lru/stalker/soc/InvOverlay;)I

    move-result v0

    if-ne v0, v3, :cond_5

    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    iget-object p1, p1, Lru/stalker/soc/InvOverlay$Tile;->item:Lru/stalker/soc/InvOverlay$Item;

    invoke-static {v0, p1}, Lru/stalker/soc/InvOverlay;->-$$Nest$mselect(Lru/stalker/soc/InvOverlay;Lru/stalker/soc/InvOverlay$Item;)V

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    iget-boolean v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->left:Z

    invoke-static {v0, p1, v1}, Lru/stalker/soc/InvOverlay;->-$$Nest$mtapTile(Lru/stalker/soc/InvOverlay;Lru/stalker/soc/InvOverlay$Tile;Z)V

    .line 959
    :cond_6
    :goto_0
    iput v2, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    .line 960
    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$Shelf;->invalidate()V

    return v3

    .line 941
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->downY:F

    if-ltz v1, :cond_8

    .line 942
    iget-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v1, p1, :cond_8

    goto :goto_1

    :cond_8
    move v1, v2

    :goto_1
    iput v1, p0, Lru/stalker/soc/InvOverlay$Shelf;->pressed:I

    if-ltz v1, :cond_9

    .line 943
    iget-object p1, p0, Lru/stalker/soc/InvOverlay$Shelf;->this$0:Lru/stalker/soc/InvOverlay;

    invoke-static {p1}, Lru/stalker/soc/InvOverlay;->-$$Nest$fgeth(Lru/stalker/soc/InvOverlay;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->longPress:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1a4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 944
    :cond_9
    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$Shelf;->invalidate()V

    return v3
.end method

.method set(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/soc/InvOverlay$Tile;",
            ">;)V"
        }
    .end annotation

    .line 837
    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 838
    iget-object v0, p0, Lru/stalker/soc/InvOverlay$Shelf;->tiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 839
    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$Shelf;->requestLayout()V

    .line 840
    invoke-virtual {p0}, Lru/stalker/soc/InvOverlay$Shelf;->invalidate()V

    return-void
.end method
