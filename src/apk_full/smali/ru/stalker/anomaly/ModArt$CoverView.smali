.class final Lru/stalker/anomaly/ModArt$CoverView;
.super Landroid/view/View;
.source "ModArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CoverView"
.end annotation


# instance fields
.field bg:I

.field private bmp:Landroid/graphics/Bitmap;

.field private final clip:Landroid/graphics/RectF;

.field dim:F

.field fade:I

.field focusX:F

.field private final m:Landroid/graphics/Matrix;

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field radius:F

.field private final shade:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 79
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 71
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/ModArt$CoverView;->p:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModArt$CoverView;->shade:Landroid/graphics/Paint;

    .line 72
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModArt$CoverView;->m:Landroid/graphics/Matrix;

    .line 73
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModArt$CoverView;->clip:Landroid/graphics/RectF;

    .line 74
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModArt$CoverView;->path:Landroid/graphics/Path;

    const p1, -0xf4f5f0

    .line 75
    iput p1, p0, Lru/stalker/anomaly/ModArt$CoverView;->bg:I

    const/high16 p1, 0x3f000000    # 0.5f

    .line 76
    iput p1, p0, Lru/stalker/anomaly/ModArt$CoverView;->focusX:F

    const/4 p1, 0x0

    iput p1, p0, Lru/stalker/anomaly/ModArt$CoverView;->dim:F

    .line 80
    iput-object p2, p0, Lru/stalker/anomaly/ModArt$CoverView;->bmp:Landroid/graphics/Bitmap;

    return-void
.end method

.method private static alpha(IF)I
    .locals 1

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 89
    invoke-virtual {v0}, Lru/stalker/anomaly/ModArt$CoverView;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lru/stalker/anomaly/ModArt$CoverView;->getHeight()I

    move-result v3

    if-eqz v2, :cond_7

    if-nez v3, :cond_0

    goto/16 :goto_1

    .line 91
    :cond_0
    iget v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->radius:F

    const/4 v7, 0x0

    cmpl-float v4, v4, v7

    if-lez v4, :cond_1

    .line 92
    iget-object v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 93
    iget-object v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->clip:Landroid/graphics/RectF;

    int-to-float v5, v2

    int-to-float v6, v3

    invoke-virtual {v4, v7, v7, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 94
    iget-object v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->path:Landroid/graphics/Path;

    iget-object v5, v0, Lru/stalker/anomaly/ModArt$CoverView;->clip:Landroid/graphics/RectF;

    iget v6, v0, Lru/stalker/anomaly/ModArt$CoverView;->radius:F

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v5, v6, v6, v8}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 95
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 96
    iget-object v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 98
    :cond_1
    iget v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->bg:I

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 99
    iget-object v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->bmp:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_2

    int-to-float v5, v2

    .line 100
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v5, v4

    int-to-float v6, v3

    iget-object v8, v0, Lru/stalker/anomaly/ModArt$CoverView;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float v8, v6, v8

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 101
    iget-object v8, v0, Lru/stalker/anomaly/ModArt$CoverView;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v4

    sub-float/2addr v5, v8

    iget v8, v0, Lru/stalker/anomaly/ModArt$CoverView;->focusX:F

    mul-float/2addr v5, v8

    iget-object v8, v0, Lru/stalker/anomaly/ModArt$CoverView;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v4

    sub-float/2addr v6, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v6, v8

    .line 102
    iget-object v8, v0, Lru/stalker/anomaly/ModArt$CoverView;->m:Landroid/graphics/Matrix;

    invoke-virtual {v8, v4, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 103
    iget-object v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->m:Landroid/graphics/Matrix;

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 104
    iget-object v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->bmp:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lru/stalker/anomaly/ModArt$CoverView;->m:Landroid/graphics/Matrix;

    iget-object v6, v0, Lru/stalker/anomaly/ModArt$CoverView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 106
    :cond_2
    iget v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->dim:F

    cmpl-float v5, v4, v7

    if-lez v5, :cond_3

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    shl-int/lit8 v4, v4, 0x18

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 107
    :cond_3
    iget v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->fade:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_4

    .line 108
    iget-object v4, v0, Lru/stalker/anomaly/ModArt$CoverView;->shade:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    int-to-float v11, v2

    iget v2, v0, Lru/stalker/anomaly/ModArt$CoverView;->bg:I

    const v5, 0x3f59999a    # 0.85f

    invoke-static {v2, v5}, Lru/stalker/anomaly/ModArt$CoverView;->alpha(IF)I

    move-result v5

    iget v6, v0, Lru/stalker/anomaly/ModArt$CoverView;->bg:I

    const v9, 0x3e4ccccd    # 0.2f

    invoke-static {v6, v9}, Lru/stalker/anomaly/ModArt$CoverView;->alpha(IF)I

    move-result v6

    const/4 v9, 0x0

    filled-new-array {v2, v5, v6, v9}, [I

    move-result-object v13

    const/4 v2, 0x4

    new-array v14, v2, [F

    fill-array-data v14, :array_0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v5, v3

    .line 110
    iget-object v6, v0, Lru/stalker/anomaly/ModArt$CoverView;->shade:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 111
    iget-object v1, v0, Lru/stalker/anomaly/ModArt$CoverView;->shade:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    const v2, 0x3f19999a    # 0.6f

    mul-float v14, v5, v2

    iget v2, v0, Lru/stalker/anomaly/ModArt$CoverView;->bg:I

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    move/from16 v18, v2

    move/from16 v16, v5

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 112
    iget-object v6, v0, Lru/stalker/anomaly/ModArt$CoverView;->shade:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_4
    const/4 v1, 0x2

    if-ne v4, v1, :cond_5

    .line 114
    iget-object v1, v0, Lru/stalker/anomaly/ModArt$CoverView;->shade:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    int-to-float v5, v3

    const v3, 0x3eb33333    # 0.35f

    mul-float v10, v5, v3

    iget v3, v0, Lru/stalker/anomaly/ModArt$CoverView;->bg:I

    const v4, 0x3f75c28f    # 0.96f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ModArt$CoverView;->alpha(IF)I

    move-result v14

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    move v12, v5

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v4, v2

    .line 115
    iget-object v6, v0, Lru/stalker/anomaly/ModArt$CoverView;->shade:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_5
    const/4 v1, 0x3

    if-ne v4, v1, :cond_6

    .line 117
    iget-object v1, v0, Lru/stalker/anomaly/ModArt$CoverView;->shade:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    int-to-float v4, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v9, v4, v2

    iget v2, v0, Lru/stalker/anomaly/ModArt$CoverView;->bg:I

    const v5, 0x3f333333    # 0.7f

    invoke-static {v2, v5}, Lru/stalker/anomaly/ModArt$CoverView;->alpha(IF)I

    move-result v14

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move v11, v4

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v5, v3

    .line 118
    iget-object v6, v0, Lru/stalker/anomaly/ModArt$CoverView;->shade:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 120
    :cond_6
    :goto_0
    iget v1, v0, Lru/stalker/anomaly/ModArt$CoverView;->radius:F

    cmpl-float v1, v1, v7

    if-lez v1, :cond_7

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_7
    :goto_1
    return-void

    :array_0
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method set(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lru/stalker/anomaly/ModArt$CoverView;->bmp:Landroid/graphics/Bitmap;

    .line 85
    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$CoverView;->invalidate()V

    return-void
.end method
