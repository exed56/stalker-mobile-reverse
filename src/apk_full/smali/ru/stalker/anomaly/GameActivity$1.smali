.class Lru/stalker/anomaly/GameActivity$1;
.super Landroid/view/View;
.source "GameActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GameActivity;->setupLayoutChip()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final body:Landroid/graphics/Path;

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/GameActivity;

.field final synthetic val$d:F


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameActivity;Landroid/content/Context;F)V
    .locals 0

    .line 200
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$1;->this$0:Lru/stalker/anomaly/GameActivity;

    iput p3, p0, Lru/stalker/anomaly/GameActivity$1;->val$d:F

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 201
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    .line 202
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 204
    invoke-virtual {v0}, Lru/stalker/anomaly/GameActivity$1;->getWidth()I

    move-result v2

    int-to-float v7, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/GameActivity$1;->getHeight()I

    move-result v2

    int-to-float v8, v2

    const v2, 0x3fd9999a    # 1.7f

    iget v3, v0, Lru/stalker/anomaly/GameActivity$1;->val$d:F

    mul-float/2addr v3, v2

    .line 206
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 207
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    const v4, 0x3e8a3d71    # 0.27f

    mul-float v14, v7, v4

    const v4, 0x3e6147ae    # 0.22f

    mul-float v13, v8, v4

    invoke-virtual {v2, v14, v13}, Landroid/graphics/Path;->moveTo(FF)V

    .line 208
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    const v4, 0x3f3ae148    # 0.73f

    mul-float/2addr v4, v7

    invoke-virtual {v2, v4, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 209
    iget-object v15, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    const v2, 0x3f6e147b    # 0.93f

    mul-float v16, v7, v2

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v18, v7, v2

    const v2, 0x3f1eb852    # 0.62f

    mul-float v19, v8, v2

    const v2, 0x3f733333    # 0.95f

    mul-float v20, v7, v2

    const v4, 0x3f51eb85    # 0.82f

    mul-float v21, v8, v4

    move/from16 v17, v13

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 210
    iget-object v4, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    const v5, 0x3f666666    # 0.9f

    mul-float v23, v7, v5

    const v5, 0x3f7ae148    # 0.98f

    mul-float v24, v8, v5

    const v5, 0x3f428f5c    # 0.76f

    mul-float v25, v7, v5

    mul-float v26, v8, v2

    const v2, 0x3f2e147b    # 0.68f

    mul-float v27, v7, v2

    mul-float v28, v8, v5

    move-object/from16 v22, v4

    invoke-virtual/range {v22 .. v28}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move/from16 v23, v26

    move/from16 v5, v28

    .line 211
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    const v4, 0x3ea3d70a    # 0.32f

    mul-float/2addr v4, v7

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 212
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    const v4, 0x3e75c28f    # 0.24f

    mul-float v22, v7, v4

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v7

    const v5, 0x3d4ccccd    # 0.05f

    mul-float v26, v7, v5

    move/from16 v27, v21

    move/from16 v25, v24

    move-object/from16 v21, v2

    move/from16 v24, v4

    invoke-virtual/range {v21 .. v27}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 213
    iget-object v9, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    const/4 v2, 0x0

    mul-float v10, v7, v2

    const v2, 0x3d8f5c29    # 0.07f

    mul-float v12, v7, v2

    move/from16 v15, v17

    move/from16 v11, v19

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 214
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 215
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 216
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 217
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 218
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    const v9, -0x131826

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 219
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->body:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v2, 0x3e947ae1    # 0.29f

    mul-float v10, v7, v2

    const v2, 0x3ef0a3d7    # 0.47f

    mul-float v3, v8, v2

    const v2, 0x3db851ec    # 0.09f

    mul-float v11, v7, v2

    .line 222
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    const v4, -0x5dc827

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v2, v10, v11

    add-float v4, v10, v11

    .line 223
    iget-object v6, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v1, v3, v11

    add-float v5, v3, v11

    .line 224
    iget-object v6, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    move v4, v10

    move v3, v1

    move v2, v10

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 226
    iget-object v2, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, v7

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v8

    const v4, 0x3d3851ec    # 0.045f

    mul-float/2addr v4, v7

    .line 227
    iget-object v5, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v3, 0x3f4a3d71    # 0.79f

    mul-float/2addr v3, v7

    const v5, 0x3f07ae14    # 0.53f

    mul-float/2addr v5, v8

    .line 228
    iget-object v6, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 229
    iget-object v3, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3f1c28f6    # 0.61f

    mul-float/2addr v7, v3

    .line 230
    iget-object v3, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v5, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v3, 0x3f28f5c3    # 0.66f

    mul-float/2addr v8, v3

    .line 231
    iget-object v3, v0, Lru/stalker/anomaly/GameActivity$1;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method
