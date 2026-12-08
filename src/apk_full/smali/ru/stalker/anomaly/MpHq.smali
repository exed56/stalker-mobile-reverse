.class final Lru/stalker/anomaly/MpHq;
.super Ljava/lang/Object;
.source "MpHq.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/MpHq$ResultView;,
        Lru/stalker/anomaly/MpHq$BattleStrip;,
        Lru/stalker/anomaly/MpHq$RankRow;,
        Lru/stalker/anomaly/MpHq$LiveTicker;,
        Lru/stalker/anomaly/MpHq$TopStrip;,
        Lru/stalker/anomaly/MpHq$FighterPlate;,
        Lru/stalker/anomaly/MpHq$RankBadge;
    }
.end annotation


# static fields
.field static final MEDALS:[I

.field static final RANK_COLORS:[I

.field static final RANK_FROM:[I

.field static final RANK_TITLES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 28
    const-string v4, "\u042d\u043b\u0438\u0442\u0430"

    const-string v5, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430"

    const-string v0, "\u041d\u043e\u0432\u043e\u0431\u0440\u0430\u043d\u0435\u0446"

    const-string v1, "\u0411\u043e\u0435\u0446"

    const-string v2, "\u0412\u0435\u0442\u0435\u0440\u0430\u043d"

    const-string v3, "\u041c\u0430\u0441\u0442\u0435\u0440"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/MpHq;->RANK_TITLES:[Ljava/lang/String;

    const/4 v0, 0x6

    .line 29
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    .line 30
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lru/stalker/anomaly/MpHq;->RANK_COLORS:[I

    const v0, -0x362e2a

    const v1, -0x3280b6

    const v2, -0xd4dcd

    .line 32
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/MpHq;->MEDALS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x12c
        0x3e8
        0x9c4
        0x1388
        0x2710
    .end array-data

    :array_1
    .array-data 4
        -0x655852
        -0xa03695
        -0xb55701
        -0x4f9301
        -0xd4dcd
        -0xb2c3
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dp(Landroid/content/Context;F)F
    .locals 0

    .line 156
    invoke-static {p0, p1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p0

    return p0
.end method

.method static drawAvatar(Landroid/graphics/Canvas;Landroid/content/Context;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V
    .locals 7

    const/4 v0, 0x1

    if-nez p2, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    const-string v1, "portrait"

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_0
    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 136
    new-instance v1, Landroid/graphics/BitmapShader;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, v0, v2, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 137
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v4, p5, v3

    .line 138
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 139
    invoke-virtual {v2, v4, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 140
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    div-float/2addr v5, v3

    sub-float v5, p3, v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v4

    div-float/2addr v0, v3

    sub-float v0, p4, v0

    invoke-virtual {v2, v5, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 141
    invoke-virtual {v1, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    const/4 v0, -0x1

    .line 142
    invoke-virtual {p7, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    invoke-virtual {p7, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 144
    invoke-virtual {p0, p3, p4, p5, p7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v0, 0x0

    .line 145
    invoke-virtual {p7, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 147
    :cond_1
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p7, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, p5

    const/high16 v1, 0x3fc00000    # 1.5f

    .line 148
    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p7, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 149
    invoke-virtual {p7, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 150
    invoke-virtual {p0, p3, p4, p5, p7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 151
    sget-object p6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p7, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 152
    invoke-static {p1, p2}, Lru/stalker/anomaly/HubViews;->frameOf(Landroid/content/Context;Lorg/json/JSONObject;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 153
    new-instance p2, Landroid/graphics/RectF;

    sub-float p6, p3, p5

    sub-float v0, p4, p5

    add-float/2addr p3, p5

    add-float/2addr p4, p5

    invoke-direct {p2, p6, v0, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {p0, p1, p2, p7}, Lru/stalker/anomaly/HubViews;->drawFrame(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_2
    return-void
.end method

.method static drawRank(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V
    .locals 19

    move-object/from16 v0, p0

    move/from16 v9, p4

    move-object/from16 v10, p5

    .line 64
    invoke-static {v9}, Lru/stalker/anomaly/MpHq;->rankColor(I)I

    move-result v11

    .line 65
    invoke-virtual {v10}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x5

    if-lt v9, v15, :cond_0

    .line 67
    new-instance v1, Landroid/graphics/RadialGradient;

    const v2, 0x3fcccccd    # 1.6f

    mul-float v4, p3, v2

    const/16 v2, 0x90

    invoke-static {v11, v2}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v5

    invoke-static {v11, v14}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v6

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v18, v3

    move-object v3, v1

    move/from16 v1, v18

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 68
    invoke-virtual {v0, v2, v1, v4, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 69
    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_0

    :cond_0
    move/from16 v2, p1

    move/from16 v1, p2

    .line 71
    :goto_0
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    sub-float v4, v1, p3

    .line 72
    invoke-virtual {v3, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    const v5, 0x3f5c28f6    # 0.86f

    mul-float v5, v5, p3

    add-float v6, v2, v5

    const v7, 0x3f1eb852    # 0.62f

    mul-float v7, v7, p3

    sub-float v7, v1, v7

    .line 73
    invoke-virtual {v3, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    const v6, 0x3f47ae14    # 0.78f

    mul-float v6, v6, p3

    add-float v8, v2, v6

    const/high16 v16, 0x3e800000    # 0.25f

    mul-float v16, v16, p3

    add-float v14, v1, v16

    .line 74
    invoke-virtual {v3, v8, v14}, Landroid/graphics/Path;->lineTo(FF)V

    const v8, 0x3f0ccccd    # 0.55f

    mul-float v8, v8, p3

    add-float v15, v2, v8

    add-float v13, v1, v6

    move/from16 v17, v5

    add-float v5, v1, p3

    .line 75
    invoke-virtual {v3, v15, v13, v2, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    sub-float v8, v2, v8

    sub-float v6, v2, v6

    .line 76
    invoke-virtual {v3, v8, v13, v6, v14}, Landroid/graphics/Path;->quadTo(FFFF)V

    sub-float v6, v2, v17

    .line 77
    invoke-virtual {v3, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 78
    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 79
    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 80
    new-instance v1, Landroid/graphics/LinearGradient;

    const v6, 0x3f733333    # 0.95f

    const/16 v7, 0xff

    invoke-static {v11, v6, v7}, Lru/stalker/anomaly/MpLobby;->shade(IFI)I

    move-result v6

    const v8, 0x3ec28f5c    # 0.38f

    invoke-static {v11, v8, v7}, Lru/stalker/anomaly/MpLobby;->shade(IFI)I

    move-result v7

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v13, v3

    move v3, v4

    move/from16 v4, p1

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move v6, v2

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 81
    invoke-virtual {v0, v13, v10}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/4 v1, 0x0

    .line 82
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 83
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3de147ae    # 0.11f

    mul-float v1, v1, p3

    const/high16 v2, 0x3f800000    # 1.0f

    .line 84
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, -0xbfbfc0

    or-int/2addr v1, v11

    const v3, -0x19000001

    and-int/2addr v1, v3

    .line 85
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 86
    invoke-virtual {v0, v13, v10}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 87
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 88
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const v1, -0xd000001

    .line 89
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3e23d70a    # 0.16f

    mul-float v1, v1, p3

    const/high16 v3, 0x3fc00000    # 1.5f

    .line 90
    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-nez v9, :cond_1

    const v1, 0x3eae147b    # 0.34f

    mul-float v1, v1, p3

    move v2, v1

    sub-float v1, v6, v2

    add-float v3, v6, v2

    move/from16 v4, p2

    move/from16 v2, p2

    move-object v5, v10

    .line 92
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    :cond_1
    move-object v5, v10

    const/4 v1, 0x3

    if-gt v9, v1, :cond_2

    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, p3

    add-int/lit8 v2, v9, -0x1

    int-to-float v2, v2

    mul-float/2addr v2, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float v2, p2, v2

    const v3, 0x3da3d70a    # 0.08f

    mul-float v3, v3, p3

    sub-float/2addr v2, v3

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v9, :cond_3

    int-to-float v4, v14

    mul-float/2addr v4, v1

    add-float/2addr v4, v2

    .line 97
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    const v8, 0x3ed70a3d    # 0.42f

    mul-float v8, v8, p3

    sub-float v10, v6, v8

    sub-float v11, v4, v3

    .line 98
    invoke-virtual {v7, v10, v11}, Landroid/graphics/Path;->moveTo(FF)V

    const v10, 0x3e6147ae    # 0.22f

    mul-float v10, v10, p3

    add-float/2addr v4, v10

    .line 99
    invoke-virtual {v7, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v4, v6, v8

    .line 100
    invoke-virtual {v7, v4, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 101
    invoke-virtual {v0, v7, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 104
    :cond_2
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3ca3d70a    # 0.02f

    mul-float v1, v1, p3

    add-float v1, p2, v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v3, v3, p3

    const v4, 0x3e570a3d    # 0.21f

    mul-float v4, v4, p3

    .line 105
    invoke-static {v6, v1, v3, v4}, Lru/stalker/anomaly/MpHq;->star(FFFF)Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/4 v1, 0x5

    if-lt v9, v1, :cond_3

    .line 107
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3d8f5c29    # 0.07f

    mul-float v1, v1, p3

    .line 108
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v14, 0x0

    :goto_2
    const/16 v1, 0x8

    if-ge v14, v1, :cond_3

    const-wide v1, 0x3fe921fb54442d18L    # 0.7853981633974483

    int-to-double v3, v14

    mul-double/2addr v3, v1

    const-wide v1, 0x3fd921fb54442d18L    # 0.39269908169872414

    add-double/2addr v3, v1

    .line 111
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v1, v1, p3

    const v2, 0x3f8f5c29    # 1.12f

    mul-float/2addr v1, v2

    add-float/2addr v1, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float v7, v7, p3

    mul-float/2addr v7, v2

    add-float v2, p2, v7

    .line 112
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float v7, v7, p3

    const v8, 0x3fb0a3d7    # 1.38f

    mul-float/2addr v7, v8

    add-float/2addr v7, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v3, v3, p3

    mul-float/2addr v3, v8

    add-float v4, p2, v3

    move v3, v7

    .line 111
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    goto :goto_2

    .line 116
    :cond_3
    :goto_3
    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method static kd(JJ)Ljava/lang/String;
    .locals 3

    .line 56
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    long-to-double p0, p0

    if-lez v1, :cond_0

    long-to-double p2, p2

    div-double/2addr p0, p2

    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2e

    const/16 p2, 0x2c

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static num(J)Ljava/lang/String;
    .locals 1

    .line 52
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%,d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2c

    const/16 v0, 0x20

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static plate(Landroid/graphics/Canvas;FFILandroid/graphics/Paint;)V
    .locals 11

    .line 169
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, v1

    .line 170
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const/4 v2, 0x0

    .line 171
    invoke-virtual {v1, v2, v2}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float v3, p1, v0

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, p1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v0, p2}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v3, p2, v0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 172
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 173
    new-instance v3, Landroid/graphics/LinearGradient;

    const v9, -0xff9fafb

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v8, -0x1feff2f3

    move v7, p2

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p4, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 174
    invoke-virtual {p0, v1, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/4 p2, 0x0

    .line 175
    invoke-virtual {p4, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 176
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p2, 0x3bc49ba6    # 0.006f

    mul-float/2addr p2, p1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 177
    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p4, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 p2, 0x88

    .line 178
    invoke-static {p3, p2}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result p2

    invoke-virtual {p4, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 179
    invoke-virtual {p0, v1, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 180
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 181
    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float v2, v0, p2

    const p2, 0x3ecccccd    # 0.4f

    mul-float v4, p1, p2

    const p1, 0x3ccccccd    # 0.025f

    mul-float p2, v7, p1

    const/high16 p1, 0x40000000    # 2.0f

    .line 182
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v3, 0x0

    move-object v1, p0

    move-object v6, p4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method static rankColor(I)I
    .locals 2

    .line 40
    sget-object v0, Lru/stalker/anomaly/MpHq;->RANK_COLORS:[I

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    aget p0, v0, p0

    return p0
.end method

.method static rankIn(Lorg/json/JSONObject;)I
    .locals 3

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 47
    :cond_0
    const-string v1, "mp"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 48
    const-string p0, "points"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lru/stalker/anomaly/MpHq;->rankOf(J)I

    move-result p0

    const-string v0, "rank"

    invoke-virtual {v2, v0, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 49
    :cond_1
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method static rankOf(J)I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 36
    :goto_0
    sget-object v2, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    array-length v3, v2

    if-ge v0, v3, :cond_1

    aget v2, v2, v0

    int-to-long v2, v2

    cmp-long v2, p0, v2

    if-ltz v2, :cond_0

    move v1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method static rankTitle(I)Ljava/lang/String;
    .locals 2

    .line 42
    sget-object v0, Lru/stalker/anomaly/MpHq;->RANK_TITLES:[Ljava/lang/String;

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method

.method static star(FFFF)Landroid/graphics/Path;
    .locals 8

    .line 120
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge v1, v2, :cond_2

    const-wide v2, 0x3fe41b2f769cf0e0L    # 0.6283185307179586

    int-to-double v4, v1

    mul-double/2addr v4, v2

    const-wide v2, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v4, v2

    .line 123
    rem-int/lit8 v2, v1, 0x2

    if-nez v2, :cond_0

    move v2, p2

    goto :goto_1

    :cond_0
    move v2, p3

    .line 124
    :goto_1
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v3, v6

    mul-float/2addr v3, v2

    add-float/2addr v3, p0

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v2

    add-float/2addr v4, p1

    if-nez v1, :cond_1

    .line 125
    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    .line 126
    :cond_1
    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 128
    :cond_2
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    return-object v0
.end method

.method static text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;
    .locals 2

    .line 159
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    if-eqz p3, :cond_0

    .line 160
    sget-object p3, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p3, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 161
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr p1, p0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 162
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    const p0, 0x3d23d70a    # 0.04f

    .line 163
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    return-object v0
.end method
