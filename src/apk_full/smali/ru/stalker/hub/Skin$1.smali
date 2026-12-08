.class Lru/stalker/hub/Skin$1;
.super Landroid/view/View;
.source "Skin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/hub/Skin;->backdrop(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final sp:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 186
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 187
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/Skin$1;->sp:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    .line 189
    invoke-virtual {v0}, Lru/stalker/hub/Skin$1;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lru/stalker/hub/Skin$1;->getHeight()I

    move-result v2

    const/high16 v3, 0x4d000000    # 1.34217728E8f

    move-object/from16 v4, p1

    .line 190
    invoke-virtual {v4, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 191
    iget-object v3, v0, Lru/stalker/hub/Skin$1;->sp:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    int-to-float v7, v1

    const/high16 v1, 0x10000000

    const/high16 v6, 0x40000000    # 2.0f

    const/high16 v8, -0x80000000

    filled-new-array {v8, v1, v6}, [I

    move-result-object v10

    const/4 v11, 0x0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    move v8, v7

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move v7, v8

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v8, v2

    .line 192
    iget-object v9, v0, Lru/stalker/hub/Skin$1;->sp:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 193
    iget-object v1, v0, Lru/stalker/hub/Skin$1;->sp:Landroid/graphics/Paint;

    move v12, v8

    new-instance v8, Landroid/graphics/LinearGradient;

    const v2, 0x3f0ccccd    # 0.55f

    mul-float v6, v12, v2

    const/high16 v14, -0x4d000000

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    move v10, v6

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object v2, v8

    move v8, v12

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 194
    iget-object v9, v0, Lru/stalker/hub/Skin$1;->sp:Landroid/graphics/Paint;

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method
