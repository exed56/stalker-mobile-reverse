.class final Lru/stalker/anomaly/MpLobby$ModeCard;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "ModeCard"
.end annotation


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private final clip:Landroid/graphics/Path;

.field count:I

.field private final p:Landroid/graphics/Paint;

.field selected:Z

.field private final t0:J

.field final synthetic this$0:Lru/stalker/anomaly/MpLobby;

.field final title:Ljava/lang/String;

.field final type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 1291
    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->this$0:Lru/stalker/anomaly/MpLobby;

    .line 1292
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1287
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    .line 1288
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    .line 1289
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->t0:J

    .line 1293
    iput-object p3, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->type:Ljava/lang/String;

    .line 1294
    iput-object p4, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->title:Ljava/lang/String;

    .line 1295
    invoke-static {p2, p5}, Lru/stalker/anomaly/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->bmp:Landroid/graphics/Bitmap;

    const/4 p1, 0x1

    .line 1296
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/MpLobby$ModeCard;->setClickable(Z)V

    return-void
.end method

.method private wrap(Ljava/lang/String;F)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "F)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1351
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1353
    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const-string v3, ""

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, p1, v4

    .line 1354
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v6, v5

    goto :goto_1

    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1355
    :goto_1
    iget-object v7, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    cmpg-float v7, v7, p2

    if-lez v7, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_2

    .line 1356
    :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v3, v5

    goto :goto_3

    :cond_2
    :goto_2
    move-object v3, v6

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1358
    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1360
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_4

    :cond_5
    cmpl-float p1, v1, p2

    if-lez p1, :cond_6

    .line 1361
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    mul-float/2addr v2, p2

    div-float/2addr v2, v1

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_6
    return-object v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1300
    invoke-virtual {v0}, Lru/stalker/anomaly/MpLobby$ModeCard;->getWidth()I

    move-result v2

    int-to-float v4, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/MpLobby$ModeCard;->getHeight()I

    move-result v2

    int-to-float v9, v2

    const v2, 0x3e23d70a    # 0.16f

    mul-float v13, v4, v2

    iget-boolean v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->selected:Z

    const/4 v14, 0x0

    if-eqz v2, :cond_0

    move v2, v14

    goto :goto_0

    :cond_0
    const v2, 0x3d0f5c29    # 0.035f

    mul-float/2addr v2, v4

    .line 1301
    :goto_0
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 1302
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    add-float v5, v13, v2

    invoke-virtual {v3, v5, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    sub-float v5, v4, v2

    invoke-virtual {v3, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    sub-float v15, v4, v13

    sub-float v5, v15, v2

    sub-float v6, v9, v2

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 1303
    iget-boolean v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->selected:Z

    const v16, 0x3d4ccccd    # 0.05f

    if-eqz v2, :cond_1

    .line 1304
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v5, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->t0:J

    sub-long/2addr v2, v5

    long-to-double v2, v2

    const-wide v5, 0x4077c00000000000L    # 380.0

    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    add-float/2addr v2, v3

    .line 1305
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1306
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    mul-float v5, v4, v16

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1307
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x428c0000    # 70.0f

    mul-float/2addr v2, v5

    const/high16 v5, 0x42700000    # 60.0f

    add-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const v5, -0x1168b1

    invoke-static {v5, v2}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1308
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1309
    invoke-virtual {v0}, Lru/stalker/anomaly/MpLobby$ModeCard;->postInvalidateOnAnimation()V

    .line 1311
    :cond_1
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1312
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1313
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->bmp:Landroid/graphics/Bitmap;

    const/4 v7, 0x0

    const/high16 v17, 0x40000000    # 2.0f

    if-eqz v2, :cond_3

    .line 1314
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v4, v2

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v9, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1315
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    iget-object v5, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    .line 1316
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    iget-boolean v6, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->selected:Z

    if-eqz v6, :cond_2

    move-object v6, v7

    goto :goto_1

    :cond_2
    new-instance v6, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v8, 0x66000000

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v6, v8, v10}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    :goto_1
    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1317
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->bmp:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    sub-float v8, v4, v3

    div-float v8, v8, v17

    sub-float v10, v9, v5

    div-float v10, v10, v17

    add-float/2addr v3, v4

    div-float v3, v3, v17

    add-float/2addr v5, v9

    div-float v5, v5, v17

    invoke-direct {v6, v8, v10, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v6, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1318
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1320
    :cond_3
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1321
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    new-instance v18, Landroid/graphics/LinearGradient;

    const v3, 0x3ea3d70a    # 0.32f

    mul-float v5, v9, v3

    const/16 v24, 0x0

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v23, -0x20000000

    move/from16 v22, v5

    invoke-direct/range {v18 .. v25}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v18

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 1322
    iget-object v6, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1323
    iget-object v1, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    const v2, 0x3f47ae14    # 0.78f

    mul-float v3, v9, v2

    const/high16 v11, -0x1a000000

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object v2, v7

    move v7, v3

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object v3, v5

    move v5, v9

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move-object v1, v2

    const/4 v2, 0x0

    .line 1324
    iget-object v6, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    move v3, v7

    move-object v7, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v8, v4

    .line 1325
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1326
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1327
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1328
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    iget-boolean v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->selected:Z

    const v4, 0x3ca3d70a    # 0.02f

    if-eqz v3, :cond_4

    mul-float v3, v8, v4

    goto :goto_2

    :cond_4
    const v3, 0x3c03126f    # 0.008f

    mul-float/2addr v3, v8

    :goto_2
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1329
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    iget-boolean v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->selected:Z

    if-eqz v3, :cond_5

    const/16 v3, -0x4076

    goto :goto_3

    :cond_5
    const v3, 0x55ffffff    # 3.518437E13f

    :goto_3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1330
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->clip:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1331
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1332
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    sget-object v3, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1333
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    const v3, 0x3dcccccd    # 0.1f

    mul-float v6, v8, v3

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1334
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1335
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    const v6, -0x17110e

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1336
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    mul-float/2addr v4, v8

    const/high16 v6, -0x1000000

    invoke-virtual {v2, v4, v14, v14, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1337
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->title:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v4, 0x3df5c28f    # 0.12f

    mul-float v6, v8, v4

    sub-float/2addr v15, v6

    invoke-direct {v0, v2, v15}, Lru/stalker/anomaly/MpLobby$ModeCard;->wrap(Ljava/lang/String;F)Ljava/util/List;

    move-result-object v2

    const/4 v6, 0x0

    .line 1338
    :goto_4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_6

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    mul-float v9, v8, v16

    add-float/2addr v9, v13

    int-to-float v10, v6

    mul-float v11, v10, v13

    mul-float/2addr v11, v4

    sub-float/2addr v9, v11

    mul-float v11, v5, v3

    mul-float/2addr v10, v8

    const v12, 0x3deb851f    # 0.115f

    mul-float/2addr v10, v12

    add-float/2addr v11, v10

    iget-object v10, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v11, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 1339
    :cond_6
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    const v3, 0x3d99999a    # 0.075f

    mul-float v4, v8, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1340
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    const v3, -0x362d2a

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1341
    iget v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->count:I

    if-lez v2, :cond_7

    invoke-static {v2}, Lru/stalker/anomaly/MpLobby;->players(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_7
    const-string v2, "\u0416\u0414\u0401\u0422 \u0418\u0413\u0420\u041e\u041a\u041e\u0412"

    :goto_5
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1342
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    const v3, 0x3f1eb852    # 0.62f

    mul-float v4, v8, v3

    invoke-static {v2, v9, v4}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const v2, 0x3e0f5c29    # 0.14f

    mul-float v3, v8, v2

    const v2, 0x3f6e147b    # 0.93f

    mul-float v4, v5, v2

    const v2, 0x3d3851ec    # 0.045f

    mul-float v5, v8, v2

    const v6, -0x362d2a

    .line 1343
    iget-object v7, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    const/4 v2, 0x4

    invoke-static/range {v1 .. v7}, Lru/stalker/anomaly/MpLobby$Icons;->draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;)V

    .line 1344
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, v8

    .line 1345
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->ascent()F

    move-result v5

    add-float/2addr v3, v5

    div-float v3, v3, v17

    sub-float/2addr v4, v3

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v2, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1346
    iget-object v1, v0, Lru/stalker/anomaly/MpLobby$ModeCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    return-void
.end method
