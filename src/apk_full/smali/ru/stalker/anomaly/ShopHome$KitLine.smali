.class final Lru/stalker/anomaly/ShopHome$KitLine;
.super Landroid/view/View;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "KitLine"
.end annotation


# instance fields
.field private final cp:Landroid/text/TextPaint;

.field final it:Lru/stalker/anomaly/ShopPage$Item;

.field final n:I

.field private final np:Landroid/text/TextPaint;

.field final section:Ljava/lang/String;

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Lru/stalker/anomaly/ShopPage$Item;Ljava/lang/String;I)V
    .locals 2

    .line 1042
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    .line 1043
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1040
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$KitLine;->np:Landroid/text/TextPaint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/ShopHome$KitLine;->cp:Landroid/text/TextPaint;

    .line 1044
    iput-object p3, p0, Lru/stalker/anomaly/ShopHome$KitLine;->it:Lru/stalker/anomaly/ShopPage$Item;

    .line 1045
    iput-object p4, p0, Lru/stalker/anomaly/ShopHome$KitLine;->section:Ljava/lang/String;

    .line 1046
    iput p5, p0, Lru/stalker/anomaly/ShopHome$KitLine;->n:I

    .line 1047
    sget-object p3, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p3, 0x41600000    # 14.0f

    .line 1048
    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    const p3, -0xe1906

    .line 1049
    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1050
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41700000    # 15.0f

    .line 1051
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p1

    invoke-virtual {v1, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0x84273

    .line 1052
    invoke-virtual {v1, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 1053
    sget-object p1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 1057
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopHome;)V

    .line 1058
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$KitLine;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$KitLine;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 1059
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1060
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1061
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual {p1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1062
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v3, 0x42800000    # 64.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    .line 1063
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$KitLine;->it:Lru/stalker/anomaly/ShopPage$Item;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopHome;)Lru/stalker/anomaly/ShopHome$Host;

    move-result-object v3

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$KitLine;->it:Lru/stalker/anomaly/ShopPage$Item;

    new-instance v6, Landroid/graphics/RectF;

    iget-object v7, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v7, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v7, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v8, 0x40400000    # 3.0f

    invoke-static {v7, v8}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v9, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v9, v8}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v8

    int-to-float v8, v8

    sub-float v8, v1, v8

    invoke-direct {v6, v4, v7, v2, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v3, p1, v5, v6}, Lru/stalker/anomaly/ShopHome$Host;->drawItem(Landroid/graphics/Canvas;Lru/stalker/anomaly/ShopPage$Item;Landroid/graphics/RectF;)V

    .line 1064
    :cond_0
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$KitLine;->it:Lru/stalker/anomaly/ShopPage$Item;

    if-eqz v3, :cond_1

    iget-object v3, v3, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$KitLine;->section:Ljava/lang/String;

    .line 1065
    :goto_0
    iget v4, p0, Lru/stalker/anomaly/ShopHome$KitLine;->n:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u00d7"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1066
    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$KitLine;->cp:Landroid/text/TextPaint;

    invoke-virtual {v5, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    .line 1067
    iget-object v6, p0, Lru/stalker/anomaly/ShopHome$KitLine;->np:Landroid/text/TextPaint;

    sub-float v7, v0, v2

    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v8, v9}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v7, v8

    sub-float/2addr v7, v5

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v6, v7, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v2, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v1, v5

    iget-object v7, p0, Lru/stalker/anomaly/ShopHome$KitLine;->np:Landroid/text/TextPaint;

    .line 1068
    invoke-virtual {v7}, Landroid/text/TextPaint;->descent()F

    move-result v7

    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$KitLine;->np:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->ascent()F

    move-result v8

    add-float/2addr v7, v8

    div-float/2addr v7, v5

    sub-float v7, v1, v7

    iget-object v8, p0, Lru/stalker/anomaly/ShopHome$KitLine;->np:Landroid/text/TextPaint;

    .line 1067
    invoke-virtual {p1, v3, v2, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1069
    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$KitLine;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v0, v3

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$KitLine;->cp:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->descent()F

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/ShopHome$KitLine;->cp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->ascent()F

    move-result v4

    add-float/2addr v3, v4

    div-float/2addr v3, v5

    sub-float/2addr v1, v3

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$KitLine;->cp:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
