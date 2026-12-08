.class final Lru/stalker/anomaly/SocialViews$ContractCard;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ContractCard"
.end annotation


# instance fields
.field private final born:J

.field busy:Z

.field c:Lorg/json/JSONObject;

.field private final clip:Landroid/graphics/Path;

.field private final f:Landroid/graphics/RectF;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 4

    .line 2428
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2421
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    .line 2422
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    .line 2423
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->f:Landroid/graphics/RectF;

    .line 2424
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->clip:Landroid/graphics/Path;

    .line 2425
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->born:J

    .line 2429
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    .line 2430
    new-instance p2, Lru/stalker/anomaly/SocialArt$Nine;

    sget-object v0, Lru/stalker/anomaly/SocialArt;->CARD:[I

    const v2, 0x3e4ccccd    # 0.2f

    invoke-direct {p2, p1, v0, v2}, Lru/stalker/anomaly/SocialArt$Nine;-><init>(Landroid/content/Context;[IF)V

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/SocialViews$ContractCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2431
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/SocialViews$ContractCard;->setClickable(Z)V

    return-void
.end method

.method private amount(J)Ljava/lang/String;
    .locals 2

    .line 2437
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v1, "icon"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2438
    const-string v1, "st:time"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialPage;->hours(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2439
    :cond_0
    const-string v1, "st:dist"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialPage;->km(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2440
    :cond_1
    const-string v1, "st:money"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialPage;->big(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2441
    :cond_2
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method claimable()Z
    .locals 2

    .line 2434
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v1, "done"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v1, "claimed"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 37

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2445
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ContractCard;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 2446
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ContractCard;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ContractCard;->getHeight()I

    move-result v2

    int-to-float v9, v2

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {v7, v2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v10

    .line 2447
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v3, "claimed"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v3, "done"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v12

    const/high16 v13, 0x40000000    # 2.0f

    mul-float v2, v10, v13

    sub-float v2, v9, v2

    .line 2450
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    add-float v4, v10, v2

    invoke-virtual {v3, v10, v10, v4, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2451
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    const v20, -0xedf3ec    # -1.9413E38f

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/16 v17, 0x0

    const v19, -0xd5dde4

    move/from16 v16, v4

    move/from16 v18, v5

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2452
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-static {v7, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v7, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2453
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/4 v15, 0x0

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2454
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v4, "icon"

    const-string v5, "st:quest"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ":"

    const/4 v5, 0x2

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 2455
    aget-object v6, v3, v4

    array-length v4, v3

    const/4 v5, 0x1

    if-le v4, v5, :cond_0

    aget-object v3, v3, v5

    goto :goto_0

    :cond_0
    const-string v3, ""

    .line 2456
    :goto_0
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 2457
    const-string v4, "mu"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const v19, -0x54981

    if-eqz v4, :cond_1

    .line 2458
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2459
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->clip:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    invoke-static {v7, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-static {v7, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    const v21, 0x3df5c28f    # 0.12f

    sget-object v15, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v4, v6, v5, v15}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 2460
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2461
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 2462
    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialArt;->mutant(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    const v5, 0x3ecccccd    # 0.4f

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v15, 0x0

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2463
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_2

    :cond_1
    const/4 v15, 0x0

    const v21, 0x3df5c28f    # 0.12f

    .line 2464
    const-string v4, "fac"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2465
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->f:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    mul-float v2, v2, v21

    add-float/2addr v5, v2

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    add-float/2addr v6, v2

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->right:F

    sub-float/2addr v15, v2

    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v13, v2

    invoke-virtual {v4, v5, v6, v15, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2466
    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialArt;->killedFaction(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->f:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v4}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_2

    .line 2468
    :cond_2
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->f:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const v6, 0x3e75c28f    # 0.24f

    mul-float/2addr v2, v6

    add-float/2addr v5, v2

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    add-float/2addr v6, v2

    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->right:F

    sub-float/2addr v13, v2

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v15, v2

    invoke-virtual {v4, v5, v6, v13, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2469
    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialArt;->stat(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->f:Landroid/graphics/RectF;

    if-eqz v12, :cond_3

    move/from16 v4, v19

    goto :goto_1

    :cond_3
    const v4, -0x3b5d2a

    :goto_1
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v4, v5}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 2471
    :goto_2
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2472
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2473
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const v4, 0x55e8893c

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2474
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    invoke-static {v7, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    invoke-static {v7, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2475
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2477
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static {v7, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v2, v6

    sub-float v6, v8, v10

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v7, v13}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v14

    sub-float/2addr v6, v14

    .line 2478
    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    sget-object v14, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2479
    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    const/high16 v14, 0x41580000    # 13.5f

    invoke-static {v7, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v14

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2480
    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    const v14, 0x3ca3d70a    # 0.02f

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 2481
    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    if-eqz v11, :cond_4

    const v14, -0x656d84

    goto :goto_3

    :cond_4
    const v14, -0x1c2c14

    :goto_3
    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setColor(I)V

    .line 2482
    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v14, "title"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sub-float v14, v6, v2

    .line 2483
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ContractCard;->claimable()Z

    move-result v15

    if-eqz v15, :cond_5

    const/high16 v15, 0x428c0000    # 70.0f

    :goto_4
    invoke-static {v7, v15}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v15

    goto :goto_5

    :cond_5
    if-eqz v11, :cond_6

    const/high16 v15, 0x42380000    # 46.0f

    goto :goto_4

    :cond_6
    const/4 v15, 0x0

    :goto_5
    sub-float/2addr v14, v15

    .line 2484
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    const/16 v23, 0x0

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4, v14}, Ljava/lang/Math;->max(FF)F

    move-result v4

    float-to-int v4, v4

    const/4 v14, 0x0

    invoke-static {v13, v14, v15, v5, v4}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v4

    const/4 v5, 0x2

    .line 2485
    invoke-virtual {v4, v5}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v4

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v4

    .line 2486
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2487
    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    sub-float v5, v10, v5

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2488
    invoke-virtual {v4, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 2489
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2491
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v5, "goal"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v13, 0x1

    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v14, "value"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v13

    invoke-static {v4, v5, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v13

    const/high16 v15, 0x40e00000    # 7.0f

    .line 2492
    invoke-static {v7, v15}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v15

    sub-float v3, v9, v10

    move/from16 v17, v8

    const/high16 v8, 0x41980000    # 19.0f

    invoke-static {v7, v8}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    sub-float v8, v3, v8

    move/from16 v24, v9

    .line 2493
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    move/from16 v25, v10

    add-float v10, v8, v15

    invoke-virtual {v9, v2, v8, v6, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2494
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const v9, -0xf4f5f8

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 2495
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    const/high16 v22, 0x40000000    # 2.0f

    div-float v9, v15, v22

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v9, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    long-to-float v8, v13

    long-to-float v10, v4

    div-float/2addr v8, v10

    cmpl-float v10, v8, v23

    if-lez v10, :cond_9

    .line 2498
    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->f:Landroid/graphics/RectF;

    move/from16 v26, v8

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    move/from16 v27, v11

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    move/from16 v28, v12

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->left:F

    move/from16 v29, v12

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v12

    mul-float v12, v12, v26

    invoke-static {v15, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    add-float v12, v29, v12

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v10, v8, v11, v12, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2499
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    new-instance v29, Landroid/graphics/LinearGradient;

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->f:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->f:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->right:F

    if-eqz v28, :cond_7

    const v12, -0xd174c2

    goto :goto_6

    :cond_7
    const v12, -0x4ea2e7

    :goto_6
    move/from16 v34, v12

    if-eqz v28, :cond_8

    const v12, -0x711766

    move/from16 v35, v12

    goto :goto_7

    :cond_8
    move/from16 v35, v19

    :goto_7
    sget-object v36, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v31, 0x0

    const/16 v33, 0x0

    move/from16 v30, v10

    move/from16 v32, v11

    invoke-direct/range {v29 .. v36}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v10, v29

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2500
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->f:Landroid/graphics/RectF;

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v9, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2501
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_8

    :cond_9
    move/from16 v27, v11

    .line 2503
    :goto_8
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2504
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const v10, 0x55e8893c

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 2505
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v9, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2506
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2507
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    sget-object v9, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2508
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    move/from16 v9, v23

    invoke-virtual {v8, v9}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 2509
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    const/high16 v9, 0x41300000    # 11.0f

    invoke-static {v7, v9}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v9

    invoke-virtual {v8, v9}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2510
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    const v9, -0x73798c

    invoke-virtual {v8, v9}, Landroid/text/TextPaint;->setColor(I)V

    .line 2511
    invoke-direct {v0, v13, v14}, Lru/stalker/anomaly/SocialViews$ContractCard;->amount(J)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v4, v5}, Lru/stalker/anomaly/SocialViews$ContractCard;->amount(J)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " / "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v2, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2512
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2513
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2514
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    if-eqz v27, :cond_a

    const v19, -0x757c92

    :cond_a
    move/from16 v4, v19

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2515
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->c:Lorg/json/JSONObject;

    const-string v4, "xp"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "+"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u043e\u043f\u044b\u0442\u0430"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v6, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2516
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2517
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ContractCard;->claimable()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 2519
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->born:J

    sub-long/2addr v2, v4

    long-to-double v2, v2

    const-wide v4, 0x4070400000000000L    # 260.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v4

    add-double/2addr v2, v4

    double-to-float v2, v2

    .line 2520
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v7, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    invoke-static {v7, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    invoke-static {v7, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v9

    sub-float v9, v17, v9

    invoke-static {v7, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    sub-float v4, v24, v4

    invoke-virtual {v3, v5, v8, v9, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2521
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2522
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v7, v13}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2523
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x42f00000    # 120.0f

    mul-float/2addr v2, v4

    const/high16 v4, 0x42dc0000    # 110.0f

    add-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    const v4, 0xf08934

    or-int/2addr v2, v4

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2524
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2525
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x42800000    # 64.0f

    .line 2526
    invoke-static {v7, v2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    .line 2527
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    sub-float v2, v6, v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v7, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    sub-float v10, v25, v8

    invoke-static {v7, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    sub-float v5, v25, v5

    add-float/2addr v5, v3

    invoke-virtual {v4, v2, v10, v6, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2528
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v10, v3, Landroid/graphics/RectF;->top:F

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget v12, v3, Landroid/graphics/RectF;->bottom:F

    const v14, -0x2786d4

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    const v13, -0x75a9f

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2529
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2530
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2531
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2532
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41280000    # 10.5f

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2533
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    move/from16 v3, v21

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 2534
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    const v3, -0xdfedfa

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2535
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2536
    iget-boolean v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->busy:Z

    if-eqz v2, :cond_b

    const-string v2, "\u2026"

    goto :goto_9

    :cond_b
    const-string v2, "\u0417\u0410\u0411\u0420\u0410\u0422\u042c"

    :goto_9
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->ascent()F

    move-result v8

    add-float/2addr v5, v8

    const/high16 v22, 0x40000000    # 2.0f

    div-float v5, v5, v22

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2537
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2538
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->tp:Landroid/text/TextPaint;

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const-wide/16 v2, 0x32

    .line 2539
    invoke-virtual {v0, v2, v3}, Lru/stalker/anomaly/SocialViews$ContractCard;->postInvalidateDelayed(J)V

    :cond_c
    if-eqz v27, :cond_d

    .line 2543
    const-string v2, "sc_stamp"

    invoke-static {v7, v2}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_d

    const v3, 0x3f19999a    # 0.6f

    mul-float v9, v24, v3

    .line 2546
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    sub-float v4, v6, v9

    const v5, 0x3ecccccd    # 0.4f

    mul-float v10, v25, v5

    add-float/2addr v9, v10

    invoke-virtual {v3, v4, v10, v6, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2547
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2548
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v5, -0x3ea00000    # -14.0f

    invoke-virtual {v1, v5, v3, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 2549
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2550
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/16 v4, 0xd7

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2551
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v4}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2552
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ContractCard;->p:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2553
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    :cond_d
    return-void
.end method
