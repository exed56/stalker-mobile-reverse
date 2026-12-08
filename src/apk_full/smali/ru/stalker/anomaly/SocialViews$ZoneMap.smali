.class final Lru/stalker/anomaly/SocialViews$ZoneMap;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ZoneMap"
.end annotation


# static fields
.field static final FILTERS:[Ljava/lang/String;

.field static final FILTER_GAMES:[Ljava/lang/String;


# instance fields
.field private final clip:Landroid/graphics/Path;

.field private downX:F

.field private downY:F

.field private dragging:Z

.field filter:I

.field final flags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field focusLevel:Ljava/lang/String;

.field private fx:F

.field private fy:F

.field private final hits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final in:Landroid/graphics/RectF;

.field inGame:I

.field inLauncher:I

.field listener:Lru/stalker/anomaly/SocialViews$MapListener;

.field private final p:Landroid/graphics/Paint;

.field final people:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final r:Landroid/graphics/RectF;

.field private final segRects:[Landroid/graphics/RectF;

.field private final src:Landroid/graphics/RectF;

.field private startFx:F

.field private startFy:F

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 883
    const-string v5, "\u0421\u041e\u041b\u042f\u041d\u041a\u0410"

    const-string v6, "TRUE STALKER"

    const-string v0, "\u0412\u0421\u0415"

    const-string v1, "\u0417\u041e\u0412"

    const-string v2, "\u0422\u0415\u041d\u042c"

    const-string v3, "\u041d\u0415\u0411\u041e"

    const-string v4, "\u0410\u041d\u041e\u041c\u0410\u041b\u0418\u042f"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->FILTERS:[Ljava/lang/String;

    .line 884
    const-string v6, "ns"

    const-string v7, "ts"

    const/4 v1, 0x0

    const-string v2, "cop"

    const-string v3, "soc"

    const-string v4, "cs"

    const-string v5, "anomaly"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->FILTER_GAMES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 903
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 886
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->people:Ljava/util/List;

    .line 888
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->flags:Ljava/util/Map;

    const/high16 p1, 0x3f000000    # 0.5f

    .line 892
    iput p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fx:F

    iput p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fy:F

    .line 894
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    .line 895
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    .line 896
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->src:Landroid/graphics/RectF;

    .line 897
    sget-object p1, Lru/stalker/anomaly/SocialViews$ZoneMap;->FILTERS:[Ljava/lang/String;

    array-length p1, p1

    new-array p1, p1, [Landroid/graphics/RectF;

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->segRects:[Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 898
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->segRects:[Landroid/graphics/RectF;

    array-length v2, v1

    if-ge p1, v2, :cond_0

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    aput-object v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 899
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->hits:Ljava/util/List;

    .line 900
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->clip:Landroid/graphics/Path;

    .line 904
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->setClickable(Z)V

    return-void
.end method

.method private drawPin(Landroid/graphics/Canvas;FFLorg/json/JSONObject;IZ)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v7, p3

    move-object/from16 v8, p4

    move/from16 v9, p5

    if-eqz p6, :cond_0

    const/high16 v3, 0x41980000    # 19.0f

    goto :goto_0

    :cond_0
    const/high16 v3, 0x41800000    # 16.0f

    .line 1168
    :goto_0
    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v11

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v3

    sub-float v3, v7, v3

    sub-float v13, v3, v11

    .line 1169
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v14, -0x942395

    invoke-virtual {v3, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 1170
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    const/4 v15, 0x0

    invoke-virtual {v3, v4, v15, v15, v14}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    const/high16 v3, 0x40600000    # 3.5f

    .line 1171
    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1172
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1173
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v3, 0x40400000    # 3.0f

    .line 1174
    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    sub-float v5, v7, v5

    move v6, v3

    move v3, v5

    add-float v5, v13, v11

    move/from16 v16, v6

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    move/from16 v17, v4

    move/from16 v4, p2

    move/from16 v10, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1175
    invoke-static {}, Lru/stalker/anomaly/SocialViews;->phase()F

    move-result v3

    .line 1176
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1177
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x3fc00000    # 1.5f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1178
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v16, 0x43160000    # 150.0f

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v17, v6, v3

    mul-float v6, v17, v16

    float-to-int v6, v6

    shl-int/lit8 v6, v6, 0x18

    const v16, 0x6bdc6b

    or-int v6, v16, v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1179
    invoke-direct {v0, v10}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v4, v11

    invoke-direct {v0, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    mul-float/2addr v6, v3

    add-float/2addr v4, v6

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1180
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1181
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/SweepGradient;

    const v6, -0xdfcfe0

    const/4 v12, -0x1

    filled-new-array {v14, v12, v14, v6, v14}, [I

    move-result-object v6

    const/4 v10, 0x0

    invoke-direct {v4, v2, v13, v6, v10}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1182
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    invoke-virtual {v3, v6, v15, v15, v14}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1183
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v11, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1184
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1185
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1186
    new-instance v3, Landroid/graphics/RectF;

    sub-float v6, v2, v11

    const/high16 v10, 0x40200000    # 2.5f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v15

    add-float/2addr v6, v15

    sub-float/2addr v13, v11

    invoke-direct {v0, v10}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v15

    add-float/2addr v15, v13

    add-float v18, v2, v11

    invoke-direct {v0, v10}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v19

    sub-float v14, v18, v19

    invoke-direct {v0, v10}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v10

    sub-float/2addr v5, v10

    invoke-direct {v3, v6, v15, v14, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1187
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1188
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "portrait"

    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-static {v1, v5, v3, v6}, Lru/stalker/anomaly/SocialViews;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const v10, -0x1c2c14

    if-lez v9, :cond_1

    .line 1190
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "+"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1191
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    sget-object v6, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1192
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x41180000    # 9.5f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1193
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    add-float/2addr v5, v6

    const/high16 v6, 0x41700000    # 15.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    .line 1194
    new-instance v9, Landroid/graphics/RectF;

    const v12, 0x3f0ccccd    # 0.55f

    mul-float/2addr v11, v12

    add-float/2addr v11, v2

    const/high16 v12, 0x40400000    # 3.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v14

    sub-float v14, v13, v14

    add-float/2addr v5, v11

    invoke-direct {v0, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    sub-float/2addr v13, v12

    add-float/2addr v13, v6

    invoke-direct {v9, v11, v14, v5, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1195
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v11, -0xf2f0f4

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v6, v11

    .line 1196
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v6, v6, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1197
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1198
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1199
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v12, -0x942395

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1200
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v6, v6, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1201
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1202
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 1203
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget v5, v9, Landroid/graphics/RectF;->left:F

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    add-float/2addr v5, v6

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v9}, Landroid/text/TextPaint;->descent()F

    move-result v9

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v12}, Landroid/text/TextPaint;->ascent()F

    move-result v12

    add-float/2addr v9, v12

    div-float/2addr v9, v11

    sub-float/2addr v6, v9

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v5, v6, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_1
    const/high16 v11, 0x40000000    # 2.0f

    :goto_1
    if-nez p6, :cond_2

    return-void

    .line 1207
    :cond_2
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    sget-object v5, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1208
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x41280000    # 10.5f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1209
    const-string v3, "nick"

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1210
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    add-float/2addr v3, v5

    div-float v5, v3, v11

    sub-float v9, v2, v5

    .line 1211
    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    add-float/2addr v2, v7

    .line 1212
    new-instance v7, Landroid/graphics/RectF;

    add-float/2addr v3, v9

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v4, v2

    invoke-direct {v7, v9, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1213
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v3, -0x26f7f6f9

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1214
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1215
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v12, -0x942395

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1216
    iget v2, v7, Landroid/graphics/RectF;->left:F

    iget v3, v7, Landroid/graphics/RectF;->top:F

    iget v4, v7, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    add-float/2addr v4, v5

    iget v5, v7, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1217
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 1218
    invoke-static {v8}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v3

    add-float/2addr v9, v3

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v11

    sub-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v9, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private px(F)F
    .locals 1

    .line 907
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 957
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/4 v7, -0x1

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 958
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 959
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 960
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 961
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->getWidth()I

    move-result v2

    int-to-float v9, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->getHeight()I

    move-result v2

    int-to-float v10, v2

    .line 962
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f010214

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v11

    const/high16 v12, 0x41100000    # 9.0f

    .line 963
    invoke-direct {v0, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    .line 964
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    sub-float v4, v9, v2

    sub-float v5, v10, v2

    invoke-virtual {v3, v2, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 965
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 966
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 967
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->clip:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    const/high16 v13, 0x40400000    # 3.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 968
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 970
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3f8a3d71    # 1.08f

    mul-float v14, v2, v3

    .line 971
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v14

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, v14

    const/high16 v15, 0x40000000    # 2.0f

    div-float v4, v2, v15

    .line 972
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float v5, v4, v5

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v4, v6

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v6, v13, v6

    move/from16 v16, v13

    iget v13, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fx:F

    invoke-static {v6, v13}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iput v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fx:F

    div-float v5, v3, v15

    .line 973
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v5, v6

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    div-float v13, v5, v13

    sub-float v13, v16, v13

    iget v12, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fy:F

    invoke-static {v13, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    invoke-static {v6, v12}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fy:F

    .line 974
    iget v6, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fx:F

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v6, v12

    sub-float v12, v6, v4

    iget v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fy:F

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v4, v6

    sub-float v13, v4, v5

    .line 975
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->src:Landroid/graphics/RectF;

    add-float/2addr v2, v12

    add-float/2addr v3, v13

    invoke-virtual {v4, v12, v13, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 976
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 977
    new-instance v4, Landroid/graphics/Rect;

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v4, v5, v6, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 978
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v3, 0x38102418

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 979
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 980
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v3, 0x1252d8c8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 981
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    :goto_0
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    cmpg-float v3, v2, v3

    const/high16 v4, 0x42200000    # 40.0f

    if-gez v3, :cond_0

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    move v5, v4

    add-float v4, v2, v16

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    move/from16 v17, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    move/from16 v7, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-direct {v0, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v1

    add-float/2addr v2, v1

    move-object/from16 v1, p1

    const/4 v7, -0x1

    goto :goto_0

    :cond_0
    move v7, v4

    .line 982
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    move v3, v1

    :goto_1
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    cmpg-float v1, v3, v1

    if-gez v1, :cond_1

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    add-float v5, v3, v16

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-direct {v0, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    add-float/2addr v3, v2

    goto :goto_1

    :cond_1
    move-object/from16 v1, p1

    .line 984
    invoke-static {}, Lru/stalker/anomaly/SocialViews;->phase()F

    move-result v2

    .line 985
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const/high16 v3, 0x43b40000    # 360.0f

    mul-float/2addr v2, v3

    .line 986
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 987
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/SweepGradient;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const v6, 0x2652d8c8

    const v7, 0x5aaafff0

    const v15, 0x52d8c8

    filled-new-array {v15, v15, v6, v7}, [I

    move-result-object v6

    const/4 v7, 0x4

    new-array v7, v7, [F

    fill-array-data v7, :array_0

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 989
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 990
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 991
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 993
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "sc_flag"

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 994
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->flags:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/high16 v15, 0x41f00000    # 30.0f

    const/16 v18, 0x1

    const/16 v19, 0x2

    const/16 v20, 0x0

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 995
    sget-object v5, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    if-eqz v5, :cond_4

    if-nez v2, :cond_2

    goto/16 :goto_3

    .line 997
    :cond_2
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/Object;

    aget-object v7, v7, v20

    check-cast v7, Ljava/lang/String;

    .line 998
    invoke-virtual {v0, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->shown(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    goto/16 :goto_3

    .line 999
    :cond_3
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    aget v20, v5, v20

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float v20, v20, v8

    sub-float v20, v20, v12

    mul-float v20, v20, v14

    add-float v7, v7, v20

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v8

    sub-float/2addr v7, v8

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    aget v5, v5, v18

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v5, v6

    sub-float/2addr v5, v13

    mul-float/2addr v5, v14

    add-float/2addr v8, v5

    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    add-float/2addr v8, v6

    .line 1000
    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    .line 1001
    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    div-float v20, v6, v5

    sub-float v5, v7, v20

    sub-float v6, v8, v6

    move-object/from16 v23, v3

    add-float v3, v7, v20

    invoke-virtual {v15, v5, v6, v3, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1002
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1003
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    const/high16 v6, -0x34000000    # -3.3554432E7f

    const/4 v15, 0x0

    invoke-virtual {v3, v5, v15, v15, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1004
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/Object;

    aget-object v5, v5, v18

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v5, v6}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 1005
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1006
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    sget-object v5, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1007
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x41100000    # 9.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1008
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v5, 0x3da3d70a    # 0.08f

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1009
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1010
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    const/high16 v5, -0x1000000

    const/4 v15, 0x0

    invoke-virtual {v3, v6, v15, v15, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1011
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/Object;

    aget-object v5, v5, v18

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1012
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Object;

    aget-object v3, v3, v19

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v8, v4

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v7, v8, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1013
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 1014
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1015
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/4 v15, 0x0

    invoke-virtual {v3, v15}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    move-object/from16 v3, v23

    :cond_4
    :goto_3
    const/4 v8, 0x0

    goto/16 :goto_2

    :cond_5
    const/high16 v4, 0x41200000    # 10.0f

    .line 1018
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 1019
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1020
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->people:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    .line 1021
    const-string v6, "online"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 1022
    const-string v8, "state"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v4, "game"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    :goto_5
    const/high16 v4, 0x41200000    # 10.0f

    goto :goto_4

    .line 1023
    :cond_7
    const-string v4, "game"

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1024
    invoke-virtual {v0, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->shown(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_8

    goto :goto_5

    .line 1025
    :cond_8
    const-string v4, "level"

    const-string v8, ""

    invoke-virtual {v6, v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1026
    sget-object v6, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    goto :goto_5

    .line 1027
    :cond_9
    invoke-interface {v7, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    .line 1028
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1029
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1031
    :cond_a
    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1033
    :cond_b
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->hits:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 1034
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1035
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1036
    sget-object v6, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .line 1037
    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->left:F

    aget v24, v6, v20

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float v24, v24, v5

    sub-float v24, v24, v12

    mul-float v24, v24, v14

    add-float v15, v15, v24

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    aget v6, v6, v18

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v6, v1

    sub-float/2addr v6, v13

    mul-float/2addr v6, v14

    add-float/2addr v5, v6

    .line 1038
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->focusLevel:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/high16 v6, 0x41980000    # 19.0f

    goto :goto_7

    :cond_c
    const/high16 v6, 0x41800000    # 16.0f

    :goto_7
    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v1

    .line 1039
    new-instance v4, Landroid/graphics/RectF;

    sub-float v6, v15, v1

    move/from16 v23, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v17

    sub-float v6, v6, v17

    move/from16 v17, v1

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v1

    sub-float v1, v5, v1

    mul-float v24, v23, v17

    sub-float v1, v1, v24

    move/from16 v24, v1

    move/from16 v1, v17

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v17

    move-object/from16 v25, v2

    sub-float v2, v24, v17

    add-float v15, v15, v23

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v23

    add-float v15, v15, v23

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v22

    add-float v5, v5, v22

    invoke-direct {v4, v6, v2, v15, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p1

    move-object/from16 v2, v25

    const/high16 v15, 0x41f00000    # 30.0f

    goto/16 :goto_6

    :cond_d
    move-object/from16 v25, v2

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v22, 0x40800000    # 4.0f

    .line 1041
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_8
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_18

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1042
    invoke-interface {v7, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1043
    sget-object v6, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    invoke-interface {v6, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .line 1044
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    aget v24, v6, v20

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v24, v24, v3

    sub-float v24, v24, v12

    mul-float v24, v24, v14

    add-float v1, v1, v24

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    aget v6, v6, v18

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v6, v4

    sub-float/2addr v6, v13

    mul-float/2addr v6, v14

    add-float/2addr v3, v6

    .line 1045
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->hits:Ljava/util/List;

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v6

    sub-float v6, v3, v6

    move/from16 v26, v1

    move/from16 v27, v3

    move/from16 v1, v19

    new-array v3, v1, [F

    aput v26, v3, v20

    aput v6, v3, v18

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v1, v20

    .line 1046
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    .line 1047
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    const-string v6, "friend"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e

    goto :goto_9

    :cond_f
    move-object v4, v3

    .line 1048
    :goto_9
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$ZoneMap;->focusLevel:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 1049
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    move-object/from16 v22, v5

    move-object/from16 v28, v7

    move-object/from16 v21, v11

    move/from16 v3, v27

    const v11, 0x3e0f5c29    # 0.14f

    move v5, v1

    move-object v7, v2

    move/from16 v2, v26

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/SocialViews$ZoneMap;->drawPin(Landroid/graphics/Canvas;FFLorg/json/JSONObject;IZ)V

    move/from16 v39, v6

    move-object v6, v0

    move/from16 v0, v39

    .line 1051
    const-string v5, "online"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_10

    move-object v4, v7

    goto :goto_a

    .line 1052
    :cond_10
    const-string v5, "levelName"

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1053
    :goto_a
    sget-object v5, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 1054
    invoke-interface/range {v22 .. v22}, Ljava/util/List;->size()I

    move-result v5

    invoke-interface/range {v22 .. v22}, Ljava/util/List;->size()I

    move-result v7

    move/from16 v22, v12

    int-to-long v11, v7

    const-string v7, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    move/from16 v24, v0

    const-string v0, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u041e\u0412"

    move/from16 v26, v2

    const-string v2, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420"

    invoke-static {v11, v12, v2, v7, v0}, Lru/stalker/anomaly/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1055
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    sget-object v5, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1056
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x41280000    # 10.5f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1057
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v5, 0x3e6147ae    # 0.22f

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1058
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 1059
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v7, 0x41080000    # 8.5f

    invoke-direct {v6, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v7

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1060
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v11, 0x3e0f5c29    # 0.14f

    invoke-virtual {v5, v11}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1061
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v5, 0x41c00000    # 24.0f

    .line 1062
    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    if-eqz v24, :cond_11

    const/high16 v7, 0x41980000    # 19.0f

    goto :goto_b

    :cond_11
    const/high16 v7, 0x41800000    # 16.0f

    :goto_b
    invoke-direct {v6, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v7

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v6, v11}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    sub-float v12, v3, v12

    sub-float/2addr v12, v7

    add-float v24, v26, v7

    const/high16 v11, 0x40c00000    # 6.0f

    .line 1063
    invoke-direct {v6, v11}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v27

    add-float v24, v24, v27

    const/high16 v17, 0x40000000    # 2.0f

    div-float v27, v5, v17

    sub-float v27, v12, v27

    move-object/from16 v19, v0

    const/4 v11, 0x2

    new-array v0, v11, [F

    const/16 v20, 0x0

    aput v24, v0, v20

    aput v27, v0, v18

    sub-float v24, v26, v7

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v6, v11}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v30

    sub-float v24, v24, v30

    sub-float v24, v24, v2

    move/from16 v29, v2

    const/4 v11, 0x2

    new-array v2, v11, [F

    aput v24, v2, v20

    aput v27, v2, v18

    const/high16 v17, 0x40000000    # 2.0f

    div-float v24, v29, v17

    sub-float v24, v26, v24

    sub-float/2addr v12, v7

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v6, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v26

    sub-float v12, v12, v26

    sub-float/2addr v12, v5

    new-array v7, v11, [F

    aput v24, v7, v20

    aput v12, v7, v18

    const/high16 v12, 0x40c00000    # 6.0f

    .line 1064
    invoke-direct {v6, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    add-float/2addr v3, v12

    new-array v12, v11, [F

    aput v24, v12, v20

    aput v3, v12, v18

    filled-new-array {v0, v2, v7, v12}, [[F

    move-result-object v0

    move/from16 v2, v20

    :goto_c
    const/4 v3, 0x4

    if-ge v2, v3, :cond_15

    .line 1066
    aget-object v3, v0, v2

    .line 1067
    new-instance v7, Landroid/graphics/RectF;

    aget v12, v3, v20

    aget v3, v3, v18

    add-float v11, v12, v29

    move-object/from16 v26, v0

    add-float v0, v3, v5

    invoke-direct {v7, v12, v3, v11, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1068
    iget v0, v7, Landroid/graphics/RectF;->left:F

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v6, v11}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    add-float/2addr v3, v12

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_14

    iget v0, v7, Landroid/graphics/RectF;->right:F

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    invoke-direct {v6, v11}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    sub-float/2addr v3, v12

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_14

    iget v0, v7, Landroid/graphics/RectF;->top:F

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v12, 0x42080000    # 34.0f

    invoke-direct {v6, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    add-float/2addr v3, v12

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_14

    iget v0, v7, Landroid/graphics/RectF;->bottom:F

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    const/high16 v12, 0x42080000    # 34.0f

    invoke-direct {v6, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    sub-float/2addr v3, v12

    cmpl-float v0, v0, v3

    if-lez v0, :cond_12

    goto :goto_d

    .line 1070
    :cond_12
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-static {v3, v7}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v3

    if-eqz v3, :cond_13

    :cond_14
    :goto_d
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, v26

    const/4 v11, 0x2

    const/16 v20, 0x0

    goto :goto_c

    :cond_15
    const/high16 v11, 0x40800000    # 4.0f

    const/4 v7, 0x0

    :cond_16
    if-eqz v7, :cond_17

    .line 1074
    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1075
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    const/4 v3, 0x0

    const/high16 v5, -0x1000000

    invoke-virtual {v0, v2, v3, v3, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1076
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v2, 0x41280000    # 10.5f

    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1077
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v2, 0x3e6147ae    # 0.22f

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1078
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v2, -0xf1c2c14

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1079
    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v2, v7, Landroid/graphics/RectF;->left:F

    iget v3, v7, Landroid/graphics/RectF;->top:F

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v6, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1080
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v2, 0x41080000    # 8.5f

    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1081
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v2, 0x3e0f5c29    # 0.14f

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1082
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v2, -0xad2738

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1083
    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v2, v7, Landroid/graphics/RectF;->left:F

    iget v3, v7, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41a80000    # 21.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1084
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->clearShadowLayer()V

    goto :goto_e

    :cond_17
    const/high16 v12, 0x41200000    # 10.0f

    .line 1086
    :goto_e
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    move-object v0, v6

    move/from16 v12, v22

    move-object/from16 v7, v28

    const/high16 v1, 0x41400000    # 12.0f

    const/16 v19, 0x2

    const/16 v20, 0x0

    move/from16 v22, v11

    move-object/from16 v11, v21

    goto/16 :goto_8

    :cond_18
    move-object/from16 v1, p1

    move-object v6, v0

    move/from16 v11, v22

    const/high16 v12, 0x41200000    # 10.0f

    .line 1089
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x26000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1090
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    move v2, v0

    :goto_f
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v0, v2, v0

    if-gez v0, :cond_19

    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move/from16 v4, v16

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    add-float v4, v2, v5

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    move-object/from16 v39, v1

    move v1, v0

    move-object/from16 v0, v39

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v1, v0

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v0

    add-float/2addr v2, v0

    const/high16 v16, 0x3f800000    # 1.0f

    goto :goto_f

    .line 1091
    :cond_19
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    new-instance v31, Landroid/graphics/RadialGradient;

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v32

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v33

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3f1eb852    # 0.62f

    mul-float v34, v2, v3

    const/high16 v2, -0x56000000

    const/4 v3, 0x0

    filled-new-array {v3, v3, v2}, [I

    move-result-object v35

    const/4 v2, 0x3

    new-array v2, v2, [F

    fill-array-data v2, :array_1

    sget-object v37, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v36, v2

    invoke-direct/range {v31 .. v37}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v31

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1093
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1094
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1096
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    sget-object v2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1097
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v2, 0x41180000    # 9.5f

    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1098
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v2, 0x3e0f5c29    # 0.14f

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1099
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v3

    add-float/2addr v0, v3

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    .line 1101
    sget-object v5, Lru/stalker/anomaly/SocialViews$ZoneMap;->FILTERS:[Ljava/lang/String;

    array-length v5, v5

    new-array v5, v5, [F

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 1102
    :goto_10
    sget-object v13, Lru/stalker/anomaly/SocialViews$ZoneMap;->FILTERS:[Ljava/lang/String;

    array-length v14, v13

    if-ge v7, v14, :cond_1a

    .line 1103
    iget-object v14, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    aget-object v13, v13, v7

    invoke-virtual {v14, v13}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v13

    const/high16 v14, 0x41900000    # 18.0f

    invoke-direct {v6, v14}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v14

    add-float/2addr v13, v14

    aput v13, v5, v7

    add-float/2addr v8, v13

    add-int/lit8 v7, v7, 0x1

    goto :goto_10

    .line 1106
    :cond_1a
    iget-object v7, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    add-float/2addr v8, v0

    add-float v13, v3, v4

    invoke-virtual {v7, v0, v3, v8, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1107
    iget-object v7, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v14, -0x1ff9f8fa

    invoke-virtual {v7, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 1108
    iget-object v7, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    const/high16 v14, 0x40400000    # 3.0f

    invoke-direct {v6, v14}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v15

    invoke-direct {v6, v14}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v11

    iget-object v14, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v15, v11, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    move v11, v0

    const/4 v7, 0x0

    .line 1110
    :goto_11
    sget-object v14, Lru/stalker/anomaly/SocialViews$ZoneMap;->FILTERS:[Ljava/lang/String;

    array-length v15, v14

    if-ge v7, v15, :cond_1d

    .line 1111
    iget-object v15, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->segRects:[Landroid/graphics/RectF;

    aget-object v15, v15, v7

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v19

    sub-float v12, v3, v19

    aget v19, v5, v7

    move/from16 v24, v4

    add-float v4, v11, v19

    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v19

    add-float v2, v13, v19

    invoke-virtual {v15, v11, v12, v4, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1112
    iget v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->filter:I

    if-ne v7, v2, :cond_1b

    .line 1113
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    aget v4, v5, v7

    add-float/2addr v4, v11

    invoke-virtual {v2, v11, v3, v4, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1114
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    new-instance v31, Landroid/graphics/LinearGradient;

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v12, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->bottom:F

    const v37, -0x3d95de

    sget-object v38, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v32, 0x0

    const/16 v34, 0x0

    const v36, -0x1067af

    move/from16 v33, v4

    move/from16 v35, v12

    invoke-direct/range {v31 .. v38}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v31

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1115
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v15

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v15, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1116
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_12

    :cond_1b
    const/4 v4, 0x0

    .line 1118
    :goto_12
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    iget v12, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->filter:I

    if-ne v7, v12, :cond_1c

    const v12, -0xe5edfa

    goto :goto_13

    :cond_1c
    const v12, -0x70758a

    :goto_13
    invoke-virtual {v2, v12}, Landroid/text/TextPaint;->setColor(I)V

    .line 1119
    aget-object v2, v14, v7

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v12, 0x41100000    # 9.0f

    invoke-direct {v6, v12}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v14

    add-float/2addr v14, v11

    const/high16 v17, 0x40000000    # 2.0f

    div-float v12, v24, v17

    add-float/2addr v12, v3

    iget-object v15, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v15}, Landroid/text/TextPaint;->descent()F

    move-result v15

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->ascent()F

    move-result v4

    add-float/2addr v15, v4

    div-float v15, v15, v17

    sub-float/2addr v12, v15

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v14, v12, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1120
    aget v2, v5, v7

    add-float/2addr v11, v2

    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v24

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v12, 0x41200000    # 10.0f

    goto/16 :goto_11

    .line 1122
    :cond_1d
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, v3, v8, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1123
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1124
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1125
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v2, 0x66e8893c

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1126
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v3

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1127
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1129
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/4 v15, 0x0

    invoke-virtual {v0, v15}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1130
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1131
    iget v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->inGame:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0432 \u0438\u0433\u0440\u0435 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->inLauncher:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0432 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1132
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    add-float/2addr v3, v4

    const/high16 v4, 0x42300000    # 44.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    .line 1133
    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v6, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v8

    add-float/2addr v5, v8

    iget-object v8, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-direct {v6, v11}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v11

    sub-float/2addr v8, v11

    iget-object v11, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->left:F

    invoke-direct {v6, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v12

    add-float/2addr v11, v12

    add-float/2addr v11, v3

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v6, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v7

    sub-float/2addr v3, v7

    invoke-virtual {v4, v5, v8, v11, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1134
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v4, -0x2ff9f8fa

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1135
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v7

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v7, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1136
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 1137
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v7, -0x942395

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1138
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v6, v11}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v7

    const v8, -0x942395

    const/4 v15, 0x0

    invoke-virtual {v5, v7, v15, v15, v8}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    const/high16 v5, 0x40600000    # 3.5f

    .line 1139
    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    iget-object v7, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1140
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1141
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v7, -0x3c4438

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 1142
    invoke-static {v0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-direct {v6, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v8

    add-float/2addr v8, v3

    iget-object v11, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v11}, Landroid/text/TextPaint;->descent()F

    move-result v11

    iget-object v12, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v12}, Landroid/text/TextPaint;->ascent()F

    move-result v12

    add-float/2addr v11, v12

    const/high16 v17, 0x40000000    # 2.0f

    div-float v11, v11, v17

    sub-float v11, v4, v11

    iget-object v12, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v8, v11, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1143
    invoke-direct {v6, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v5

    iget-object v8, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v8, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v5, v0

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v6, v11}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v0

    add-float/2addr v5, v0

    add-float/2addr v3, v5

    .line 1144
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const v5, -0x1f4bab

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40600000    # 3.5f

    .line 1145
    invoke-direct {v6, v0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v0

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v0, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1146
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    add-float/2addr v3, v2

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v2

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v2, v5

    const/high16 v17, 0x40000000    # 2.0f

    div-float v2, v2, v17

    sub-float/2addr v4, v2

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v0, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1148
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x41100000    # 9.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1149
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v2, 0x3df5c28f    # 0.12f

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1150
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const v2, -0x26ad2738

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1151
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1152
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v2

    const/high16 v5, -0x1000000

    const/4 v15, 0x0

    invoke-virtual {v0, v2, v15, v15, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1153
    const-string v0, "\u041a\u041f\u041a \u00b7 \u0421\u0415\u0422\u042c \u0417\u041e\u041d\u042b"

    invoke-static {v0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x41100000    # 9.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1154
    const-string v0, "51\u00b020\' \u0421. \u0428. 30\u00b005\' \u0412. \u0414."

    invoke-static {v0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x41100000    # 9.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1155
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 1156
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1157
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->tp:Landroid/text/TextPaint;

    const/4 v15, 0x0

    invoke-virtual {v0, v15}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1158
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1160
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, v15, v15, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1161
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1162
    invoke-virtual {v6}, Lru/stalker/anomaly/SocialViews$ZoneMap;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v2, Lru/stalker/anomaly/SocialArt;->WINDOW:[I

    const/16 v20, 0x0

    aget v2, v2, v20

    invoke-static {v0, v2}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    sget-object v2, Lru/stalker/anomaly/SocialArt;->WINDOW:[I

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->r:Landroid/graphics/RectF;

    const v4, 0x3e4ccccd    # 0.2f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v4

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$ZoneMap;->p:Landroid/graphics/Paint;

    move-object/from16 v39, v1

    move-object v1, v0

    move-object/from16 v0, v39

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/SocialArt;->nine(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;[ILandroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 1163
    invoke-virtual {v6}, Lru/stalker/anomaly/SocialViews$ZoneMap;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1e

    const-wide/16 v0, 0x21

    invoke-virtual {v6, v0, v1}, Lru/stalker/anomaly/SocialViews$ZoneMap;->postInvalidateDelayed(J)V

    :cond_1e
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f570a3d    # 0.84f
        0x3f7c28f6    # 0.985f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 918
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_7

    if-eq v0, v2, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto/16 :goto_1

    .line 928
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->downY:F

    sub-float/2addr p1, v1

    .line 929
    iget-boolean v1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->dragging:Z

    if-nez v1, :cond_1

    float-to-double v3, v0

    float-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v1

    float-to-double v5, v1

    cmpl-double v1, v3, v5

    if-lez v1, :cond_1

    iput-boolean v2, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->dragging:Z

    .line 930
    :cond_1
    iget-boolean v1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->dragging:Z

    if-eqz v1, :cond_8

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->src:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_8

    .line 931
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->getContext()Landroid/content/Context;

    move-result-object v1

    const v3, 0x7f010214

    invoke-static {v1, v3}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 932
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->src:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v3, v4

    .line 933
    iget v4, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->startFx:F

    mul-float/2addr v0, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v0, v5

    sub-float/2addr v4, v0

    iput v4, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fx:F

    .line 934
    iget v0, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->startFy:F

    mul-float/2addr p1, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p1, v1

    sub-float/2addr v0, p1

    iput v0, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fy:F

    .line 935
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->invalidate()V

    goto/16 :goto_1

    .line 940
    :cond_2
    iget-boolean v0, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->dragging:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->listener:Lru/stalker/anomaly/SocialViews$MapListener;

    if-eqz v0, :cond_8

    .line 941
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    move v3, v1

    .line 942
    :goto_0
    sget-object v4, Lru/stalker/anomaly/SocialViews$ZoneMap;->FILTERS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_4

    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->segRects:[Landroid/graphics/RectF;

    aget-object v4, v4, v3

    invoke-virtual {v4, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->listener:Lru/stalker/anomaly/SocialViews$MapListener;

    invoke-interface {p1, v3}, Lru/stalker/anomaly/SocialViews$MapListener;->onFilter(I)V

    return v2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 943
    :cond_4
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->hits:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    .line 944
    aget-object v5, v4, v1

    check-cast v5, [F

    .line 945
    aget v6, v5, v1

    sub-float v6, v0, v6

    float-to-double v6, v6

    aget v5, v5, v2

    sub-float v5, p1, v5

    float-to-double v8, v5

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$ZoneMap;->px(F)F

    move-result v7

    float-to-double v7, v7

    cmpg-double v5, v5, v7

    if-gez v5, :cond_5

    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->listener:Lru/stalker/anomaly/SocialViews$MapListener;

    aget-object v0, v4, v2

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Lru/stalker/anomaly/SocialViews$MapListener;->onLevel(Ljava/lang/String;)V

    return v2

    .line 947
    :cond_6
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->listener:Lru/stalker/anomaly/SocialViews$MapListener;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lru/stalker/anomaly/SocialViews$MapListener;->onLevel(Ljava/lang/String;)V

    goto :goto_1

    .line 920
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->downX:F

    .line 921
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->downY:F

    .line 922
    iget p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fx:F

    iput p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->startFx:F

    .line 923
    iget p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->fy:F

    iput p1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->startFy:F

    .line 924
    iput-boolean v1, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->dragging:Z

    .line 925
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_8
    :goto_1
    return v2
.end method

.method setPeople(Ljava/util/List;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;II)V"
        }
    .end annotation

    .line 910
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->people:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 911
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->people:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 912
    iput p2, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->inGame:I

    .line 913
    iput p3, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->inLauncher:I

    .line 914
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$ZoneMap;->invalidate()V

    return-void
.end method

.method shown(Ljava/lang/String;)Z
    .locals 3

    .line 885
    iget v0, p0, Lru/stalker/anomaly/SocialViews$ZoneMap;->filter:I

    if-eqz v0, :cond_1

    sget-object v1, Lru/stalker/anomaly/SocialViews$ZoneMap;->FILTER_GAMES:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-object v0, v1, v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
