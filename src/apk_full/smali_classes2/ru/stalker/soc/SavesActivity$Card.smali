.class final Lru/stalker/soc/SavesActivity$Card;
.super Landroid/view/View;
.source "SavesActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/SavesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Card"
.end annotation


# instance fields
.field private final it:Lru/stalker/soc/SavesActivity$Item;

.field private final p:Landroid/graphics/Paint;

.field private final plate:Landroid/graphics/Bitmap;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/soc/SavesActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/SavesActivity;Landroid/content/Context;Lru/stalker/soc/SavesActivity$Item;)V
    .locals 1

    .line 647
    iput-object p1, p0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    .line 648
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 643
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    const p2, 0x7f010fc5

    .line 644
    invoke-static {p1, p2}, Lru/stalker/soc/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/soc/SavesActivity$Card;->plate:Landroid/graphics/Bitmap;

    .line 645
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    .line 649
    iput-object p3, p0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    .line 650
    new-instance p2, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p3}, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/SavesActivity$Card;Lru/stalker/soc/SavesActivity$Item;)V

    invoke-virtual {p0, p2}, Lru/stalker/soc/SavesActivity$Card;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 651
    new-instance p2, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p3}, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/SavesActivity$Card;Lru/stalker/soc/SavesActivity$Item;)V

    invoke-virtual {p0, p2}, Lru/stalker/soc/SavesActivity$Card;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 652
    invoke-static {p1}, Lru/stalker/soc/SavesActivity;->-$$Nest$fgetthumbs(Lru/stalker/soc/SavesActivity;)Ljava/util/Map;

    move-result-object p2

    iget-object v0, p3, Lru/stalker/soc/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    new-instance p2, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/SavesActivity$Card;)V

    invoke-static {p1, p3, p2}, Lru/stalker/soc/SavesActivity;->-$$Nest$mthumb(Lru/stalker/soc/SavesActivity;Lru/stalker/soc/SavesActivity$Item;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private ellipsize(Ljava/lang/String;F)Ljava/lang/String;
    .locals 2

    .line 726
    new-instance v0, Landroid/text/TextPaint;

    iget-object v1, p0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {p1, v0, p2, v1}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-soc-SavesActivity$Card(Lru/stalker/soc/SavesActivity$Item;Landroid/view/View;)V
    .locals 0

    .line 650
    iget-object p2, p0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {p2, p1}, Lru/stalker/soc/SavesActivity;->-$$Nest$mselect(Lru/stalker/soc/SavesActivity;Lru/stalker/soc/SavesActivity$Item;)V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-soc-SavesActivity$Card(Lru/stalker/soc/SavesActivity$Item;Landroid/view/View;)Z
    .locals 0

    .line 651
    iget-object p2, p0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {p2, p1}, Lru/stalker/soc/SavesActivity;->-$$Nest$mselect(Lru/stalker/soc/SavesActivity;Lru/stalker/soc/SavesActivity$Item;)V

    iget-object p1, p0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {p1}, Lru/stalker/soc/SavesActivity;->-$$Nest$mload(Lru/stalker/soc/SavesActivity;)V

    const/4 p1, 0x1

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 656
    invoke-virtual {v0}, Lru/stalker/soc/SavesActivity$Card;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/soc/SavesActivity$Card;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v4

    int-to-float v4, v4

    .line 657
    iget-object v5, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v5}, Lru/stalker/soc/SavesActivity;->-$$Nest$fgetselected(Lru/stalker/soc/SavesActivity;)Lru/stalker/soc/SavesActivity$Item;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    if-ne v5, v6, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 658
    :goto_0
    iget-object v6, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    const/16 v7, 0xff

    if-eqz v5, :cond_1

    move v8, v7

    goto :goto_1

    :cond_1
    const/16 v8, 0xd7

    :goto_1
    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 659
    iget-object v6, v0, Lru/stalker/soc/SavesActivity$Card;->plate:Landroid/graphics/Bitmap;

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v6, :cond_2

    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10, v8, v8, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v9, v10, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 660
    :cond_2
    iget-object v6, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v6, 0x40800000    # 4.0f

    const v7, -0xf4ab8

    if-eqz v5, :cond_3

    .line 662
    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 663
    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const v12, 0x3fcccccd    # 1.6f

    invoke-static {v11, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 664
    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 665
    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v11, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v11

    int-to-float v11, v11

    iget-object v13, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v13, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v13

    int-to-float v13, v13

    iget-object v14, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v14, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v14

    int-to-float v14, v14

    sub-float v14, v2, v14

    iget-object v15, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v15, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v12

    int-to-float v12, v12

    sub-float v12, v3, v12

    invoke-virtual {v10, v11, v13, v14, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 666
    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v11, v6}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v11

    int-to-float v11, v11

    iget-object v12, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v12, v6}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v12

    int-to-float v12, v12

    iget-object v13, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v11, v12, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 667
    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_3
    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v10, v4

    sub-float v10, v3, v10

    .line 670
    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v11, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v11

    int-to-float v11, v11

    .line 671
    iget-object v12, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    const/high16 v13, 0x41800000    # 16.0f

    mul-float v14, v10, v13

    const/high16 v15, 0x41100000    # 9.0f

    div-float/2addr v14, v15

    add-float/2addr v14, v11

    add-float/2addr v10, v4

    invoke-virtual {v12, v11, v4, v14, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 672
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v4}, Lru/stalker/soc/SavesActivity;->-$$Nest$fgetthumbs(Lru/stalker/soc/SavesActivity;)Ljava/util/Map;

    move-result-object v4

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    iget-object v10, v10, Lru/stalker/soc/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    if-eqz v4, :cond_4

    .line 674
    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9, v10, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 675
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/RadialGradient;

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v16

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v10

    const v11, 0x3f19999a    # 0.6f

    mul-float v17, v10, v11

    const/high16 v19, -0x80000000

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    invoke-direct/range {v14 .. v20}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 676
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v10}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 677
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_3

    .line 679
    :cond_4
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    const v10, -0xeaedf3

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 680
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v10}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 681
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    const v10, 0x55c9a25a

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 682
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 683
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v10, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 684
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v11, 0x41b00000    # 22.0f

    invoke-static {v10, v11}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 685
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    iget-object v4, v4, Lru/stalker/soc/SavesActivity$Item;->local:Lru/stalker/soc/CloudSaves$Local;

    if-nez v4, :cond_5

    const-string v4, "\u2601"

    goto :goto_2

    :cond_5
    const-string v4, "\u2622"

    :goto_2
    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    iget-object v12, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v14, 0x41000000    # 8.0f

    invoke-static {v12, v14}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v11, v12

    iget-object v12, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v10, v11, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 687
    :goto_3
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 688
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const v11, 0x3fb33333    # 1.4f

    invoke-static {v10, v11}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 689
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    if-eqz v5, :cond_6

    move v5, v7

    goto :goto_4

    :cond_6
    const v5, -0x3f365da6

    :goto_4
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 690
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 691
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 693
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v5, v10}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    sub-float v5, v2, v4

    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v11, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v5, v11

    .line 694
    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v14, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v11, v14}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 695
    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v14, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v11, v14}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 696
    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    iget-object v14, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v14, v13}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 697
    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    const v13, -0x121c3a

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 698
    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    iget-object v11, v11, Lru/stalker/soc/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-static {v11}, Lru/stalker/soc/CloudSaves;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11, v5}, Lru/stalker/soc/SavesActivity$Card;->ellipsize(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v11

    const v13, 0x3eb33333    # 0.35f

    mul-float/2addr v13, v3

    iget-object v14, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v4, v13, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 699
    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    iget-object v11, v11, Lru/stalker/soc/SavesActivity$Item;->info:Ljava/util/Map;

    const-string v13, "level_name"

    invoke-interface {v11, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_7

    .line 700
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_7

    iget-object v13, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    iget-object v13, v13, Lru/stalker/soc/SavesActivity$Item;->info:Ljava/util/Map;

    const-string v14, "level"

    invoke-interface {v13, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_7

    goto :goto_5

    :cond_7
    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    invoke-static {v11}, Lru/stalker/soc/SavesActivity;->-$$Nest$smkind(Lru/stalker/soc/SavesActivity$Item;)Ljava/lang/String;

    move-result-object v11

    sget-object v13, Lru/stalker/soc/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v11, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    .line 701
    :goto_5
    iget-object v13, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    iget-object v14, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v15, 0x41500000    # 13.0f

    invoke-static {v14, v15}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 702
    iget-object v13, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v13, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 703
    invoke-direct {v0, v11, v5}, Lru/stalker/soc/SavesActivity$Card;->ellipsize(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v7

    const v11, 0x3f15c28f    # 0.585f

    mul-float/2addr v11, v3

    iget-object v13, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v4, v11, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 704
    iget-object v7, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v11, Lru/stalker/soc/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 705
    iget-object v7, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    iget-object v11, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v11, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 706
    iget-object v7, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    const v11, -0x4c5772

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 707
    iget-object v7, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    invoke-virtual {v7}, Lru/stalker/soc/SavesActivity$Item;->at()J

    move-result-wide v13

    invoke-static {v13, v14}, Lru/stalker/soc/SavesActivity;->when(J)Ljava/lang/String;

    move-result-object v7

    const v11, 0x3f1eb852    # 0.62f

    mul-float/2addr v5, v11

    invoke-direct {v0, v7, v5}, Lru/stalker/soc/SavesActivity$Card;->ellipsize(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v5

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v7

    iget-object v7, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v3, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 709
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    iget-object v4, v4, Lru/stalker/soc/SavesActivity$Item;->local:Lru/stalker/soc/CloudSaves$Local;

    if-nez v4, :cond_8

    const-string v9, "\u041e\u0411\u041b\u0410\u041a\u041e"

    goto :goto_6

    :cond_8
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    iget-object v4, v4, Lru/stalker/soc/SavesActivity$Item;->remote:Lru/stalker/soc/CloudSaves$Remote;

    if-eqz v4, :cond_9

    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    invoke-virtual {v4}, Lru/stalker/soc/SavesActivity$Item;->synced()Z

    move-result v4

    if-eqz v4, :cond_9

    const-string v9, "\u2601 \u2713"

    :cond_9
    :goto_6
    if-eqz v9, :cond_c

    .line 711
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 712
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    iget-object v5, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v7, 0x41280000    # 10.5f

    invoke-static {v5, v7}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 713
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    const v5, 0x3df5c28f    # 0.12f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 714
    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    iget-object v5, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v5, v10}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    .line 715
    iget-object v5, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget-object v7, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v7, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v7

    int-to-float v7, v7

    sub-float v7, v2, v7

    sub-float/2addr v7, v4

    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v4, v10}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v3, v4

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v10, v12}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v2, v10

    iget-object v10, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {v10, v11}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v3, v10

    invoke-virtual {v5, v7, v4, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 716
    iget-object v2, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    iget-object v3, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    iget-object v3, v3, Lru/stalker/soc/SavesActivity$Item;->local:Lru/stalker/soc/CloudSaves$Local;

    if-nez v3, :cond_a

    const v3, -0x33d5b59a    # -4.4640664E7f

    goto :goto_7

    :cond_a
    const v3, -0x33d1b5d6    # -4.5689E7f

    :goto_7
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 717
    iget-object v2, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v3, v11}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v4, v11}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 718
    iget-object v2, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    iget-object v3, v0, Lru/stalker/soc/SavesActivity$Card;->it:Lru/stalker/soc/SavesActivity$Item;

    iget-object v3, v3, Lru/stalker/soc/SavesActivity$Item;->local:Lru/stalker/soc/CloudSaves$Local;

    if-nez v3, :cond_b

    const v3, -0x401d01

    goto :goto_8

    :cond_b
    const v3, -0x32103e

    :goto_8
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 719
    iget-object v2, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 720
    iget-object v2, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, v0, Lru/stalker/soc/SavesActivity$Card;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-static {v4, v6}, Lru/stalker/soc/SavesActivity;->-$$Nest$mpx(Lru/stalker/soc/SavesActivity;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 721
    iget-object v1, v0, Lru/stalker/soc/SavesActivity$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    :cond_c
    return-void
.end method
