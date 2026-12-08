.class final Lru/stalker/anomaly/Armory$StageBg;
.super Landroid/view/View;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "StageBg"
.end annotation


# instance fields
.field private accent:I

.field private bg:Landroid/graphics/Bitmap;

.field private final dst:Landroid/graphics/RectF;

.field pedX:F

.field pedY:F

.field private final src:Landroid/graphics/Rect;

.field final synthetic this$0:Lru/stalker/anomaly/Armory;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/Armory;Landroid/content/Context;)V
    .locals 0

    .line 1895
    iput-object p1, p0, Lru/stalker/anomaly/Armory$StageBg;->this$0:Lru/stalker/anomaly/Armory;

    .line 1896
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1890
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$StageBg;->src:Landroid/graphics/Rect;

    .line 1891
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$StageBg;->dst:Landroid/graphics/RectF;

    const p1, -0xd5c9d

    .line 1893
    iput p1, p0, Lru/stalker/anomaly/Armory$StageBg;->accent:I

    .line 1897
    const-string p1, "sh_stage"

    invoke-static {p2, p1}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/Armory$StageBg;->bg:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method layoutPedestal()V
    .locals 8

    .line 1907
    iget-object v0, p0, Lru/stalker/anomaly/Armory$StageBg;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v0}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetw(Lru/stalker/anomaly/Armory;)I

    move-result v0

    iget-object v1, p0, Lru/stalker/anomaly/Armory$StageBg;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v1}, Lru/stalker/anomaly/Armory;->-$$Nest$fgeth(Lru/stalker/anomaly/Armory;)I

    move-result v1

    .line 1908
    iget-object v2, p0, Lru/stalker/anomaly/Armory$StageBg;->bg:Landroid/graphics/Bitmap;

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v2, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-float v0, v0

    .line 1913
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v0, v2

    int-to-float v1, v1

    iget-object v4, p0, Lru/stalker/anomaly/Armory$StageBg;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v1, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1914
    iget-object v4, p0, Lru/stalker/anomaly/Armory$StageBg;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    iget-object v5, p0, Lru/stalker/anomaly/Armory$StageBg;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    sub-float/2addr v0, v4

    div-float/2addr v0, v3

    sub-float/2addr v1, v5

    div-float/2addr v1, v3

    .line 1916
    iget-object v2, p0, Lru/stalker/anomaly/Armory$StageBg;->dst:Landroid/graphics/RectF;

    add-float v3, v0, v4

    add-float v6, v1, v5

    invoke-virtual {v2, v0, v1, v3, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1917
    iget-object v2, p0, Lru/stalker/anomaly/Armory$StageBg;->src:Landroid/graphics/Rect;

    iget-object v3, p0, Lru/stalker/anomaly/Armory$StageBg;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object v6, p0, Lru/stalker/anomaly/Armory$StageBg;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v2, v7, v7, v3, v6}, Landroid/graphics/Rect;->set(IIII)V

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v4, v2

    add-float/2addr v0, v4

    .line 1918
    iput v0, p0, Lru/stalker/anomaly/Armory$StageBg;->pedX:F

    const v0, 0x3f2f5c29    # 0.685f

    mul-float/2addr v5, v0

    add-float/2addr v1, v5

    .line 1919
    iput v1, p0, Lru/stalker/anomaly/Armory$StageBg;->pedY:F

    return-void

    :cond_1
    :goto_0
    int-to-float v0, v0

    div-float/2addr v0, v3

    .line 1909
    iput v0, p0, Lru/stalker/anomaly/Armory$StageBg;->pedX:F

    int-to-float v0, v1

    const v1, 0x3f2e147b    # 0.68f

    mul-float/2addr v0, v1

    .line 1910
    iput v0, p0, Lru/stalker/anomaly/Armory$StageBg;->pedY:F

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    .line 1923
    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$StageBg;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lru/stalker/anomaly/Armory$StageBg;->getHeight()I

    move-result v2

    .line 1924
    iget-object v3, v0, Lru/stalker/anomaly/Armory$StageBg;->bg:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    iget-object v4, v0, Lru/stalker/anomaly/Armory$StageBg;->src:Landroid/graphics/Rect;

    iget-object v5, v0, Lru/stalker/anomaly/Armory$StageBg;->dst:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/anomaly/Armory$StageBg;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v6}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetpaint(Lru/stalker/anomaly/Armory;)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v7, p1

    invoke-virtual {v7, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move-object/from16 v7, p1

    .line 1925
    :goto_0
    new-instance v12, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v12, v3}, Landroid/graphics/Paint;-><init>(I)V

    int-to-float v11, v2

    const v2, 0x3ed70a3d    # 0.42f

    mul-float v16, v11, v2

    .line 1928
    new-instance v13, Landroid/graphics/RadialGradient;

    iget v14, v0, Lru/stalker/anomaly/Armory$StageBg;->pedX:F

    iget v2, v0, Lru/stalker/anomaly/Armory$StageBg;->pedY:F

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v11

    sub-float v15, v2, v3

    iget v2, v0, Lru/stalker/anomaly/Armory$StageBg;->accent:I

    const v3, 0x3e851eb8    # 0.26f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v17

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v13 .. v19}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v10, v1

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 1929
    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1931
    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v1, 0x6

    new-array v7, v1, [I

    fill-array-data v7, :array_0

    new-array v8, v1, [F

    fill-array-data v8, :array_1

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v5, v10

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v7, p1

    .line 1933
    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v1, v10

    .line 1934
    new-instance v4, Landroid/graphics/LinearGradient;

    const/high16 v2, -0x28000000

    const/high16 v3, -0x80000000

    const/4 v5, 0x0

    const/high16 v6, -0x40000000    # -2.0f

    filled-new-array {v2, v3, v5, v5, v6}, [I

    move-result-object v9

    const/4 v2, 0x5

    new-array v10, v2, [F

    fill-array-data v10, :array_2

    move v8, v11

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move v11, v8

    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v7, p1

    move v10, v1

    .line 1936
    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void

    nop

    :array_0
    .array-data 4
        -0x40000000    # -2.0f
        0x26000000
        0x0
        0x0
        -0x74000000
        -0x30000000
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3e851eb8    # 0.26f
        0x3ed70a3d    # 0.42f
        0x3f19999a    # 0.6f
        0x3f428f5c    # 0.76f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3dcccccd    # 0.1f
        0x3e6147ae    # 0.22f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method setAccent(I)V
    .locals 0

    .line 1901
    iput p1, p0, Lru/stalker/anomaly/Armory$StageBg;->accent:I

    .line 1902
    invoke-virtual {p0}, Lru/stalker/anomaly/Armory$StageBg;->invalidate()V

    return-void
.end method
