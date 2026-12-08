.class final Lru/stalker/anomaly/ShopPage$MercTab;
.super Landroid/view/View;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MercTab"
.end annotation


# instance fields
.field private final art:Landroid/graphics/Paint;

.field private final badge:Landroid/text/TextPaint;

.field private final face:Landroid/graphics/Bitmap;

.field private final label:Landroid/text/TextPaint;

.field private selT:F

.field private final sub:Landroid/text/TextPaint;

.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;Landroid/content/Context;)V
    .locals 6

    .line 3209
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    .line 3210
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3204
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopPage$MercTab;->label:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/ShopPage$MercTab;->sub:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/ShopPage$MercTab;->badge:Landroid/text/TextPaint;

    .line 3206
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/ShopPage$MercTab;->art:Landroid/graphics/Paint;

    .line 3211
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ShopPage$MercTab;->setClickable(Z)V

    .line 3212
    sget-object v1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v1, 0x41780000    # 15.5f

    .line 3213
    invoke-static {p1, v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    const v1, 0x3dcccccd    # 0.1f

    .line 3214
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 3215
    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v0, 0x41280000    # 10.5f

    .line 3216
    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result v0

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 3217
    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v0, 0x41080000    # 8.5f

    .line 3218
    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 3219
    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const p1, -0xebf4e4

    .line 3220
    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 3221
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 3222
    invoke-static {p2, v5}, Lru/stalker/anomaly/MercPanel;->portrait(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$MercTab;->face:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method synthetic lambda$setSel$0$ru-stalker-anomaly-ShopPage$MercTab(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 3230
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/ShopPage$MercTab;->selT:F

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$MercTab;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 3240
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopPage;)V

    .line 3241
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$MercTab;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$MercTab;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    .line 3242
    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetphase(Lru/stalker/anomaly/ShopPage;)F

    move-result v6

    float-to-double v6, v6

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4010000000000000L    # 4.0

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v6, v7

    add-float/2addr v6, v7

    .line 3243
    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v8

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v9, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v2, v4

    iget-object v11, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v11, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v10

    int-to-float v10, v10

    sub-float v10, v3, v10

    invoke-virtual {v8, v4, v9, v2, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3244
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v8, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v4

    iget v9, v4, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v4

    iget v11, v4, Landroid/graphics/RectF;->right:F

    const v4, -0xa5e5f2

    iget v10, v0, Lru/stalker/anomaly/ShopPage$MercTab;->selT:F

    const v12, -0xc5edf5

    invoke-static {v12, v4, v10}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v4

    const v10, -0xe5f2f7

    const v12, -0xf0f4f8

    filled-new-array {v4, v10, v12}, [I

    move-result-object v13

    const/4 v14, 0x0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3246
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {v1, v2, v5, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3247
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v8, Landroid/graphics/RadialGradient;

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v10, 0x41e00000    # 28.0f

    invoke-static {v9, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    const v4, 0x3f99999a    # 1.2f

    mul-float v11, v3, v4

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, v6

    const v12, 0x3e3851ec    # 0.18f

    add-float/2addr v4, v12

    const v12, 0x3dcccccd    # 0.1f

    iget v13, v0, Lru/stalker/anomaly/ShopPage$MercTab;->selT:F

    mul-float/2addr v13, v12

    add-float/2addr v4, v13

    const v12, -0x1fafd6

    .line 3248
    invoke-static {v12, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    const/4 v12, 0x0

    filled-new-array {v4, v12}, [I

    move-result-object v12

    const/4 v13, 0x0

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v8 .. v14}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 3247
    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3249
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {v1, v2, v5, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3250
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3251
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v3, v2

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v9, 0x40e00000    # 7.0f

    invoke-static {v8, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v4, v8

    sub-float v8, v3, v2

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v8, v10

    .line 3252
    iget-object v11, v0, Lru/stalker/anomaly/ShopPage$MercTab;->face:Landroid/graphics/Bitmap;

    if-eqz v11, :cond_0

    .line 3253
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 3254
    iget-object v11, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v11}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetclip(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Path;

    move-result-object v11

    invoke-virtual {v11}, Landroid/graphics/Path;->reset()V

    .line 3255
    new-instance v11, Landroid/graphics/RectF;

    add-float v15, v4, v2

    move/from16 v16, v7

    add-float v7, v8, v2

    invoke-direct {v11, v4, v8, v15, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    move/from16 v17, v10

    .line 3256
    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetclip(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Path;

    move-result-object v10

    const v18, 0x3ee66666    # 0.45f

    iget-object v12, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v12, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v12

    int-to-float v12, v12

    const v19, 0x3f0ccccd    # 0.55f

    iget-object v13, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v13, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v13

    int-to-float v13, v13

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v10, v11, v12, v13, v9}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 3257
    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetclip(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Path;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 3258
    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$MercTab;->face:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    const v10, 0x3f1eb852    # 0.62f

    mul-float/2addr v10, v9

    sub-float/2addr v9, v10

    div-float v9, v9, v17

    iget-object v12, v0, Lru/stalker/anomaly/ShopPage$MercTab;->face:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    const v13, 0x3d23d70a    # 0.04f

    mul-float/2addr v12, v13

    .line 3259
    iget-object v13, v0, Lru/stalker/anomaly/ShopPage$MercTab;->face:Landroid/graphics/Bitmap;

    new-instance v14, Landroid/graphics/Rect;

    move/from16 v20, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v2

    move/from16 v21, v3

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-float/2addr v12, v10

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-direct {v14, v2, v3, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->art:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v14, v11, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3260
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 3261
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3262
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const v9, 0x3fa66666    # 1.3f

    invoke-static {v3, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3263
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/ShopPage$MercTab;->selT:F

    mul-float v3, v3, v18

    add-float v3, v3, v19

    const v9, -0x84273

    invoke-static {v9, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 3264
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v4, v8, v15, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-static {v3, v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9, v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v9

    invoke-virtual {v1, v2, v3, v7, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3265
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_0

    :cond_0
    move/from16 v20, v2

    move/from16 v21, v3

    move/from16 v16, v7

    move/from16 v17, v10

    const v18, 0x3ee66666    # 0.45f

    const v19, 0x3f0ccccd    # 0.55f

    :goto_0
    add-float v2, v4, v20

    .line 3267
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v3, v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    .line 3268
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$MercTab;->label:Landroid/text/TextPaint;

    const v9, -0xe1906

    iget v10, v0, Lru/stalker/anomaly/ShopPage$MercTab;->selT:F

    const v11, -0x152940

    invoke-static {v11, v9, v10}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v9

    invoke-virtual {v3, v9}, Landroid/text/TextPaint;->setColor(I)V

    .line 3269
    const-string v3, "\u041d\u0410\u0401\u041c\u041d\u0418\u041a\u0418"

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    div-float v9, v21, v17

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v10, v11}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v10

    int-to-float v10, v10

    sub-float v10, v9, v10

    iget-object v12, v0, Lru/stalker/anomaly/ShopPage$MercTab;->label:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v10, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3270
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$MercTab;->sub:Landroid/text/TextPaint;

    const v10, -0x3f7590

    iget v12, v0, Lru/stalker/anomaly/ShopPage$MercTab;->selT:F

    const v13, -0x84273

    invoke-static {v10, v13, v12}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v10

    invoke-virtual {v3, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 3271
    const-string v3, "\u043e\u0442\u0440\u044f\u0434 \u0437\u0430 \u0436\u0435\u0442\u043e\u043d\u044b"

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v12, 0x41500000    # 13.0f

    invoke-static {v10, v12}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v9, v10

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$MercTab;->sub:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3273
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->badge:Landroid/text/TextPaint;

    const-string v3, "\u041d\u041e\u0412\u041e\u0415"

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9, v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v2, v7

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v7, v12}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v7

    int-to-float v7, v7

    add-float v8, v8, v20

    mul-float v13, v7, v19

    sub-float/2addr v8, v13

    .line 3274
    new-instance v9, Landroid/graphics/RectF;

    div-float v10, v20, v17

    add-float/2addr v4, v10

    div-float v2, v2, v17

    sub-float v10, v4, v2

    add-float/2addr v4, v2

    add-float v2, v8, v7

    invoke-direct {v9, v10, v8, v4, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3275
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const v4, 0x3e19999a    # 0.15f

    mul-float/2addr v4, v6

    const v8, 0x3f59999a    # 0.85f

    add-float/2addr v4, v8

    const v13, -0x84273

    invoke-static {v13, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    div-float v7, v7, v17

    .line 3276
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v1, v9, v7, v7, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3277
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$MercTab;->badge:Landroid/text/TextPaint;

    invoke-virtual {v7}, Landroid/text/TextPaint;->descent()F

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$MercTab;->badge:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->ascent()F

    move-result v8

    add-float/2addr v7, v8

    div-float v7, v7, v17

    sub-float/2addr v4, v7

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$MercTab;->badge:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3278
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3279
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    iget v4, v0, Lru/stalker/anomaly/ShopPage$MercTab;->selT:F

    add-float/2addr v4, v11

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3280
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/ShopPage$MercTab;->selT:F

    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-lez v4, :cond_1

    move v14, v13

    goto :goto_1

    :cond_1
    const v14, -0x4fbbd6

    :goto_1
    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, v4

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float v3, v3, v16

    add-float v3, v3, v18

    invoke-static {v14, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 3281
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v5, v5, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3282
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$MercTab;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public setPressed(Z)V
    .locals 4

    .line 3235
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 3236
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$MercTab;->animate()Landroid/view/ViewPropertyAnimator;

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

    .line 3227
    :goto_0
    iget v0, p0, Lru/stalker/anomaly/ShopPage$MercTab;->selT:F

    cmpl-float v1, v0, p1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x2

    .line 3228
    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0xb4

    .line 3229
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 3230
    new-instance v0, Lru/stalker/anomaly/ShopPage$MercTab$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/ShopPage$MercTab$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ShopPage$MercTab;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3231
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
