.class final Lru/stalker/soc/MedalToast;
.super Landroid/view/View;
.source "MedalToast.java"


# static fields
.field private static final HOLD:J = 0x1194L

.field private static final IN:J = 0x17cL

.field private static final OUT:J = 0x1a4L


# instance fields
.field private cur:Lorg/json/JSONObject;

.field private icon:Landroid/graphics/Bitmap;

.field private onShow:Ljava/lang/Runnable;

.field private final p:Landroid/graphics/Paint;

.field private plaqueScale:F

.field private final queue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final r:Landroid/graphics/RectF;

.field private shownAt:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 34
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/MedalToast;->queue:Ljava/util/ArrayDeque;

    .line 26
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    .line 27
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/MedalToast;->r:Landroid/graphics/RectF;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 62
    iput v0, p0, Lru/stalker/soc/MedalToast;->plaqueScale:F

    .line 35
    invoke-static {p1}, Lru/stalker/soc/SocialApi;->plaqueScale(Landroid/content/Context;)F

    move-result p1

    iput p1, p0, Lru/stalker/soc/MedalToast;->plaqueScale:F

    const/4 p1, 0x0

    .line 36
    invoke-virtual {p0, p1}, Lru/stalker/soc/MedalToast;->setClickable(Z)V

    .line 37
    invoke-virtual {p0, p1}, Lru/stalker/soc/MedalToast;->setFocusable(Z)V

    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 60
    invoke-virtual {p0}, Lru/stalker/soc/MedalToast;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    iget v0, p0, Lru/stalker/soc/MedalToast;->plaqueScale:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private static ease(F)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 132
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

