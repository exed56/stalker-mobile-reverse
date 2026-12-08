.class final Lru/stalker/anomaly/ShopHome$CatTile;
.super Landroid/view/View;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CatTile"
.end annotation


# instance fields
.field final count:I

.field private final cp:Landroid/text/TextPaint;

.field final icon:Landroid/graphics/Bitmap;

.field final name:Ljava/lang/String;

.field private final np:Landroid/text/TextPaint;

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;

.field tint:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 4

    .line 897
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    .line 898
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v0, -0xe1906

    .line 894
    iput v0, p0, Lru/stalker/anomaly/ShopHome$CatTile;->tint:I

    .line 895
    new-instance v1, Landroid/text/TextPaint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/ShopHome$CatTile;->np:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/ShopHome$CatTile;->cp:Landroid/text/TextPaint;

    .line 899
    invoke-static {p2, p3}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->icon:Landroid/graphics/Bitmap;

    .line 900
    iput-object p4, p0, Lru/stalker/anomaly/ShopHome$CatTile;->name:Ljava/lang/String;

    .line 901
    iput p5, p0, Lru/stalker/anomaly/ShopHome$CatTile;->count:I

    .line 902
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ShopHome$CatTile;->setClickable(Z)V

    .line 903
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41600000    # 14.0f

    .line 904
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 905
    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 906
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 907
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41300000    # 11.0f

    .line 908
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0x5a684e

    .line 909
    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 910
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 919
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopHome;)V

    .line 920
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$CatTile;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$CatTile;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 921
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 922
    sget-object v4, Lru/stalker/anomaly/ShopHome;->TAB:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v5

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/RectF;

    move-result-object v7

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v3, 0x41100000    # 9.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v8, v2

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v9

    move-object v6, p1

    invoke-virtual/range {v4 .. v9}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    const p1, 0x3ed70a3d    # 0.42f

    mul-float/2addr p1, v1

    .line 924
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->icon:Landroid/graphics/Bitmap;

    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v4, 0x40000000    # 2.0f

    if-eqz v2, :cond_0

    new-instance v5, Landroid/graphics/RectF;

    div-float v7, v0, v4

    div-float v8, p1, v4

    sub-float v9, v7, v8

    iget-object v10, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v10, v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v7, v8

    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v8, v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v8, p1

    invoke-direct {v5, v9, v10, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget p1, p0, Lru/stalker/anomaly/ShopHome$CatTile;->tint:I

    iget-object v7, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v7

    invoke-static {v6, v2, v5, p1, v7}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 925
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$CatTile;->name:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    div-float/2addr v0, v4

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v1, v2

    iget-object v4, p0, Lru/stalker/anomaly/ShopHome$CatTile;->np:Landroid/text/TextPaint;

    invoke-virtual {v6, p1, v0, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 926
    iget p1, p0, Lru/stalker/anomaly/ShopHome$CatTile;->count:I

    int-to-long v4, p1

    const-string v2, "\u0442\u043e\u0432\u0430\u0440\u0430"

    const-string v7, "\u0442\u043e\u0432\u0430\u0440\u043e\u0432"

    const-string v8, "\u0442\u043e\u0432\u0430\u0440"

    invoke-static {v4, v5, v8, v2, v7}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$CatTile;->cp:Landroid/text/TextPaint;

    invoke-virtual {v6, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public setPressed(Z)V
    .locals 4

    .line 914
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 915
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$CatTile;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f75c28f    # 0.96f

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_2

    const-wide/16 v1, 0x46

    goto :goto_2

    :cond_2
    const-wide/16 v1, 0xa0

    :goto_2
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method
