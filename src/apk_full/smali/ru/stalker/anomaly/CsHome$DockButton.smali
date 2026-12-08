.class final Lru/stalker/anomaly/CsHome$DockButton;
.super Landroid/widget/TextView;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DockButton"
.end annotation


# instance fields
.field private final born:J

.field private final icon:Landroid/graphics/Path;

.field private final ip:Landroid/graphics/Paint;

.field private final kind:I

.field private final p:Landroid/graphics/Paint;

.field private press:F

.field private final primary:Z

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 5

    .line 264
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 255
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$DockButton;->ip:Landroid/graphics/Paint;

    .line 256
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    .line 257
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/CsHome$DockButton;->icon:Landroid/graphics/Path;

    .line 260
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lru/stalker/anomaly/CsHome$DockButton;->born:J

    .line 265
    iput p3, p0, Lru/stalker/anomaly/CsHome$DockButton;->kind:I

    .line 266
    iput-boolean p4, p0, Lru/stalker/anomaly/CsHome$DockButton;->primary:Z

    .line 267
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$DockButton;->setText(Ljava/lang/CharSequence;)V

    .line 268
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CsHome$DockButton;->setAllCaps(Z)V

    .line 269
    sget-object p2, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$DockButton;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p2, 0x0

    .line 270
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$DockButton;->setIncludeFontPadding(Z)V

    .line 271
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CsHome$DockButton;->setClickable(Z)V

    .line 272
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CsHome$DockButton;->setFocusable(Z)V

    .line 273
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CsHome$DockButton;->setSingleLine(Z)V

    .line 274
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p3}, Lru/stalker/anomaly/CsHome$DockButton;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/high16 v2, 0x41400000    # 12.0f

    const/4 v3, 0x2

    if-eqz p4, :cond_0

    const/high16 p4, 0x41b00000    # 22.0f

    .line 276
    invoke-virtual {p0, v3, p4}, Lru/stalker/anomaly/CsHome$DockButton;->setTextSize(IF)V

    const p4, 0x3e99999a    # 0.3f

    .line 277
    invoke-virtual {p0, p4}, Lru/stalker/anomaly/CsHome$DockButton;->setLetterSpacing(F)V

    const p4, -0x40b01

    .line 278
    invoke-virtual {p0, p4}, Lru/stalker/anomaly/CsHome$DockButton;->setTextColor(I)V

    const/16 p4, 0x11

    .line 279
    invoke-virtual {p0, p4}, Lru/stalker/anomaly/CsHome$DockButton;->setGravity(I)V

    const/high16 p4, 0x42380000    # 46.0f

    .line 280
    invoke-static {p1, p4}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p4

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-static {p1, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0, p4, p2, v2, p2}, Lru/stalker/anomaly/CsHome$DockButton;->setPadding(IIII)V

    const/high16 p2, 0x40c00000    # 6.0f

    .line 281
    invoke-static {p1, p2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p1, p3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    const p3, -0x55c2e1fb

    invoke-virtual {p0, p2, v1, p1, p3}, Lru/stalker/anomaly/CsHome$DockButton;->setShadowLayer(FFFI)V

    goto :goto_0

    :cond_0
    const/high16 p4, 0x41300000    # 11.0f

    .line 283
    invoke-virtual {p0, v3, p4}, Lru/stalker/anomaly/CsHome$DockButton;->setTextSize(IF)V

    const p4, 0x3e23d70a    # 0.16f

    .line 284
    invoke-virtual {p0, p4}, Lru/stalker/anomaly/CsHome$DockButton;->setLetterSpacing(F)V

    const p4, -0xd1708

    .line 285
    invoke-virtual {p0, p4}, Lru/stalker/anomaly/CsHome$DockButton;->setTextColor(I)V

    const/16 p4, 0x51

    .line 286
    invoke-virtual {p0, p4}, Lru/stalker/anomaly/CsHome$DockButton;->setGravity(I)V

    const/high16 p4, 0x40800000    # 4.0f

    .line 287
    invoke-static {p1, p4}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {p1, p4}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p4

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-static {p1, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0, v4, p2, p4, v2}, Lru/stalker/anomaly/CsHome$DockButton;->setPadding(IIII)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 288
    invoke-static {p1, p2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p1, p3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    const/high16 p3, -0x1a000000

    invoke-virtual {p0, p2, v1, p1, p3}, Lru/stalker/anomaly/CsHome$DockButton;->setShadowLayer(FFFI)V

    .line 290
    :goto_0
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 291
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 292
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const/4 p1, 0x0

    .line 293
    invoke-virtual {p0, v3, p1}, Lru/stalker/anomaly/CsHome$DockButton;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 306
    iget v0, p0, Lru/stalker/anomaly/CsHome$DockButton;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 307
    iget v1, p0, Lru/stalker/anomaly/CsHome$DockButton;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x50

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x118

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 308
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 309
    new-instance p1, Lru/stalker/anomaly/CsHome$DockButton$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CsHome$DockButton$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CsHome$DockButton;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 315
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method static buildIcon(Landroid/graphics/Path;IFFFF)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const v4, 0x3f0ccccd    # 0.55f

    const v5, 0x3ed70a3d    # 0.42f

    if-eqz v1, :cond_8

    const/4 v7, 0x0

    const/4 v9, 0x1

    if-eq v1, v9, :cond_4

    const/4 v13, 0x2

    const v14, 0x3e4ccccd    # 0.2f

    if-eq v1, v13, :cond_3

    const v13, 0x3e99999a    # 0.3f

    const/4 v15, 0x3

    if-eq v1, v15, :cond_2

    .line 441
    new-instance v1, Landroid/graphics/RectF;

    mul-float v5, v5, p4

    sub-float v4, v2, v5

    const v6, 0x3f0f5c29    # 0.56f

    mul-float v6, v6, p4

    sub-float v8, v3, v6

    add-float/2addr v5, v2

    add-float/2addr v6, v3

    invoke-direct {v1, v4, v8, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 442
    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    :goto_0
    const/4 v1, 0x4

    if-ge v7, v1, :cond_1

    mul-float v1, p4, v13

    sub-float v1, v3, v1

    int-to-float v4, v7

    mul-float v4, v4, p4

    mul-float/2addr v4, v14

    add-float/2addr v1, v4

    const v4, 0x3e75c28f    # 0.24f

    mul-float v4, v4, p4

    sub-float v5, v2, v4

    .line 445
    invoke-virtual {v0, v5, v1}, Landroid/graphics/Path;->moveTo(FF)V

    if-ne v7, v15, :cond_0

    const v4, 0x3d75c28f    # 0.06f

    mul-float v4, v4, p4

    :cond_0
    add-float/2addr v4, v2

    .line 446
    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    mul-float v4, v4, p4

    sub-float v1, v2, v4

    mul-float v13, v13, p4

    sub-float v5, v3, v13

    .line 420
    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->moveTo(FF)V

    add-float/2addr v4, v2

    .line 421
    invoke-virtual {v0, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const v4, 0x3f47ae14    # 0.78f

    mul-float v4, v4, p4

    add-float v7, v2, v4

    const v13, 0x3f4ccccd    # 0.8f

    mul-float v13, v13, p4

    add-float v15, v2, v13

    const v16, 0x3d4ccccd    # 0.05f

    const p5, 0x3e23d70a    # 0.16f

    mul-float v6, p4, v16

    const v16, 0x3f051eb8    # 0.52f

    add-float v8, v3, v6

    .line 422
    invoke-virtual {v0, v7, v5, v15, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    const v7, 0x3f5c28f6    # 0.86f

    mul-float v7, v7, p4

    add-float v15, v2, v7

    const v17, 0x3ea3d70a    # 0.32f

    mul-float v17, v17, p4

    const v18, 0x3eeb851f    # 0.46f

    add-float v9, v3, v17

    .line 423
    invoke-virtual {v0, v15, v9}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v19, 0x3f000000    # 0.5f

    mul-float v19, v19, p4

    const v20, 0x3dcccccd    # 0.1f

    add-float v10, v3, v19

    const v19, 0x3f2e147b    # 0.68f

    mul-float v19, v19, p4

    const v21, 0x3e8f5c29    # 0.28f

    add-float v11, v2, v19

    mul-float v18, v18, p4

    const v22, 0x3ecccccd    # 0.4f

    add-float v12, v3, v18

    .line 424
    invoke-virtual {v0, v15, v10, v11, v12}, Landroid/graphics/Path;->quadTo(FFFF)V

    mul-float v11, p4, v22

    add-float v15, v2, v11

    mul-float v14, v14, p4

    add-float/2addr v14, v3

    .line 425
    invoke-virtual {v0, v15, v14}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v11, v2, v11

    .line 426
    invoke-virtual {v0, v11, v14}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v14, v2, v19

    .line 427
    invoke-virtual {v0, v14, v12}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v7, v2, v7

    .line 428
    invoke-virtual {v0, v7, v10, v7, v9}, Landroid/graphics/Path;->quadTo(FFFF)V

    sub-float v7, v2, v13

    .line 429
    invoke-virtual {v0, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v4, v2, v4

    .line 430
    invoke-virtual {v0, v4, v5, v1, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 431
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    mul-float v8, p4, v16

    sub-float v1, v2, v8

    const v4, 0x3d23d70a    # 0.04f

    mul-float v4, v4, p4

    sub-float v4, v3, v4

    .line 432
    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v1, p4, v21

    sub-float v1, v2, v1

    .line 433
    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v1, p4, p5

    sub-float v1, v3, v1

    .line 434
    invoke-virtual {v0, v11, v1}, Landroid/graphics/Path;->moveTo(FF)V

    const v1, 0x3da3d70a    # 0.08f

    mul-float v1, v1, p4

    add-float/2addr v1, v3

    .line 435
    invoke-virtual {v0, v11, v1}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v1, v2, v17

    mul-float v10, p4, v20

    sub-float v4, v3, v10

    .line 436
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v4, v6, v5}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    add-float v1, v2, v18

    const v2, 0x3cf5c28f    # 0.03f

    mul-float v2, v2, p4

    add-float/2addr v2, v3

    .line 437
    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v6, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void

    :cond_3
    const v18, 0x3eeb851f    # 0.46f

    const v20, 0x3dcccccd    # 0.1f

    const v21, 0x3e8f5c29    # 0.28f

    const v22, 0x3ecccccd    # 0.4f

    .line 412
    new-instance v1, Landroid/graphics/RectF;

    const v4, 0x3f3851ec    # 0.72f

    mul-float v4, v4, p4

    sub-float v5, v2, v4

    mul-float v12, p4, v22

    sub-float v6, v3, v12

    add-float/2addr v4, v2

    add-float v7, v3, v12

    invoke-direct {v1, v5, v6, v4, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v4, 0x3df5c28f    # 0.12f

    mul-float v4, v4, p4

    .line 413
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v4, v4, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    const v1, 0x3eb851ec    # 0.36f

    mul-float v1, v1, p4

    sub-float v1, v2, v1

    mul-float v14, v14, p4

    .line 414
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v3, v14, v5}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    mul-float v11, p4, v21

    add-float v1, v2, v11

    mul-float v10, p4, v20

    sub-float v5, v3, v10

    const v6, 0x3d8f5c29    # 0.07f

    mul-float v6, v6, p4

    .line 415
    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v5, v6, v7}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    mul-float v1, p4, v18

    add-float/2addr v1, v2

    add-float v2, v3, v4

    .line 416
    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v6, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void

    :cond_4
    const p5, 0x3e23d70a    # 0.16f

    const v16, 0x3f051eb8    # 0.52f

    mul-float v8, p4, v16

    const v1, 0x3ec28f5c    # 0.38f

    mul-float v1, v1, p4

    :goto_1
    const/16 v4, 0x10

    if-ge v7, v4, :cond_7

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v9, v7

    mul-double/2addr v9, v4

    const-wide/high16 v4, 0x4030000000000000L    # 16.0

    div-double/2addr v9, v4

    const-wide v4, 0x3fb921fb54442d18L    # 0.09817477042468103

    sub-double/2addr v9, v4

    const-wide v4, 0x3fc921fb54442d18L    # 0.19634954084936207

    add-double/2addr v4, v9

    .line 401
    rem-int/lit8 v6, v7, 0x2

    if-nez v6, :cond_5

    move v6, v8

    goto :goto_2

    :cond_5
    move v6, v1

    .line 402
    :goto_2
    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float/2addr v11, v6

    add-float/2addr v11, v2

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float/2addr v9, v6

    add-float/2addr v9, v3

    .line 403
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v10, v12

    mul-float/2addr v10, v6

    add-float/2addr v10, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v6

    add-float/2addr v4, v3

    if-nez v7, :cond_6

    .line 404
    invoke-virtual {v0, v11, v9}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_3

    :cond_6
    invoke-virtual {v0, v11, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 405
    :goto_3
    invoke-virtual {v0, v10, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 407
    :cond_7
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    mul-float v1, p4, p5

    .line 408
    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void

    :cond_8
    mul-float v5, v5, p4

    sub-float v1, v2, v5

    mul-float v4, v4, p4

    sub-float v5, v3, v4

    .line 392
    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->moveTo(FF)V

    const v5, 0x3f147ae1    # 0.58f

    mul-float v5, v5, p4

    add-float/2addr v2, v5

    .line 393
    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v2, v3, v4

    .line 394
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 395
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CsHome$DockButton(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 310
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CsHome$DockButton;->press:F

    const v0, 0x3cf5c28f    # 0.03f

    mul-float/2addr p1, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float p1, v1, p1

    .line 311
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CsHome$DockButton;->setScaleX(F)V

    .line 312
    iget p1, p0, Lru/stalker/anomaly/CsHome$DockButton;->press:F

    mul-float/2addr p1, v0

    sub-float/2addr v1, p1

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CsHome$DockButton;->setScaleY(F)V

    .line 313
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$DockButton;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 338
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$DockButton;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v2, v7}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v8

    .line 339
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->born:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v9, v2, v3

    .line 340
    iget-boolean v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->primary:Z

    const/4 v10, -0x1

    if-eqz v2, :cond_2

    float-to-double v2, v9

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    .line 341
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    add-float/2addr v2, v3

    .line 342
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$DockButton;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 343
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 344
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v4, v8

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 345
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    const v4, -0x1168b1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 346
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x425c0000    # 55.0f

    mul-float/2addr v2, v4

    const/high16 v4, 0x420c0000    # 35.0f

    add-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 347
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 348
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 350
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v13, v3, Landroid/graphics/RectF;->top:F

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v15, v3, Landroid/graphics/RectF;->bottom:F

    const v3, -0x33966

    iget v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->press:F

    const v5, -0x95a9d

    invoke-static {v5, v3, v4}, Lru/stalker/anomaly/CsHome;->mix(IIF)I

    move-result v3

    const v4, -0x2d87d1

    const v5, -0x59a6e6

    filled-new-array {v3, v4, v5}, [I

    move-result-object v16

    const/4 v3, 0x3

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object/from16 v17, v3

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 352
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 353
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 354
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    const v3, 0x33ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 355
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    const v12, 0x3ee66666    # 0.45f

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v2, 0x40933333    # 4.6f

    rem-float/2addr v9, v2

    const v2, 0x3f99999a    # 1.2f

    div-float/2addr v9, v2

    cmpg-float v2, v9, v7

    const/high16 v3, 0x40000000    # 2.0f

    if-gez v2, :cond_1

    .line 357
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$DockButton;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 358
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    sub-float/2addr v2, v4

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    mul-float/2addr v9, v4

    add-float/2addr v2, v9

    .line 359
    iget-object v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    sub-float v13, v2, v5

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    add-float v15, v2, v5

    const v2, 0x55ffffff    # 3.518437E13f

    const v5, 0xffffff

    filled-new-array {v5, v2, v5}, [I

    move-result-object v17

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v14, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 360
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 361
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 363
    :cond_1
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 364
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 365
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    const v4, -0x330c2201

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 366
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 367
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 368
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v8, v2

    .line 370
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v8

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 371
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    add-float v5, v1, v8

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 372
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float v4, v1, v8

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 373
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v5, v1, v8

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 374
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 375
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->ip:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 376
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->ip:Landroid/graphics/Paint;

    const v3, -0x40b01

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 377
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->icon:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->ip:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 378
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->ip:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_0

    .line 380
    :cond_2
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    iget v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->press:F

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v8, v3, v4}, Lru/stalker/anomaly/CsHome;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 381
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->ip:Landroid/graphics/Paint;

    const v3, 0x3fe66666    # 1.8f

    mul-float/2addr v8, v3

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 382
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->ip:Landroid/graphics/Paint;

    const v3, -0x4335a

    iget v4, v0, Lru/stalker/anomaly/CsHome$DockButton;->press:F

    invoke-static {v3, v10, v4}, Lru/stalker/anomaly/CsHome;->mix(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 383
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$DockButton;->icon:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$DockButton;->ip:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 385
    :goto_0
    invoke-super/range {p0 .. p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 386
    iget-boolean v1, v0, Lru/stalker/anomaly/CsHome$DockButton;->primary:Z

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$DockButton;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$DockButton;->postInvalidateOnAnimation()V

    :cond_3
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onSizeChanged(IIII)V
    .locals 6

    .line 320
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$DockButton;->getContext()Landroid/content/Context;

    move-result-object p3

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p3, p4}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v5

    .line 321
    iget-object p3, p0, Lru/stalker/anomaly/CsHome$DockButton;->r:Landroid/graphics/RectF;

    int-to-float p1, p1

    sub-float p4, p1, v5

    int-to-float p2, p2

    sub-float v0, p2, v5

    invoke-virtual {p3, v5, v5, p4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 322
    iget-object p3, p0, Lru/stalker/anomaly/CsHome$DockButton;->icon:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    .line 324
    iget-boolean p3, p0, Lru/stalker/anomaly/CsHome$DockButton;->primary:Z

    const/high16 p4, 0x40000000    # 2.0f

    if-eqz p3, :cond_0

    const p1, 0x3eae147b    # 0.34f

    mul-float/2addr p1, p2

    const/high16 p3, 0x41f00000    # 30.0f

    mul-float/2addr p3, v5

    div-float/2addr p2, p4

    move v4, p1

    move v2, p3

    goto :goto_0

    :cond_0
    const p3, 0x3e99999a    # 0.3f

    mul-float/2addr p3, p2

    div-float/2addr p1, p4

    const p4, 0x3ecccccd    # 0.4f

    mul-float/2addr p2, p4

    move v2, p1

    move v4, p3

    :goto_0
    move v3, p2

    .line 333
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$DockButton;->icon:Landroid/graphics/Path;

    iget v1, p0, Lru/stalker/anomaly/CsHome$DockButton;->kind:I

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/CsHome$DockButton;->buildIcon(Landroid/graphics/Path;IFFFF)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 298
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$DockButton;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 299
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CsHome$DockButton;->animatePress(F)V

    goto :goto_0

    .line 300
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CsHome$DockButton;->animatePress(F)V

    .line 302
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
