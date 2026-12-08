.class Lru/stalker/soc/MpLobby$5;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/MpLobby;->fillCard(Lru/stalker/soc/MpLobby$Panel;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final pp:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/soc/MpLobby;

.field final synthetic val$fpr:Lorg/json/JSONObject;

.field final synthetic val$rc:I

.field final synthetic val$ri:I

.field final synthetic val$shot:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lru/stalker/soc/MpLobby;Landroid/content/Context;ILandroid/graphics/Bitmap;Lorg/json/JSONObject;I)V
    .locals 0

    .line 1855
    iput-object p1, p0, Lru/stalker/soc/MpLobby$5;->this$0:Lru/stalker/soc/MpLobby;

    iput p3, p0, Lru/stalker/soc/MpLobby$5;->val$rc:I

    iput-object p4, p0, Lru/stalker/soc/MpLobby$5;->val$shot:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lru/stalker/soc/MpLobby$5;->val$fpr:Lorg/json/JSONObject;

    iput p6, p0, Lru/stalker/soc/MpLobby$5;->val$ri:I

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1856
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$5;->pp:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    .line 1858
    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$5;->getWidth()I

    move-result v1

    int-to-float v5, v1

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$5;->getHeight()I

    move-result v1

    int-to-float v6, v1

    .line 1859
    iget-object v1, v0, Lru/stalker/soc/MpLobby$5;->pp:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/RadialGradient;

    const/high16 v14, 0x40000000    # 2.0f

    div-float v18, v5, v14

    const v2, 0x3f0ccccd    # 0.55f

    mul-float v9, v6, v2

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float v10, v5, v2

    iget v2, v0, Lru/stalker/soc/MpLobby$5;->val$rc:I

    const/16 v3, 0x70

    invoke-static {v2, v3}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v11

    iget v2, v0, Lru/stalker/soc/MpLobby$5;->val$rc:I

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v12

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v8, v18

    invoke-direct/range {v7 .. v13}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v4, 0x0

    .line 1860
    iget-object v7, v0, Lru/stalker/soc/MpLobby$5;->pp:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1861
    iget-object v1, v0, Lru/stalker/soc/MpLobby$5;->pp:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1862
    iget-object v1, v0, Lru/stalker/soc/MpLobby$5;->val$shot:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 1863
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v5, v1

    iget-object v3, v0, Lru/stalker/soc/MpLobby$5;->val$shot:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v6, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 1864
    iget-object v3, v0, Lru/stalker/soc/MpLobby$5;->val$shot:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    iget-object v4, v0, Lru/stalker/soc/MpLobby$5;->val$shot:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    .line 1865
    iget-object v1, v0, Lru/stalker/soc/MpLobby$5;->val$shot:Landroid/graphics/Bitmap;

    new-instance v7, Landroid/graphics/RectF;

    sub-float v8, v5, v3

    div-float/2addr v8, v14

    sub-float v4, v6, v4

    add-float/2addr v3, v5

    div-float/2addr v3, v14

    invoke-direct {v7, v8, v4, v3, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/soc/MpLobby$5;->pp:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    invoke-virtual {v15, v1, v2, v7, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move-object/from16 v15, p1

    .line 1866
    iget-object v1, v0, Lru/stalker/soc/MpLobby$5;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v1}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetctx(Lru/stalker/soc/MpLobby;)Landroid/content/Context;

    move-result-object v16

    iget-object v1, v0, Lru/stalker/soc/MpLobby$5;->val$fpr:Lorg/json/JSONObject;

    const v2, 0x3ed70a3d    # 0.42f

    mul-float v19, v6, v2

    const v2, 0x3ea3d70a    # 0.32f

    mul-float v20, v5, v2

    iget v2, v0, Lru/stalker/soc/MpLobby$5;->val$rc:I

    iget-object v3, v0, Lru/stalker/soc/MpLobby$5;->pp:Landroid/graphics/Paint;

    move-object/from16 v17, v1

    move/from16 v21, v2

    move-object/from16 v22, v3

    invoke-static/range {v15 .. v22}, Lru/stalker/soc/MpHq;->drawAvatar(Landroid/graphics/Canvas;Landroid/content/Context;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V

    :goto_0
    const v1, 0x3f4ccccd    # 0.8f

    mul-float v9, v5, v1

    const v1, 0x3df5c28f    # 0.12f

    mul-float v10, v6, v1

    mul-float v11, v5, v1

    .line 1867
    iget v12, v0, Lru/stalker/soc/MpLobby$5;->val$ri:I

    iget-object v13, v0, Lru/stalker/soc/MpLobby$5;->pp:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v13}, Lru/stalker/soc/MpHq;->drawRank(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    return-void
.end method
