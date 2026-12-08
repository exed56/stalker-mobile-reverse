.class final Lru/stalker/anomaly/ShopPage$CatTab;
.super Landroid/view/View;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CatTab"
.end annotation


# instance fields
.field final count:I

.field final icon:Landroid/graphics/Bitmap;

.field final idx:I

.field final label:Ljava/lang/String;

.field private final lp:Landroid/text/TextPaint;

.field private final np:Landroid/text/TextPaint;

.field private selT:F

.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;I)V
    .locals 3

    .line 3150
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    .line 3151
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3147
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopPage$CatTab;->lp:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/ShopPage$CatTab;->np:Landroid/text/TextPaint;

    .line 3152
    iput p3, p0, Lru/stalker/anomaly/ShopPage$CatTab;->idx:I

    .line 3153
    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p4, p3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$CatTab;->label:Ljava/lang/String;

    .line 3154
    iput p6, p0, Lru/stalker/anomaly/ShopPage$CatTab;->count:I

    .line 3155
    invoke-static {p2, p5}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$CatTab;->icon:Landroid/graphics/Bitmap;

    .line 3156
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ShopPage$CatTab;->setClickable(Z)V

    .line 3157
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41800000    # 16.0f

    .line 3158
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p2

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, 0x3d4ccccd    # 0.05f

    .line 3159
    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const/high16 p2, 0x40000000    # 2.0f

    .line 3160
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result p3

    int-to-float p3, p3

    const/high16 p4, -0x40000000    # -2.0f

    const/4 p5, 0x0

    invoke-virtual {v0, p2, p5, p3, p4}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 3161
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41300000    # 11.0f

    .line 3162
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0x717d67

    .line 3163
    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 3164
    sget-object p1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$setSel$0$ru-stalker-anomaly-ShopPage$CatTab(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 3172
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/ShopPage$CatTab;->selT:F

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$CatTab;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 3182
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopPage;)V

    .line 3183
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$CatTab;->getWidth()I

    move-result v0

    int-to-float v6, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$CatTab;->getHeight()I

    move-result v0

    int-to-float v7, v0

    .line 3184
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v0

    const/4 v8, 0x0

    invoke-virtual {v0, v8, v8, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3185
    sget-object v0, Lru/stalker/anomaly/ShopHome;->TAB:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v3

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v2, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v4, v2

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v5

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 3186
    iget v0, p0, Lru/stalker/anomaly/ShopPage$CatTab;->selT:F

    cmpl-float v0, v0, v8

    const/high16 v10, 0x437f0000    # 255.0f

    if-lez v0, :cond_0

    sget-object v0, Lru/stalker/anomaly/ShopHome;->TAB_SEL:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v1

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v8, v8, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v4, v2

    iget v2, p0, Lru/stalker/anomaly/ShopPage$CatTab;->selT:F

    mul-float/2addr v2, v10

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v5

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V

    :cond_0
    const v0, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, v7

    .line 3187
    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v1, v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v1

    int-to-float v1, v1

    .line 3188
    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$CatTab;->icon:Landroid/graphics/Bitmap;

    const/high16 v5, 0x40000000    # 2.0f

    if-eqz v4, :cond_1

    .line 3189
    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    const v8, 0x3ee66666    # 0.45f

    iget v9, p0, Lru/stalker/anomaly/ShopPage$CatTab;->selT:F

    mul-float/2addr v9, v8

    const v8, 0x3f0ccccd    # 0.55f

    add-float/2addr v9, v8

    mul-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 3190
    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$CatTab;->icon:Landroid/graphics/Bitmap;

    new-instance v8, Landroid/graphics/RectF;

    sub-float v9, v7, v0

    div-float/2addr v9, v5

    add-float v10, v1, v0

    add-float v11, v7, v0

    div-float/2addr v11, v5

    invoke-direct {v8, v1, v9, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v9, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v9

    invoke-static {p1, v4, v8, v9}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3191
    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    const/16 v8, 0xff

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 3193
    :cond_1
    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$CatTab;->lp:Landroid/text/TextPaint;

    const v8, -0xc2201

    iget v9, p0, Lru/stalker/anomaly/ShopPage$CatTab;->selT:F

    const v10, -0x56604b

    invoke-static {v10, v8, v9}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/text/TextPaint;->setColor(I)V

    div-float/2addr v7, v5

    .line 3194
    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$CatTab;->lp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v8, p0, Lru/stalker/anomaly/ShopPage$CatTab;->lp:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->ascent()F

    move-result v8

    add-float/2addr v4, v8

    div-float/2addr v4, v5

    sub-float/2addr v7, v4

    add-float/2addr v1, v0

    .line 3195
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v0, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v1, v0

    iget v0, p0, Lru/stalker/anomaly/ShopPage$CatTab;->count:I

    if-lez v0, :cond_2

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CatTab;->np:Landroid/text/TextPaint;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v0, v3

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0, v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v0

    int-to-float v0, v0

    .line 3196
    :goto_0
    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CatTab;->label:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$CatTab;->lp:Landroid/text/TextPaint;

    sub-float v5, v6, v1

    sub-float/2addr v5, v0

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v4, v5, v0}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CatTab;->lp:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v1, v7, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3197
    iget v0, p0, Lru/stalker/anomaly/ShopPage$CatTab;->count:I

    if-lez v0, :cond_3

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$CatTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {v1, v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v6, v1

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$CatTab;->np:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v6, v7, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_3
    return-void
.end method

.method public setPressed(Z)V
    .locals 4

    .line 3177
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 3178
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$CatTab;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f7851ec    # 0.97f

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

.method setSel(Z)V
    .locals 3

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 3169
    :goto_0
    iget v0, p0, Lru/stalker/anomaly/ShopPage$CatTab;->selT:F

    cmpl-float v1, v0, p1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x2

    .line 3170
    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0xb4

    .line 3171
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 3172
    new-instance v0, Lru/stalker/anomaly/ShopPage$CatTab$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/ShopPage$CatTab$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ShopPage$CatTab;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3173
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
