.class Lru/stalker/anomaly/SocialPage$13;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->renderSeason()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field final tp:Landroid/text/TextPaint;

.field final synthetic val$cur:Z

.field final synthetic val$done:Z

.field final synthetic val$nl:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/content/Context;ZZI)V
    .locals 0

    .line 2696
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$13;->this$0:Lru/stalker/anomaly/SocialPage;

    iput-boolean p3, p0, Lru/stalker/anomaly/SocialPage$13;->val$done:Z

    iput-boolean p4, p0, Lru/stalker/anomaly/SocialPage$13;->val$cur:Z

    iput p5, p0, Lru/stalker/anomaly/SocialPage$13;->val$nl:I

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2697
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    .line 2698
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$13;->tp:Landroid/text/TextPaint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    .line 2700
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialPage$13;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialPage$13;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v7, 0x40000000    # 2.0f

    div-float v10, v1, v7

    .line 2701
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    iget-boolean v2, v0, Lru/stalker/anomaly/SocialPage$13;->val$done:Z

    const v15, -0x1776c4

    if-eqz v2, :cond_0

    move v2, v15

    goto :goto_0

    :cond_0
    const v2, 0x55e8dcc0

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2702
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$13;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-static {v1, v8}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v3, v10, v1

    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$13;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v8}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    add-float v5, v10, v1

    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2703
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$13;->this$0:Lru/stalker/anomaly/SocialPage;

    iget-boolean v3, v0, Lru/stalker/anomaly/SocialPage$13;->val$cur:Z

    if-eqz v3, :cond_1

    const/high16 v3, 0x41500000    # 13.0f

    goto :goto_1

    :cond_1
    const/high16 v3, 0x41300000    # 11.0f

    :goto_1
    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    .line 2704
    iget-boolean v3, v0, Lru/stalker/anomaly/SocialPage$13;->val$cur:Z

    if-eqz v3, :cond_2

    .line 2705
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    move v5, v8

    new-instance v8, Landroid/graphics/RadialGradient;

    div-float v9, v4, v7

    mul-float v11, v2, v7

    const v13, 0xe8893c

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v12, -0x771776c4

    invoke-direct/range {v8 .. v14}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2706
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v11, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2707
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2

    :cond_2
    move v5, v8

    .line 2709
    :goto_2
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    iget-boolean v6, v0, Lru/stalker/anomaly/SocialPage$13;->val$done:Z

    if-eqz v6, :cond_3

    goto :goto_3

    :cond_3
    const v15, -0xe4e5ea

    :goto_3
    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setColor(I)V

    div-float/2addr v4, v7

    .line 2710
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v10, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2711
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2712
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$13;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v6, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2713
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    iget-boolean v5, v0, Lru/stalker/anomaly/SocialPage$13;->val$done:Z

    if-nez v5, :cond_5

    iget-boolean v5, v0, Lru/stalker/anomaly/SocialPage$13;->val$cur:Z

    if-eqz v5, :cond_4

    goto :goto_4

    :cond_4
    const v5, 0x66e8dcc0

    goto :goto_5

    :cond_5
    :goto_4
    const v5, -0x54981

    :goto_5
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 2714
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v10, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2715
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$13;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2716
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$13;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2717
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$13;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2718
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$13;->tp:Landroid/text/TextPaint;

    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x41280000    # 10.5f

    invoke-static {v3, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2719
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$13;->tp:Landroid/text/TextPaint;

    iget-boolean v3, v0, Lru/stalker/anomaly/SocialPage$13;->val$done:Z

    if-eqz v3, :cond_6

    const v3, -0xeaf9e6

    goto :goto_6

    :cond_6
    const v3, -0x1c2c14

    :goto_6
    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2720
    iget v2, v0, Lru/stalker/anomaly/SocialPage$13;->val$nl:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v3, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v10, v3

    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$13;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v4, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
