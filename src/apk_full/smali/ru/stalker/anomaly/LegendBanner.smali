.class final Lru/stalker/anomaly/LegendBanner;
.super Landroid/view/View;
.source "LegendBanner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/LegendBanner$Big;
    }
.end annotation


# static fields
.field private static final ASH:I = -0x5c5855

.field static final ESCAPE:I = 0x2

.field private static final GOLD:I = -0xd4dcd

.field private static final GOLD_HI:I = -0x2c96

.field static final HUNT:I = 0x0

.field private static final HUNT_SEC:J = 0xe10L

.field private static final IN:J = 0x1a4L

.field static final KILL:I = 0x1

.field private static final OUT:J = 0x1ccL

.field private static final PUBLIC_SHOW:J = 0x2710L

.field private static final RED:I = -0x1acdd5

.field private static final RED_HI:I = -0xa5bc

.field private static final SEEN:Ljava/lang/String; = "legend_seen"

.field private static final SEEN_SOON:Ljava/lang/String; = "legend_soon_seen"

.field static final WON:I = 0x3


# instance fields
.field private final coin:Lru/stalker/anomaly/ShopPage$TokenDrawable;

.field private cur:Lru/stalker/anomaly/LegendBanner$Big;

.field private eAngle:F

.field private eBorn:J

.field private eDist:I

.field private eKey:Ljava/lang/String;

.field private eKind:Ljava/lang/String;

.field private eState:I

.field private engineRead:Z

.field private final faces:Lru/stalker/anomaly/Legends$Faces;

.field private final grey:Landroid/graphics/ColorMatrixColorFilter;

.field private final hideBtn:Landroid/graphics/RectF;

.field private hideShown:Z

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private pillAt:J

.field private pillHidden:Z

.field private pillShown:Z

.field private plaqueScale:F

.field private final prefs:Landroid/content/SharedPreferences;

.field private pubAt:J

.field private pubKey:Ljava/lang/String;

.field private publicOn:Z

.field private final queue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lru/stalker/anomaly/LegendBanner$Big;",
            ">;"
        }
    .end annotation
.end field

.field private final r:Landroid/graphics/RectF;

.field private final redraw:Ljava/lang/Runnable;

.field private reward:I

.field private final rr:Landroid/graphics/RectF;

.field private shownAngle:F

.field private shownAt:J

.field private soonKind:Ljava/lang/String;

.field private test:Z

.field private final vib:Landroid/os/Vibrator;

.field private vibro:Z

.field private view:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 106
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 75
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->queue:Ljava/util/ArrayDeque;

    .line 76
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    .line 77
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->rr:Landroid/graphics/RectF;

    .line 78
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    .line 81
    new-instance v0, Lru/stalker/anomaly/ShopPage$TokenDrawable;

    invoke-direct {v0}, Lru/stalker/anomaly/ShopPage$TokenDrawable;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->coin:Lru/stalker/anomaly/ShopPage$TokenDrawable;

    .line 84
    new-instance v0, Lru/stalker/anomaly/LegendBanner$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LegendBanner$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/LegendBanner;)V

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->redraw:Ljava/lang/Runnable;

    .line 95
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->eKey:Ljava/lang/String;

    const-string v0, "bloodsucker"

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->eKind:Ljava/lang/String;

    const/4 v1, -0x1

    .line 96
    iput v1, p0, Lru/stalker/anomaly/LegendBanner;->eDist:I

    const/16 v1, 0x3e8

    .line 101
    iput v1, p0, Lru/stalker/anomaly/LegendBanner;->reward:I

    const/4 v1, 0x1

    .line 102
    iput-boolean v1, p0, Lru/stalker/anomaly/LegendBanner;->publicOn:Z

    iput-boolean v1, p0, Lru/stalker/anomaly/LegendBanner;->vibro:Z

    .line 103
    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->soonKind:Ljava/lang/String;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 318
    iput v0, p0, Lru/stalker/anomaly/LegendBanner;->plaqueScale:F

    .line 338
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    .line 107
    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->plaqueScale(Landroid/content/Context;)F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LegendBanner;->plaqueScale:F

    const/4 v0, 0x0

    .line 108
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LegendBanner;->setClickable(Z)V

    .line 109
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LegendBanner;->setFocusable(Z)V

    .line 110
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->prefs:Landroid/content/SharedPreferences;

    .line 112
    new-instance v0, Lru/stalker/anomaly/Legends$Faces;

    invoke-direct {v0, p1}, Lru/stalker/anomaly/Legends$Faces;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->faces:Lru/stalker/anomaly/Legends$Faces;

    .line 113
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v1, 0x0

    .line 114
    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 115
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    iput-object v1, p0, Lru/stalker/anomaly/LegendBanner;->grey:Landroid/graphics/ColorMatrixColorFilter;

    .line 116
    const-string v0, "vibrator"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Vibrator;

    iput-object p1, p0, Lru/stalker/anomaly/LegendBanner;->vib:Landroid/os/Vibrator;

    return-void
.end method

