.class final Lru/stalker/anomaly/CopWidgets$MenuTile;
.super Landroid/view/View;
.source "CopWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CopWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MenuTile"
.end annotation


# static fields
.field static final ICON_CONTROLS:I = 0x2

.field static final ICON_LOG:I = 0x3

.field static final ICON_SETTINGS:I = 0x1

.field static final ICON_SHOP:I


# instance fields
.field private final born:J

.field private final featured:Z

.field private final fill:Landroid/graphics/Paint;

.field private final gloss:Landroid/graphics/Paint;

.field private final icon:Landroid/graphics/Paint;

.field private final ir:Landroid/graphics/RectF;

.field private final kind:I

.field private label:Ljava/lang/String;

.field private note:Ljava/lang/String;

.field private final path:Landroid/graphics/Path;

.field private press:F

.field private final r:Landroid/graphics/RectF;

.field private final stroke:Landroid/graphics/Paint;

.field private final sub:Landroid/graphics/Paint;

.field private final title:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 7

    .line 210
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 197
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->sub:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->gloss:Landroid/graphics/Paint;

    .line 200
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    .line 201
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->ir:Landroid/graphics/RectF;

    .line 205
    const-string v5, ""

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->note:Ljava/lang/String;

    .line 207
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->born:J

    .line 211
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->label:Ljava/lang/String;

    .line 212
    iput p3, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->kind:I

    .line 213
    iput-boolean p4, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->featured:Z

    .line 214
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    if-eqz p4, :cond_0

    const p2, 0x3e75c28f    # 0.24f

    goto :goto_0

    :cond_0
    const p2, 0x3e23d70a    # 0.16f

    .line 215
    :goto_0
    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    if-eqz p4, :cond_1

    const/high16 p2, 0x41880000    # 17.0f

    goto :goto_1

    :cond_1
    const/high16 p2, 0x41480000    # 12.5f

    .line 216
    :goto_1
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 217
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p3

    const/high16 p4, -0x34000000    # -3.3554432E7f

    const/4 v5, 0x0

    invoke-virtual {v3, p2, v5, p3, p4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 218
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41380000    # 11.5f

    .line 219
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    const p1, 0x3d75c28f    # 0.06f

    .line 220
    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 221
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 222
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 223
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 224
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 225
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$MenuTile;->setClickable(Z)V

    .line 226
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$MenuTile;->setFocusable(Z)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 247
    iget v0, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 248
    iget v1, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x46

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x12c

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 249
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 250
    new-instance p1, Lru/stalker/anomaly/CopWidgets$MenuTile$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CopWidgets$MenuTile$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CopWidgets$MenuTile;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 257
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private drawIcon(Landroid/graphics/Canvas;FFF)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v7, p2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v8, p4, v2

    .line 373
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 374
    iget v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->kind:I

    const v9, 0x3e99999a    # 0.3f

    const v3, 0x3f1eb852    # 0.62f

    const v10, 0x3ed70a3d    # 0.42f

    if-eqz v2, :cond_6

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v2, v5, :cond_2

    const v11, 0x3f19999a    # 0.6f

    const v12, 0x3ec28f5c    # 0.38f

    const/4 v5, 0x2

    if-eq v2, v5, :cond_1

    .line 413
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    const v3, 0x3f28f5c3    # 0.66f

    mul-float/2addr v3, v8

    sub-float v3, v7, v3

    sub-float v5, p3, v8

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 414
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    mul-float/2addr v9, v8

    add-float v6, v7, v9

    invoke-virtual {v2, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 415
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v5, v8

    add-float/2addr v5, v7

    mul-float/2addr v11, v8

    sub-float v6, p3, v11

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 416
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    add-float v6, p3, v8

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 417
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 418
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 419
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    move v9, v4

    :goto_0
    const/4 v2, 0x3

    if-ge v9, v2, :cond_0

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v2, v8

    sub-float v2, p3, v2

    int-to-float v3, v9

    mul-float/2addr v3, v8

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v4

    add-float/2addr v3, v2

    mul-float v2, v8, v12

    sub-float v2, v7, v2

    mul-float v4, v8, v10

    add-float/2addr v4, v7

    .line 422
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_0
    return-void

    .line 405
    :cond_1
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->ir:Landroid/graphics/RectF;

    sub-float v4, v7, v8

    const v5, 0x3f0f5c29    # 0.56f

    mul-float/2addr v5, v8

    sub-float v5, p3, v5

    add-float v6, v7, v8

    mul-float/2addr v3, v8

    add-float v9, p3, v3

    invoke-virtual {v2, v4, v5, v6, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 406
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->ir:Landroid/graphics/RectF;

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v8

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sub-float v2, v7, v3

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, v8

    sub-float v4, v7, v3

    .line 407
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    move/from16 v5, p3

    move/from16 v3, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v13, v3

    mul-float/2addr v10, v8

    sub-float v2, v7, v10

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v8

    sub-float v3, v13, v1

    add-float v5, v13, v1

    .line 408
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    move v4, v2

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float/2addr v12, v8

    add-float v2, v7, v12

    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v8

    sub-float v3, v13, v3

    const v4, 0x3da3d70a    # 0.08f

    mul-float/2addr v4, v8

    .line 409
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float/2addr v11, v8

    add-float v2, v7, v11

    const v3, 0x3e0f5c29    # 0.14f

    mul-float/2addr v8, v3

    add-float v3, v13, v8

    .line 410
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_2
    move/from16 v13, p3

    :goto_1
    const/16 v2, 0x10

    if-ge v4, v2, :cond_5

    int-to-double v2, v4

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v5

    const/16 v9, 0x8

    int-to-double v9, v9

    div-double/2addr v2, v9

    add-int/lit8 v11, v4, 0x1

    int-to-double v14, v11

    mul-double/2addr v14, v5

    div-double/2addr v14, v9

    .line 392
    rem-int/lit8 v5, v4, 0x2

    if-nez v5, :cond_3

    move v5, v8

    goto :goto_2

    :cond_3
    const v5, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v8

    .line 393
    :goto_2
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v6, v9

    mul-float/2addr v6, v5

    add-float/2addr v6, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v5

    add-float/2addr v2, v13

    .line 394
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v3, v9

    mul-float/2addr v3, v5

    add-float/2addr v3, v7

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float/2addr v9, v5

    add-float v5, v13, v9

    if-nez v4, :cond_4

    .line 395
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v6, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_3

    .line 396
    :cond_4
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v6, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 397
    :goto_3
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    move v4, v11

    goto :goto_1

    .line 399
    :cond_5
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 400
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v8, v2

    .line 401
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v13, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_6
    move/from16 v13, p3

    .line 376
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    const v4, 0x3f866666    # 1.05f

    mul-float/2addr v4, v8

    sub-float v4, v7, v4

    const v5, 0x3f47ae14    # 0.78f

    mul-float v11, v8, v5

    sub-float v5, v13, v11

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 377
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    const v4, 0x3f3851ec    # 0.72f

    mul-float/2addr v4, v8

    sub-float v4, v7, v4

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 378
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    mul-float/2addr v10, v8

    sub-float v4, v7, v10

    add-float v5, v13, v10

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 379
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    add-float v4, v7, v11

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 380
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    const/high16 v4, 0x3f800000    # 1.0f

    mul-float/2addr v4, v8

    add-float/2addr v4, v7

    sub-float v5, v13, v10

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 381
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    mul-float v10, v8, v3

    sub-float v3, v7, v10

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 382
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, v8

    sub-float v2, v7, v2

    const v3, 0x3f6147ae    # 0.88f

    mul-float/2addr v3, v8

    add-float v4, v7, v3

    .line 383
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    move/from16 v5, p3

    move v3, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float/2addr v9, v8

    sub-float v2, v7, v9

    add-float v3, p3, v11

    const v4, 0x3e051eb8    # 0.13f

    mul-float/2addr v8, v4

    .line 384
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v8, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float v2, v7, v10

    .line 385
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v8, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$MenuTile(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 251
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    const v0, 0x3d0f5c29    # 0.035f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    .line 253
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->setScaleX(F)V

    .line 254
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->setScaleY(F)V

    .line 255
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 262
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    .line 263
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->getWidth()I

    move-result v2

    int-to-float v11, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->getHeight()I

    move-result v2

    int-to-float v12, v2

    .line 264
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    sub-float v3, v11, v7

    sub-float v4, v12, v7

    invoke-virtual {v2, v7, v7, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 265
    iget-boolean v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->featured:Z

    const/high16 v16, 0x41100000    # 9.0f

    const-wide/16 v4, 0x21

    const/4 v6, 0x0

    const/high16 v17, 0x41200000    # 10.0f

    const v8, -0x54981

    const/high16 v9, 0x40a00000    # 5.0f

    const/high16 v18, 0x40000000    # 2.0f

    if-eqz v2, :cond_1

    .line 266
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    const/4 v10, -0x1

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 267
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    move v13, v8

    new-instance v8, Landroid/graphics/LinearGradient;

    const v14, -0x54071

    iget v15, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    const v3, -0x1067af

    invoke-static {v3, v14, v15}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v3

    const v14, -0x328edb

    const v15, -0x7abaef

    filled-new-array {v3, v14, v15}, [I

    move-result-object v3

    const/4 v14, 0x0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v20, v9

    const/4 v9, 0x0

    move/from16 v21, v10

    const/4 v10, 0x0

    move-object v13, v3

    move/from16 v3, v21

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 268
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, v12

    .line 270
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 271
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v9, v2

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 272
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    add-float/2addr v10, v2

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 273
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 274
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    add-float/2addr v9, v2

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 275
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v10, v2

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 276
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 277
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 278
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 279
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 280
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v6}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 281
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iget-wide v13, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->born:J

    sub-long/2addr v8, v13

    const-wide/16 v13, 0xe10

    rem-long/2addr v8, v13

    long-to-float v6, v8

    const/high16 v8, 0x45610000    # 3600.0f

    div-float/2addr v6, v8

    neg-float v8, v11

    const v9, 0x3e99999a    # 0.3f

    mul-float/2addr v8, v9

    mul-float/2addr v6, v11

    const v9, 0x3fe66666    # 1.8f

    mul-float/2addr v6, v9

    add-float/2addr v8, v6

    .line 283
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->gloss:Landroid/graphics/Paint;

    new-instance v24, Landroid/graphics/LinearGradient;

    sub-float v25, v8, v12

    add-float v27, v8, v12

    const v8, 0x66eed2fd

    const v9, 0xffffff

    filled-new-array {v9, v8, v9}, [I

    move-result-object v29

    const/16 v30, 0x0

    sget-object v31, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v26, 0x0

    const/16 v28, 0x0

    invoke-direct/range {v24 .. v31}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v8, v24

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 284
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->gloss:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v8}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 285
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    const/high16 v8, 0x22000000

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 286
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    const v8, 0x3fcccccd    # 1.6f

    mul-float/2addr v8, v12

    sub-float/2addr v6, v8

    :goto_0
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    add-float/2addr v8, v12

    cmpg-float v8, v6, v8

    if-gez v8, :cond_0

    .line 287
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v8}, Landroid/graphics/Path;->reset()V

    .line 288
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v8, v6, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 289
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    const/high16 v9, 0x40800000    # 4.0f

    mul-float/2addr v9, v7

    add-float/2addr v9, v6

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 290
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    add-float/2addr v9, v12

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 291
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    add-float v9, v6, v12

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 292
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 293
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float v8, v7, v16

    add-float/2addr v6, v8

    goto :goto_0

    .line 295
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 296
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    const v8, 0x3f99999a    # 1.2f

    mul-float/2addr v8, v7

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 297
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    const v8, -0x4345c

    iget v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    invoke-static {v8, v3, v9}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 298
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 299
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    invoke-virtual {v3, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 300
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v2

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    invoke-virtual {v3, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 301
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    add-float/2addr v8, v2

    invoke-virtual {v3, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 302
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v3, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 303
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    add-float/2addr v6, v2

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v3, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 304
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v8, v2

    invoke-virtual {v3, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 305
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 306
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 307
    invoke-virtual {v0, v4, v5}, Lru/stalker/anomaly/CopWidgets$MenuTile;->postInvalidateDelayed(J)V

    const/high16 v8, 0x40a00000    # 5.0f

    const v10, -0x54981

    const v13, -0x1776c4

    goto/16 :goto_3

    .line 309
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->born:J

    sub-long/2addr v2, v8

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v8, v2, v3

    const v2, 0x3fd9999a    # 1.7f

    mul-float/2addr v2, v8

    .line 310
    iget v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->kind:I

    int-to-float v3, v3

    const v9, 0x3fa66666    # 1.3f

    mul-float/2addr v3, v9

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    add-float v9, v2, v3

    .line 311
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    new-instance v24, Landroid/graphics/LinearGradient;

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    const v13, -0x1ff0e2d7

    iget v14, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    const v15, -0x2febedf0

    invoke-static {v15, v13, v14}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v13

    const v14, -0x1ff9f0ea

    iget v15, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    const v4, -0x27f8f8f8

    invoke-static {v4, v14, v15}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v4

    filled-new-array {v13, v4}, [I

    move-result-object v29

    const/16 v30, 0x0

    sget-object v31, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v25, 0x0

    const/16 v27, 0x0

    move/from16 v26, v3

    move/from16 v28, v10

    invoke-direct/range {v24 .. v31}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v24

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 312
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 313
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 314
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    const v3, 0xaffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 315
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    move v3, v2

    :goto_1
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    cmpg-float v2, v3, v2

    const/high16 v10, 0x40400000    # 3.0f

    if-gez v2, :cond_2

    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v7

    add-float/2addr v5, v3

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->fill:Landroid/graphics/Paint;

    const v13, -0x1776c4

    const-wide/16 v14, 0x21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    mul-float/2addr v10, v7

    add-float/2addr v3, v10

    move-object/from16 v1, p1

    goto :goto_1

    :cond_2
    const v13, -0x1776c4

    const-wide/16 v14, 0x21

    .line 316
    iget v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->kind:I

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    add-float/2addr v8, v1

    const/high16 v20, 0x40a00000    # 5.0f

    rem-float v8, v8, v20

    div-float v8, v8, v20

    const v19, 0x3eb33333    # 0.35f

    cmpg-float v1, v8, v19

    if-gez v1, :cond_3

    .line 318
    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    div-float v8, v8, v19

    mul-float/2addr v2, v8

    add-float/2addr v1, v2

    .line 319
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->gloss:Landroid/graphics/Paint;

    new-instance v23, Landroid/graphics/LinearGradient;

    mul-float v3, v7, v17

    sub-float v3, v1, v3

    mul-float v4, v7, v18

    add-float v5, v1, v4

    const v1, 0x30e8893c

    const v4, 0xe8893c

    filled-new-array {v4, v1, v4}, [I

    move-result-object v28

    const/16 v29, 0x0

    sget-object v30, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v24, 0x0

    const/16 v26, 0x0

    move/from16 v25, v3

    move/from16 v27, v5

    invoke-direct/range {v23 .. v30}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v1, v23

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 320
    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->gloss:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v8, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_3
    move-object/from16 v1, p1

    move/from16 v8, v20

    .line 322
    :goto_2
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 323
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    mul-float v4, v9, v19

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v4, 0x55e8893c

    const v5, -0x331776c4

    invoke-static {v4, v5, v3}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 324
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 325
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    mul-float v3, v7, v18

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 326
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    const v3, -0x54981

    invoke-static {v13, v3, v9}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    mul-float/2addr v9, v10

    add-float v9, v9, v16

    mul-float/2addr v9, v7

    .line 328
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v9

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    move/from16 v22, v3

    move v3, v4

    move v4, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    move/from16 v10, v22

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 329
    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    add-float v5, v1, v9

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 330
    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float v2, v1, v9

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 331
    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v3, v1, v9

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->stroke:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 332
    invoke-virtual {v0, v14, v15}, Lru/stalker/anomaly/CopWidgets$MenuTile;->postInvalidateDelayed(J)V

    .line 335
    :goto_3
    iget-boolean v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->featured:Z

    const v3, -0xf9ede6

    if-eqz v2, :cond_4

    move v2, v3

    goto :goto_4

    :cond_4
    iget v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    invoke-static {v13, v10, v2}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v2

    .line 336
    :goto_4
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 337
    iget-boolean v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->featured:Z

    if-eqz v2, :cond_5

    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_5

    .line 338
    :cond_5
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v8}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v4

    const v5, -0x661776c4

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v6, v6, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 339
    :goto_5
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->icon:Landroid/graphics/Paint;

    iget-boolean v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->featured:Z

    if-eqz v4, :cond_6

    const v4, 0x400ccccd    # 2.2f

    goto :goto_6

    :cond_6
    const v4, 0x3ff33333    # 1.9f

    :goto_6
    mul-float/2addr v4, v7

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 340
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    iget-boolean v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->featured:Z

    if-eqz v4, :cond_7

    goto :goto_7

    :cond_7
    const v3, -0x141b11

    iget v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->press:F

    invoke-static {v3, v10, v4}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v3

    :goto_7
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 341
    iget-boolean v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->featured:Z

    if-eqz v2, :cond_8

    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 342
    :cond_8
    iget-boolean v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->featured:Z

    if-eqz v2, :cond_c

    const v2, 0x3eeb851f    # 0.46f

    mul-float/2addr v2, v12

    .line 344
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const v4, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v12

    add-float/2addr v3, v4

    div-float v4, v12, v18

    invoke-direct {v0, v1, v3, v4, v2}, Lru/stalker/anomaly/CopWidgets$MenuTile;->drawIcon(Landroid/graphics/Canvas;FFF)V

    .line 345
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const v3, 0x3f933333    # 1.15f

    mul-float/2addr v3, v12

    add-float/2addr v2, v3

    .line 346
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    .line 347
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->note:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    const v3, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v3, v12

    goto :goto_8

    .line 348
    :cond_9
    iget v5, v3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v5, v12, v5

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    sub-float/2addr v5, v3

    div-float v3, v5, v18

    .line 349
    :goto_8
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v2

    const v8, 0x3e8f5c29    # 0.28f

    mul-float/2addr v8, v12

    sub-float/2addr v6, v8

    .line 350
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->label:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    cmpl-float v8, v8, v6

    if-lez v8, :cond_a

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    mul-float/2addr v6, v5

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->label:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v9

    div-float/2addr v6, v9

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 351
    :cond_a
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->label:Ljava/lang/String;

    invoke-static {v6}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v2, v3, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 352
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    if-nez v4, :cond_b

    .line 354
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->sub:Landroid/graphics/Paint;

    const v5, -0x33f9e4d6    # -3.5155112E7f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 355
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->note:Ljava/lang/String;

    new-instance v5, Landroid/text/TextPaint;

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->sub:Landroid/graphics/Paint;

    invoke-direct {v5, v6}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    mul-float v7, v7, v17

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v2

    const v8, 0x3dcccccd    # 0.1f

    mul-float/2addr v12, v8

    sub-float/2addr v6, v12

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v5, v6, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 356
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    .line 355
    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->sub:Landroid/graphics/Paint;

    .line 356
    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->sub:Landroid/graphics/Paint;

    .line 355
    invoke-virtual {v1, v4, v2, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_b
    return-void

    :cond_c
    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v12

    const v3, 0x3e851eb8    # 0.26f

    mul-float/2addr v3, v11

    .line 359
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    div-float v3, v11, v18

    const v4, 0x3ec28f5c    # 0.38f

    mul-float/2addr v4, v12

    .line 360
    invoke-direct {v0, v1, v3, v4, v2}, Lru/stalker/anomaly/CopWidgets$MenuTile;->drawIcon(Landroid/graphics/Canvas;FFF)V

    .line 361
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->label:Ljava/lang/String;

    mul-float v7, v7, v17

    sub-float v3, v11, v7

    .line 363
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    .line 364
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    cmpl-float v6, v4, v3

    if-lez v6, :cond_d

    .line 365
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    mul-float/2addr v3, v5

    div-float/2addr v3, v4

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 366
    :cond_d
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float/2addr v11, v2

    div-float v11, v11, v18

    const v2, 0x3f51eb85    # 0.82f

    mul-float/2addr v12, v2

    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v11, v12, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 367
    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$MenuTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 241
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->animatePress(F)V

    goto :goto_0

    .line 242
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

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->animatePress(F)V

    .line 243
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method setLabel(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    .line 235
    const-string p1, ""

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->label:Ljava/lang/String;

    .line 236
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->invalidate()V

    return-void
.end method

.method setNote(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    .line 230
    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lru/stalker/anomaly/CopWidgets$MenuTile;->note:Ljava/lang/String;

    .line 231
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$MenuTile;->invalidate()V

    return-void
.end method
