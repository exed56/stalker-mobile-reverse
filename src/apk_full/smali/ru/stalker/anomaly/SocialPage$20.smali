.class Lru/stalker/anomaly/SocialPage$20;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->placeDot(III)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field final tp:Landroid/text/TextPaint;

.field final synthetic val$clanCol:I

.field final synthetic val$gameCol:I

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/content/Context;III)V
    .locals 0

    .line 5137
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$20;->this$0:Lru/stalker/anomaly/SocialPage;

    iput p3, p0, Lru/stalker/anomaly/SocialPage$20;->val$clanCol:I

    iput p4, p0, Lru/stalker/anomaly/SocialPage$20;->val$n:I

    iput p5, p0, Lru/stalker/anomaly/SocialPage$20;->val$gameCol:I

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 5138
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    .line 5139
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$20;->tp:Landroid/text/TextPaint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 5141
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$20;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$20;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    .line 5142
    iget v4, p0, Lru/stalker/anomaly/SocialPage$20;->val$clanCol:I

    if-eqz v4, :cond_0

    .line 5143
    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 5144
    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$20;->this$0:Lru/stalker/anomaly/SocialPage;

    const v7, 0x4019999a    # 2.4f

    invoke-static {v6, v7}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 5145
    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    iget v6, p0, Lru/stalker/anomaly/SocialPage$20;->val$clanCol:I

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 5146
    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->this$0:Lru/stalker/anomaly/SocialPage;

    const v6, 0x400ccccd    # 2.2f

    invoke-static {v4, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v3

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 5147
    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 5149
    :cond_0
    iget v4, p0, Lru/stalker/anomaly/SocialPage$20;->val$n:I

    if-lez v4, :cond_3

    .line 5150
    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    iget v5, p0, Lru/stalker/anomaly/SocialPage$20;->val$gameCol:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 5151
    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 5152
    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$20;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 5153
    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$20;->tp:Landroid/text/TextPaint;

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->this$0:Lru/stalker/anomaly/SocialPage;

    iget v5, p0, Lru/stalker/anomaly/SocialPage$20;->val$n:I

    const/16 v6, 0x63

    if-le v5, v6, :cond_1

    const/high16 v5, 0x41200000    # 10.0f

    goto :goto_0

    :cond_1
    const/high16 v5, 0x41500000    # 13.0f

    :goto_0
    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 5154
    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$20;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 5155
    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$20;->tp:Landroid/text/TextPaint;

    const v4, -0xf4f4f7

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 5156
    iget v3, p0, Lru/stalker/anomaly/SocialPage$20;->val$n:I

    if-le v3, v6, :cond_2

    const-string v3, "99+"

    goto :goto_1

    :cond_2
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$20;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$20;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v1

    sub-float/2addr v2, v4

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$20;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v3, v0, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    .line 5158
    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    const v4, -0xe5e6eb

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 5159
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 5160
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$20;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    .line 5161
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v3, 0x42340000    # 45.0f

    .line 5162
    invoke-virtual {p1, v3, v0, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 5163
    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    iget v4, p0, Lru/stalker/anomaly/SocialPage$20;->val$clanCol:I

    if-eqz v4, :cond_4

    goto :goto_2

    :cond_4
    const v4, -0x3f0f76cc

    :goto_2
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v6, v0, v1

    sub-float v7, v2, v1

    add-float v8, v0, v1

    add-float v9, v2, v1

    .line 5164
    iget-object v10, p0, Lru/stalker/anomaly/SocialPage$20;->p:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 5165
    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
