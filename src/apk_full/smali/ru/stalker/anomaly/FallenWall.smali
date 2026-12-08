.class final Lru/stalker/anomaly/FallenWall;
.super Landroid/view/View;
.source "FallenWall.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/FallenWall$Host;
    }
.end annotation


# static fields
.field private static final CREAM:I = -0x131c38

.field private static final DIM:I = -0x737784

.field private static final EMBER:I = -0x85d2

.field private static final GOLD:I = -0xd4dcd

.field private static final GOLD_HI:I = -0x2c96

.field private static final RED:I = -0x1acdd5

.field private static final RED_HI:I = -0xa5bc

.field private static final STONE_HI:I = -0x464b5a


# instance fields
.field private final avatars:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private bg:Landroid/graphics/Bitmap;

.field private final book:Z

.field private final bookBtn:Landroid/graphics/RectF;

.field private byKind:Lorg/json/JSONObject;

.field private final candles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final d:F

.field private final faces:Lru/stalker/anomaly/Legends$Faces;

.field private grain:Landroid/graphics/Bitmap;

.field private final host:Lru/stalker/anomaly/FallenWall$Host;

.field private final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final p:Landroid/graphics/Paint;

.field private final plaques:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private pressBook:Z

.field private pressed:I

.field private final r:Landroid/graphics/RectF;

.field private final tHead:Landroid/text/TextPaint;

.field private final tNick:Landroid/text/TextPaint;

.field private final tSmall:Landroid/text/TextPaint;

.field private final tStamp:Landroid/text/TextPaint;