.method private next()V
    .locals 3

    .line 49
    iget-object v0, p0, Lru/stalker/soc/MedalToast;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    iput-object v0, p0, Lru/stalker/soc/MedalToast;->cur:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    .line 51
    invoke-virtual {p0}, Lru/stalker/soc/MedalToast;->invalidate()V

    return-void

    .line 54
    :cond_0
    invoke-virtual {p0}, Lru/stalker/soc/MedalToast;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/MedalToast;->cur:Lorg/json/JSONObject;

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/soc/SocialArt;->medal(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/MedalToast;->icon:Landroid/graphics/Bitmap;

    .line 55
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/soc/MedalToast;->shownAt:J

    .line 56
    iget-object v0, p0, Lru/stalker/soc/MedalToast;->onShow:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 57
    :cond_1
    invoke-virtual {p0}, Lru/stalker/soc/MedalToast;->invalidate()V

    return-void
.end method


# virtual methods
.method add(Lorg/json/JSONObject;)V
    .locals 1

    .line 44
    iget-object v0, p0, Lru/stalker/soc/MedalToast;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 45
    iget-object p1, p0, Lru/stalker/soc/MedalToast;->cur:Lorg/json/JSONObject;

    if-nez p1, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/MedalToast;->next()V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 65
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->cur:Lorg/json/JSONObject;

    if-nez v2, :cond_0

    return-void

    .line 66
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lru/stalker/soc/MedalToast;->shownAt:J

    sub-long v7, v2, v4

    const-wide/16 v2, 0x14b4

    cmp-long v2, v7, v2

    if-lez v2, :cond_1

    .line 68
    invoke-direct {v0}, Lru/stalker/soc/MedalToast;->next()V

    return-void

    :cond_1
    const-wide/16 v2, 0x17c

    cmp-long v2, v7, v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-gez v2, :cond_2

    long-to-float v2, v7

    const/high16 v4, 0x43be0000    # 380.0f

    div-float/2addr v2, v4

    .line 71
    invoke-static {v2}, Lru/stalker/soc/MedalToast;->ease(F)F

    move-result v2

    :goto_0
    move v9, v2

    goto :goto_1

    :cond_2
    const-wide/16 v4, 0x1310

    cmp-long v2, v7, v4

    if-lez v2, :cond_3

    sub-long v4, v7, v4

    long-to-float v2, v4

    const/high16 v4, 0x43d20000    # 420.0f

    div-float/2addr v2, v4

    invoke-static {v2}, Lru/stalker/soc/MedalToast;->ease(F)F

    move-result v2

    sub-float v2, v3, v2

    goto :goto_0

    :cond_3
    move v9, v3

    .line 72
    :goto_1
    invoke-virtual {v0}, Lru/stalker/soc/MedalToast;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v4, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v4

    const/high16 v4, 0x43d70000    # 430.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v10

    const/high16 v2, 0x42980000    # 76.0f

    invoke-direct {v0, v2}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v11

    .line 73
    invoke-virtual {v0}, Lru/stalker/soc/MedalToast;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v10

    const/high16 v12, 0x40000000    # 2.0f

    div-float v13, v2, v12

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v0, v2}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v2

    sub-float/2addr v3, v9

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v4

    add-float/2addr v4, v11

    mul-float/2addr v3, v4

    sub-float v3, v2, v3

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v2, v9

    .line 74
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 75
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->r:Landroid/graphics/RectF;

    add-float v5, v13, v10

    add-float v6, v3, v11

    invoke-virtual {v4, v13, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 77
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    sget-object v14, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 78
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    const v20, -0xff2f4f8

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/16 v17, 0x0

    const v19, -0xfdfe4ee

    move/from16 v16, v3

    move/from16 v18, v6

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 79
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 80
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->r:Landroid/graphics/RectF;

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v0, v14}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v4

    invoke-direct {v0, v14}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v6

    iget-object v15, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v6, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 81
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const/4 v15, 0x0

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 82
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 83
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const v4, 0x3f99999a    # 1.2f

    invoke-direct {v0, v4}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 84
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x43300000    # 176.0f

    mul-float/2addr v4, v9

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const v6, -0x365da6

    invoke-static {v6, v4}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 85
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v14}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v4

    invoke-direct {v0, v14}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v6

    move/from16 v17, v12

    iget-object v12, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v6, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 86
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 87
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const v12, -0xd4dcd

    invoke-static {v12, v2}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41900000    # 18.0f

    .line 88
    invoke-direct {v0, v3}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v3

    add-float/2addr v3, v13

    const v4, 0x3ed70a3d    # 0.42f

    mul-float/2addr v4, v10

    add-float/2addr v4, v13

    const/high16 v6, 0x40200000    # 2.5f

    invoke-direct {v0, v6}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v6

    add-float v6, v16, v6

    move/from16 v19, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    move v12, v2

    move v2, v3

    move/from16 v3, v16

    move/from16 v22, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v2, 0x3f47ae14    # 0.78f

    mul-float/2addr v2, v11

    const/high16 v3, 0x41400000    # 12.0f

    .line 90
    invoke-direct {v0, v3}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v4

    add-float/2addr v4, v13

    div-float v5, v2, v17

    add-float v24, v4, v5

    div-float v4, v11, v17

    add-float v25, v16, v4

    .line 91
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    new-instance v23, Landroid/graphics/RadialGradient;

    const v6, 0x3f733333    # 0.95f

    mul-float v26, v2, v6

    const/high16 v2, 0x43100000    # 144.0f

    mul-float/2addr v9, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v6, -0x3aa0

    invoke-static {v6, v2}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v27

    const v28, 0xffc560

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v23 .. v29}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v9, v23

    move/from16 v2, v24

    move/from16 v6, v25

    move/from16 v14, v26

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 92
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v14, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 93
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 94
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->icon:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_4

    .line 95
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 96
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->icon:Landroid/graphics/Bitmap;

    new-instance v9, Landroid/graphics/RectF;

    sub-float v14, v2, v5

    sub-float v3, v6, v5

    add-float v15, v2, v5

    add-float/2addr v6, v5

    invoke-direct {v9, v14, v3, v15, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v6, v9, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_2

    :cond_4
    move-object v6, v15

    :goto_2
    const-wide/16 v3, 0x500

    cmp-long v3, v7, v3

    const/4 v4, 0x0

    if-gez v3, :cond_5

    long-to-float v3, v7

    const/high16 v7, 0x433e0000    # 190.0f

    sub-float/2addr v3, v7

    const/high16 v7, 0x44610000    # 900.0f

    div-float/2addr v3, v7

    .line 99
    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v7, 0x3fb33333    # 1.4f

    mul-float/2addr v3, v7

    const v7, 0x3e4ccccd    # 0.2f

    sub-float/2addr v3, v7

    mul-float/2addr v3, v10

    add-float v15, v13, v3

    .line 100
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    const v7, 0x3e3851ec    # 0.18f

    mul-float/2addr v10, v7

    add-float/2addr v10, v15

    const v7, 0x30fff2c8

    const v8, 0xffffff

    filled-new-array {v8, v7, v8}, [I

    move-result-object v19

    const/16 v20, 0x0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v17, v10

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 102
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v7}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v8

    invoke-direct {v0, v7}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v7

    iget-object v9, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v7, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 103
    iget-object v3, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_5
    add-float v24, v2, v5

    const/high16 v2, 0x41400000    # 12.0f

    .line 105
    invoke-direct {v0, v2}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v3

    add-float v3, v24, v3

    sub-float v5, v22, v3

    invoke-direct {v0, v2}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v2

    sub-float/2addr v5, v2

    .line 106
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    sget-object v6, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 107
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 108
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 109
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const v6, 0x3e6147ae    # 0.22f

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 110
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const v6, -0xd4dcd

    invoke-static {v6, v12}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v11

    add-float v2, v16, v2

    .line 111
    iget-object v6, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const-string v7, "\u041d\u041e\u0412\u0410\u042f \u041d\u0410\u0413\u0420\u0410\u0414\u0410"

    invoke-virtual {v1, v7, v3, v2, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 112
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const v6, 0x3d23d70a    # 0.04f

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 113
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x41980000    # 19.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 114
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const v6, -0x121c3a

    invoke-static {v6, v12}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 115
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->cur:Lorg/json/JSONObject;

    const-string v6, "title"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lru/stalker/soc/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v2, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 116
    iget-object v6, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-static {v6, v2, v5}, Lru/stalker/soc/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const v6, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v11

    add-float v6, v16, v6

    .line 117
    iget-object v7, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 118
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    sget-object v6, Lru/stalker/soc/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 119
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 120
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-direct {v0, v4}, Lru/stalker/soc/MedalToast;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 121
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    const v4, -0x4c5772

    invoke-static {v4, v12}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 122
    iget-object v2, v0, Lru/stalker/soc/MedalToast;->cur:Lorg/json/JSONObject;

    const-string v4, "text"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 123
    iget-object v4, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    cmpl-float v4, v4, v5

    if-lez v4, :cond_7

    .line 124
    :goto_3
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x4

    const-string v7, "\u2026"

    if-le v4, v6, :cond_6

    iget-object v4, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    cmpl-float v4, v4, v5

    if-lez v4, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 125
    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_7
    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v11, v4

    add-float v4, v16, v11

    .line 127
    iget-object v5, v0, Lru/stalker/soc/MedalToast;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 128
    invoke-virtual {v0}, Lru/stalker/soc/MedalToast;->postInvalidateOnAnimation()V

    return-void
.end method

.method setOnShow(Ljava/lang/Runnable;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lru/stalker/soc/MedalToast;->onShow:Ljava/lang/Runnable;

    return-void
.end method
