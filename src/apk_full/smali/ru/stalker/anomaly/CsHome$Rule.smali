.class final Lru/stalker/anomaly/CsHome$Rule;
.super Landroid/view/View;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rule"
.end annotation


# instance fields
.field private final born:J

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 215
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 212
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/CsHome$Rule;->p:Landroid/graphics/Paint;

    .line 213
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/CsHome$Rule;->born:J

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    .line 219
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$Rule;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$Rule;->getWidth()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$Rule;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float v11, v2, v1

    .line 220
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$Rule;->p:Landroid/graphics/Paint;

    const v3, 0x55df8840

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v1

    sub-float v5, v11, v2

    add-float v7, v11, v2

    .line 221
    iget-object v8, v0, Lru/stalker/anomaly/CsHome$Rule;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v2, 0x0

    move v8, v2

    :goto_0
    cmpg-float v3, v8, v6

    if-gtz v3, :cond_0

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v3, v1

    sub-float v9, v11, v3

    add-float v10, v8, v1

    .line 222
    iget-object v12, v0, Lru/stalker/anomaly/CsHome$Rule;->p:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v3, v1

    add-float/2addr v8, v3

    goto :goto_0

    .line 223
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v7, v0, Lru/stalker/anomaly/CsHome$Rule;->born:J

    sub-long/2addr v3, v7

    const-wide/16 v7, 0x1770

    rem-long/2addr v3, v7

    long-to-float v3, v3

    const v4, 0x45bb8000    # 6000.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x42a00000    # 80.0f

    mul-float/2addr v4, v1

    add-float v5, v6, v4

    mul-float/2addr v3, v5

    sub-float v13, v3, v4

    .line 225
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$Rule;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    add-float v15, v13, v4

    const v4, -0x33043f71

    const v5, 0xee974f

    filled-new-array {v5, v4, v5}, [I

    move-result-object v17

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v14, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 226
    invoke-static {v2, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    sub-float v14, v11, v1

    invoke-static {v6, v15}, Ljava/lang/Math;->min(FF)F

    move-result v15

    add-float v16, v11, v1

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$Rule;->p:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move-object/from16 v17, v1

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 227
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$Rule;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 228
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$Rule;->postInvalidateOnAnimation()V

    return-void
.end method