.field private total:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/FallenWall$Host;Z)V
    .locals 5

    .line 67
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 51
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    .line 52
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/FallenWall;->tHead:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    .line 54
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    .line 56
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenWall;->avatars:Ljava/util/Map;

    .line 57
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    .line 58
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenWall;->plaques:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenWall;->candles:Ljava/util/List;

    .line 59
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenWall;->bookBtn:Landroid/graphics/RectF;

    const/4 v1, -0x1

    .line 63
    iput v1, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    .line 68
    iput-object p2, p0, Lru/stalker/anomaly/FallenWall;->host:Lru/stalker/anomaly/FallenWall$Host;

    .line 69
    iput-boolean p3, p0, Lru/stalker/anomaly/FallenWall;->book:Z

    .line 70
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lru/stalker/anomaly/FallenWall;->d:F

    .line 71
    new-instance p2, Lru/stalker/anomaly/Legends$Faces;

    invoke-direct {p2, p1}, Lru/stalker/anomaly/Legends$Faces;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/anomaly/FallenWall;->faces:Lru/stalker/anomaly/Legends$Faces;

    .line 72
    filled-new-array {v0, v2, v3, v4}, [Landroid/text/TextPaint;

    move-result-object p1

    const/4 p2, 0x0

    :goto_0
    const/4 p3, 0x4

    if-ge p2, p3, :cond_0

    aget-object p3, p1, p2

    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p3, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 73
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/FallenWall;->tHead:Landroid/text/TextPaint;

    const p2, 0x3da3d70a    # 0.08f

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 74
    iget-object p1, p0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    const p2, 0x3df5c28f    # 0.12f

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 75
    iget-object p1, p0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 77
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenWall;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f010077

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/FallenWall;->bg:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 79
    :catchall_0
    invoke-static {}, Lru/stalker/anomaly/FallenWall;->makeGrain()Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/FallenWall;->grain:Landroid/graphics/Bitmap;

    return-void
.end method

.method private avatar(I)Landroid/graphics/Bitmap;
    .locals 3

    .line 132
    iget-object v0, p0, Lru/stalker/anomaly/FallenWall;->avatars:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenWall;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 137
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/FallenWall;->avatars:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/FallenWall;->avatars:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method private cols(F)I
    .locals 1

    const/high16 v0, 0x44610000    # 900.0f

    .line 107
    invoke-direct {p0, v0}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    const/4 p1, 0x3

    return p1

    :cond_0
    const/high16 v0, 0x440c0000    # 560.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    const/4 p1, 0x2

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private dp(F)F
    .locals 1

    .line 82
    iget v0, p0, Lru/stalker/anomaly/FallenWall;->d:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawPlaque(Landroid/graphics/Canvas;Lorg/json/JSONObject;Landroid/graphics/RectF;IJ)V
    .locals 41

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move/from16 v12, p4

    move-wide/from16 v13, p5

    const/high16 v15, 0x40c00000    # 6.0f

    .line 251
    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v2

    .line 252
    const-string v3, "left"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    .line 253
    iget-boolean v4, v0, Lru/stalker/anomaly/FallenWall;->book:Z

    if-nez v4, :cond_0

    if-lez v3, :cond_0

    const/16 v4, 0xe10

    if-ge v3, v4, :cond_0

    const/16 v16, 0x1

    goto :goto_0

    :cond_0
    const/16 v16, 0x0

    .line 255
    :goto_0
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/high16 v7, -0x56000000

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 256
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    iget v7, v11, Landroid/graphics/RectF;->left:F

    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v9

    add-float/2addr v7, v9

    iget v9, v11, Landroid/graphics/RectF;->top:F

    const/high16 v15, 0x40800000    # 4.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v17

    add-float v9, v9, v17

    iget v5, v11, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v18

    add-float v5, v5, v18

    move/from16 v18, v8

    iget v8, v11, Landroid/graphics/RectF;->bottom:F

    const/high16 v15, 0x40a00000    # 5.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v19

    add-float v8, v8, v19

    invoke-virtual {v4, v7, v9, v5, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 257
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 259
    new-instance v4, Landroid/graphics/BitmapShader;

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->grain:Landroid/graphics/Bitmap;

    sget-object v7, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v8, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v4, v5, v7, v8}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 260
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 261
    iget v7, v0, Lru/stalker/anomaly/FallenWall;->d:F

    const v8, 0x3f666666    # 0.9f

    mul-float v9, v7, v8

    mul-float/2addr v7, v8

    invoke-virtual {v5, v9, v7}, Landroid/graphics/Matrix;->setScale(FF)V

    int-to-float v7, v12

    const/high16 v9, 0x42140000    # 37.0f

    mul-float/2addr v9, v7

    const/high16 v19, 0x42540000    # 53.0f

    mul-float v7, v7, v19

    .line 262
    invoke-virtual {v5, v9, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 263
    invoke-virtual {v4, v5}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 264
    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 265
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 266
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    new-instance v19, Landroid/graphics/LinearGradient;

    iget v5, v11, Landroid/graphics/RectF;->top:F

    iget v7, v11, Landroid/graphics/RectF;->bottom:F

    const/high16 v25, 0x50000000

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v20, 0x0

    const/16 v22, 0x0

    const v24, 0x30ffffff

    move/from16 v21, v5

    move/from16 v23, v7

    invoke-direct/range {v19 .. v26}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v19

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 267
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 268
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 270
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 271
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v7, 0x3fb33333    # 1.4f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v9

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 272
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    iget v9, v11, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v19

    add-float v9, v9, v19

    move/from16 v19, v8

    iget v8, v11, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v20

    add-float v8, v8, v20

    iget v6, v11, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v21

    sub-float v6, v6, v21

    iget v7, v11, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v15

    sub-float/2addr v7, v15

    invoke-virtual {v4, v9, v8, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 273
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v6, 0x33ffffff

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 274
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    const/high16 v15, 0x40400000    # 3.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 275
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    invoke-virtual {v4, v7, v8}, Landroid/graphics/RectF;->offset(FF)V

    .line 276
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x66000000

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 277
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    iget-object v9, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v8, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 278
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 279
    iget v4, v0, Lru/stalker/anomaly/FallenWall;->pressed:I

    if-ne v4, v12, :cond_1

    .line 280
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v7, 0x18ffffff

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 281
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_1
    const v4, 0x3f19999a    # 0.6f

    if-eqz v16, :cond_2

    int-to-float v7, v3

    const/high16 v8, 0x45610000    # 3600.0f

    div-float/2addr v7, v8

    sub-float v7, v6, v7

    long-to-double v8, v13

    const-wide/high16 v22, 0x4064000000000000L    # 160.0

    div-double v8, v8, v22

    move/from16 v22, v6

    move/from16 v23, v7

    int-to-double v6, v12

    add-double/2addr v8, v6

    .line 285
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const v7, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, v7

    add-float/2addr v6, v4

    .line 286
    iget-object v8, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    new-instance v24, Landroid/graphics/LinearGradient;

    iget v9, v11, Landroid/graphics/RectF;->bottom:F

    iget v4, v11, Landroid/graphics/RectF;->top:F

    const v25, 0x3ee66666    # 0.45f

    mul-float v25, v25, v23

    mul-float v6, v6, v25

    const v15, -0x85d2

    invoke-static {v15, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v29

    const/16 v30, 0x0

    sget-object v31, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v25, 0x0

    const/16 v27, 0x0

    move/from16 v28, v4

    move/from16 v26, v9

    invoke-direct/range {v24 .. v31}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v24

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 287
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 288
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 289
    new-instance v2, Ljava/util/Random;

    int-to-long v8, v12

    const-wide/16 v24, 0x1eef

    mul-long v8, v8, v24

    invoke-direct {v2, v8, v9}, Ljava/util/Random;-><init>(J)V

    const/4 v4, 0x0

    :goto_1
    const/16 v6, 0xe

    if-ge v4, v6, :cond_3

    long-to-float v6, v13

    const/high16 v8, 0x447a0000    # 1000.0f

    div-float/2addr v6, v8

    .line 291
    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v8

    const v9, 0x3e99999a    # 0.3f

    mul-float/2addr v8, v9

    const v9, 0x3e4ccccd    # 0.2f

    add-float/2addr v8, v9

    mul-float/2addr v6, v8

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v8

    add-float/2addr v6, v8

    rem-float v6, v6, v22

    .line 292
    iget v8, v11, Landroid/graphics/RectF;->left:F

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v9

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v24

    mul-float v9, v9, v24

    add-float/2addr v8, v9

    iget v9, v11, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v24

    mul-float v24, v24, v6

    mul-float v24, v24, v19

    sub-float v9, v9, v24

    .line 293
    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sub-float v6, v22, v6

    mul-float v7, v6, v23

    invoke-static {v15, v7}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x3fb33333    # 1.4f

    .line 294
    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    mul-float/2addr v7, v6

    const v6, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v21

    add-float v7, v7, v21

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v7, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    move v7, v6

    const/4 v5, 0x0

    goto :goto_1

    :cond_2
    move/from16 v22, v6

    :cond_3
    const/high16 v2, 0x42180000    # 38.0f

    .line 298
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v2

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget v4, v11, Landroid/graphics/RectF;->left:F

    const/high16 v15, 0x41600000    # 14.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    add-float/2addr v4, v2

    iget v5, v11, Landroid/graphics/RectF;->top:F

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float v6, v6, v18

    add-float/2addr v5, v6

    .line 299
    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v7, -0xf8f9fa

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x40400000    # 3.0f

    .line 300
    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    add-float/2addr v7, v2

    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v7, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 301
    const-string v6, "portrait"

    const/4 v7, 0x1

    invoke-virtual {v10, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->avatar(I)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 303
    new-instance v8, Landroid/graphics/BitmapShader;

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v8, v6, v9, v7}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 304
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    mul-float v9, v2, v18

    .line 305
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    move/from16 v23, v3

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v15, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v9, v3

    .line 306
    invoke-virtual {v7, v9, v9}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 307
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v9

    div-float v3, v3, v18

    sub-float v3, v4, v3

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v9

    div-float v6, v6, v18

    sub-float v6, v5, v6

    invoke-virtual {v7, v3, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 308
    invoke-virtual {v8, v7}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 309
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 310
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/ColorMatrixColorFilter;

    new-instance v7, Landroid/graphics/ColorMatrix;

    const/16 v8, 0x14

    new-array v8, v8, [F

    fill-array-data v8, :array_0

    invoke-direct {v7, v8}, Landroid/graphics/ColorMatrix;-><init>([F)V

    invoke-direct {v6, v7}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 312
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 313
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 314
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2

    :cond_4
    move/from16 v23, v3

    const/4 v6, 0x0

    .line 316
    :goto_2
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 317
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v7, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 318
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v7, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x3fc00000    # 1.5f

    .line 319
    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    add-float/2addr v3, v2

    iget-object v7, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v3, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 320
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    add-float/2addr v4, v2

    const/high16 v2, 0x41600000    # 14.0f

    .line 322
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    add-float v15, v4, v3

    iget v2, v11, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    sub-float/2addr v2, v4

    sub-float/2addr v2, v15

    .line 323
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 324
    const-string v4, "nick"

    const-string v5, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-virtual {v10, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    const/high16 v7, 0x41f00000    # 30.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    sub-float v7, v2, v7

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v5, v7, v8}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    .line 325
    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    const/high16 v7, -0x34000000    # -3.3554432E7f

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setColor(I)V

    move/from16 v5, v22

    .line 326
    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    add-float/2addr v7, v15

    iget v8, v11, Landroid/graphics/RectF;->top:F

    const/high16 v9, 0x41f80000    # 31.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v9

    add-float/2addr v8, v9

    iget-object v9, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v7, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 327
    iget-object v7, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    const v8, -0x191f30

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setColor(I)V

    .line 328
    iget v7, v11, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x41f00000    # 30.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    add-float/2addr v7, v8

    iget-object v8, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v15, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 329
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    const/high16 v7, 0x41300000    # 11.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 330
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    const v7, -0x464b5a

    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 331
    const-string v4, "levelName"

    const-string v7, ""

    invoke-virtual {v10, v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 332
    const-string v8, "null"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    move-object v4, v7

    .line 333
    :cond_5
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    move-object v4, v7

    goto :goto_3

    :cond_6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_3
    const-string v8, "at"

    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    invoke-static {v8, v9}, Lru/stalker/anomaly/FallenWall;->when(J)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 334
    iget-object v8, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v8, v2, v9}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    iget v8, v11, Landroid/graphics/RectF;->top:F

    const/high16 v9, 0x42480000    # 50.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v9

    add-float/2addr v8, v9

    iget-object v9, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v15, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 336
    const-string v4, "kind"

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 337
    iget-object v1, v0, Lru/stalker/anomaly/FallenWall;->faces:Lru/stalker/anomaly/Legends$Faces;

    move v8, v3

    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v22

    add-float v22, v15, v22

    iget v5, v11, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x42900000    # 72.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    add-float/2addr v6, v5

    move-object v5, v7

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    move/from16 v26, v8

    const/16 v8, 0xff

    move/from16 v27, v9

    const/4 v9, 0x0

    move v12, v2

    move-object/from16 v32, v5

    move/from16 v5, v22

    move/from16 v13, v27

    const/high16 v14, 0x3f800000    # 1.0f

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v9}, Lru/stalker/anomaly/Legends$Faces;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/ColorFilter;)V

    move-object v1, v2

    .line 338
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 339
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v14}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 340
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v3, -0x1acdd5

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 341
    invoke-direct {v0, v13}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v2

    add-float/2addr v2, v15

    iget v3, v11, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42900000    # 72.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    invoke-direct {v0, v13}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 342
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 343
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    const/16 v3, -0x7588

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 344
    const-string v2, "legend"

    const-string v3, "\u043b\u0435\u0433\u0435\u043d\u0434\u0430"

    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 345
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v3

    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    add-float/2addr v3, v15

    iget v4, v11, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42980000    # 76.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 346
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    const v3, -0x737784

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 347
    const-string v2, "honors"

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041f\u043e\u0447\u0442\u0438\u043b\u0438: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v16, :cond_7

    .line 348
    div-int/lit8 v3, v23, 0x3c

    const/4 v7, 0x1

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  \u00b7  \u0443\u0445\u043e\u0434\u0438\u0442 \u0432 \u041a\u043d\u0438\u0433\u0443 \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043c\u0438\u043d"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 349
    :cond_7
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v3, v12, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, v11, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    sub-float/2addr v3, v5

    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v15, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 351
    new-instance v2, Landroid/graphics/RectF;

    iget v3, v11, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget v4, v11, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x42380000    # 46.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    iget v5, v11, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v13}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    iget v6, v11, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v13}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    sub-float/2addr v6, v7

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 352
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->candles:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 353
    const-string v3, "honored"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 354
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v5, -0x16203a

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 355
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    sub-float/2addr v5, v7

    iget v7, v2, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v9

    add-float/2addr v7, v9

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    add-float/2addr v8, v6

    iget v6, v2, Landroid/graphics/RectF;->bottom:F

    const/high16 v9, 0x40000000    # 2.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v12

    sub-float/2addr v6, v12

    invoke-virtual {v4, v5, v7, v8, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 356
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    iget-object v7, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/16 v7, -0x2c96

    if-nez v3, :cond_9

    .line 357
    iget-boolean v3, v0, Lru/stalker/anomaly/FallenWall;->book:Z

    if-eqz v3, :cond_8

    goto :goto_4

    .line 366
    :cond_8
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v4, -0xc5cfd8

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 367
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const v4, 0x3f19999a    # 0.6f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    sub-float/2addr v3, v5

    iget v5, v2, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    add-float/2addr v4, v6

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    add-float/2addr v2, v6

    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    move/from16 v40, v5

    move v5, v2

    move v2, v3

    move/from16 v3, v40

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_5

    :cond_9
    :goto_4
    move-wide/from16 v13, p5

    long-to-double v3, v13

    const-wide v5, 0x4051800000000000L    # 70.0

    div-double/2addr v3, v5

    mul-int/lit8 v5, p4, 0x3

    int-to-double v5, v5

    add-double/2addr v3, v5

    .line 358
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v4

    const v4, 0x3f4ccccd    # 0.8f

    add-float/2addr v3, v4

    .line 359
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    new-instance v33, Landroid/graphics/RadialGradient;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v34

    iget v5, v2, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    add-float v35, v5, v8

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v36

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v3

    invoke-static {v7, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v37

    const/16 v38, 0x0

    sget-object v39, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v33 .. v39}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v33

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 360
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget v5, v2, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    const/high16 v6, 0x41800000    # 16.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    iget-object v8, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 361
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 362
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-static {v7, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 363
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    iget v5, v2, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    add-float/2addr v5, v8

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v12

    add-float/2addr v8, v12

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v12

    add-float/2addr v2, v12

    invoke-virtual {v3, v4, v5, v8, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 364
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 370
    :goto_5
    const-string v2, "avenger"

    move-object/from16 v5, v32

    invoke-virtual {v10, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 371
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    const-string v3, "null"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 372
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 373
    iget v2, v11, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x42680000    # 58.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    sub-float/2addr v2, v3

    iget v3, v11, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    const/high16 v4, -0x3ee00000    # -10.0f

    .line 374
    invoke-virtual {v1, v4, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 375
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 376
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    const-string v5, "\u041e\u0422\u041e\u041c\u0429\u0401\u041d"

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    .line 377
    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    div-float/2addr v4, v9

    sub-float v6, v2, v4

    const/high16 v8, 0x41500000    # 13.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    sub-float v8, v3, v8

    add-float/2addr v4, v2

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v9

    add-float/2addr v9, v3

    invoke-virtual {v5, v6, v8, v4, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 378
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 379
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v5, 0x3fe66666    # 1.8f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 380
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v5, -0xd4dcd

    const v6, 0x3f666666    # 0.9f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 381
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    iget-object v8, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 382
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 383
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 384
    const-string v4, "\u041e\u0422\u041e\u041c\u0429\u0401\u041d"

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v2, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 385
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    :cond_a
    return-void

    :array_0
    .array-data 4
        0x3ea8f5c3    # 0.33f
        0x3f000000    # 0.5f
        0x3e2e147b    # 0.17f
        0x0
        0x41000000    # 8.0f
        0x3ea8f5c3    # 0.33f
        0x3f000000    # 0.5f
        0x3e2e147b    # 0.17f
        0x0
        0x40c00000    # 6.0f
        0x3e99999a    # 0.3f
        0x3ee66666    # 0.45f
        0x3e19999a    # 0.15f
        0x0
        0x40800000    # 4.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private headH()F
    .locals 1

    .line 111
    iget-boolean v0, p0, Lru/stalker/anomaly/FallenWall;->book:Z

    if-eqz v0, :cond_0

    const/high16 v0, 0x428c0000    # 70.0f

    :goto_0
    invoke-direct {p0, v0}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v0

    return v0

    :cond_0
    const/high16 v0, 0x42f00000    # 120.0f

    goto :goto_0
.end method

.method private static makeGrain()Landroid/graphics/Bitmap;
    .locals 9

    .line 87
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x80

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 88
    new-instance v2, Ljava/util/Random;

    const-wide/16 v3, 0x46c

    invoke-direct {v2, v3, v4}, Ljava/util/Random;-><init>(J)V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_2

    move v5, v3

    :goto_1
    if-ge v5, v1, :cond_1

    const/16 v6, 0xe

    .line 91
    invoke-virtual {v2, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    add-int/lit8 v7, v6, 0x1a

    const/16 v8, 0x3c

    .line 92
    invoke-virtual {v2, v8}, Ljava/util/Random;->nextInt(I)I

    move-result v8

    if-nez v8, :cond_0

    add-int/lit8 v7, v6, 0x38

    :cond_0
    shl-int/lit8 v6, v7, 0x10

    const/high16 v8, -0x1000000

    or-int/2addr v6, v8

    shl-int/lit8 v8, v7, 0x8

    or-int/2addr v6, v8

    add-int/lit8 v7, v7, 0x2

    or-int/2addr v6, v7

    .line 93
    invoke-virtual {v0, v5, v4, v6}, Landroid/graphics/Bitmap;->setPixel(III)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private plaqueH()F
    .locals 1

    const/high16 v0, 0x42f80000    # 124.0f

    .line 109
    invoke-direct {p0, v0}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v0

    return v0
.end method

.method private static when(J)Ljava/lang/String;
    .locals 5

    .line 122
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 123
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 124
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/16 p1, 0xb

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    const-string v2, "%d:%02d"

    invoke-static {p0, v2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    .line 125
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x1

    if-ne v2, v3, :cond_0

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v2, v3, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u0441\u0435\u0433\u043e\u0434\u043d\u044f, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v2, -0x1

    .line 126
    invoke-virtual {v1, p1, v2}, Ljava/util/Calendar;->add(II)V

    .line 127
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-ne v2, p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u0432\u0447\u0435\u0440\u0430, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 128
    :cond_1
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v1, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%02d.%02d, %s"

    invoke-static {p1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v0, p0

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    .line 144
    invoke-virtual {v0}, Lru/stalker/anomaly/FallenWall;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lru/stalker/anomaly/FallenWall;->getHeight()I

    move-result v2

    .line 146
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 147
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v4, -0xf5f6f8

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v4, v1

    int-to-float v5, v2

    .line 148
    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 149
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->bg:Landroid/graphics/Bitmap;

    const/high16 v8, 0x40000000    # 2.0f

    const/4 v9, 0x0

    if-eqz v2, :cond_0

    .line 150
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v4, v2

    const/high16 v3, 0x442f0000    # 700.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v3, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 151
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v2

    iget-object v12, v0, Lru/stalker/anomaly/FallenWall;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v2

    invoke-virtual {v3, v9, v9, v6, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 152
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v3

    sub-float v3, v4, v3

    div-float/2addr v3, v8

    invoke-virtual {v2, v3, v9}, Landroid/graphics/RectF;->offset(FF)V

    .line 153
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/16 v3, 0x96

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 154
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->bg:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v3, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 155
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 157
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    const v3, -0x33f5f6f8    # -3.618512E7f

    const v6, -0xdf5f6f8

    const/high16 v13, -0x67000000

    filled-new-array {v13, v3, v6}, [I

    move-result-object v17

    const/4 v3, 0x3

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v18, v3

    move/from16 v16, v5

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 158
    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v12, v4

    .line 159
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v2, 0x41800000    # 16.0f

    .line 161
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v13

    .line 163
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tHead:Landroid/text/TextPaint;

    iget-boolean v3, v0, Lru/stalker/anomaly/FallenWall;->book:Z

    const/high16 v4, 0x41d00000    # 26.0f

    if-eqz v3, :cond_1

    const/high16 v3, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_1
    move v3, v4

    :goto_0
    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 164
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tHead:Landroid/text/TextPaint;

    const v3, -0x131c38

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 165
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tHead:Landroid/text/TextPaint;

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    invoke-direct {v0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    const/high16 v7, -0x1000000

    invoke-virtual {v2, v5, v9, v6, v7}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 166
    iget-boolean v2, v0, Lru/stalker/anomaly/FallenWall;->book:Z

    const-string v15, "\u041a\u041d\u0418\u0413\u0410 \u041f\u0410\u0412\u0428\u0418\u0425"

    if-eqz v2, :cond_2

    move-object v2, v15

    goto :goto_1

    :cond_2
    const-string v2, "\u0421\u0422\u0415\u041d\u0410 \u041f\u0410\u0412\u0428\u0418\u0425"

    :goto_1
    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    add-float/2addr v4, v13

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->tHead:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v13, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 167
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tHead:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 168
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 169
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    const v4, -0x737784

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 170
    iget-boolean v2, v0, Lru/stalker/anomaly/FallenWall;->book:Z

    if-eqz v2, :cond_3

    const-string v2, "\u0412\u0441\u0435, \u043a\u043e\u0433\u043e \u0437\u0430\u0431\u0440\u0430\u043b\u0438 \u043b\u0435\u0433\u0435\u043d\u0434\u044b, \u2014 \u043f\u043e\u043c\u043d\u0438\u043c \u043a\u0430\u0436\u0434\u043e\u0433\u043e"

    goto :goto_2

    :cond_3
    const-string v2, "\u041f\u0430\u0432\u0448\u0438\u0435 \u043e\u0442 \u043b\u0435\u0433\u0435\u043d\u0434 \u0437\u0430 \u0441\u0443\u0442\u043a\u0438. \u0412 18:00 \u043f\u043e \u041c\u043e\u0441\u043a\u0432\u0435 \u0438\u0445 \u043f\u0430\u043c\u044f\u0442\u044c \u0443\u0445\u043e\u0434\u0438\u0442 \u0432 \u00ab\u041a\u043d\u0438\u0433\u0443 \u043f\u0430\u0432\u0448\u0438\u0445\u00bb"

    :goto_2
    const/high16 v5, 0x42380000    # 46.0f

    .line 171
    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    add-float/2addr v5, v13

    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    .line 170
    invoke-virtual {v1, v2, v13, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 172
    iget-boolean v2, v0, Lru/stalker/anomaly/FallenWall;->book:Z

    const/high16 v6, 0x40a00000    # 5.0f

    const/16 v16, 0x0

    const/high16 v7, 0x41700000    # 15.0f

    const/high16 v9, 0x41200000    # 10.0f

    if-nez v2, :cond_9

    const/high16 v2, 0x42700000    # 60.0f

    .line 174
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v2

    add-float/2addr v2, v13

    .line 175
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    sub-float v8, v12, v13

    const/high16 v14, 0x44020000    # 520.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v14

    add-float/2addr v14, v13

    invoke-static {v8, v14}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const/high16 v14, 0x42300000    # 44.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v14

    add-float/2addr v14, v2

    invoke-virtual {v4, v13, v2, v8, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 176
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v4, -0x33edf0f4    # -3.8288432E7f

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    iget-object v14, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v8, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 178
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 179
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 180
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v8, 0x55e5322b

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 181
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v14

    iget-object v9, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v14, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 182
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 183
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-direct {v0, v7}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    invoke-virtual {v2, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 184
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 185
    iget v2, v0, Lru/stalker/anomaly/FallenWall;->total:I

    if-nez v2, :cond_4

    const-string v2, "\u0417\u0430 \u0441\u0443\u0442\u043a\u0438 \u043b\u0435\u0433\u0435\u043d\u0434\u044b \u043d\u0438\u043a\u043e\u0433\u043e \u043d\u0435 \u0437\u0430\u0431\u0440\u0430\u043b\u0438"

    goto :goto_3

    :cond_4
    const-string v2, "\u0417\u0430 \u0441\u0443\u0442\u043a\u0438 \u043b\u0435\u0433\u0435\u043d\u0434\u044b \u0437\u0430\u0431\u0440\u0430\u043b\u0438 "

    .line 186
    :goto_3
    iget-object v8, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    const/high16 v9, 0x41600000    # 14.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v14

    add-float/2addr v8, v14

    iget-object v14, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v21

    add-float v14, v14, v21

    .line 187
    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v8, v14, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 188
    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    add-float/2addr v8, v2

    .line 189
    iget v2, v0, Lru/stalker/anomaly/FallenWall;->total:I

    if-lez v2, :cond_8

    .line 190
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    const v5, -0xa5bc

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 191
    iget v2, v0, Lru/stalker/anomaly/FallenWall;->total:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 192
    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    const/high16 v9, 0x41a00000    # 20.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v9

    invoke-virtual {v5, v9}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 193
    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    add-float/2addr v4, v14

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v8, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 194
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    add-float/2addr v2, v4

    add-float/2addr v8, v2

    .line 195
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-direct {v0, v7}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 196
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 197
    iget v2, v0, Lru/stalker/anomaly/FallenWall;->total:I

    int-to-long v2, v2

    const-string v4, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    const-string v5, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    invoke-static {v2, v3, v4, v5, v5}, Lru/stalker/anomaly/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 198
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v8, v14, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 199
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->tNick:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    add-float/2addr v8, v2

    .line 200
    const-string v2, "burer"

    const-string v3, "pseudogiant"

    const-string v4, "bloodsucker"

    const-string v5, "controller"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v22

    move/from16 v23, v8

    move/from16 v2, v16

    :goto_4
    const/4 v3, 0x4

    if-ge v2, v3, :cond_8

    aget-object v4, v22, v2

    .line 201
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->byKind:Lorg/json/JSONObject;

    if-eqz v3, :cond_5

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_5

    :cond_5
    move/from16 v3, v16

    :goto_5
    if-lez v3, :cond_7

    const/high16 v5, 0x42400000    # 48.0f

    .line 202
    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    add-float v8, v23, v8

    iget-object v9, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    cmpl-float v8, v8, v9

    if-lez v8, :cond_6

    goto :goto_6

    .line 203
    :cond_6
    iget-object v1, v0, Lru/stalker/anomaly/FallenWall;->faces:Lru/stalker/anomaly/Legends$Faces;

    move v8, v3

    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const/high16 v9, 0x41300000    # 11.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v21

    add-float v21, v23, v21

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-direct {v0, v9}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v9

    move/from16 v24, v8

    const/16 v8, 0xff

    move/from16 v25, v7

    move v7, v9

    const/4 v9, 0x0

    move/from16 v17, v2

    move v6, v5

    move/from16 v5, v21

    const/high16 v18, 0x40000000    # 2.0f

    move-object/from16 v2, p1

    move-wide/from16 v20, v10

    move/from16 v10, v24

    const v11, -0x737784

    invoke-virtual/range {v1 .. v9}, Lru/stalker/anomaly/Legends$Faces;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/ColorFilter;)V

    move-object v1, v2

    .line 204
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    const v3, -0x464b5a

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 205
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u00d7"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41c80000    # 25.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    add-float v3, v23, v3

    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v14, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v2, 0x42500000    # 52.0f

    .line 206
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v2

    add-float v23, v23, v2

    goto :goto_7

    :cond_7
    :goto_6
    move/from16 v17, v2

    move-wide/from16 v20, v10

    const v11, -0x737784

    const/high16 v18, 0x40000000    # 2.0f

    :goto_7
    add-int/lit8 v2, v17, 0x1

    move-wide/from16 v10, v20

    const/high16 v6, 0x40a00000    # 5.0f

    const/high16 v7, 0x41700000    # 15.0f

    goto/16 :goto_4

    :cond_8
    move-wide/from16 v20, v10

    const v11, -0x737784

    const/high16 v18, 0x40000000    # 2.0f

    goto :goto_8

    :cond_9
    move/from16 v18, v8

    move-wide/from16 v20, v10

    move v11, v4

    .line 212
    :goto_8
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->plaques:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 213
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->candles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 214
    invoke-direct {v0, v12}, Lru/stalker/anomaly/FallenWall;->cols(F)I

    move-result v7

    const/high16 v2, 0x41400000    # 12.0f

    .line 215
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    mul-float v2, v13, v18

    sub-float v4, v12, v2

    add-int/lit8 v2, v7, -0x1

    int-to-float v2, v2

    mul-float/2addr v2, v8

    sub-float/2addr v4, v2

    int-to-float v9, v7

    div-float v10, v4, v9

    invoke-direct {v0}, Lru/stalker/anomaly/FallenWall;->plaqueH()F

    move-result v14

    .line 216
    invoke-direct {v0}, Lru/stalker/anomaly/FallenWall;->headH()F

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    add-float v17, v2, v3

    .line 217
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 218
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 219
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v2, v11}, Landroid/text/TextPaint;->setColor(I)V

    .line 220
    iget-boolean v2, v0, Lru/stalker/anomaly/FallenWall;->book:Z

    if-eqz v2, :cond_a

    const-string v2, "\u041a\u043d\u0438\u0433\u0430 \u043f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u0430"

    goto :goto_9

    :cond_a
    const-string v2, "\u0421\u0442\u0435\u043d\u0430 \u043f\u0443\u0441\u0442\u0430 \u2014 \u0441\u0435\u0433\u043e\u0434\u043d\u044f \u0417\u043e\u043d\u0430 \u043d\u0438\u043a\u043e\u0433\u043e \u043d\u0435 \u0437\u0430\u0431\u0440\u0430\u043b\u0430. \u041f\u043e\u043a\u0430"

    :goto_9
    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    add-float v3, v17, v3

    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v13, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_b
    move/from16 v4, v16

    .line 222
    :goto_a
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v4, v2, :cond_c

    .line 223
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 224
    rem-int v3, v4, v7

    int-to-float v3, v3

    add-float v5, v10, v8

    mul-float/2addr v3, v5

    add-float/2addr v3, v13

    div-int v5, v4, v7

    int-to-float v5, v5

    add-float v6, v14, v8

    mul-float/2addr v5, v6

    add-float v5, v17, v5

    .line 225
    new-instance v6, Landroid/graphics/RectF;

    add-float v11, v3, v10

    add-float v1, v5, v14

    invoke-direct {v6, v3, v5, v11, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 226
    iget-object v1, v0, Lru/stalker/anomaly/FallenWall;->plaques:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p1

    move-object v3, v6

    move-wide/from16 v5, v20

    .line 227
    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/FallenWall;->drawPlaque(Landroid/graphics/Canvas;Lorg/json/JSONObject;Landroid/graphics/RectF;IJ)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 231
    :cond_c
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->bookBtn:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->setEmpty()V

    .line 232
    iget-boolean v2, v0, Lru/stalker/anomaly/FallenWall;->book:Z

    if-nez v2, :cond_e

    .line 233
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v9

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    int-to-float v2, v2

    add-float/2addr v14, v8

    mul-float/2addr v2, v14

    add-float v17, v17, v2

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    add-float v3, v17, v3

    .line 234
    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->bookBtn:Landroid/graphics/RectF;

    div-float v5, v12, v18

    const/high16 v6, 0x43020000    # 130.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v7

    sub-float v7, v5, v7

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    const/high16 v6, 0x42400000    # 48.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v6

    add-float/2addr v6, v3

    invoke-virtual {v4, v7, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 235
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    iget-boolean v4, v0, Lru/stalker/anomaly/FallenWall;->pressBook:Z

    if-eqz v4, :cond_d

    const v4, -0xd1deea

    goto :goto_b

    :cond_d
    const v4, -0xe1e7f0

    :goto_b
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 236
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->bookBtn:Landroid/graphics/RectF;

    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 237
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 238
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v4, 0x3f99999a    # 1.2f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 239
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    const v4, -0xd4dcd

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 240
    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->bookBtn:Landroid/graphics/RectF;

    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v2

    iget-object v5, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 241
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 242
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    const/high16 v3, 0x41700000    # 15.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 243
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    const/16 v3, -0x2c96

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 244
    iget-object v2, v0, Lru/stalker/anomaly/FallenWall;->bookBtn:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/FallenWall;->bookBtn:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/FallenWall;->tStamp:Landroid/text/TextPaint;

    invoke-virtual {v1, v15, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_e
    const-wide/16 v1, 0x32

    .line 247
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/FallenWall;->postInvalidateDelayed(J)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 114
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 115
    iget-object v0, p0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    int-to-float v1, p1

    .line 116
    invoke-direct {p0, v1}, Lru/stalker/anomaly/FallenWall;->cols(F)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 117
    invoke-direct {p0}, Lru/stalker/anomaly/FallenWall;->headH()F

    move-result v1

    int-to-float v0, v0

    invoke-direct {p0}, Lru/stalker/anomaly/FallenWall;->plaqueH()F

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iget-boolean v0, p0, Lru/stalker/anomaly/FallenWall;->book:Z

    if-eqz v0, :cond_0

    const/high16 v0, 0x41c00000    # 24.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x42b80000    # 92.0f

    :goto_0
    invoke-direct {p0, v0}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v0

    add-float/2addr v1, v0

    float-to-int v0, v1

    .line 118
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/FallenWall;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 390
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 391
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p1, :cond_5

    if-eq p1, v4, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    return v4

    .line 415
    :cond_0
    iput v2, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    .line 416
    iput-boolean v3, p0, Lru/stalker/anomaly/FallenWall;->pressBook:Z

    .line 417
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenWall;->invalidate()V

    return v4

    .line 399
    :cond_1
    iget-boolean p1, p0, Lru/stalker/anomaly/FallenWall;->pressBook:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/anomaly/FallenWall;->bookBtn:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 400
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/FallenWall;->performHapticFeedback(I)Z

    .line 401
    iget-object p1, p0, Lru/stalker/anomaly/FallenWall;->host:Lru/stalker/anomaly/FallenWall$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/FallenWall$Host;->openBook()V

    goto/16 :goto_0

    .line 402
    :cond_2
    iget p1, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    if-ltz p1, :cond_4

    iget-object v5, p0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge p1, v5, :cond_4

    iget-object p1, p0, Lru/stalker/anomaly/FallenWall;->plaques:Ljava/util/List;

    iget v5, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 403
    iget-object p1, p0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    iget v5, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    .line 404
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/FallenWall;->performHapticFeedback(I)Z

    .line 405
    iget-object v5, p0, Lru/stalker/anomaly/FallenWall;->candles:Ljava/util/List;

    iget v6, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/RectF;

    .line 406
    new-instance v6, Landroid/graphics/RectF;

    iget v7, v5, Landroid/graphics/RectF;->left:F

    const/high16 v8, 0x41200000    # 10.0f

    invoke-direct {p0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v9

    sub-float/2addr v7, v9

    iget v9, v5, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v8}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v8

    sub-float/2addr v9, v8

    iget v8, v5, Landroid/graphics/RectF;->right:F

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {p0, v10}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v11

    add-float/2addr v8, v11

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v10}, Lru/stalker/anomaly/FallenWall;->dp(F)F

    move-result v10

    add-float/2addr v5, v10

    invoke-direct {v6, v7, v9, v8, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 407
    iget-boolean v5, p0, Lru/stalker/anomaly/FallenWall;->book:Z

    if-nez v5, :cond_3

    invoke-virtual {v6, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "honored"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/FallenWall;->host:Lru/stalker/anomaly/FallenWall$Host;

    new-instance v1, Lru/stalker/anomaly/FallenWall$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/FallenWall$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/FallenWall;)V

    invoke-interface {v0, p1, v1}, Lru/stalker/anomaly/FallenWall$Host;->honor(Lorg/json/JSONObject;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 408
    :cond_3
    const-string v0, "profile"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "null"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lru/stalker/anomaly/FallenWall;->host:Lru/stalker/anomaly/FallenWall$Host;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Lru/stalker/anomaly/FallenWall$Host;->openProfile(Ljava/lang/String;)V

    .line 410
    :cond_4
    :goto_0
    iput v2, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    .line 411
    iput-boolean v3, p0, Lru/stalker/anomaly/FallenWall;->pressBook:Z

    .line 412
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenWall;->invalidate()V

    return v4

    .line 393
    :cond_5
    iput v2, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    .line 394
    iget-object p1, p0, Lru/stalker/anomaly/FallenWall;->bookBtn:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    iput-boolean p1, p0, Lru/stalker/anomaly/FallenWall;->pressBook:Z

    move p1, v3

    .line 395
    :goto_1
    iget-object v2, p0, Lru/stalker/anomaly/FallenWall;->plaques:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_7

    iget-object v2, p0, Lru/stalker/anomaly/FallenWall;->plaques:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_6

    iput p1, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    :cond_6
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 396
    :cond_7
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenWall;->invalidate()V

    .line 397
    iget p1, p0, Lru/stalker/anomaly/FallenWall;->pressed:I

    if-gez p1, :cond_9

    iget-boolean p1, p0, Lru/stalker/anomaly/FallenWall;->pressBook:Z

    if-eqz p1, :cond_8

    goto :goto_2

    :cond_8
    return v3

    :cond_9
    :goto_2
    return v4
.end method

.method setData(Lorg/json/JSONArray;Lorg/json/JSONObject;)V
    .locals 3

    .line 99
    iget-object v0, p0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 100
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 101
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/FallenWall;->list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-eqz p2, :cond_2

    const-string v0, "total"

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    :cond_2
    iput p1, p0, Lru/stalker/anomaly/FallenWall;->total:I

    if-eqz p2, :cond_3

    .line 102
    const-string p1, "byKind"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lru/stalker/anomaly/FallenWall;->byKind:Lorg/json/JSONObject;

    .line 103
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenWall;->requestLayout()V

    .line 104
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenWall;->invalidate()V

    return-void
.end method
