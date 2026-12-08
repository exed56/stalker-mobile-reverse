.class final Lru/stalker/anomaly/ShopHome$Header;
.super Landroid/view/View;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Header"
.end annotation


# instance fields
.field accent:I

.field final icon:Landroid/graphics/Bitmap;

.field final more:Z

.field private final mp:Landroid/text/TextPaint;

.field private final sp2:Landroid/text/TextPaint;

.field final sub:Ljava/lang/String;

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;

.field final title:Ljava/lang/String;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 5

    .line 939
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    .line 940
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v0, -0xe1906

    .line 935
    iput v0, p0, Lru/stalker/anomaly/ShopHome$Header;->accent:I

    .line 936
    new-instance v1, Landroid/text/TextPaint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/ShopHome$Header;->tp:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/ShopHome$Header;->sp2:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/ShopHome$Header;->mp:Landroid/text/TextPaint;

    .line 941
    invoke-static {p2, p3}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$Header;->icon:Landroid/graphics/Bitmap;

    .line 942
    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p4, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$Header;->title:Ljava/lang/String;

    .line 943
    iput-object p5, p0, Lru/stalker/anomaly/ShopHome$Header;->sub:Ljava/lang/String;

    .line 944
    iput-boolean p6, p0, Lru/stalker/anomaly/ShopHome$Header;->more:Z

    .line 945
    invoke-virtual {p0, p6}, Lru/stalker/anomaly/ShopHome$Header;->setClickable(Z)V

    .line 946
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41880000    # 17.0f

    .line 947
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, 0x3df5c28f    # 0.12f

    .line 948
    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 949
    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 950
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p3

    int-to-float p3, p3

    const/high16 p4, -0x40000000    # -2.0f

    const/4 p5, 0x0

    invoke-virtual {v1, p2, p5, p3, p4}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 951
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41400000    # 12.0f

    .line 952
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x5a684e

    .line 953
    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 954
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41580000    # 13.5f

    .line 955
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0x84273

    .line 956
    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 957
    sget-object p1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 961
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopHome;)V

    .line 962
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Header;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Header;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 963
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Header;->icon:Landroid/graphics/Bitmap;

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const v5, 0x3f47ae14    # 0.78f

    mul-float/2addr v5, v0

    .line 965
    new-instance v6, Landroid/graphics/RectF;

    sub-float v7, v0, v5

    div-float/2addr v7, v2

    add-float v8, v0, v5

    div-float/2addr v8, v2

    invoke-direct {v6, v3, v7, v5, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v7, p0, Lru/stalker/anomaly/ShopHome$Header;->accent:I

    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v8}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v8

    invoke-static {p1, v1, v6, v7, v8}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 966
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v1, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v5, v1

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    div-float v1, v0, v2

    .line 968
    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v1, v6

    .line 969
    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$Header;->title:Ljava/lang/String;

    invoke-static {v6}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lru/stalker/anomaly/ShopHome$Header;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v6, v5, v1, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 970
    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$Header;->tp:Landroid/text/TextPaint;

    iget-object v7, p0, Lru/stalker/anomaly/ShopHome$Header;->title:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    add-float/2addr v5, v6

    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    .line 971
    iget-boolean v6, p0, Lru/stalker/anomaly/ShopHome$Header;->more:Z

    const-string v7, "\u0412\u0441\u0435 \u203a"

    if-eqz v6, :cond_1

    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$Header;->mp:Landroid/text/TextPaint;

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    sub-float v6, v4, v6

    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v8, v9}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v6, v8

    goto :goto_1

    :cond_1
    move v6, v4

    .line 972
    :goto_1
    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$Header;->sub:Ljava/lang/String;

    if-eqz v8, :cond_2

    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v9, 0x42200000    # 40.0f

    invoke-static {v8, v9}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v8

    int-to-float v8, v8

    sub-float v8, v6, v8

    cmpg-float v8, v5, v8

    if-gez v8, :cond_2

    .line 973
    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$Header;->sub:Ljava/lang/String;

    iget-object v9, p0, Lru/stalker/anomaly/ShopHome$Header;->sp2:Landroid/text/TextPaint;

    sub-float/2addr v6, v5

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v8, v9, v6, v10}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$Header;->sp2:Landroid/text/TextPaint;

    invoke-virtual {p1, v6, v5, v1, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 974
    :cond_2
    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$Header;->mp:Landroid/text/TextPaint;

    iget v6, p0, Lru/stalker/anomaly/ShopHome$Header;->accent:I

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 975
    iget-boolean v5, p0, Lru/stalker/anomaly/ShopHome$Header;->more:Z

    if-eqz v5, :cond_3

    invoke-static {v7}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v4, v2

    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$Header;->mp:Landroid/text/TextPaint;

    invoke-virtual {p1, v5, v2, v1, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 976
    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v9

    new-instance v1, Landroid/graphics/LinearGradient;

    iget v2, p0, Lru/stalker/anomaly/ShopHome$Header;->accent:I

    const v5, 0x3f59999a    # 0.85f

    invoke-static {v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v2

    iget v5, p0, Lru/stalker/anomaly/ShopHome$Header;->accent:I

    const/high16 v6, 0x3e800000    # 0.25f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    iget v6, p0, Lru/stalker/anomaly/ShopHome$Header;->accent:I

    .line 977
    invoke-static {v6, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    filled-new-array {v2, v5, v3}, [I

    move-result-object v6

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 976
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 978
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v3, v0, v1

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    const/4 v2, 0x0

    move-object v1, p1

    move v5, v0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 979
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$Header;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {p1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method public setPressed(Z)V
    .locals 0

    .line 982
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Header;->invalidate()V

    return-void
.end method
