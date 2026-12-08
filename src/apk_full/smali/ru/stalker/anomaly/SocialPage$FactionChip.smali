.class final Lru/stalker/anomaly/SocialPage$FactionChip;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "FactionChip"
.end annotation


# instance fields
.field final idx:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field sel:Z

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;I)V
    .locals 1

    .line 10288
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    .line 10289
    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 10284
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    .line 10285
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->tp:Landroid/text/TextPaint;

    .line 10286
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->r:Landroid/graphics/RectF;

    .line 10290
    iput p2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->idx:I

    .line 10291
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/SocialPage$FactionChip;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 10295
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$FactionChip;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$FactionChip;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 10296
    sget-object v1, Lru/stalker/anomaly/SocialArt;->FACTION_COLORS:[I

    iget v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->idx:I

    aget v9, v1, v2

    .line 10297
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v6, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v4, v6

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v0, v3

    invoke-virtual {v1, v2, v5, v6, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 10298
    iget-object v10, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->sel:Z

    const/4 v11, 0x0

    if-eqz v1, :cond_0

    new-instance v1, Landroid/graphics/LinearGradient;

    const v2, 0xffffff

    and-int/2addr v2, v9

    const/high16 v3, 0x50000000

    or-int v6, v2, v3

    const/high16 v7, 0x10000000

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    goto :goto_0

    :cond_0
    move-object v1, v11

    :goto_0
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 10299
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x59000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 10300
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 10301
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 10302
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 10303
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    iget-boolean v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->sel:Z

    if-eqz v5, :cond_1

    const v5, 0x3fb33333    # 1.4f

    goto :goto_1

    :cond_1
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v2, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 10304
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    iget-boolean v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->sel:Z

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const v9, 0x14ffffff

    :goto_2
    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 10305
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 10306
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 10307
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v0, v1

    .line 10308
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v7, v8}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v9, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v9, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v1

    iget-object v9, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v9, v8}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v8, v1

    invoke-virtual {v2, v5, v7, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 10309
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 10310
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    iget-boolean v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->sel:Z

    const/16 v6, 0xff

    if-eqz v5, :cond_3

    move v5, v6

    goto :goto_3

    :cond_3
    const/16 v5, 0xaa

    :goto_3
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 10311
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object v2

    sget-object v5, Lru/stalker/anomaly/SocialArt;->FACTIONS:[Ljava/lang/String;

    iget v7, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->idx:I

    aget-object v5, v5, v7

    invoke-static {v2, v5}, Lru/stalker/anomaly/SocialArt;->patch(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->r:Landroid/graphics/RectF;

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    invoke-static {p1, v2, v5, v7}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 10312
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 10313
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->tp:Landroid/text/TextPaint;

    sget-object v5, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 10314
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->tp:Landroid/text/TextPaint;

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 10315
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->tp:Landroid/text/TextPaint;

    const v5, 0x3d4ccccd    # 0.05f

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 10316
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->tp:Landroid/text/TextPaint;

    iget-boolean v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->sel:Z

    if-eqz v5, :cond_4

    const v5, -0x1c2c14

    goto :goto_4

    :cond_4
    const v5, -0x73798c

    :goto_4
    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 10317
    sget-object v2, Lru/stalker/anomaly/SocialArt;->FACTION_NAMES:[Ljava/lang/String;

    iget v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->idx:I

    aget-object v2, v2, v5

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->tp:Landroid/text/TextPaint;

    sub-float/2addr v4, v1

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v7, v8}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v4, v7

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v5, v4, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v4, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v1, v4

    div-float/2addr v0, v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->tp:Landroid/text/TextPaint;

    .line 10318
    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v3

    sub-float/2addr v0, v4

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$FactionChip;->tp:Landroid/text/TextPaint;

    .line 10317
    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
