.class final Lru/stalker/anomaly/ShopHome$MercStrip;
.super Landroid/view/View;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MercStrip"
.end annotation


# instance fields
.field final art:Landroid/graphics/Bitmap;

.field private final sp2:Landroid/text/TextPaint;

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;)V
    .locals 6

    .line 990
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    .line 991
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 987
    invoke-static {p1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object p2

    const-string v0, "merc_banner"

    invoke-static {p2, v0}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->art:Landroid/graphics/Bitmap;

    .line 988
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->tp:Landroid/text/TextPaint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->sp2:Landroid/text/TextPaint;

    .line 992
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ShopHome$MercStrip;->setClickable(Z)V

    .line 993
    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v0, 0x41c00000    # 24.0f

    .line 994
    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    const v0, 0x3da3d70a    # 0.08f

    .line 995
    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const v0, -0xe1906

    .line 996
    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v0, 0x40800000    # 4.0f

    .line 997
    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p1, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    const/high16 v5, -0x1000000

    invoke-virtual {p2, v0, v4, v3, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 998
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41500000    # 13.0f

    .line 999
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x27321a

    .line 1000
    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 1001
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p1, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, p2, v4, p1, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    move-object v0, p1

    .line 1010
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopHome;)V

    .line 1011
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$MercStrip;->getWidth()I

    move-result v1

    int-to-float v6, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$MercStrip;->getHeight()I

    move-result v1

    int-to-float v10, v1

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v11, v1

    .line 1012
    new-instance v12, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v12, v1, v1, v6, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1013
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BANNER:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v11, v3}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v1

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    .line 1014
    new-instance v2, Landroid/graphics/RectF;

    sub-float v3, v6, v1

    sub-float v4, v10, v1

    invoke-direct {v2, v1, v1, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1015
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1016
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 1017
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->art:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v5

    const v3, 0x3f19999a    # 0.6f

    const v4, 0x3eb33333    # 0.35f

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_0
    move-object v1, v2

    .line 1018
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v13

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, -0x7feff3ec

    const v4, 0x100c14

    const v5, -0x1feff3ec

    filled-new-array {v5, v3, v4}, [I

    move-result-object v7

    const/4 v3, 0x3

    new-array v8, v3, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v6

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1020
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1021
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1022
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1023
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1024
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1025
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    const v3, -0x1aacc3

    const v5, 0x3f4ccccd    # 0.8f

    invoke-static {v3, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1026
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1027
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1028
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->tp:Landroid/text/TextPaint;

    const/16 v2, -0x1d28

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1029
    const-string v1, "\u041d\u0410\u0401\u041c\u041d\u0418\u041a\u0418"

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v10, v4

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v10, v4

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1030
    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0437\u0430 \u0436\u0435\u0442\u043e\u043d\u044b: \u0438\u0434\u0443\u0442 \u0437\u0430 \u0432\u0430\u043c\u0438 \u0438 \u0431\u044c\u044e\u0442 \u0432\u0430\u0448\u0438\u0445 \u0432\u0440\u0430\u0433\u043e\u0432 \u203a"

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v10, v3

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->sp2:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v2, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1031
    sget-object v0, Lru/stalker/anomaly/ShopHome;->BANNER:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$MercStrip;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v5

    move-object v2, p1

    move v4, v11

    move-object v3, v12

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f4ccccd    # 0.8f
    .end array-data
.end method

.method public setPressed(Z)V
    .locals 4

    .line 1005
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 1006
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$MercStrip;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f7c28f6    # 0.985f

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
