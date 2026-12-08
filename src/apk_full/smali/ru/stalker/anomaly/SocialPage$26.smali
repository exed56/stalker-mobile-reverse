.class Lru/stalker/anomaly/SocialPage$26;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->warCard(Lorg/json/JSONObject;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final pp:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field private final tpp:Landroid/text/TextPaint;

.field final synthetic val$ca:I

.field final synthetic val$cb:I

.field final synthetic val$k:F


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/content/Context;IIF)V
    .locals 0

    .line 9193
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    iput p3, p0, Lru/stalker/anomaly/SocialPage$26;->val$cb:I

    iput p4, p0, Lru/stalker/anomaly/SocialPage$26;->val$ca:I

    iput p5, p0, Lru/stalker/anomaly/SocialPage$26;->val$k:F

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 9194
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->pp:Landroid/graphics/Paint;

    .line 9195
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 9197
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$26;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$26;->getHeight()I

    move-result v0

    int-to-float v9, v0

    .line 9198
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->pp:Landroid/graphics/Paint;

    iget v1, p0, Lru/stalker/anomaly/SocialPage$26;->val$cb:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 9199
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v13, 0x40400000    # 3.0f

    invoke-static {v0, v13}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v6, v0

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, v13}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v7, v0

    iget-object v8, p0, Lru/stalker/anomaly/SocialPage$26;->pp:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move v5, v9

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move-object v5, v1

    .line 9200
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->pp:Landroid/graphics/Paint;

    iget v0, p0, Lru/stalker/anomaly/SocialPage$26;->val$ca:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 9201
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lru/stalker/anomaly/SocialPage$26;->val$k:F

    mul-float/2addr v0, v4

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1, v13}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p1

    int-to-float v10, p1

    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1, v13}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p1

    int-to-float v11, p1

    iget-object v12, p0, Lru/stalker/anomaly/SocialPage$26;->pp:Landroid/graphics/Paint;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 9202
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->pp:Landroid/graphics/Paint;

    const/high16 v0, -0x1a000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 9203
    iget p1, p0, Lru/stalker/anomaly/SocialPage$26;->val$k:F

    mul-float/2addr p1, v4

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v0, v0

    sub-float v6, p1, v0

    iget p1, p0, Lru/stalker/anomaly/SocialPage$26;->val$k:F

    mul-float/2addr p1, v4

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v0, v0

    add-float v8, p1, v0

    iget-object v10, p0, Lru/stalker/anomaly/SocialPage$26;->pp:Landroid/graphics/Paint;

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 9204
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    sget-object v0, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 9205
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v1, 0x41280000    # 10.5f

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 9206
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 9207
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, v13}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    const/high16 v2, -0x1000000

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v9, p1

    .line 9208
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->descent()F

    move-result v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->ascent()F

    move-result v1

    add-float/2addr v0, v1

    div-float/2addr v0, p1

    sub-float/2addr v9, v0

    .line 9209
    iget p1, p0, Lru/stalker/anomaly/SocialPage$26;->val$k:F

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " %"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    invoke-virtual {v5, v1, v2, v9, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 9210
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 9211
    iget v2, p0, Lru/stalker/anomaly/SocialPage$26;->val$k:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v4, v0

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$26;->tpp:Landroid/text/TextPaint;

    invoke-virtual {v5, p1, v4, v9, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
