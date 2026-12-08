.class final Lru/stalker/anomaly/SocialViews$TopBar;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TopBar"
.end annotation


# static fields
.field static final BETA_TAB:I = 0x7

.field private static final ICONS:[I

.field static final TABS:[Ljava/lang/String;


# instance fields
.field private final backRect:Landroid/graphics/RectF;

.field final badges:[I

.field balance:J

.field private final bar:Landroid/graphics/Bitmap;

.field private final coins:Landroid/graphics/Bitmap;

.field dm:I

.field private final dmIcon:Landroid/graphics/Bitmap;

.field private final dmRect:Landroid/graphics/RectF;

.field private final icons:[Landroid/graphics/Bitmap;

.field listener:Lru/stalker/anomaly/SocialViews$TopListener;

.field private final logo:Landroid/graphics/Bitmap;

.field private final meRect:Landroid/graphics/RectF;

.field nick:Ljava/lang/String;

.field online:I

.field private final p:Landroid/graphics/Paint;

.field portrait:I

.field private final r:Landroid/graphics/RectF;

.field private final ring:Landroid/graphics/Bitmap;

.field sel:I

.field private final tabOn:Landroid/graphics/Bitmap;

.field private final tabRects:[Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 107
    const-string v6, "\u041a\u043e\u043d\u0442\u0440\u0430\u043a\u0442\u044b"

    const-string v7, "\u041e\u0442\u0440\u044f\u0434"

    const-string v0, "\u0417\u043e\u043d\u0430"

    const-string v1, "\u0414\u043e\u0441\u044c\u0435"

    const-string v2, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433"

    const-string v3, "\u0414\u0440\u0443\u0437\u044c\u044f"

    const-string v4, "\u041a\u043b\u0430\u043d\u044b"

    const-string v5, "\u041f\u043e\u0434\u0430\u0440\u043a\u0438"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialViews$TopBar;->TABS:[Ljava/lang/String;

    const/16 v0, 0x8

    .line 110
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/anomaly/SocialViews$TopBar;->ICONS:[I

    return-void

    :array_0
    .array-data 4
        0x7f0102e7
        0x7f0102de
        0x7f0102e6
        0x7f0102df
        0x7f0102dc
        0x7f0102e0
        0x7f0102dd
        0x7f0102e5
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 126
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 112
    sget-object v0, Lru/stalker/anomaly/SocialViews$TopBar;->TABS:[Ljava/lang/String;

    array-length v1, v0

    new-array v1, v1, [I

    iput-object v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->badges:[I

    const/4 v1, -0x1

    .line 113
    iput v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->online:I

    const-wide/16 v1, -0x1

    .line 115
    iput-wide v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->balance:J

    .line 117
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    .line 118
    new-instance v1, Landroid/text/TextPaint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    .line 119
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    .line 120
    array-length v1, v0

    new-array v1, v1, [Landroid/graphics/RectF;

    iput-object v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tabRects:[Landroid/graphics/RectF;

    .line 121
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->backRect:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->meRect:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->dmRect:Landroid/graphics/RectF;

    .line 123
    array-length v0, v0

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->icons:[Landroid/graphics/Bitmap;

    .line 127
    sget-object v0, Lru/stalker/anomaly/SocialArt;->TOPBAR:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->bar:Landroid/graphics/Bitmap;

    const v0, 0x7f0102ef

    .line 128
    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tabOn:Landroid/graphics/Bitmap;

    const v0, 0x7f0102ed

    .line 129
    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->ring:Landroid/graphics/Bitmap;

    const v0, 0x7f0101cd

    .line 130
    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->coins:Landroid/graphics/Bitmap;

    .line 131
    invoke-static {}, Lru/stalker/anomaly/Lang;->english()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0101f8

    goto :goto_0

    :cond_0
    const v0, 0x7f0101f7

    :goto_0
    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->logo:Landroid/graphics/Bitmap;

    const v0, 0x7f0102c8

    .line 132
    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->dmIcon:Landroid/graphics/Bitmap;

    .line 133
    :goto_1
    sget-object v0, Lru/stalker/anomaly/SocialViews$TopBar;->TABS:[Ljava/lang/String;

    array-length v0, v0

    if-ge v1, v0, :cond_1

    .line 134
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->icons:[Landroid/graphics/Bitmap;

    sget-object v3, Lru/stalker/anomaly/SocialViews$TopBar;->ICONS:[I

    aget v3, v3, v1

    invoke-static {p1, v3}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v0, v1

    .line 135
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tabRects:[Landroid/graphics/RectF;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    aput-object v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 137
    :cond_1
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/SocialViews$TopBar;->setClickable(Z)V

    return-void
.end method

.method private drawBeta(Landroid/graphics/Canvas;FF)F
    .locals 10

    .line 252
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getLetterSpacing()F

    move-result v1

    .line 253
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getColor()I

    move-result v2

    .line 254
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x40f00000    # 7.5f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 255
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    const v4, 0x3dcccccd    # 0.1f

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 257
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    const-string v4, "\u0411\u0415\u0422\u0410"

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v6

    add-float/2addr v3, v6

    .line 258
    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v5

    sub-float v5, p3, v5

    add-float/2addr v3, p2

    const/high16 v7, 0x40a00000    # 5.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v7

    add-float/2addr v7, p3

    invoke-virtual {v6, p2, v5, v3, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 259
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 260
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {p0, v6}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 261
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const v6, -0x1776c4

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 262
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v8

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v7

    iget-object v9, p0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v8, v7, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 263
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 264
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v5, 0x40400000    # 3.0f

    .line 265
    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v5

    add-float/2addr p2, v5

    const/high16 v5, 0x40200000    # 2.5f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v5

    add-float/2addr p3, v5

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v4, p2, p3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 266
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 267
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 268
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v2}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 p1, 0x40800000    # 4.0f

    .line 269
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result p1

    add-float/2addr v3, p1

    return v3
.end method

.method private px(F)F
    .locals 1

    .line 140
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$TopBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    .line 158
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const/4 v9, -0x1

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 159
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 160
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 161
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 162
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$TopBar;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$TopBar;->getHeight()I

    move-result v1

    int-to-float v15, v1

    .line 163
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const v17, -0xf5f5f7

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const v16, -0xededf1

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v11, 0x40c00000    # 6.0f

    .line 164
    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v6

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move v5, v15

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move v12, v4

    .line 165
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 166
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const v2, 0x40e8dcc0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 167
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 168
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    invoke-static {v13, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v1, 0x3f000000    # 0.5f

    .line 169
    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v3

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    sub-float v4, v12, v4

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v1

    sub-float v5, v15, v1

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v6

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 170
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v7, 0x40000000    # 2.0f

    div-float v2, v15, v7

    .line 171
    invoke-direct {v0, v13}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v3

    sub-float v8, v2, v3

    const/high16 v2, 0x41500000    # 13.0f

    .line 173
    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v3

    .line 174
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->backRect:Landroid/graphics/RectF;

    add-float v5, v3, v2

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v14

    add-float/2addr v14, v5

    const/4 v13, 0x0

    invoke-virtual {v4, v13, v13, v14, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 175
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/RadialGradient;

    const v14, 0x3e99999a    # 0.3f

    mul-float/2addr v14, v2

    sub-float v18, v3, v14

    const v14, 0x3ecccccd    # 0.4f

    mul-float/2addr v14, v2

    sub-float v19, v8, v14

    const v14, 0x3fb33333    # 1.4f

    mul-float v20, v2, v14

    const v22, -0xedeef0

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v21, -0xc5c7ce

    invoke-direct/range {v17 .. v23}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v14, v17

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 176
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 177
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 178
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    sget-object v14, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 179
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const v14, 0x3fa66666    # 1.3f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v14

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 180
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const v14, -0x661776c4

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 181
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 182
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const v14, -0x1c2c14

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 183
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v7}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 184
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 185
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 186
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    const/high16 v4, 0x40200000    # 2.5f

    .line 187
    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v17

    move/from16 v18, v7

    add-float v7, v3, v17

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v19

    sub-float v11, v8, v19

    invoke-virtual {v2, v7, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 188
    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v7

    sub-float v7, v3, v7

    invoke-virtual {v2, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 189
    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    add-float/2addr v4, v8

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 190
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 191
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 193
    invoke-direct {v0, v7}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    add-float/2addr v5, v2

    .line 194
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->logo:Landroid/graphics/Bitmap;

    const/high16 v11, 0x41600000    # 14.0f

    const/high16 v3, 0x41200000    # 10.0f

    if-eqz v2, :cond_0

    .line 195
    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    sub-float v2, v15, v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->logo:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$TopBar;->logo:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v4, v14

    .line 196
    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    div-float v2, v2, v18

    sub-float v7, v8, v2

    add-float v6, v5, v4

    add-float/2addr v2, v8

    invoke-virtual {v14, v5, v7, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 197
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 198
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->logo:Landroid/graphics/Bitmap;

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 199
    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    add-float/2addr v4, v2

    add-float/2addr v5, v4

    .line 201
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 202
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 203
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    const v3, 0x3e23d70a    # 0.16f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 204
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    const v3, -0xad2738

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 205
    iget v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->online:I

    if-ltz v2, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u25cf "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0412 \u042d\u0424\u0418\u0420\u0415"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string v2, "\u25cf \u0421\u0412\u042f\u0417\u042c\u2026"

    :goto_0
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    add-float/2addr v4, v8

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v5, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 207
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v13}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 208
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41480000    # 12.5f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 209
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->nick:Ljava/lang/String;

    if-nez v2, :cond_2

    const-string v2, "\u0421\u043e\u0437\u0434\u0430\u0442\u044c \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_2
    move-object v7, v2

    const/high16 v2, 0x42dc0000    # 110.0f

    .line 210
    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v10

    const/high16 v2, 0x42080000    # 34.0f

    .line 211
    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    const/high16 v4, 0x41b00000    # 22.0f

    .line 212
    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    sub-float v4, v12, v4

    sub-float/2addr v4, v10

    sub-float/2addr v4, v2

    const/high16 v5, 0x41000000    # 8.0f

    .line 213
    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v5

    sub-float v14, v4, v5

    .line 214
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->meRect:Landroid/graphics/RectF;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v3

    sub-float v3, v14, v3

    invoke-virtual {v4, v3, v13, v12, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 215
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    div-float v4, v2, v18

    sub-float v5, v8, v4

    add-float v12, v14, v2

    add-float/2addr v4, v8

    invoke-virtual {v3, v14, v5, v12, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 216
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$TopBar;->nick:Ljava/lang/String;

    if-eqz v3, :cond_3

    .line 217
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 218
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$TopBar;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/SocialViews$TopBar;->portrait:I

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->ring:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v4, v5}, Lru/stalker/anomaly/SocialViews;->drawRingAvatar(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Bitmap;Landroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 220
    :cond_3
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const v4, -0xeaebf1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 221
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const v5, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 222
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const v3, -0x1776c4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 223
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    const v3, 0x400ccccd    # 2.2f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 224
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    sub-float/2addr v2, v4

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v6

    add-float/2addr v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    move/from16 v20, v3

    move v3, v4

    move v4, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    move/from16 v13, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 225
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v3

    sub-float v3, v1, v3

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v5

    add-float/2addr v5, v1

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 226
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->ring:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v4}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :goto_1
    const/high16 v2, 0x40e00000    # 7.0f

    .line 228
    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    add-float/2addr v12, v2

    .line 229
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    const v3, -0x1c2c14

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 230
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v7, v2, v10, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v3

    sub-float v3, v8, v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v12, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 231
    iget-wide v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->balance:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const v3, -0x54981

    if-ltz v2, :cond_4

    .line 232
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    move/from16 v4, v18

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v5

    add-float/2addr v5, v8

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v6

    add-float/2addr v6, v12

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    add-float/2addr v4, v8

    invoke-virtual {v2, v12, v5, v6, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 233
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 234
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->coins:Landroid/graphics/Bitmap;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v4, v5}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 235
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 236
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 237
    iget-wide v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->balance:J

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x41700000    # 15.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    add-float/2addr v12, v4

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    add-float/2addr v4, v8

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v12, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 240
    :cond_4
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->dmRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->setEmpty()V

    .line 241
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->nick:Ljava/lang/String;

    if-eqz v2, :cond_6

    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->dmIcon:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_6

    const/high16 v2, 0x41f00000    # 30.0f

    .line 242
    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v4

    sub-float/2addr v14, v4

    sub-float/2addr v14, v2

    .line 243
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->dmRect:Landroid/graphics/RectF;

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v5

    sub-float v5, v14, v5

    add-float v6, v14, v2

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v7

    add-float/2addr v7, v6

    const/4 v9, 0x0

    invoke-virtual {v4, v5, v9, v7, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 244
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    const/high16 v18, 0x40000000    # 2.0f

    div-float v2, v2, v18

    sub-float v5, v8, v2

    add-float/2addr v8, v2

    invoke-virtual {v4, v14, v5, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 245
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->dmIcon:Landroid/graphics/Bitmap;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->r:Landroid/graphics/RectF;

    iget v7, v0, Lru/stalker/anomaly/SocialViews$TopBar;->dm:I

    if-lez v7, :cond_5

    goto :goto_2

    :cond_5
    const v3, -0x4a5166

    :goto_2
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v4, v3, v7}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 246
    iget v2, v0, Lru/stalker/anomaly/SocialViews$TopBar;->dm:I

    if-lez v2, :cond_6

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v2

    sub-float v2, v6, v2

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result v3

    add-float/2addr v3, v5

    iget v4, v0, Lru/stalker/anomaly/SocialViews$TopBar;->dm:I

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$TopBar;->p:Landroid/graphics/Paint;

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$TopBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$TopBar;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static/range {v1 .. v7}, Lru/stalker/anomaly/SocialViews;->drawBadge(Landroid/graphics/Canvas;FFILandroid/graphics/Paint;Landroid/text/TextPaint;Landroid/content/Context;)V

    :cond_6
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 143
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 p2, 0x42400000    # 48.0f

    invoke-direct {p0, p2}, Lru/stalker/anomaly/SocialViews$TopBar;->px(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SocialViews$TopBar;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 147
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->listener:Lru/stalker/anomaly/SocialViews$TopListener;

    if-eqz v0, :cond_2

    .line 148
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 149
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$TopBar;->backRect:Landroid/graphics/RectF;

    invoke-virtual {v3, v0, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->listener:Lru/stalker/anomaly/SocialViews$TopListener;

    invoke-interface {v0}, Lru/stalker/anomaly/SocialViews$TopListener;->onBack()V

    goto :goto_0

    .line 150
    :cond_0
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$TopBar;->meRect:Landroid/graphics/RectF;

    invoke-virtual {v3, v0, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->listener:Lru/stalker/anomaly/SocialViews$TopListener;

    invoke-interface {v0}, Lru/stalker/anomaly/SocialViews$TopListener;->onMe()V

    goto :goto_0

    .line 151
    :cond_1
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$TopBar;->dmRect:Landroid/graphics/RectF;

    invoke-virtual {v3, v0, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$TopBar;->listener:Lru/stalker/anomaly/SocialViews$TopListener;

    invoke-interface {v0}, Lru/stalker/anomaly/SocialViews$TopListener;->onDm()V

    .line 153
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return v1
.end method
