.class final Lru/stalker/anomaly/ShopHome$BigKit;
.super Landroid/view/View;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BigKit"
.end annotation


# instance fields
.field final art:Landroid/graphics/Bitmap;

.field private final bp:Landroid/text/TextPaint;

.field private descLayout:Landroid/text/StaticLayout;

.field private descW:I

.field private final dp2:Landroid/text/TextPaint;

.field private final np:Landroid/text/TextPaint;

.field final o:Lru/stalker/anomaly/ShopHome$Offer;

.field private final pp:Landroid/text/TextPaint;

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Offer;)V
    .locals 9

    .line 1106
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    .line 1107
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1101
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome$BigKit;->tp:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/ShopHome$BigKit;->dp2:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/ShopHome$BigKit;->pp:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/ShopHome$BigKit;->np:Landroid/text/TextPaint;

    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/ShopHome$BigKit;->bp:Landroid/text/TextPaint;

    const/4 v6, -0x1

    .line 1104
    iput v6, p0, Lru/stalker/anomaly/ShopHome$BigKit;->descW:I

    .line 1108
    iput-object p3, p0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    .line 1109
    iget-object p3, p3, Lru/stalker/anomaly/ShopHome$Offer;->art:Ljava/lang/String;

    invoke-static {p2, p3}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$BigKit;->art:Landroid/graphics/Bitmap;

    .line 1110
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ShopHome$BigKit;->setClickable(Z)V

    .line 1111
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41b00000    # 22.0f

    .line 1112
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p3

    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    const p3, 0x3d23d70a    # 0.04f

    .line 1113
    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const p3, -0xe1906

    .line 1114
    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v1, 0x40400000    # 3.0f

    .line 1115
    invoke-static {p1, v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {p1, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v0, v1, v8, v6, v7}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1116
    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v0, 0x41480000    # 12.5f

    .line 1117
    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result v0

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    const v0, -0x3d4931

    .line 1118
    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 1119
    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1120
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x84273

    .line 1121
    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1122
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41300000    # 11.0f

    .line 1123
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1124
    invoke-virtual {v4, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1125
    sget-object p2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1126
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41700000    # 15.0f

    .line 1127
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p1

    invoke-virtual {v5, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const/16 p1, -0xb1c

    .line 1128
    invoke-virtual {v5, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 1129
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    .line 1138
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopHome;)V

    .line 1139
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$BigKit;->getWidth()I

    move-result v1

    int-to-float v9, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$BigKit;->getHeight()I

    move-result v1

    int-to-float v10, v1

    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v1, v11}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v12, v1

    .line 1140
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BANNER:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    const/4 v7, 0x2

    invoke-virtual {v1, v2, v12, v7}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v1

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    .line 1141
    new-instance v8, Landroid/graphics/RectF;

    sub-float v2, v9, v1

    sub-float v4, v10, v1

    invoke-direct {v8, v1, v1, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1142
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    const v2, -0xff0f4ed

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1143
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v3, v8, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const v1, 0x3ed70a3d    # 0.42f

    mul-float v13, v9, v1

    .line 1145
    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    .line 1146
    invoke-virtual {v3, v8}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 1147
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->art:Landroid/graphics/Bitmap;

    const/high16 v14, 0x42700000    # 60.0f

    if-eqz v2, :cond_0

    new-instance v3, Landroid/graphics/RectF;

    iget v1, v8, Landroid/graphics/RectF;->left:F

    iget v4, v8, Landroid/graphics/RectF;->top:F

    iget v5, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v13

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    iget v6, v8, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v3, v1, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    const v4, 0x3e8f5c29    # 0.28f

    const v5, 0x3ee66666    # 0.45f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1148
    :cond_0
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    new-instance v15, Landroid/graphics/LinearGradient;

    iget v2, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v13

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v16, v2, v3

    iget v2, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v13

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    add-float v18, v2, v3

    const v21, -0xf0f4ed

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v19, 0x0

    const v20, 0xf0b13

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1149
    iget v1, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v13

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v1, v2

    iget v3, v8, Landroid/graphics/RectF;->top:F

    iget v1, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v13

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x42740000    # 61.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v1, v5

    iget v5, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    move v14, v4

    move v4, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v3, v1

    .line 1150
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1151
    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    .line 1152
    iget v1, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v13

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, v8, Landroid/graphics/RectF;->right:F

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v2, v5

    .line 1153
    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    iget-object v5, v5, Lru/stalker/anomaly/ShopHome$Offer;->name:Ljava/lang/String;

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v13}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v13, v8, Landroid/graphics/RectF;->top:F

    iget-object v15, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v15, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v15

    int-to-float v15, v15

    add-float/2addr v13, v15

    iget-object v15, v0, Lru/stalker/anomaly/ShopHome$BigKit;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, v5, v1, v13, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sub-float v5, v2, v1

    float-to-int v5, v5

    .line 1155
    iget-object v13, v0, Lru/stalker/anomaly/ShopHome$BigKit;->descLayout:Landroid/text/StaticLayout;

    if-eqz v13, :cond_1

    iget v13, v0, Lru/stalker/anomaly/ShopHome$BigKit;->descW:I

    if-eq v13, v5, :cond_2

    .line 1156
    :cond_1
    iput v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->descW:I

    .line 1157
    iget-object v13, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    iget-object v13, v13, Lru/stalker/anomaly/ShopHome$Offer;->desc:Ljava/lang/String;

    iget-object v15, v0, Lru/stalker/anomaly/ShopHome$BigKit;->dp2:Landroid/text/TextPaint;

    invoke-static {v13, v15, v5, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$smtextLayout(Ljava/lang/String;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->descLayout:Landroid/text/StaticLayout;

    .line 1159
    :cond_2
    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    .line 1160
    iget v5, v8, Landroid/graphics/RectF;->top:F

    iget-object v7, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v13, 0x42180000    # 38.0f

    invoke-static {v7, v13}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v5, v7

    invoke-virtual {v3, v1, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1161
    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->descLayout:Landroid/text/StaticLayout;

    invoke-virtual {v5, v3}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 1162
    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    .line 1165
    new-instance v13, Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->bp:Landroid/text/TextPaint;

    invoke-direct {v13, v5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    const v5, -0xebf4e4

    .line 1166
    invoke-virtual {v13, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1167
    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {v5, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result v5

    invoke-virtual {v13, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    const v5, 0x3da3d70a    # 0.08f

    .line 1168
    invoke-virtual {v13, v5}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1169
    const-string v15, "\u041a\u0423\u041f\u0418\u0422\u042c"

    invoke-virtual {v13, v15}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    iget-object v7, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {v7, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v5, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-static {v4, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    .line 1170
    new-instance v7, Landroid/graphics/RectF;

    sub-float v5, v2, v5

    iget v6, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v14, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v14, v11}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v14

    int-to-float v14, v14

    sub-float/2addr v6, v14

    sub-float/2addr v6, v4

    iget v4, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v14, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v14, v11}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v14

    int-to-float v14, v14

    sub-float/2addr v4, v14

    invoke-direct {v7, v5, v6, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1171
    iget v4, v8, Landroid/graphics/RectF;->top:F

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x42980000    # 76.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    iget v6, v7, Landroid/graphics/RectF;->top:F

    iget-object v14, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v14, v11}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v14

    int-to-float v14, v14

    sub-float/2addr v6, v14

    sub-float/2addr v6, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float/2addr v6, v5

    .line 1173
    iget-object v14, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    iget-object v14, v14, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14

    const/16 v20, 0x0

    move/from16 v22, v2

    move/from16 v23, v5

    move/from16 v5, v20

    move v11, v5

    move v2, v1

    :goto_0
    if-ge v11, v14, :cond_7

    move/from16 v24, v6

    add-int/lit8 v6, v14, -0x1

    if-ne v11, v6, :cond_3

    move-object/from16 v25, v7

    move/from16 v7, v20

    const/high16 v6, 0x41f00000    # 30.0f

    goto :goto_1

    .line 1176
    :cond_3
    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    move-object/from16 v25, v7

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    iget-object v7, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    move/from16 v26, v6

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-static {v7, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v7

    add-int v7, v26, v7

    :goto_1
    int-to-float v7, v7

    add-float v7, v24, v7

    add-float/2addr v7, v2

    cmpl-float v7, v7, v22

    if-lez v7, :cond_4

    goto/16 :goto_3

    .line 1178
    :cond_4
    iget-object v7, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopHome;)Lru/stalker/anomaly/ShopHome$Host;

    move-result-object v7

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    iget-object v6, v6, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v6, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v7, v6}, Lru/stalker/anomaly/ShopHome$Host;->item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v6

    .line 1179
    new-instance v7, Landroid/graphics/RectF;

    move/from16 v26, v12

    add-float v12, v2, v24

    move-object/from16 v27, v15

    add-float v15, v4, v23

    invoke-direct {v7, v2, v4, v12, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1180
    iget-object v12, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v12}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v12

    const/high16 v15, 0x50000000

    invoke-virtual {v12, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 1181
    iget-object v12, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v15, 0x40800000    # 4.0f

    invoke-static {v12, v15}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v12

    int-to-float v12, v12

    move/from16 v28, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2, v15}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v15, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v15}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v15

    invoke-virtual {v3, v7, v12, v2, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v2, 0x40400000    # 3.0f

    if-eqz v6, :cond_5

    .line 1182
    iget-object v12, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v12}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopHome;)Lru/stalker/anomaly/ShopHome$Host;

    move-result-object v12

    new-instance v15, Landroid/graphics/RectF;

    move/from16 v29, v4

    iget v4, v7, Landroid/graphics/RectF;->left:F

    move/from16 v30, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v4, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    add-float v4, v30, v4

    move/from16 v30, v9

    iget v9, v7, Landroid/graphics/RectF;->top:F

    move/from16 v31, v9

    iget-object v9, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v9, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v9

    int-to-float v9, v9

    add-float v9, v31, v9

    move/from16 v31, v10

    iget v10, v7, Landroid/graphics/RectF;->right:F

    move/from16 v32, v10

    iget-object v10, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v10, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v10

    int-to-float v10, v10

    sub-float v10, v32, v10

    move-object/from16 v32, v13

    iget v13, v7, Landroid/graphics/RectF;->bottom:F

    move/from16 v33, v13

    iget-object v13, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v13, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v13

    int-to-float v13, v13

    sub-float v13, v33, v13

    invoke-direct {v15, v4, v9, v10, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v12, v3, v6, v15}, Lru/stalker/anomaly/ShopHome$Host;->drawItem(Landroid/graphics/Canvas;Lru/stalker/anomaly/ShopPage$Item;Landroid/graphics/RectF;)V

    goto :goto_2

    :cond_5
    move/from16 v29, v4

    move/from16 v30, v9

    move/from16 v31, v10

    move-object/from16 v32, v13

    .line 1183
    :goto_2
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    iget-object v4, v4, Lru/stalker/anomaly/ShopHome$Offer;->itemN:Ljava/util/List;

    invoke-interface {v4, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_6

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    iget-object v4, v4, Lru/stalker/anomaly/ShopHome$Offer;->itemN:Ljava/util/List;

    invoke-interface {v4, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "\u00d7"

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v6, v7, Landroid/graphics/RectF;->right:F

    iget-object v9, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v9, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v6, v9

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    iget-object v9, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v9, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v7, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->np:Landroid/text/TextPaint;

    invoke-virtual {v3, v4, v6, v7, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1184
    :cond_6
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v2, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    add-float v6, v24, v2

    add-float v2, v28, v6

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v11, v11, 0x1

    move/from16 v6, v24

    move-object/from16 v7, v25

    move/from16 v12, v26

    move-object/from16 v15, v27

    move/from16 v4, v29

    move/from16 v9, v30

    move/from16 v10, v31

    move-object/from16 v13, v32

    goto/16 :goto_0

    :cond_7
    move-object/from16 v25, v7

    :goto_3
    move/from16 v28, v2

    move/from16 v29, v4

    move/from16 v30, v9

    move/from16 v31, v10

    move/from16 v26, v12

    move-object/from16 v32, v13

    move-object/from16 v27, v15

    const/high16 v9, 0x40000000    # 2.0f

    if-ge v5, v14, :cond_8

    .line 1188
    new-instance v2, Landroid/text/TextPaint;

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$BigKit;->np:Landroid/text/TextPaint;

    invoke-direct {v2, v4}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 1189
    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1190
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v4, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    const v4, -0x84273

    .line 1191
    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    sub-int/2addr v14, v5

    .line 1192
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "+"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v9}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float v5, v28, v5

    div-float v6, v23, v9

    add-float v6, v29, v6

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v7

    invoke-virtual {v2}, Landroid/text/TextPaint;->ascent()F

    move-result v10

    add-float/2addr v7, v10

    div-float/2addr v7, v9

    sub-float/2addr v6, v7

    invoke-virtual {v3, v4, v5, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1194
    :cond_8
    iget v2, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v7, v2, v4

    .line 1195
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    invoke-virtual {v2}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v2

    if-lez v2, :cond_9

    .line 1196
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    invoke-virtual {v2}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u2212"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1197
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->bp:Landroid/text/TextPaint;

    invoke-virtual {v2, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    move v5, v4

    .line 1198
    new-instance v4, Landroid/graphics/RectF;

    sub-float v5, v7, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v6, v10}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    add-float v11, v1, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2, v10}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v7

    invoke-direct {v4, v1, v5, v11, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1199
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BADGE:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 1200
    invoke-static {v8}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->bp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$BigKit;->bp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v9

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->bp:Landroid/text/TextPaint;

    invoke-virtual {v3, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1201
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$BigKit;->pp:Landroid/text/TextPaint;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    add-float v4, v11, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    iget v6, v2, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    iget v2, v2, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    const/4 v8, 0x0

    move v5, v7

    move v7, v2

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v8}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mdrawPrice(Lru/stalker/anomaly/ShopHome;Landroid/graphics/Canvas;Landroid/text/TextPaint;FFIIZ)V

    goto :goto_4

    :cond_9
    move v4, v1

    move v5, v7

    .line 1202
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$BigKit;->pp:Landroid/text/TextPaint;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->o:Lru/stalker/anomaly/ShopHome$Offer;

    iget v6, v2, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v8}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mdrawPrice(Lru/stalker/anomaly/ShopHome;Landroid/graphics/Canvas;Landroid/text/TextPaint;FFIIZ)V

    .line 1203
    :goto_4
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v5, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v3, p1

    move-object/from16 v4, v25

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 1204
    invoke-static/range {v27 .. v27}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {v25 .. v25}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual/range {v25 .. v25}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual/range {v32 .. v32}, Landroid/text/TextPaint;->descent()F

    move-result v5

    invoke-virtual/range {v32 .. v32}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v9

    sub-float/2addr v4, v5

    move-object/from16 v5, v32

    invoke-virtual {v3, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1205
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BANNER:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    new-instance v4, Landroid/graphics/RectF;

    const/4 v5, 0x0

    move/from16 v6, v30

    move/from16 v7, v31

    invoke-direct {v4, v5, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$BigKit;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    move/from16 v5, v26

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    return-void
.end method

.method public setPressed(Z)V
    .locals 4

    .line 1133
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 1134
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$BigKit;->animate()Landroid/view/ViewPropertyAnimator;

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
