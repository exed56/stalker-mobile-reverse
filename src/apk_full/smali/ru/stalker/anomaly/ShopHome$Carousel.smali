.class final Lru/stalker/anomaly/ShopHome$Carousel;
.super Landroid/view/View;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Carousel"
.end annotation


# instance fields
.field private final bp:Landroid/text/TextPaint;

.field private downPos:F

.field private downX:F

.field private downY:F

.field private final dp2:Landroid/text/TextPaint;

.field private dragging:Z

.field private final kp:Landroid/text/TextPaint;

.field pos:F

.field private final pp:Landroid/text/TextPaint;

.field private settle:Landroid/animation/ValueAnimator;

.field final slides:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Slide;",
            ">;"
        }
    .end annotation
.end field

.field private final slop:I

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;

.field private final tick:Ljava/lang/Runnable;

.field private final tp:Landroid/text/TextPaint;

.field private final yp:Landroid/text/TextPaint;


# direct methods
.method static bridge synthetic -$$Nest$fgetdragging(Lru/stalker/anomaly/ShopHome$Carousel;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->dragging:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mgo(Lru/stalker/anomaly/ShopHome$Carousel;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ShopHome$Carousel;->go(I)V

    return-void
.end method

.method constructor <init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Slide;",
            ">;)V"
        }
    .end annotation

    .line 1275
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    .line 1276
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1262
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->kp:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/ShopHome$Carousel;->tp:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/ShopHome$Carousel;->dp2:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pp:Landroid/text/TextPaint;

    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/ShopHome$Carousel;->bp:Landroid/text/TextPaint;

    new-instance v6, Landroid/text/TextPaint;

    invoke-direct {v6, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v6, p0, Lru/stalker/anomaly/ShopHome$Carousel;->yp:Landroid/text/TextPaint;

    .line 1265
    new-instance v7, Lru/stalker/anomaly/ShopHome$Carousel$1;

    invoke-direct {v7, p0}, Lru/stalker/anomaly/ShopHome$Carousel$1;-><init>(Lru/stalker/anomaly/ShopHome$Carousel;)V

    iput-object v7, p0, Lru/stalker/anomaly/ShopHome$Carousel;->tick:Ljava/lang/Runnable;

    .line 1277
    iput-object p3, p0, Lru/stalker/anomaly/ShopHome$Carousel;->slides:Ljava/util/List;

    .line 1278
    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lru/stalker/anomaly/ShopHome$Carousel;->slop:I

    .line 1279
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41400000    # 12.0f

    .line 1280
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, 0x3e4ccccd    # 0.2f

    .line 1281
    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const p2, -0x1168b1

    .line 1282
    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1283
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41e00000    # 28.0f

    .line 1284
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, 0x3cf5c28f    # 0.03f

    .line 1285
    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const p2, -0xe1906

    .line 1286
    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 p2, 0x40a00000    # 5.0f

    .line 1287
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v0

    int-to-float v0, v0

    const/4 v7, 0x0

    const/high16 v8, -0x1000000

    invoke-virtual {v2, p2, v7, v0, v8}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1288
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41500000    # 13.0f

    .line 1289
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x29331c

    .line 1290
    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 1291
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v3, p2, v7, v0, v8}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1292
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41d00000    # 26.0f

    .line 1293
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x84273

    .line 1294
    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 p2, 0x40800000    # 4.0f

    .line 1295
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {v4, p2, v7, p3, v8}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1296
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41900000    # 18.0f

    .line 1297
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p2

    invoke-virtual {v5, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const/16 p2, -0xb1c

    .line 1298
    invoke-virtual {v5, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1299
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1300
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v6, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41880000    # 17.0f

    .line 1301
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F

    move-result p1

    invoke-virtual {v6, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, 0x3da3d70a    # 0.08f

    .line 1302
    invoke-virtual {v6, p1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const p1, -0xebf4e4

    .line 1303
    invoke-virtual {v6, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 1304
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1305
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ShopHome$Carousel;->setClickable(Z)V

    return-void
.end method

.method private drawSlide(Landroid/graphics/Canvas;Lru/stalker/anomaly/ShopHome$Slide;FF)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move-object/from16 v7, p2

    move/from16 v9, p3

    move/from16 v10, p4

    .line 1408
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v11, v1

    sget-object v1, Lru/stalker/anomaly/ShopHome;->BANNER:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    const/4 v8, 0x2

    invoke-virtual {v1, v2, v11, v8}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v1

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    .line 1409
    new-instance v2, Landroid/graphics/RectF;

    sub-float v4, v9, v1

    sub-float v5, v10, v1

    invoke-direct {v2, v1, v1, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1410
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    const v4, -0xf0f4ed

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1411
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1412
    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    .line 1413
    invoke-virtual {v3, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 1414
    iget-object v1, v7, Lru/stalker/anomaly/ShopHome$Slide;->art:Landroid/graphics/Bitmap;

    const v12, 0x3e99999a    # 0.3f

    if-eqz v1, :cond_1

    move-object v3, v2

    iget-object v2, v7, Lru/stalker/anomaly/ShopHome$Slide;->art:Landroid/graphics/Bitmap;

    iget-object v1, v7, Lru/stalker/anomaly/ShopHome$Slide;->offer:Lru/stalker/anomaly/ShopHome$Offer;

    if-nez v1, :cond_0

    const v1, 0x3f0ccccd    # 0.55f

    move v4, v1

    goto :goto_0

    :cond_0
    move v4, v12

    :goto_0
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    const v5, 0x3ed70a3d    # 0.42f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    move-object/from16 v21, v3

    move-object v3, v1

    move-object/from16 v1, v21

    goto :goto_1

    :cond_1
    move-object v1, v2

    .line 1415
    :goto_1
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v13, Landroid/graphics/LinearGradient;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    mul-float v5, v9, v12

    add-float v14, v4, v5

    iget v4, v1, Landroid/graphics/RectF;->right:F

    const v5, -0x4ff6f9f4

    const v6, -0x17f6f9f4

    const v12, 0x9060c

    filled-new-array {v12, v5, v6}, [I

    move-result-object v18

    const/4 v5, 0x3

    new-array v5, v5, [F

    fill-array-data v5, :array_0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/16 v17, 0x0

    move/from16 v16, v4

    move-object/from16 v19, v5

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1417
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1418
    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1419
    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    const v2, 0x3ee147ae    # 0.44f

    mul-float v12, v9, v2

    .line 1420
    iget v2, v1, Landroid/graphics/RectF;->right:F

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    .line 1421
    iget-object v13, v7, Lru/stalker/anomaly/ShopHome$Slide;->offer:Lru/stalker/anomaly/ShopHome$Offer;

    if-nez v13, :cond_2

    .line 1422
    const-string v4, "\u041e\u0422\u0420\u042f\u0414 \u0417\u0410 \u0416\u0415\u0422\u041e\u041d\u042b"

    goto :goto_2

    :cond_2
    invoke-virtual {v13}, Lru/stalker/anomaly/ShopHome$Offer;->label()Ljava/lang/String;

    move-result-object v4

    :goto_2
    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, v1, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-static {v6, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->kp:Landroid/text/TextPaint;

    invoke-virtual {v3, v4, v12, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-nez v13, :cond_3

    .line 1423
    const-string v4, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438"

    goto :goto_3

    :cond_3
    iget-object v4, v13, Lru/stalker/anomaly/ShopHome$Offer;->name:Ljava/lang/String;

    :goto_3
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 1424
    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->tp:Landroid/text/TextPaint;

    sub-float v6, v2, v12

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v5, v6, v15}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, v1, Landroid/graphics/RectF;->top:F

    iget-object v15, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v14, 0x42700000    # 60.0f

    invoke-static {v15, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v14

    int-to-float v14, v14

    add-float/2addr v5, v14

    iget-object v14, v0, Lru/stalker/anomaly/ShopHome$Carousel;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, v4, v12, v5, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-nez v13, :cond_4

    .line 1425
    const-string v4, "\u0411\u043e\u0439\u0446\u044b \u0438\u0434\u0443\u0442 \u0437\u0430 \u0432\u0430\u043c\u0438 \u043f\u043e \u0417\u043e\u043d\u0435, \u043f\u0440\u0438\u043a\u0440\u044b\u0432\u0430\u044e\u0442 \u0438 \u0431\u044c\u044e\u0442 \u0432\u0430\u0448\u0438\u0445 \u0432\u0440\u0430\u0433\u043e\u0432. \u0414\u043e \u0448\u0435\u0441\u0442\u0438 \u0432 \u043e\u0442\u0440\u044f\u0434\u0435."

    goto :goto_4

    :cond_4
    iget-object v4, v13, Lru/stalker/anomaly/ShopHome$Offer;->desc:Ljava/lang/String;

    :goto_4
    float-to-int v5, v6

    .line 1427
    iget-object v6, v7, Lru/stalker/anomaly/ShopHome$Slide;->desc:Landroid/text/StaticLayout;

    if-eqz v6, :cond_5

    iget v6, v7, Lru/stalker/anomaly/ShopHome$Slide;->descW:I

    if-eq v6, v5, :cond_6

    .line 1428
    :cond_5
    iput v5, v7, Lru/stalker/anomaly/ShopHome$Slide;->descW:I

    .line 1429
    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->dp2:Landroid/text/TextPaint;

    invoke-static {v4, v6, v5, v8}, Lru/stalker/anomaly/ShopHome;->-$$Nest$smtextLayout(Ljava/lang/String;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v4

    iput-object v4, v7, Lru/stalker/anomaly/ShopHome$Slide;->desc:Landroid/text/StaticLayout;

    .line 1431
    :cond_6
    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    .line 1432
    iget v4, v1, Landroid/graphics/RectF;->top:F

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x428c0000    # 70.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    invoke-virtual {v3, v12, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1433
    iget-object v4, v7, Lru/stalker/anomaly/ShopHome$Slide;->desc:Landroid/text/StaticLayout;

    invoke-virtual {v4, v3}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 1434
    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    .line 1435
    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v7, v1, v4

    if-nez v13, :cond_7

    .line 1436
    const-string v1, "\u041e\u0422\u041a\u0420\u042b\u0422\u042c"

    goto :goto_5

    :cond_7
    const-string v1, "\u041a\u0423\u041f\u0418\u0422\u042c"

    :goto_5
    move-object v8, v1

    .line 1437
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->yp:Landroid/text/TextPaint;

    invoke-virtual {v1, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x42380000    # 46.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v1, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    move v5, v4

    .line 1438
    new-instance v4, Landroid/graphics/RectF;

    sub-float v1, v2, v1

    sub-float v5, v7, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v14, 0x41000000    # 8.0f

    invoke-static {v6, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v7

    invoke-direct {v4, v1, v5, v2, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1439
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v5, v15}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 1440
    invoke-static {v8}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->yp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->descent()F

    move-result v6

    iget-object v8, v0, Lru/stalker/anomaly/ShopHome$Carousel;->yp:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->ascent()F

    move-result v8

    add-float/2addr v6, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v6, v8

    sub-float/2addr v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->yp:Landroid/text/TextPaint;

    invoke-virtual {v3, v1, v2, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-eqz v13, :cond_c

    .line 1443
    invoke-virtual {v13}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v2

    if-lez v2, :cond_8

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->bp:Landroid/text/TextPaint;

    const-string v5, "\u221299%"

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x42000000    # 32.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v2, v5

    goto :goto_6

    :cond_8
    const/4 v2, 0x0

    :goto_6
    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->pp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v5

    const v6, 0x3f570a3d    # 0.84f

    mul-float/2addr v5, v6

    add-float/2addr v2, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v2, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->pp:Landroid/text/TextPaint;

    iget v6, v13, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    move/from16 v17, v2

    int-to-long v1, v6

    .line 1444
    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    add-float v2, v17, v1

    iget v1, v13, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    iget v5, v13, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    if-le v1, v5, :cond_9

    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->pp:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getTextSize()F

    move-result v1

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v5

    const v5, 0x400ccccd    # 2.2f

    mul-float/2addr v1, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v1, v5

    goto :goto_7

    :cond_9
    const/4 v1, 0x0

    :goto_7
    add-float/2addr v2, v1

    add-float/2addr v2, v12

    .line 1445
    iget v1, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v15}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v1, v5

    cmpl-float v1, v2, v1

    const/high16 v14, 0x41400000    # 12.0f

    if-lez v1, :cond_a

    iget v1, v4, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v7, v1, v2

    .line 1446
    :cond_a
    invoke-virtual {v13}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v1

    if-lez v1, :cond_b

    .line 1447
    invoke-virtual {v13}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u2212"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 1448
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->bp:Landroid/text/TextPaint;

    invoke-virtual {v1, v15}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    add-float v17, v1, v2

    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v1, v1

    .line 1449
    new-instance v4, Landroid/graphics/RectF;

    sub-float v1, v7, v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v2, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    add-float v2, v12, v17

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v7

    invoke-direct {v4, v12, v1, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1450
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BADGE:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 1451
    invoke-static {v15}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->bp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopHome$Carousel;->bp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v8

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$Carousel;->bp:Landroid/text/TextPaint;

    invoke-virtual {v3, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1452
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v1, v14}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v1

    int-to-float v1, v1

    add-float v17, v17, v1

    add-float v12, v12, v17

    :cond_b
    move v4, v12

    .line 1454
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Carousel;->pp:Landroid/text/TextPaint;

    iget v6, v13, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    iget v2, v13, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    const/4 v8, 0x0

    move v5, v7

    move v7, v2

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v8}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mdrawPrice(Lru/stalker/anomaly/ShopHome;Landroid/graphics/Canvas;Landroid/text/TextPaint;FFIIZ)V

    .line 1456
    :cond_c
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BANNER:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object v2

    new-instance v4, Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-direct {v4, v3, v3, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v3, p1

    move v5, v11

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private go(I)V
    .locals 3

    .line 1326
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->settle:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1327
    :cond_0
    iget v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    int-to-float p1, p1

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->settle:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x1a4

    .line 1328
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1329
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->settle:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1330
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->settle:Landroid/animation/ValueAnimator;

    new-instance v0, Lru/stalker/anomaly/ShopHome$Carousel$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/ShopHome$Carousel$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ShopHome$Carousel;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1331
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->settle:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private index(I)I
    .locals 1

    .line 1334
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->slides:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->floorMod(II)I

    move-result p1

    return p1
.end method


# virtual methods
.method synthetic lambda$go$0$ru-stalker-anomaly-ShopHome$Carousel(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 1330
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->invalidate()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 1316
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 1317
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->start()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 1321
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1322
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->stop()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 1384
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopHome;)V

    .line 1385
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 1386
    iget v2, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    add-int/lit8 v5, v2, 0x1

    if-gt v3, v5, :cond_2

    int-to-float v4, v3

    .line 1388
    iget v5, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, v0

    neg-float v5, v0

    cmpg-float v5, v4, v5

    if-lez v5, :cond_1

    cmpl-float v5, v4, v0

    if-ltz v5, :cond_0

    goto :goto_1

    .line 1390
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v5, 0x0

    .line 1391
    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1392
    iget-object v4, p0, Lru/stalker/anomaly/ShopHome$Carousel;->slides:Ljava/util/List;

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome$Carousel;->index(I)I

    move-result v5

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ShopHome$Slide;

    invoke-direct {p0, p1, v4, v0, v1}, Lru/stalker/anomaly/ShopHome$Carousel;->drawSlide(Landroid/graphics/Canvas;Lru/stalker/anomaly/ShopHome$Slide;FF)V

    .line 1393
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1396
    :cond_2
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$Carousel;->slides:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v4, :cond_5

    .line 1398
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const v4, 0x404ccccd    # 3.2f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v0, v5

    add-int/lit8 v6, v2, -0x1

    int-to-float v6, v6

    mul-float/2addr v6, v4

    div-float/2addr v6, v5

    sub-float/2addr v0, v6

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v1, v5

    .line 1399
    iget v5, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v5, v2}, Ljava/lang/Math;->floorMod(II)I

    move-result v5

    int-to-float v5, v5

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v2, :cond_5

    .line 1401
    iget-object v7, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v7

    int-to-float v8, v6

    cmpl-float v9, v8, v5

    if-nez v9, :cond_3

    const v10, -0x84273

    goto :goto_3

    :cond_3
    const v10, -0x7f0e1906

    :goto_3
    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setColor(I)V

    mul-float/2addr v8, v4

    add-float/2addr v8, v0

    if-nez v9, :cond_4

    const/high16 v7, 0x3fa00000    # 1.25f

    mul-float/2addr v7, v3

    goto :goto_4

    :cond_4
    move v7, v3

    .line 1402
    :goto_4
    iget-object v9, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v9}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v9

    invoke-virtual {p1, v8, v1, v7, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_5
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1340
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    .line 1341
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_a

    if-eq v2, v1, :cond_4

    const/4 v4, 0x2

    if-eq v2, v4, :cond_1

    const/4 v0, 0x3

    if-eq v2, v0, :cond_0

    .line 1380
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 1375
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1376
    iput-boolean v3, p0, Lru/stalker/anomaly/ShopHome$Carousel;->dragging:Z

    .line 1377
    iget p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ShopHome$Carousel;->go(I)V

    return v1

    .line 1350
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downX:F

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v3, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downY:F

    sub-float/2addr p1, v3

    .line 1351
    iget-boolean v3, p0, Lru/stalker/anomaly/ShopHome$Carousel;->dragging:Z

    if-nez v3, :cond_2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v4, p0, Lru/stalker/anomaly/ShopHome$Carousel;->slop:I

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, v3, p1

    if-lez p1, :cond_2

    .line 1352
    iput-boolean v1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->dragging:Z

    .line 1353
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1355
    :cond_2
    iget-boolean p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->dragging:Z

    if-eqz p1, :cond_3

    .line 1356
    iget p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downPos:F

    div-float/2addr v2, v0

    sub-float/2addr p1, v2

    iput p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    .line 1357
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->invalidate()V

    :cond_3
    return v1

    .line 1361
    :cond_4
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1362
    iget-boolean v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->dragging:Z

    if-nez v0, :cond_7

    .line 1363
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downY:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->slop:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_5

    return v1

    .line 1364
    :cond_5
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->slides:Ljava/util/List;

    iget v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/ShopHome$Carousel;->index(I)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/ShopHome$Slide;

    .line 1365
    iget-object v0, p1, Lru/stalker/anomaly/ShopHome$Slide;->offer:Lru/stalker/anomaly/ShopHome$Offer;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopHome;)Lru/stalker/anomaly/ShopHome$Host;

    move-result-object v0

    iget-object p1, p1, Lru/stalker/anomaly/ShopHome$Slide;->offer:Lru/stalker/anomaly/ShopHome$Offer;

    invoke-interface {v0, p1}, Lru/stalker/anomaly/ShopHome$Host;->openOffer(Lru/stalker/anomaly/ShopHome$Offer;)V

    goto :goto_0

    .line 1366
    :cond_6
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {p1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopHome;)Lru/stalker/anomaly/ShopHome$Host;

    move-result-object p1

    invoke-interface {p1}, Lru/stalker/anomaly/ShopHome$Host;->openMercs()V

    :goto_0
    return v1

    .line 1369
    :cond_7
    iget p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    iget v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downPos:F

    sub-float/2addr p1, v0

    .line 1370
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3e19999a    # 0.15f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_9

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_8

    iget p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downPos:F

    float-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int p1, v4

    add-int/2addr p1, v1

    goto :goto_1

    :cond_8
    iget p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downPos:F

    float-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int p1, v4

    sub-int/2addr p1, v1

    goto :goto_1

    :cond_9
    iget p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    :goto_1
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ShopHome$Carousel;->go(I)V

    .line 1371
    iput-boolean v3, p0, Lru/stalker/anomaly/ShopHome$Carousel;->dragging:Z

    .line 1372
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Carousel;->start()V

    return v1

    .line 1343
    :cond_a
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->settle:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1344
    :cond_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downX:F

    .line 1345
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downY:F

    .line 1346
    iget p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    iput p1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->downPos:F

    .line 1347
    iput-boolean v3, p0, Lru/stalker/anomaly/ShopHome$Carousel;->dragging:Z

    return v1
.end method

.method start()V
    .locals 4

    .line 1309
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetui(Lru/stalker/anomaly/ShopHome;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1310
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->slides:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetui(Lru/stalker/anomaly/ShopHome;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->tick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1770

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method stop()V
    .locals 2

    .line 1313
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetui(Lru/stalker/anomaly/ShopHome;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Carousel;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