.method private static bump(FF)F
    .locals 0

    sub-float/2addr p0, p1

    const p1, 0x3d75c28f    # 0.06f

    div-float/2addr p0, p1

    neg-float p1, p0

    mul-float/2addr p1, p0

    float-to-double p0, p1

    .line 746
    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private buzz(I)V
    .locals 11

    .line 305
    iget-boolean v0, p0, Lru/stalker/anomaly/LegendBanner;->vibro:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->vib:Landroid/os/Vibrator;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x4

    const-wide/16 v7, 0x5a

    if-nez p1, :cond_1

    const/16 p1, 0x8

    .line 307
    new-array p1, p1, [J

    aput-wide v3, p1, v5

    const-wide/16 v3, 0x3c

    aput-wide v3, p1, v2

    const-wide/16 v9, 0x6e

    aput-wide v9, p1, v1

    aput-wide v7, p1, v0

    const-wide/16 v0, 0x208

    aput-wide v0, p1, v6

    const/4 v0, 0x5

    aput-wide v3, p1, v0

    const/4 v0, 0x6

    aput-wide v9, p1, v0

    const/4 v0, 0x7

    aput-wide v7, p1, v0

    goto :goto_0

    :cond_1
    new-array p1, v6, [J

    aput-wide v3, p1, v5

    const-wide/16 v3, 0x78

    aput-wide v3, p1, v2

    aput-wide v7, p1, v1

    const-wide/16 v1, 0xdc

    aput-wide v1, p1, v0

    .line 309
    :goto_0
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->vib:Landroid/os/Vibrator;

    const/4 v1, -0x1

    invoke-static {p1, v1}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_1
    return-void
.end method

.method private chipWidth(IF)F
    .locals 4

    .line 665
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v1, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 666
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 667
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v1, 0x3ca3d70a    # 0.02f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, p2

    add-float/2addr v0, p2

    const/high16 v1, 0x40a00000    # 5.0f

    .line 668
    invoke-direct {p0, v1}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    int-to-long v2, p1

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "+"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    add-float/2addr v0, p1

    const p1, 0x3f0ccccd    # 0.55f

    mul-float/2addr p2, p1

    add-float/2addr v0, p2

    return v0
.end method

.method private cut(Ljava/lang/String;F)Ljava/lang/String;
    .locals 3

    if-nez p1, :cond_0

    .line 732
    const-string p1, ""

    return-object p1

    .line 733
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_1

    return-object p1

    .line 734
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    const-string v2, "\u2026"

    if-le v0, v1, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, p2

    if-lez v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 735
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private dp(F)F
    .locals 1

    .line 316
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendBanner;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    iget v0, p0, Lru/stalker/anomaly/LegendBanner;->plaqueScale:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawBig(Landroid/graphics/Canvas;Lru/stalker/anomaly/LegendBanner$Big;JJ)V
    .locals 41

    move-object/from16 v0, p0

    move-object/from16 v8, p2

    move-wide/from16 v9, p3

    const-wide/16 v1, 0x1a4

    cmp-long v3, v9, v1

    const/high16 v7, 0x3f800000    # 1.0f

    if-gez v3, :cond_0

    long-to-float v1, v9

    const/high16 v2, 0x43d20000    # 420.0f

    div-float/2addr v1, v2

    .line 420
    invoke-static {v1}, Lru/stalker/anomaly/LegendBanner;->ease(F)F

    move-result v1

    :goto_0
    move v11, v1

    goto :goto_1

    :cond_0
    add-long v3, p5, v1

    cmp-long v3, v9, v3

    if-lez v3, :cond_1

    sub-long v1, v9, v1

    sub-long v1, v1, p5

    long-to-float v1, v1

    const/high16 v2, 0x43e60000    # 460.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Lru/stalker/anomaly/LegendBanner;->ease(F)F

    move-result v1

    sub-float v1, v7, v1

    goto :goto_0

    :cond_1
    move v11, v7

    .line 421
    :goto_1
    iget v1, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-ne v1, v15, :cond_2

    const v1, -0xd4dcd

    goto :goto_2

    :cond_2
    iget v1, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    if-ne v1, v14, :cond_3

    const v1, -0x5c5855

    goto :goto_2

    :cond_3
    const v1, -0x1acdd5

    .line 422
    :goto_2
    invoke-virtual {v0}, Lru/stalker/anomaly/LegendBanner;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Lru/stalker/anomaly/LegendBanner;->getHeight()I

    move-result v4

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v5, v11

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 424
    iget-boolean v5, v8, Lru/stalker/anomaly/LegendBanner$Big;->me:Z

    const/4 v12, 0x0

    move/from16 v16, v7

    const/4 v7, 0x3

    const/4 v13, 0x0

    if-eqz v5, :cond_9

    iget v5, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    if-eq v5, v14, :cond_9

    const-wide/16 v18, 0xd48

    cmp-long v5, v9, v18

    if-gez v5, :cond_9

    const-wide/16 v18, 0xa8c

    cmp-long v5, v9, v18

    if-gez v5, :cond_4

    move/from16 v5, v16

    goto :goto_3

    :cond_4
    sub-long v14, v9, v18

    long-to-float v5, v14

    const/high16 v14, 0x442f0000    # 700.0f

    div-float/2addr v5, v14

    sub-float v5, v16, v5

    .line 426
    :goto_3
    iget v14, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    if-nez v14, :cond_5

    invoke-static {v9, v10}, Lru/stalker/anomaly/LegendBanner;->heartbeat(J)F

    move-result v14

    goto :goto_5

    :cond_5
    long-to-float v14, v9

    iget v15, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    if-ne v15, v7, :cond_6

    const v15, 0x45228000    # 2600.0f

    goto :goto_4

    :cond_6
    const/high16 v15, 0x44af0000    # 1400.0f

    :goto_4
    div-float/2addr v14, v15

    sub-float v14, v16, v14

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 427
    :goto_5
    iget-object v15, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v18, 0x40000000    # 2.0f

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v15, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 428
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/RadialGradient;

    int-to-float v15, v3

    div-float v21, v15, v18

    move/from16 v19, v5

    int-to-float v5, v4

    div-float v22, v5, v18

    move/from16 v23, v14

    int-to-double v13, v3

    int-to-double v7, v4

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    double-to-float v4, v7

    const v7, 0x3f147ae1    # 0.58f

    mul-float/2addr v4, v7

    move-object/from16 v8, p2

    .line 429
    iget v7, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v13, 0x1

    if-ne v7, v13, :cond_7

    const v7, -0xd4dcd

    goto :goto_6

    :cond_7
    const v7, -0x2fe5f0

    :goto_6
    iget v14, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    if-ne v14, v13, :cond_8

    const/16 v13, 0x5a

    goto :goto_7

    :cond_8
    const/16 v13, 0x96

    :goto_7
    int-to-float v13, v13

    mul-float v13, v13, v23

    mul-float v13, v13, v19

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v7, v13}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v7

    filled-new-array {v12, v12, v7}, [I

    move-result-object v24

    const/4 v7, 0x3

    new-array v13, v7, [F

    fill-array-data v13, :array_0

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v23, v4

    move-object/from16 v25, v13

    invoke-direct/range {v20 .. v26}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v20

    .line 428
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move v2, v3

    const/4 v3, 0x0

    move v7, v6

    .line 431
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    move v4, v2

    const/4 v2, 0x0

    move v13, v1

    move v14, v7

    move-object/from16 v1, p1

    move v7, v4

    move v4, v15

    move/from16 v15, v18

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 432
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_8

    :cond_9
    move v13, v1

    move v7, v3

    move v14, v6

    const/high16 v15, 0x40000000    # 2.0f

    move-object/from16 v1, p1

    :goto_8
    int-to-float v2, v7

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v3, v2

    const/high16 v4, 0x44070000    # 540.0f

    .line 434
    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v17

    const/high16 v3, 0x42c00000    # 96.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v18

    sub-float v2, v2, v17

    div-float v7, v2, v15

    const/high16 v2, 0x41400000    # 12.0f

    .line 435
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v3

    sub-float v4, v16, v11

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    add-float v5, v18, v5

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    .line 436
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    add-float v5, v7, v17

    add-float v6, v3, v18

    invoke-virtual {v4, v7, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 437
    iget v4, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    if-nez v4, :cond_a

    const v4, -0xdcbf2f6

    :goto_9
    move/from16 v32, v4

    goto :goto_a

    :cond_a
    iget v4, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v2, 0x1

    if-ne v4, v2, :cond_b

    const v4, -0xdd7e7f5

    goto :goto_9

    :cond_b
    iget v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v4, 0x3

    if-ne v2, v4, :cond_c

    const v4, -0xddbf9fa

    goto :goto_9

    :cond_c
    const v4, -0xde3e1e0

    goto :goto_9

    .line 438
    :goto_a
    iget v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    if-nez v2, :cond_d

    const v2, -0xdeffafb

    :goto_b
    move/from16 v33, v2

    goto :goto_c

    :cond_d
    iget v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v4, 0x1

    if-ne v2, v4, :cond_e

    const v2, -0xdf0f3fa

    goto :goto_b

    :cond_e
    iget v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v4, 0x3

    if-ne v2, v4, :cond_f

    const v2, -0xdf7fdfe

    goto :goto_b

    :cond_f
    const v2, -0xdf4f3f3

    goto :goto_b

    .line 439
    :goto_c
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 440
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    new-instance v27, Landroid/graphics/LinearGradient;

    const/16 v30, 0x0

    sget-object v34, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v28, 0x0

    move/from16 v29, v3

    move/from16 v31, v6

    invoke-direct/range {v27 .. v34}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v6, v27

    move/from16 v4, v31

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 441
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 442
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    const/high16 v6, 0x40e00000    # 7.0f

    move/from16 v19, v15

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v15

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v12

    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v15, v12, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 443
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 445
    iget v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const v6, 0x3f1eb852    # 0.62f

    if-nez v2, :cond_11

    .line 446
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    mul-float v2, v17, v6

    add-float/2addr v2, v7

    .line 447
    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 448
    iget-object v15, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    move/from16 v22, v6

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float v23, v11, v6

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v6

    const v12, -0x1acdd5

    invoke-static {v12, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v6

    invoke-virtual {v15, v6}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v2, v2, v18

    :goto_d
    cmpg-float v6, v2, v5

    if-gez v6, :cond_10

    .line 450
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    .line 451
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {v6, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 452
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v15

    add-float/2addr v15, v2

    invoke-virtual {v6, v15, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 453
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v15

    add-float/2addr v15, v2

    add-float v15, v15, v18

    invoke-virtual {v6, v15, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 454
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    add-float v12, v2, v18

    invoke-virtual {v6, v12, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 455
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    .line 456
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    iget-object v12, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v12}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/high16 v6, 0x41b00000    # 22.0f

    .line 449
    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v12

    add-float/2addr v2, v12

    goto :goto_d

    .line 458
    :cond_10
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_e

    :cond_11
    move/from16 v22, v6

    .line 461
    :goto_e
    iget v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v6, 0x2

    move v15, v13

    const p6, 0x3f19999a    # 0.6f

    if-ne v2, v6, :cond_12

    const v2, 0x3f19999a    # 0.6f

    goto :goto_f

    :cond_12
    long-to-double v12, v9

    const-wide v24, 0x3f80624dd2f1a9fcL    # 0.008

    mul-double v12, v12, v24

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v2, v12

    const v6, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v6

    add-float v2, v2, v22

    .line 462
    :goto_f
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 463
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v13

    invoke-virtual {v6, v13}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 464
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v13, 0x42180000    # 38.0f

    mul-float/2addr v13, v11

    mul-float/2addr v13, v2

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v15, v13}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v13

    invoke-virtual {v6, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 465
    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    const/high16 v13, 0x40e00000    # 7.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v12

    move/from16 v24, v2

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    iget-object v13, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v12, v2, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 466
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v12, 0x3fb33333    # 1.4f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 467
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x43500000    # 208.0f

    mul-float/2addr v6, v11

    mul-float v6, v6, v24

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v15, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 468
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    const/high16 v13, 0x40e00000    # 7.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v6

    move/from16 v21, v12

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v12

    iget-object v13, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v12, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 469
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 470
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-static {v15, v14}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 471
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    add-float/2addr v2, v7

    const v6, 0x3ee66666    # 0.45f

    mul-float v6, v6, v17

    add-float/2addr v6, v7

    const/high16 v12, 0x40200000    # 2.5f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v12

    add-float/2addr v12, v3

    move/from16 v31, v4

    move v4, v6

    iget-object v6, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    move v13, v12

    move v12, v5

    move v5, v13

    const/high16 v13, 0x40e00000    # 7.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v29, v3

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v24, v18, v2

    const/high16 v2, 0x41600000    # 14.0f

    .line 473
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v3

    add-float/2addr v3, v7

    div-float v25, v24, v19

    add-float v3, v3, v25

    div-float v4, v18, v19

    add-float v4, v29, v4

    .line 474
    iget v5, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_13

    .line 475
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 476
    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    invoke-virtual {v1, v5}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    const v5, 0x3f733333    # 0.95f

    mul-float v5, v5, v24

    move-wide/from16 v39, v9

    move v10, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move-wide/from16 v5, v39

    move v9, v7

    move v7, v14

    .line 477
    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/LegendBanner;->rays(Landroid/graphics/Canvas;FFFJI)V

    move v4, v3

    move v6, v7

    move v3, v2

    .line 478
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_10

    :cond_13
    move v10, v2

    move v9, v7

    move v6, v14

    .line 480
    :goto_10
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    new-instance v32, Landroid/graphics/RadialGradient;

    const v5, 0x3f59999a    # 0.85f

    mul-float v35, v24, v5

    const/high16 v5, 0x430c0000    # 140.0f

    mul-float/2addr v5, v11

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v15, v5}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v36

    const/4 v5, 0x0

    invoke-static {v15, v5}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v37

    sget-object v38, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v33, v3

    move/from16 v34, v4

    invoke-direct/range {v32 .. v38}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v7, v32

    move/from16 v14, v35

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 481
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v14, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 482
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 483
    iget-object v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->face:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_14

    iget-object v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->face:Landroid/graphics/Bitmap;

    move v14, v11

    move/from16 v5, v25

    move-wide/from16 v10, p3

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/LegendBanner;->face(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_12

    :cond_14
    move v14, v11

    move/from16 v24, v25

    move-wide/from16 v10, p3

    .line 484
    iget-object v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->monster:Ljava/lang/String;

    iget v0, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_15

    const/4 v7, 0x1

    goto :goto_11

    :cond_15
    move v7, v5

    :goto_11
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, v24

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/LegendBanner;->portrait(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZ)V

    .line 485
    :goto_12
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 486
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    move/from16 v7, v19

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 487
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-static {v15, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 488
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 489
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const-wide/16 v24, 0x528

    cmp-long v2, v10, v24

    if-gez v2, :cond_16

    long-to-float v2, v10

    const/high16 v7, 0x43520000    # 210.0f

    sub-float/2addr v2, v7

    const/high16 v7, 0x44610000    # 900.0f

    div-float/2addr v2, v7

    const/4 v7, 0x0

    .line 492
    invoke-static {v7, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float v2, v2, v21

    const v7, 0x3e4ccccd    # 0.2f

    sub-float/2addr v2, v7

    mul-float v2, v2, v17

    add-float v28, v9, v2

    .line 493
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    new-instance v27, Landroid/graphics/LinearGradient;

    const v7, 0x3e3851ec    # 0.18f

    mul-float v17, v17, v7

    add-float v30, v28, v17

    const v7, 0x2cfff2c8

    const v9, 0xffffff

    const v10, 0xffffff

    filled-new-array {v10, v7, v9}, [I

    move-result-object v32

    const/16 v33, 0x0

    sget-object v34, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v27 .. v34}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v7, v27

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 495
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v7

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v9

    iget-object v10, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v9, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 496
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_16
    const/high16 v10, 0x41600000    # 14.0f

    .line 499
    invoke-direct {v0, v10}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    sub-float v2, v12, v2

    add-float/2addr v3, v5

    invoke-direct {v0, v10}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    add-float v7, v3, v5

    .line 500
    iget v3, v8, Lru/stalker/anomaly/LegendBanner$Big;->reward:I

    if-lez v3, :cond_17

    iget v3, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v5, 0x2

    if-eq v3, v5, :cond_17

    move v3, v4

    iget v4, v8, Lru/stalker/anomaly/LegendBanner$Big;->reward:I

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    move/from16 v39, v6

    move v6, v5

    move/from16 v5, v39

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/LegendBanner;->reward(Landroid/graphics/Canvas;FFIIF)F

    move-result v3

    move v6, v5

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    goto :goto_13

    :cond_17
    const/4 v3, 0x0

    :goto_13
    sub-float/2addr v2, v3

    sub-float/2addr v2, v7

    .line 502
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 503
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 504
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 505
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v4, 0x3e75c28f    # 0.24f

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 506
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v4, -0x5c5855

    if-ne v15, v4, :cond_18

    const v4, -0x373330

    goto :goto_14

    :cond_18
    iget v4, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v13, 0x1

    if-ne v4, v13, :cond_19

    const/16 v4, -0x2c96

    goto :goto_14

    :cond_19
    const v4, -0xa5bc

    :goto_14
    invoke-static {v4, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 507
    iget-object v3, v8, Lru/stalker/anomaly/LegendBanner$Big;->head:Ljava/lang/String;

    if-eqz v3, :cond_1a

    iget-object v3, v8, Lru/stalker/anomaly/LegendBanner$Big;->head:Ljava/lang/String;

    goto :goto_15

    :cond_1a
    const-string v3, "\u041b\u0415\u0413\u0415\u041d\u0414\u042b \u0417\u041e\u041d\u042b"

    :goto_15
    invoke-static {v3}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, 0x3e947ae1    # 0.29f

    mul-float v4, v4, v18

    add-float v4, v29, v4

    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v7, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 508
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v4, 0x3cf5c28f    # 0.03f

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 509
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41a80000    # 21.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 510
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    iget v4, v8, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1b

    const v4, -0x2a2827

    goto :goto_16

    :cond_1b
    const v4, -0xa142f

    :goto_16
    invoke-static {v4, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 511
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    iget-object v4, v8, Lru/stalker/anomaly/LegendBanner$Big;->title:Ljava/lang/String;

    invoke-static {v3, v4, v2}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 512
    iget-object v3, v8, Lru/stalker/anomaly/LegendBanner$Big;->title:Ljava/lang/String;

    const v4, 0x3f170a3d    # 0.59f

    mul-float v4, v4, v18

    add-float v4, v29, v4

    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v7, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 513
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 514
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 515
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 516
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v4, -0x3b4662

    invoke-static {v4, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 517
    iget-object v3, v8, Lru/stalker/anomaly/LegendBanner$Big;->sub:Ljava/lang/String;

    invoke-direct {v0, v3, v2}, Lru/stalker/anomaly/LegendBanner;->cut(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v2

    const v3, 0x3f570a3d    # 0.84f

    mul-float v18, v18, v3

    add-float v3, v29, v18

    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 518
    iget-boolean v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->me:Z

    if-nez v2, :cond_1c

    iget-object v2, v8, Lru/stalker/anomaly/LegendBanner$Big;->head:Ljava/lang/String;

    if-nez v2, :cond_1c

    cmpl-float v2, v14, p6

    if-lez v2, :cond_1c

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    add-float v2, v31, v2

    invoke-direct {v0, v1, v12, v2, v6}, Lru/stalker/anomaly/LegendBanner;->drawHide(Landroid/graphics/Canvas;FFI)V

    :cond_1c
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawHide(Landroid/graphics/Canvas;FFI)V
    .locals 5

    .line 344
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v1, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 345
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 346
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v1, 0x3df5c28f    # 0.12f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 347
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const-string v1, "\u2715  \u041d\u0415 \u041f\u041e\u041a\u0410\u0417\u042b\u0412\u0410\u0422\u042c"

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v3

    add-float/2addr v0, v3

    .line 348
    iget-object v3, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    sub-float v0, p2, v0

    add-float v4, p3, v2

    invoke-virtual {v3, v0, p3, p2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 349
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 350
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    int-to-float p3, p4

    const v0, 0x3f59999a    # 0.85f

    mul-float/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const v3, -0xedf7f8

    invoke-static {v3, v0}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v2, v0

    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v2, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 352
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 353
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 354
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr p3, v0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    const v0, -0x3b4662

    invoke-static {v0, p3}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 355
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    iget-object p3, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v2, v2, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 356
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 357
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 358
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const p3, -0x171f38

    invoke-static {p3, p4}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 359
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    iget-object p3, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    const/high16 p4, 0x40800000    # 4.0f

    invoke-direct {p0, p4}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result p4

    add-float/2addr p3, p4

    iget-object p4, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, p2, p3, p4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 360
    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 361
    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/4 p1, 0x1

    .line 362
    iput-boolean p1, p0, Lru/stalker/anomaly/LegendBanner;->hideShown:Z

    return-void
.end method

.method private drawHunt(Landroid/graphics/Canvas;JF)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 523
    iget v2, v0, Lru/stalker/anomaly/LegendBanner;->eAngle:F

    iget v3, v0, Lru/stalker/anomaly/LegendBanner;->shownAngle:F

    sub-float/2addr v2, v3

    const/high16 v4, 0x43b40000    # 360.0f

    rem-float/2addr v2, v4

    const/high16 v5, 0x44070000    # 540.0f

    add-float/2addr v2, v5

    rem-float/2addr v2, v4

    const/high16 v4, 0x43340000    # 180.0f

    sub-float/2addr v2, v4

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v4

    add-float/2addr v3, v2

    .line 524
    iput v3, v0, Lru/stalker/anomaly/LegendBanner;->shownAngle:F

    .line 525
    iget v2, v0, Lru/stalker/anomaly/LegendBanner;->eDist:I

    if-ltz v2, :cond_0

    const/16 v3, 0x14

    if-ge v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    move v8, v2

    .line 526
    iget-wide v2, v0, Lru/stalker/anomaly/LegendBanner;->eBorn:J

    const-wide/16 v4, 0xe10

    add-long/2addr v2, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 527
    const-string v4, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u00b7 "

    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->eKind:Ljava/lang/String;

    invoke-static {v5}, Lru/stalker/anomaly/Legends;->up(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, " \u0418\u0414\u0401\u0422 \u0417\u0410 \u0412\u0410\u041c\u0418"

    invoke-static {v6}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget v4, v0, Lru/stalker/anomaly/LegendBanner;->eDist:I

    if-gez v4, :cond_1

    const-string v4, "\u0414\u0410\u041b\u0415\u041a\u041e"

    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    const-string v4, "%d \u041c"

    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lru/stalker/anomaly/LegendBanner;->eDist:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "%d"

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    :goto_1
    move-object v10, v4

    .line 528
    const-string v4, "\u0443\u0439\u0434\u0451\u0442 \u0447\u0435\u0440\u0435\u0437 "

    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v6, 0x3c

    div-long v11, v2, v6

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    rem-long/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v11, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%d:%02d"

    invoke-static {v5, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/high16 v2, 0x42300000    # 44.0f

    .line 529
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v12

    const/high16 v2, 0x42080000    # 34.0f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v13

    .line 530
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 531
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v14, 0x41180000    # 9.5f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 532
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v15, 0x3e4ccccd    # 0.2f

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 533
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 534
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v5, 0x3ca3d70a    # 0.02f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 535
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x41980000    # 19.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 536
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v16

    .line 537
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v7, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 538
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 539
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v15, 0x41380000    # 11.5f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 540
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, 0x41100000    # 9.0f

    .line 541
    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v18

    add-float v18, v16, v18

    add-float v4, v18, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 542
    iget-boolean v4, v0, Lru/stalker/anomaly/LegendBanner;->test:Z

    const/high16 v15, 0x41700000    # 15.0f

    const/high16 v14, 0x41200000    # 10.0f

    if-eqz v4, :cond_2

    move/from16 v19, v7

    goto :goto_2

    :cond_2
    iget v4, v0, Lru/stalker/anomaly/LegendBanner;->reward:I

    invoke-direct {v0, v15}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    invoke-direct {v0, v4, v5}, Lru/stalker/anomaly/LegendBanner;->chipWidth(IF)F

    move-result v4

    invoke-direct {v0, v14}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    move/from16 v19, v4

    :goto_2
    add-float v4, v13, v2

    .line 543
    invoke-direct {v0, v14}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    add-float/2addr v4, v3

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v3

    add-float/2addr v4, v3

    add-float v4, v4, v19

    invoke-virtual {v0}, Lru/stalker/anomaly/LegendBanner;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v6

    const/high16 v20, 0x3f800000    # 1.0f

    sub-float v20, v20, p4

    const/high16 v7, 0x41f00000    # 30.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v7

    mul-float v20, v20, v7

    sub-float v6, v6, v20

    const/high16 v7, 0x43700000    # 240.0f

    mul-float v7, v7, p4

    .line 544
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 545
    iget-object v15, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    add-float/2addr v4, v3

    add-float v14, v6, v12

    invoke-virtual {v15, v3, v6, v4, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 546
    iget-object v14, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 547
    iget-object v14, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v15, 0x43660000    # 230.0f

    mul-float v15, v15, p4

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    move/from16 v21, v5

    const v5, -0xeaf8f9

    invoke-static {v5, v15}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v5

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 548
    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    div-float v14, v12, v21

    iget-object v15, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v14, v14, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz v8, :cond_3

    const-wide/16 v22, 0x2

    mul-long v22, v22, p2

    .line 550
    invoke-static/range {v22 .. v23}, Lru/stalker/anomaly/LegendBanner;->heartbeat(J)F

    move-result v5

    goto :goto_3

    :cond_3
    invoke-static/range {p2 .. p3}, Lru/stalker/anomaly/LegendBanner;->heartbeat(J)F

    move-result v5

    :goto_3
    move v15, v5

    .line 551
    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    move/from16 v22, v2

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 552
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v5, 0x3fa66666    # 1.3f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 553
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x430f0000    # 143.0f

    mul-float/2addr v5, v15

    const/high16 v23, 0x42e00000    # 112.0f

    add-float v5, v5, v23

    mul-float v5, v5, p4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    move/from16 v23, v8

    const v8, -0x1acdd5

    invoke-static {v8, v5}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 554
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v14, v14, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 555
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    add-float/2addr v3, v13

    div-float v2, v22, v21

    add-float/2addr v3, v2

    add-float/2addr v14, v6

    .line 557
    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v8, -0xd5f4f7

    invoke-static {v8, v7}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 558
    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v14, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 559
    iget v5, v0, Lru/stalker/anomaly/LegendBanner;->eDist:I

    if-gez v5, :cond_4

    move v5, v2

    .line 560
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->eKind:Ljava/lang/String;

    move/from16 v8, v21

    invoke-direct {v0, v8}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v21

    sub-float v21, v5, v21

    move/from16 v24, v6

    move v6, v7

    const/4 v7, 0x0

    move/from16 v17, v4

    move v4, v14

    const v8, 0x3ca3d70a    # 0.02f

    move v14, v5

    move/from16 v5, v21

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/LegendBanner;->portrait(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZ)V

    goto :goto_5

    :cond_4
    move/from16 v17, v4

    move/from16 v24, v6

    move v6, v7

    move v4, v14

    const v8, 0x3ca3d70a    # 0.02f

    move v14, v2

    .line 562
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 563
    iget v2, v0, Lru/stalker/anomaly/LegendBanner;->shownAngle:F

    invoke-virtual {v1, v2, v3, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 565
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 566
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    const v5, 0x3f28f5c3    # 0.66f

    mul-float/2addr v5, v14

    sub-float v5, v4, v5

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 567
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    const v5, 0x3ee147ae    # 0.44f

    mul-float/2addr v5, v14

    add-float v7, v3, v5

    add-float v8, v4, v5

    invoke-virtual {v2, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 568
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    const v7, 0x3e3851ec    # 0.18f

    mul-float/2addr v7, v14

    add-float/2addr v7, v4

    invoke-virtual {v2, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 569
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    sub-float v5, v3, v5

    invoke-virtual {v2, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 570
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 571
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    if-eqz v23, :cond_5

    const/4 v5, -0x1

    goto :goto_4

    :cond_5
    const v5, -0xa5bc

    :goto_4
    invoke-static {v5, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 572
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 573
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 575
    :goto_5
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 576
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v5, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 577
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x42de0000    # 111.0f

    mul-float/2addr v5, v15

    const/high16 v7, 0x43100000    # 144.0f

    add-float/2addr v5, v7

    mul-float v5, v5, p4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const v7, -0x1acdd5

    invoke-static {v7, v5}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 578
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v14, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 579
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    add-float/2addr v3, v14

    const/high16 v2, 0x41200000    # 10.0f

    .line 580
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    add-float/2addr v3, v2

    .line 581
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v5, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 582
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 583
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x41180000    # 9.5f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 584
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v5, 0x3e4ccccd    # 0.2f

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 585
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v5, -0xa5bc

    invoke-static {v5, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v12

    add-float v2, v24, v2

    .line 586
    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v3, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 587
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v8, 0x3ca3d70a    # 0.02f

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 588
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x41980000    # 19.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 589
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    if-eqz v23, :cond_7

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v5, v15, v5

    if-lez v5, :cond_6

    const/4 v8, -0x1

    goto :goto_6

    :cond_6
    const/16 v8, -0x7588

    goto :goto_6

    :cond_7
    const v8, -0xa142f

    :goto_6
    invoke-static {v8, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3f51eb85    # 0.82f

    mul-float/2addr v2, v12

    add-float v2, v24, v2

    .line 590
    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v3, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 591
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v5, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 592
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 593
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x41380000    # 11.5f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 594
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v7, -0x46516c

    invoke-static {v7, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    add-float v3, v3, v16

    const/high16 v2, 0x41100000    # 9.0f

    .line 595
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    add-float/2addr v3, v2

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v12, v2

    add-float v2, v24, v12

    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v3, v2, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    cmpl-float v2, v19, v5

    if-lez v2, :cond_8

    sub-float v2, v17, v13

    const/high16 v8, 0x40000000    # 2.0f

    .line 596
    invoke-direct {v0, v8}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v3

    sub-float/2addr v2, v3

    move v3, v4

    iget v4, v0, Lru/stalker/anomaly/LegendBanner;->reward:I

    const/high16 v5, 0x41700000    # 15.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v5

    move/from16 v25, v6

    move v6, v5

    move/from16 v5, v25

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/LegendBanner;->reward(Landroid/graphics/Canvas;FFIIF)F

    :cond_8
    return-void
.end method

.method private drawPublic(Landroid/graphics/Canvas;F)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 601
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->view:Lorg/json/JSONObject;

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 603
    :cond_0
    const-string v3, "until"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 604
    invoke-static {v2}, Lru/stalker/anomaly/Legends;->kind(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/Legends;->up(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v5, "  \u043e\u0445\u043e\u0442\u0438\u0442\u0441\u044f \u043d\u0430  "

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v5, "nick"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 605
    invoke-static {v2}, Lru/stalker/anomaly/LegendBanner;->where(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v10, 0x3c

    div-long v12, v3, v10

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    rem-long/2addr v3, v10

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v12, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%d:%02d"

    invoke-static {v7, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/high16 v3, 0x41f00000    # 30.0f

    .line 606
    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v4

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v6

    .line 607
    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v12, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v7, v12}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 608
    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v13

    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 609
    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v13, 0x3e4ccccd    # 0.2f

    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 610
    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v14

    .line 611
    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 v15, 0x0

    invoke-virtual {v7, v15}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 612
    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v11, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 613
    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v15

    invoke-virtual {v7, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 614
    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v15

    iget-object v7, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    .line 615
    iget-object v13, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v12, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v13, v12}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 616
    iget-object v12, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v13, 0x41500000    # 13.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v11

    invoke-virtual {v12, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 617
    invoke-virtual {v0}, Lru/stalker/anomaly/LegendBanner;->getWidth()I

    move-result v11

    int-to-float v11, v11

    const v12, 0x3f1eb852    # 0.62f

    mul-float/2addr v11, v12

    add-float v12, v6, v4

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v16

    add-float v16, v12, v16

    add-float v16, v16, v14

    add-float v16, v16, v15

    add-float v16, v16, v7

    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v17

    add-float v16, v16, v17

    sub-float v11, v11, v16

    const/high16 v13, 0x42200000    # 40.0f

    .line 618
    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v13

    invoke-static {v13, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    invoke-direct {v0, v5, v11}, Lru/stalker/anomaly/LegendBanner;->cut(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v11

    .line 619
    iget-object v5, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v13

    const/high16 v5, 0x41000000    # 8.0f

    .line 620
    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v16

    add-float v12, v12, v16

    add-float/2addr v12, v14

    add-float/2addr v12, v15

    add-float/2addr v12, v13

    add-float/2addr v12, v7

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v7

    add-float/2addr v12, v7

    invoke-virtual {v0}, Lru/stalker/anomaly/LegendBanner;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v12

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v5, v7

    move/from16 v16, v7

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v17

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v7, v7, p2

    move-object/from16 v18, v2

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    mul-float/2addr v7, v2

    sub-float v2, v17, v7

    const/high16 v7, 0x436b0000    # 235.0f

    mul-float v7, v7, p2

    .line 621
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    move/from16 v17, v3

    .line 622
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    add-float/2addr v12, v5

    move/from16 v19, v7

    add-float v7, v2, v17

    invoke-virtual {v3, v5, v2, v12, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 623
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    move/from16 v20, v2

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 624
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x43580000    # 216.0f

    mul-float v3, v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    move/from16 v21, v4

    const v4, -0xedf7f8

    invoke-static {v4, v3}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 625
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    div-float v3, v17, v16

    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 626
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 627
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v4, 0x3f8ccccd    # 1.1f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 628
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x43100000    # 144.0f

    mul-float v4, v4, p2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    move/from16 v17, v7

    const v7, -0x1acdd5

    invoke-static {v7, v4}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 629
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 630
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    add-float/2addr v5, v6

    div-float v4, v21, v16

    add-float/2addr v5, v4

    add-float v2, v20, v3

    .line 632
    invoke-static/range {v18 .. v18}, Lru/stalker/anomaly/Legends;->kind(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    move v6, v7

    const/4 v7, 0x0

    move/from16 v16, v4

    move v4, v2

    move-object v2, v3

    move v3, v5

    move/from16 v5, v16

    move/from16 v16, v13

    move v13, v6

    move/from16 v6, v19

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/LegendBanner;->portrait(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZ)V

    .line 633
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 634
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v7, 0x3fb33333    # 1.4f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 635
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-static {v13, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 636
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 637
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    add-float/2addr v5, v3

    const/high16 v7, 0x41000000    # 8.0f

    .line 638
    invoke-direct {v0, v7}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    add-float/2addr v5, v2

    const/high16 v2, 0x40900000    # 4.5f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    add-float/2addr v2, v4

    .line 639
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 640
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 641
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 642
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v4, 0x3e4ccccd    # 0.2f

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 643
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v4, -0xa5bc

    invoke-static {v4, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x3f000000    # 0.5f

    .line 644
    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v3

    sub-float v3, v2, v3

    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v5, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v5, v14

    .line 646
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 647
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 648
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 649
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v4, -0x46516c

    invoke-static {v4, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 650
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v5, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v5, v15

    .line 652
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v7, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 653
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x41500000    # 13.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 654
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v7, -0xa142f

    invoke-static {v7, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 655
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v5, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float v5, v5, v16

    .line 657
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v7, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 658
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 659
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-static {v4, v6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 660
    iget-object v3, v0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v5, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v2, 0x3f19999a    # 0.6f

    cmpl-float v2, p2, v2

    if-lez v2, :cond_1

    const/high16 v2, 0x40800000    # 4.0f

    .line 661
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    add-float v7, v17, v2

    invoke-direct {v0, v1, v12, v7, v6}, Lru/stalker/anomaly/LegendBanner;->drawHide(Landroid/graphics/Canvas;FFI)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static ease(F)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 750
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    sub-float p0, v0, p0

    mul-float v1, p0, p0

    mul-float/2addr v1, p0

    sub-float/2addr v0, v1

    return v0
.end method

.method private face(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V
    .locals 3

    .line 698
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 699
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 700
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p3, p4, p5, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 701
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 702
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->rr:Landroid/graphics/RectF;

    sub-float v1, p3, p5

    sub-float v2, p4, p5

    add-float/2addr p3, p5

    add-float/2addr p4, p5

    invoke-virtual {v0, v1, v2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 703
    iget-object p3, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 704
    iget-object p3, p0, Lru/stalker/anomaly/LegendBanner;->rr:Landroid/graphics/RectF;

    iget-object p4, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 p5, 0x0

    invoke-virtual {p1, p2, p5, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 705
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private static heartbeat(J)F
    .locals 2

    const-wide/16 v0, 0x3e8

    .line 740
    rem-long/2addr p0, v0

    long-to-float p0, p0

    const/high16 p1, 0x447a0000    # 1000.0f

    div-float/2addr p0, p1

    const p1, 0x3da3d70a    # 0.08f

    .line 741
    invoke-static {p0, p1}, Lru/stalker/anomaly/LegendBanner;->bump(FF)F

    move-result p1

    const v0, 0x3e99999a    # 0.3f

    invoke-static {p0, v0}, Lru/stalker/anomaly/LegendBanner;->bump(FF)F

    move-result p0

    const v0, 0x3f333333    # 0.7f

    mul-float/2addr p0, v0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private huntPill()Z
    .locals 6

    .line 323
    iget v0, p0, Lru/stalker/anomaly/LegendBanner;->eState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    iget-wide v4, p0, Lru/stalker/anomaly/LegendBanner;->eBorn:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xe10

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private kick()V
    .locals 1

    .line 300
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->redraw:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LegendBanner;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 301
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->redraw:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LegendBanner;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private myVictims()I
    .locals 3

    .line 179
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->view:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    .line 180
    const-string v1, "me"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->eKey:Ljava/lang/String;

    const-string v2, "id"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "victims"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private next()V
    .locals 2

    .line 294
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/LegendBanner$Big;

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    .line 295
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/LegendBanner;->shownAt:J

    .line 296
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendBanner;->invalidate()V

    return-void
.end method

.method private portrait(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZ)V
    .locals 9

    .line 709
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->faces:Lru/stalker/anomaly/Legends$Faces;

    iget-object v2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    if-eqz p7, :cond_0

    mul-int/lit8 p6, p6, 0x3

    div-int/lit8 p6, p6, 0x4

    :cond_0
    move v7, p6

    if-eqz p7, :cond_1

    iget-object p6, p0, Lru/stalker/anomaly/LegendBanner;->grey:Landroid/graphics/ColorMatrixColorFilter;

    goto :goto_0

    :cond_1
    const/4 p6, 0x0

    :goto_0
    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v8, p6

    invoke-virtual/range {v0 .. v8}, Lru/stalker/anomaly/Legends$Faces;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/ColorFilter;)V

    return-void
.end method

.method private publicPill()Z
    .locals 7

    .line 327
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->view:Lorg/json/JSONObject;

    .line 328
    iget-boolean v1, p0, Lru/stalker/anomaly/LegendBanner;->publicOn:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    const-string v1, "me"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "state"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "hunting"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "until"

    .line 329
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-gtz v1, :cond_0

    goto :goto_0

    .line 331
    :cond_0
    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "nick"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 332
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 333
    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->pubKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iput-object v0, p0, Lru/stalker/anomaly/LegendBanner;->pubKey:Ljava/lang/String;

    iput-wide v3, p0, Lru/stalker/anomaly/LegendBanner;->pubAt:J

    .line 334
    :cond_1
    iget-wide v0, p0, Lru/stalker/anomaly/LegendBanner;->pubAt:J

    sub-long/2addr v3, v0

    const-wide/16 v0, 0x2710

    cmp-long v0, v3, v0

    if-gez v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    :goto_0
    return v2
.end method

.method private push(Lru/stalker/anomaly/LegendBanner$Big;)V
    .locals 1

    .line 288
    iget-object v0, p1, Lru/stalker/anomaly/LegendBanner$Big;->monster:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-boolean v0, p1, Lru/stalker/anomaly/LegendBanner$Big;->me:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->eKind:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->view:Lorg/json/JSONObject;

    invoke-static {v0}, Lru/stalker/anomaly/Legends;->kind(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p1, Lru/stalker/anomaly/LegendBanner$Big;->monster:Ljava/lang/String;

    .line 289
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 290
    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    if-nez p1, :cond_2

    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->next()V

    :cond_2
    return-void
.end method

.method private rays(Landroid/graphics/Canvas;FFFJI)V
    .locals 7

    .line 713
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    long-to-float p5, p5

    const p6, 0x3ca3d70a    # 0.02f

    mul-float/2addr p5, p6

    .line 714
    invoke-virtual {p1, p5, p2, p3}, Landroid/graphics/Canvas;->rotate(FFF)V

    const p5, 0x3fcccccd    # 1.6f

    mul-float v3, p4, p5

    .line 716
    iget-object p4, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object p5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 717
    iget-object p4, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RadialGradient;

    mul-int/lit8 p7, p7, 0x70

    div-int/lit16 p7, p7, 0xff

    const/16 p5, -0x2c96

    invoke-static {p5, p7}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v4

    const p5, -0xd4dcd

    const/4 p6, 0x0

    invoke-static {p5, p6}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v5

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v1, p2

    move v2, p3

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 718
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    :goto_0
    const/16 p2, 0xc

    if-ge p6, p2, :cond_0

    int-to-double p2, p6

    const-wide p4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p2, p4

    const-wide/high16 p4, 0x4018000000000000L    # 6.0

    div-double/2addr p2, p4

    const-wide p4, 0x3fc247426bd47de3L    # 0.14279966607226333

    add-double/2addr p4, p2

    .line 721
    iget-object p7, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {p7, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 722
    iget-object p7, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v0, v4

    mul-float/2addr v0, v3

    add-float/2addr v0, v1

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    double-to-float p2, p2

    mul-float/2addr p2, v3

    add-float p3, v2, p2

    invoke-virtual {p7, v0, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 723
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-static {p4, p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float p3, v4

    mul-float/2addr p3, v3

    add-float/2addr p3, v1

    invoke-static {p4, p5}, Ljava/lang/Math;->sin(D)D

    move-result-wide p4

    double-to-float p4, p4

    mul-float/2addr p4, v3

    add-float/2addr p4, v2

    invoke-virtual {p2, p3, p4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 724
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    add-int/lit8 p6, p6, 0x1

    goto :goto_0

    .line 726
    :cond_0
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->path:Landroid/graphics/Path;

    iget-object p3, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 727
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 728
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private reward(Landroid/graphics/Canvas;FFIIF)F
    .locals 7

    int-to-long v0, p4

    .line 673
    invoke-static {v0, v1}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "+"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 674
    invoke-direct {p0, p4, p6}, Lru/stalker/anomaly/LegendBanner;->chipWidth(IF)F

    move-result p4

    const/high16 v1, 0x3fe00000    # 1.75f

    mul-float/2addr v1, p6

    .line 675
    iget-object v2, p0, Lru/stalker/anomaly/LegendBanner;->rr:Landroid/graphics/RectF;

    sub-float v3, p2, p4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    sub-float v5, p3, v1

    add-float v6, p3, v1

    invoke-virtual {v2, v3, v5, p2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 676
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 677
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    mul-int/lit16 v2, p5, 0xe8

    div-int/lit16 v2, v2, 0xff

    const v3, -0xe3eaf8

    invoke-static {v3, v2}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 678
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->rr:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 679
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 680
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v2, 0x3f99999a    # 1.2f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v2

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 681
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    mul-int/lit16 v2, p5, 0xc8

    div-int/lit16 v2, v2, 0xff

    const v3, -0xd4dcd

    invoke-static {v3, v2}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 682
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->rr:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 683
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 684
    iget-object p2, p0, Lru/stalker/anomaly/LegendBanner;->rr:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, p6

    add-float/2addr p2, v1

    .line 685
    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->coin:Lru/stalker/anomaly/ShopPage$TokenDrawable;

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v2

    div-float v3, p6, v4

    sub-float v4, p3, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-float/2addr p2, p6

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-float/2addr v3, p3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v5, v3}, Lru/stalker/anomaly/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 686
    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->coin:Lru/stalker/anomaly/ShopPage$TokenDrawable;

    invoke-virtual {v1, p5}, Lru/stalker/anomaly/ShopPage$TokenDrawable;->setAlpha(I)V

    .line 687
    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->coin:Lru/stalker/anomaly/ShopPage$TokenDrawable;

    invoke-virtual {v1, p1}, Lru/stalker/anomaly/ShopPage$TokenDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 688
    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v2, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 689
    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 690
    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const v2, 0x3ca3d70a    # 0.02f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 691
    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 692
    iget-object v1, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    const/16 v2, -0x2c96

    invoke-static {v2, p5}, Lru/stalker/anomaly/LegendBanner;->tint(II)I

    move-result p5

    invoke-virtual {v1, p5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p5, 0x40a00000    # 5.0f

    .line 693
    invoke-direct {p0, p5}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result p5

    add-float/2addr p2, p5

    const p5, 0x3eb851ec    # 0.36f

    mul-float/2addr p6, p5

    add-float/2addr p3, p6

    iget-object p5, p0, Lru/stalker/anomaly/LegendBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p3, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return p4
.end method

.method private static tint(II)I
    .locals 1

    const/16 v0, 0xff

    .line 320
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static tr(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 119
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static where(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 4

    .line 257
    const-string v0, "place"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 258
    const-string v1, "game"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "soc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_1
    const-string v1, "cop"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_2
    const-string v1, "ts"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_3
    const-string v1, "cs"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_4
    const-string v1, "anomaly"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    .line 264
    :goto_0
    const-string p0, ""

    packed-switch v2, :pswitch_data_0

    move-object v1, p0

    goto :goto_1

    .line 259
    :pswitch_0
    const-string v1, "\u00ab\u0422\u0435\u043d\u044c \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb"

    goto :goto_1

    .line 260
    :pswitch_1
    const-string v1, "\u00ab\u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb"

    goto :goto_1

    .line 263
    :pswitch_2
    const-string v1, "\u00abTrue Stalker\u00bb"

    goto :goto_1

    .line 261
    :pswitch_3
    const-string v1, "\u00ab\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e\u00bb"

    goto :goto_1

    .line 262
    :pswitch_4
    const-string v1, "Anomaly"

    .line 267
    :goto_1
    const-string v2, "\u00ab"

    invoke-virtual {v1, v2, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u00bb"

    invoke-virtual {v2, v3, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 268
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    move-object v1, p0

    .line 269
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v0, v1

    goto :goto_2

    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_2

    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 270
    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    return-object p0

    :cond_8
    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x32bf40fd -> :sswitch_4
        0xc70 -> :sswitch_3
        0xe7f -> :sswitch_2
        0x18184 -> :sswitch_1
        0x1bd87 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method engine(Ljava/lang/String;IIIJLjava/lang/String;)V
    .locals 11

    move-wide/from16 v0, p5

    .line 148
    iget-boolean v2, p0, Lru/stalker/anomaly/LegendBanner;->engineRead:Z

    iget-object v3, p0, Lru/stalker/anomaly/LegendBanner;->eKey:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_0

    move v5, v4

    goto :goto_0

    .line 149
    :cond_0
    iget v5, p0, Lru/stalker/anomaly/LegendBanner;->eState:I

    :goto_0
    const/4 v6, 0x1

    .line 150
    iput-boolean v6, p0, Lru/stalker/anomaly/LegendBanner;->engineRead:Z

    .line 151
    iput-object p1, p0, Lru/stalker/anomaly/LegendBanner;->eKey:Ljava/lang/String;

    .line 152
    invoke-static/range {p7 .. p7}, Lru/stalker/anomaly/Legends;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/LegendBanner;->eKind:Ljava/lang/String;

    .line 153
    iput p2, p0, Lru/stalker/anomaly/LegendBanner;->eState:I

    .line 154
    iput p3, p0, Lru/stalker/anomaly/LegendBanner;->eDist:I

    int-to-float p1, p4

    .line 155
    iput p1, p0, Lru/stalker/anomaly/LegendBanner;->eAngle:F

    .line 156
    iput-wide v0, p0, Lru/stalker/anomaly/LegendBanner;->eBorn:J

    if-nez v3, :cond_1

    .line 157
    iput p1, p0, Lru/stalker/anomaly/LegendBanner;->shownAngle:F

    .line 158
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x3e8

    div-long/2addr v7, v9

    sub-long/2addr v7, v0

    .line 159
    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->eKind:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/anomaly/Legends;->up(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 160
    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->myVictims()I

    move-result v0

    if-ne p2, v6, :cond_7

    if-nez v3, :cond_2

    if-nez v2, :cond_3

    :cond_2
    if-nez v2, :cond_7

    const-wide/16 v1, 0x78

    cmp-long v1, v7, v1

    if-gez v1, :cond_7

    :cond_3
    if-lez v0, :cond_4

    .line 162
    invoke-static {v0}, Lru/stalker/anomaly/Legends;->victims(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_4
    const-string p2, "\u0423\u0431\u0435\u0439\u0442\u0435 \u0435\u0433\u043e \u0437\u0430 \u0447\u0430\u0441"

    invoke-static {p2}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-boolean v0, p0, Lru/stalker/anomaly/LegendBanner;->test:Z

    if-eqz v0, :cond_5

    const-string v0, ""

    goto :goto_1

    :cond_5
    const-string v0, " \u2014 \u043d\u0430\u0433\u0440\u0430\u0434\u0430 \u043d\u0430 \u0431\u0430\u043b\u0430\u043d\u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430"

    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 163
    :goto_2
    new-instance v5, Lru/stalker/anomaly/LegendBanner$Big;

    const-string v0, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410\u0420\u041d\u042b\u0419 "

    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " \u041e\u0425\u041e\u0422\u0418\u0422\u0421\u042f \u041d\u0410 \u0412\u0410\u0421"

    invoke-static {v1}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->eKind:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/anomaly/Legends;->sign(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-boolean p1, p0, Lru/stalker/anomaly/LegendBanner;->test:Z

    if-eqz p1, :cond_6

    move v10, v4

    goto :goto_3

    :cond_6
    iget p1, p0, Lru/stalker/anomaly/LegendBanner;->reward:I

    move v10, p1

    :goto_3
    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-direct/range {v5 .. v10}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    invoke-direct {p0, v5}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    .line 164
    invoke-direct {p0, v4}, Lru/stalker/anomaly/LegendBanner;->buzz(I)V

    goto/16 :goto_6

    :cond_7
    if-ne v5, v6, :cond_a

    const/4 v0, 0x2

    if-ne p2, v0, :cond_a

    .line 166
    new-instance p2, Lru/stalker/anomaly/LegendBanner$Big;

    const-string p1, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u041f\u041e\u0412\u0415\u0420\u0416\u0415\u041d\u0410"

    invoke-static {p1}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 167
    iget-boolean v0, p0, Lru/stalker/anomaly/LegendBanner;->test:Z

    if-eqz v0, :cond_8

    const-string v0, "\u041f\u0440\u043e\u0431\u043d\u0430\u044f \u043b\u0435\u0433\u0435\u043d\u0434\u0430 \u2014 \u0431\u0435\u0437 \u043d\u0430\u0433\u0440\u0430\u0434\u044b"

    goto :goto_4

    :cond_8
    const-string v0, "\u041d\u0430\u0433\u0440\u0430\u0434\u0430 \u0438\u0434\u0451\u0442 \u043d\u0430 \u0431\u0430\u043b\u0430\u043d\u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430\u2026"

    :goto_4
    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lru/stalker/anomaly/LegendBanner;->test:Z

    if-eqz v1, :cond_9

    goto :goto_5

    :cond_9
    iget v4, p0, Lru/stalker/anomaly/LegendBanner;->reward:I

    :goto_5
    const/4 v1, 0x1

    const/4 v2, 0x1

    move-object/from16 p5, p1

    move-object/from16 p6, v0

    move p3, v1

    move p4, v2

    move/from16 p7, v4

    invoke-direct/range {p2 .. p7}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    .line 166
    invoke-direct {p0, p2}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    .line 168
    invoke-direct {p0, v6}, Lru/stalker/anomaly/LegendBanner;->buzz(I)V

    goto :goto_6

    :cond_a
    if-ne v5, v6, :cond_b

    const/4 v0, 0x3

    if-ne p2, v0, :cond_b

    .line 170
    new-instance p2, Lru/stalker/anomaly/LegendBanner$Big;

    const-string v0, " \u0423\u0428\u0401\u041b"

    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430 \u043d\u0435 \u0434\u0430\u043b\u0430\u0441\u044c \u2014 \u0431\u0440\u043e\u0434\u0438\u0442 \u043f\u043e \u0417\u043e\u043d\u0435 \u0438 \u0438\u0449\u0435\u0442 \u043d\u043e\u0432\u0443\u044e \u0446\u0435\u043b\u044c"

    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    move-object/from16 p5, p1

    move-object/from16 p6, v0

    move/from16 p7, v1

    move p3, v2

    move p4, v3

    invoke-direct/range {p2 .. p7}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    invoke-direct {p0, p2}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    goto :goto_6

    :cond_b
    if-ne v5, v6, :cond_c

    const/4 v0, 0x4

    if-ne p2, v0, :cond_c

    .line 172
    new-instance p2, Lru/stalker/anomaly/LegendBanner$Big;

    const-string v0, " \u0412\u0410\u0421 \u0423\u0411\u0418\u041b"

    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430 \u0438\u0434\u0451\u0442 \u043a \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c\u0443 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0443 \u2014 \u043f\u043e\u043a\u0430 \u0435\u0451 \u043d\u0435 \u0443\u0431\u044c\u044e\u0442"

    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x1

    move-object/from16 p5, p1

    move-object/from16 p6, v0

    move/from16 p7, v1

    move p3, v2

    move p4, v3

    invoke-direct/range {p2 .. p7}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    invoke-direct {p0, p2}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    .line 174
    :cond_c
    :goto_6
    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->kick()V

    return-void
.end method

.method engineState()I
    .locals 1

    .line 141
    iget v0, p0, Lru/stalker/anomaly/LegendBanner;->eState:I

    return v0
.end method

.method hidePill(Z)V
    .locals 1

    .line 136
    iget-boolean v0, p0, Lru/stalker/anomaly/LegendBanner;->pillHidden:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 137
    :cond_0
    iput-boolean p1, p0, Lru/stalker/anomaly/LegendBanner;->pillHidden:Z

    .line 138
    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->kick()V

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-LegendBanner()V
    .locals 3

    .line 84
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendBanner;->getWidth()I

    move-result v0

    const/high16 v1, 0x42800000    # 64.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v2, v0, v1}, Lru/stalker/anomaly/LegendBanner;->invalidate(IIII)V

    return-void
.end method

.method live(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V
    .locals 7

    .line 278
    new-instance v0, Lru/stalker/anomaly/LegendBanner$Big;

    xor-int/lit8 v1, p4, 0x1

    const-string v6, ""

    if-nez p2, :cond_0

    move-object v4, v6

    goto :goto_0

    :cond_0
    move-object v4, p2

    :goto_0
    const/4 v5, 0x0

    move-object v3, p1

    move v2, p4

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    .line 279
    iput-object p3, v0, Lru/stalker/anomaly/LegendBanner$Big;->face:Landroid/graphics/Bitmap;

    .line 280
    const-string p1, "\u0416\u0418\u0412\u042b\u0415 \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u042b"

    iput-object p1, v0, Lru/stalker/anomaly/LegendBanner$Big;->head:Ljava/lang/String;

    .line 281
    iput-object v6, v0, Lru/stalker/anomaly/LegendBanner$Big;->monster:Ljava/lang/String;

    .line 282
    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 283
    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    if-nez p1, :cond_1

    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->next()V

    :cond_1
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 387
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 388
    iput-boolean v2, p0, Lru/stalker/anomaly/LegendBanner;->hideShown:Z

    .line 389
    iget-object v3, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    if-eqz v3, :cond_3

    .line 390
    iget-boolean v3, v3, Lru/stalker/anomaly/LegendBanner$Big;->me:Z

    if-eqz v3, :cond_0

    const-wide/16 v3, 0x1964

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x1450

    :goto_0
    move-wide v10, v3

    iget-wide v3, p0, Lru/stalker/anomaly/LegendBanner;->shownAt:J

    sub-long v8, v0, v3

    const-wide/16 v0, 0x370

    add-long/2addr v0, v10

    cmp-long v0, v8, v0

    if-lez v0, :cond_2

    .line 392
    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->next()V

    .line 393
    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    if-nez p1, :cond_1

    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->kick()V

    :cond_1
    return-void

    .line 396
    :cond_2
    iget-object v7, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v11}, Lru/stalker/anomaly/LegendBanner;->drawBig(Landroid/graphics/Canvas;Lru/stalker/anomaly/LegendBanner$Big;JJ)V

    .line 397
    iput-boolean v2, v5, Lru/stalker/anomaly/LegendBanner;->pillShown:Z

    .line 398
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendBanner;->postInvalidateOnAnimation()V

    return-void

    :cond_3
    move-object v5, p0

    move-object v6, p1

    .line 401
    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->huntPill()Z

    move-result p1

    const/4 v3, 0x1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->publicPill()Z

    move-result v4

    if-eqz v4, :cond_4

    move v4, v3

    goto :goto_1

    :cond_4
    move v4, v2

    .line 402
    :goto_1
    iget-boolean v7, v5, Lru/stalker/anomaly/LegendBanner;->pillHidden:Z

    if-nez v7, :cond_a

    if-nez p1, :cond_5

    if-nez v4, :cond_5

    goto :goto_4

    .line 406
    :cond_5
    iget-boolean v2, v5, Lru/stalker/anomaly/LegendBanner;->pillShown:Z

    if-nez v2, :cond_6

    .line 407
    iput-boolean v3, v5, Lru/stalker/anomaly/LegendBanner;->pillShown:Z

    .line 408
    iput-wide v0, v5, Lru/stalker/anomaly/LegendBanner;->pillAt:J

    .line 410
    :cond_6
    iget-wide v2, v5, Lru/stalker/anomaly/LegendBanner;->pillAt:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x43af0000    # 350.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float v2, v3, v2

    mul-float/2addr v2, v2

    sub-float v2, v3, v2

    if-eqz p1, :cond_7

    .line 412
    invoke-direct {p0, v6, v0, v1, v2}, Lru/stalker/anomaly/LegendBanner;->drawHunt(Landroid/graphics/Canvas;JF)V

    goto :goto_2

    .line 413
    :cond_7
    invoke-direct {p0, v6, v2}, Lru/stalker/anomaly/LegendBanner;->drawPublic(Landroid/graphics/Canvas;F)V

    .line 414
    :goto_2
    iget-object v0, v5, Lru/stalker/anomaly/LegendBanner;->redraw:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LegendBanner;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 415
    iget-object v0, v5, Lru/stalker/anomaly/LegendBanner;->redraw:Ljava/lang/Runnable;

    cmpg-float v1, v2, v3

    if-gez v1, :cond_8

    const-wide/16 v1, 0x10

    goto :goto_3

    :cond_8
    if-eqz p1, :cond_9

    const-wide/16 v1, 0x50

    goto :goto_3

    :cond_9
    const-wide/16 v1, 0x3e8

    :goto_3
    invoke-virtual {p0, v0, v1, v2}, Lru/stalker/anomaly/LegendBanner;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 403
    :cond_a
    :goto_4
    iput-boolean v2, v5, Lru/stalker/anomaly/LegendBanner;->pillShown:Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 367
    iget-boolean v0, p0, Lru/stalker/anomaly/LegendBanner;->hideShown:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/high16 v0, 0x41000000    # 8.0f

    .line 368
    invoke-direct {p0, v0}, Lru/stalker/anomaly/LegendBanner;->dp(F)F

    move-result v0

    .line 369
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget-object v3, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v0

    cmpl-float v2, v2, v3

    const/4 v3, 0x1

    if-ltz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget-object v4, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    add-float/2addr v4, v0

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_1

    .line 370
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v4, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v0

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v4, p0, Lru/stalker/anomaly/LegendBanner;->hideBtn:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v4, v0

    cmpg-float v0, v2, v4

    if-gtz v0, :cond_1

    move v0, v3

    goto :goto_0

    :cond_1
    move v0, v1

    .line 371
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_6

    if-nez v0, :cond_2

    return v1

    .line 373
    :cond_2
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendBanner;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v1}, Lru/stalker/anomaly/SocialApi;->setPlaques(Landroid/content/Context;Z)V

    .line 374
    iput-boolean v1, p0, Lru/stalker/anomaly/LegendBanner;->publicOn:Z

    .line 376
    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/LegendBanner$Big;

    iget-boolean v0, v0, Lru/stalker/anomaly/LegendBanner$Big;->me:Z

    if-nez v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 377
    :cond_4
    iget-object p1, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    if-eqz p1, :cond_5

    iget-boolean p1, p1, Lru/stalker/anomaly/LegendBanner$Big;->me:Z

    if-nez p1, :cond_5

    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->next()V

    .line 378
    :cond_5
    iput-boolean v1, p0, Lru/stalker/anomaly/LegendBanner;->hideShown:Z

    .line 379
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendBanner;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u041f\u043b\u0430\u0448\u043a\u0438 \u043b\u0435\u0433\u0435\u043d\u0434 \u0441\u043a\u0440\u044b\u0442\u044b. \u0412\u0435\u0440\u043d\u0443\u0442\u044c \u2014 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u041f\u043b\u0430\u0448\u043a\u0438 \u043b\u0435\u0433\u0435\u043d\u0434 \u0432 \u0438\u0433\u0440\u0435\u00bb"

    invoke-static {p1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 380
    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->kick()V

    return v3

    :cond_6
    return v1
.end method

.method paid(I)V
    .locals 7

    if-lez p1, :cond_0

    int-to-long v0, p1

    .line 246
    invoke-static {v0, v1}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432 \u2014 \u0443\u0436\u0435 \u043d\u0430 \u0431\u0430\u043b\u0430\u043d\u0441\u0435 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430"

    invoke-static {v1}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "+"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u041f\u0440\u043e\u0431\u043d\u0430\u044f \u043b\u0435\u0433\u0435\u043d\u0434\u0430 \u2014 \u0431\u0435\u0437 \u043d\u0430\u0433\u0440\u0430\u0434\u044b"

    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v5, v0

    .line 247
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    if-eqz v0, :cond_1

    iget v0, v0, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    iget-boolean v0, v0, Lru/stalker/anomaly/LegendBanner$Big;->me:Z

    if-eqz v0, :cond_1

    .line 248
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    iput-object v5, v0, Lru/stalker/anomaly/LegendBanner$Big;->sub:Ljava/lang/String;

    .line 249
    iget-object v0, p0, Lru/stalker/anomaly/LegendBanner;->cur:Lru/stalker/anomaly/LegendBanner$Big;

    iput p1, v0, Lru/stalker/anomaly/LegendBanner$Big;->reward:I

    goto :goto_1

    .line 251
    :cond_1
    new-instance v1, Lru/stalker/anomaly/LegendBanner$Big;

    const-string v0, "\u041d\u0410\u0413\u0420\u0410\u0414\u0410 \u0417\u0410 \u041b\u0415\u0413\u0415\u041d\u0414\u0423"

    invoke-static {v0}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v2, 0x1

    const/4 v3, 0x1

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    invoke-direct {p0, v1}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    .line 253
    :goto_1
    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->kick()V

    return-void
.end method

.method server(Lorg/json/JSONObject;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 185
    iget-object v2, v0, Lru/stalker/anomaly/LegendBanner;->view:Lorg/json/JSONObject;

    if-ne v1, v2, :cond_0

    return-void

    .line 186
    :cond_0
    iput-object v1, v0, Lru/stalker/anomaly/LegendBanner;->view:Lorg/json/JSONObject;

    if-eqz v1, :cond_b

    .line 188
    const-string v2, "reward"

    iget v3, v0, Lru/stalker/anomaly/LegendBanner;->reward:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lru/stalker/anomaly/LegendBanner;->reward:I

    .line 189
    const-string v2, "me"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 190
    const-string v2, "test"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lru/stalker/anomaly/LegendBanner;->test:Z

    goto/16 :goto_5

    .line 191
    :cond_1
    iget-boolean v2, v0, Lru/stalker/anomaly/LegendBanner;->publicOn:Z

    if-eqz v2, :cond_b

    .line 192
    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "state"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 193
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "legend_seen"

    const-string v6, ""

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 194
    iget-object v4, v0, Lru/stalker/anomaly/LegendBanner;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 195
    const-string v2, "nick"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lru/stalker/anomaly/Legends;->kind(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/Legends;->up(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Lru/stalker/anomaly/Legends;->cap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 196
    const-string v8, "victims"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    .line 197
    const-string v9, " \u00b7 "

    if-lez v8, :cond_2

    invoke-static {v8}, Lru/stalker/anomaly/Legends;->victims(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_0

    :cond_2
    move-object v10, v6

    .line 198
    :goto_0
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v11

    const/4 v12, 0x1

    const/4 v13, -0x1

    sparse-switch v11, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v11, "hunting"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v13, 0x3

    goto :goto_1

    :sswitch_1
    const-string v11, "won"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_1

    :cond_4
    const/4 v13, 0x2

    goto :goto_1

    :sswitch_2
    const-string v11, "killed"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_1

    :cond_5
    move v13, v12

    goto :goto_1

    :sswitch_3
    const-string v11, "escaped"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_1

    :cond_6
    const/4 v13, 0x0

    :goto_1
    packed-switch v13, :pswitch_data_0

    goto/16 :goto_5

    .line 200
    :pswitch_0
    new-instance v14, Lru/stalker/anomaly/LegendBanner$Big;

    const-string v3, "hop"

    invoke-virtual {v1, v3, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410\u0420\u041d\u042b\u0419 "

    if-le v3, v12, :cond_7

    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, " \u0412\u042b\u0411\u0420\u0410\u041b \u041d\u041e\u0412\u0423\u042e \u0416\u0415\u0420\u0422\u0412\u0423"

    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_2

    :cond_7
    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, " \u0412\u042b\u0428\u0415\u041b \u041d\u0410 \u041e\u0425\u041e\u0422\u0423"

    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    :goto_2
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v3

    const-string v3, "\u0415\u0433\u043e \u0446\u0435\u043b\u044c \u2014 \u0441\u0442\u0430\u043b\u043a\u0435\u0440 "

    .line 201
    invoke-static {v3}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Lru/stalker/anomaly/LegendBanner;->where(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    iget v1, v0, Lru/stalker/anomaly/LegendBanner;->reward:I

    const/4 v15, 0x0

    const/16 v16, 0x0

    move/from16 v19, v1

    invoke-direct/range {v14 .. v19}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    .line 200
    invoke-direct {v0, v14}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    goto/16 :goto_5

    .line 211
    :pswitch_1
    new-instance v1, Lru/stalker/anomaly/LegendBanner$Big;

    const-string v3, " \u0423\u0411\u0418\u041b \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    invoke-static {v3}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v3, " \u0443\u0431\u0438\u043b "

    invoke-static {v3}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, " \u2014 \u0438\u0434\u0451\u0442 \u043a \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c\u0443"

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    invoke-direct {v0, v1}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    goto/16 :goto_5

    .line 204
    :pswitch_2
    const-string v3, "weapon"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 205
    new-instance v10, Lru/stalker/anomaly/LegendBanner$Big;

    const-string v5, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u041f\u041e\u0412\u0415\u0420\u0416\u0415\u041d\u0410"

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v5, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440 "

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, " \u0443\u0431\u0438\u043b \u043b\u0435\u0433\u0435\u043d\u0434\u0430\u0440\u043d\u043e\u0433\u043e "

    invoke-static {v7}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4}, Lru/stalker/anomaly/Legends;->gen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 206
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_9

    const-string v11, "null"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    goto :goto_3

    :cond_8
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_9
    :goto_3
    move-object v3, v6

    :goto_4
    if-lez v8, :cond_a

    const-string v6, " \u00b7 \u0434\u043e \u0433\u0438\u0431\u0435\u043b\u0438 \u2014 "

    invoke-static {v6}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8}, Lru/stalker/anomaly/Legends;->victimsShort(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_a
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const-string v2, "tokens"

    .line 207
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v15

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-direct/range {v10 .. v15}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    .line 205
    invoke-direct {v0, v10}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    goto :goto_5

    .line 214
    :pswitch_3
    new-instance v1, Lru/stalker/anomaly/LegendBanner$Big;

    const-string v3, " \u0423\u0428\u0401\u041b"

    invoke-static {v3}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v3, " \u0443\u0448\u0451\u043b \u043e\u0442 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 "

    invoke-static {v3}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, " \u2014 \u0438\u0449\u0435\u0442 \u043d\u043e\u0432\u0443\u044e \u0446\u0435\u043b\u044c"

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    invoke-direct {v0, v1}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    .line 220
    :cond_b
    :goto_5
    invoke-direct {v0}, Lru/stalker/anomaly/LegendBanner;->kick()V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x574c6ffd -> :sswitch_3
        -0x436f1783 -> :sswitch_2
        0x1cc96 -> :sswitch_1
        0x4b737f6f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method setPublic(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 125
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendBanner;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->plaquesOn(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 126
    :goto_0
    iget-boolean v0, p0, Lru/stalker/anomaly/LegendBanner;->publicOn:Z

    if-ne p1, v0, :cond_1

    return-void

    .line 127
    :cond_1
    iput-boolean p1, p0, Lru/stalker/anomaly/LegendBanner;->publicOn:Z

    .line 128
    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->kick()V

    return-void
.end method

.method setVibro(Z)V
    .locals 0

    .line 132
    iput-boolean p1, p0, Lru/stalker/anomaly/LegendBanner;->vibro:Z

    return-void
.end method

.method soon(Lorg/json/JSONObject;)V
    .locals 10

    if-eqz p1, :cond_6

    .line 228
    iget-boolean v0, p0, Lru/stalker/anomaly/LegendBanner;->publicOn:Z

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 229
    :cond_0
    const-string v0, "at"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-gtz v4, :cond_1

    goto/16 :goto_2

    :cond_1
    const-wide/32 v4, 0x15f90

    cmp-long v4, v2, v4

    if-gtz v4, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const-wide/32 v4, 0xa1220

    cmp-long v4, v2, v4

    if-gtz v4, :cond_3

    const/16 v4, 0xa

    goto :goto_0

    :cond_3
    const/16 v4, 0x3c

    .line 232
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 233
    iget-object v5, p0, Lru/stalker/anomaly/LegendBanner;->prefs:Landroid/content/SharedPreferences;

    const-string v6, ""

    const-string v7, "legend_soon_seen"

    invoke-interface {v5, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto/16 :goto_2

    .line 234
    :cond_4
    iget-object v5, p0, Lru/stalker/anomaly/LegendBanner;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v7, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    long-to-double v2, v2

    const-wide v4, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v2, v4

    .line 235
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x37

    cmp-long v4, v2, v4

    if-ltz v4, :cond_5

    const-wide/16 v4, 0x41

    cmp-long v4, v2, v4

    if-gtz v4, :cond_5

    .line 236
    const-string v2, "\u041b\u0415\u0413\u0415\u041d\u0414\u042b \u0417\u041e\u041d\u042b \u2014 \u0427\u0415\u0420\u0415\u0417 \u0427\u0410\u0421"

    invoke-static {v2}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_5
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v5, "\u041b\u0415\u0413\u0415\u041d\u0414\u042b \u0417\u041e\u041d\u042b \u2014 \u0427\u0415\u0420\u0415\u0417 %d \u041c\u0418\u041d"

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v5, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    move-object v6, v2

    .line 237
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm"

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 238
    invoke-static {p1}, Lru/stalker/anomaly/Legends;->kind(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/LegendBanner;->soonKind:Ljava/lang/String;

    .line 239
    new-instance v3, Lru/stalker/anomaly/LegendBanner$Big;

    const-string v1, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430\u0440\u043d\u044b\u0439 "

    invoke-static {v1}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/LegendBanner;->soonKind:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Legends;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, " \u0432\u044b\u0439\u0434\u0435\u0442 \u043d\u0430 \u043e\u0445\u043e\u0442\u0443 \u0432 "

    invoke-static {v4}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, " \u2014 \u0431\u0443\u0434\u044c \u0432 \u0438\u0433\u0440\u0435, \u043e\u043d \u0432\u044b\u0431\u0435\u0440\u0435\u0442 \u043e\u0434\u043d\u043e\u0433\u043e \u0438\u0437 \u0432\u0430\u0441"

    invoke-static {v5}, Lru/stalker/anomaly/LegendBanner;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v0, "reward"

    iget v1, p0, Lru/stalker/anomaly/LegendBanner;->reward:I

    .line 240
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    iget-object v9, p0, Lru/stalker/anomaly/LegendBanner;->soonKind:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v3 .. v9}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 239
    invoke-direct {p0, v3}, Lru/stalker/anomaly/LegendBanner;->push(Lru/stalker/anomaly/LegendBanner$Big;)V

    .line 241
    invoke-direct {p0}, Lru/stalker/anomaly/LegendBanner;->kick()V

    :cond_6
    :goto_2
    return-void
.end method
