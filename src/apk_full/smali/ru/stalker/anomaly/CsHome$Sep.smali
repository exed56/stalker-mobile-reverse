.class final Lru/stalker/anomaly/CsHome$Sep;
.super Landroid/view/View;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sep"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1185
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1183
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/CsHome$Sep;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    .line 1189
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$Sep;->getWidth()I

    move-result v1

    int-to-float v5, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$Sep;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$Sep;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v10

    .line 1190
    iget-object v11, v0, Lru/stalker/anomaly/CsHome$Sep;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, 0xaeb7bc

    const v4, 0x40aeb7bc

    filled-new-array {v3, v4, v4, v3}, [I

    move-result-object v7

    const/4 v3, 0x4

    new-array v8, v3, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    div-float v2, v10, v2

    sub-float v4, v1, v2

    add-float v6, v1, v2

    .line 1192
    iget-object v7, v0, Lru/stalker/anomaly/CsHome$Sep;->p:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1193
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$Sep;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const v3, 0x3ecccccd    # 0.4f

    mul-float v12, v5, v3

    const v3, 0x3f19999a    # 0.6f

    mul-float v14, v5, v3

    const v3, 0xf2e6f8

    const v4, -0x220d1908

    filled-new-array {v3, v4, v3}, [I

    move-result-object v16

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sub-float v13, v1, v10

    add-float v15, v1, v10

    .line 1194
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$Sep;->p:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move-object/from16 v16, v1

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1195
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$Sep;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3e800000    # 0.25f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method
