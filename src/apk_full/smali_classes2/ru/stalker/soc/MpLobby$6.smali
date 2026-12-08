.class Lru/stalker/soc/MpLobby$6;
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

.field final synthetic val$pts:J

.field final synthetic val$rc:I

.field final synthetic val$ri:I


# direct methods
.method constructor <init>(Lru/stalker/soc/MpLobby;Landroid/content/Context;IIJ)V
    .locals 0

    .line 1882
    iput-object p1, p0, Lru/stalker/soc/MpLobby$6;->this$0:Lru/stalker/soc/MpLobby;

    iput p3, p0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    iput p4, p0, Lru/stalker/soc/MpLobby$6;->val$rc:I

    iput-wide p5, p0, Lru/stalker/soc/MpLobby$6;->val$pts:J

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1883
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$6;->pp:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    .line 1885
    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$6;->getWidth()I

    move-result v1

    int-to-float v7, v1

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$6;->getHeight()I

    move-result v1

    int-to-float v10, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v2, v10, v1

    .line 1886
    iget v5, v0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    const/4 v1, 0x5

    const v8, 0x3ed70a3d    # 0.42f

    if-lt v5, v1, :cond_0

    const v1, 0x3e99999a    # 0.3f

    goto :goto_0

    :cond_0
    move v1, v8

    :goto_0
    mul-float v4, v10, v1

    iget-object v6, v0, Lru/stalker/soc/MpLobby$6;->pp:Landroid/graphics/Paint;

    move v3, v2

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/MpHq;->drawRank(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    const v2, 0x3f8ccccd    # 1.1f

    mul-float/2addr v2, v10

    .line 1888
    iget-object v3, v0, Lru/stalker/soc/MpLobby$6;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v3}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetctx(Lru/stalker/soc/MpLobby;)Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41980000    # 19.0f

    iget v5, v0, Lru/stalker/soc/MpLobby$6;->val$rc:I

    const/4 v11, 0x1

    invoke-static {v3, v4, v5, v11}, Lru/stalker/soc/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 1889
    iget v4, v0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    invoke-static {v4}, Lru/stalker/soc/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lru/stalker/soc/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    mul-float/2addr v8, v10

    invoke-virtual {v1, v4, v2, v8, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1890
    iget-object v3, v0, Lru/stalker/soc/MpLobby$6;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v3}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetctx(Lru/stalker/soc/MpLobby;)Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    const v5, -0x17110e

    invoke-static {v3, v4, v5, v11}, Lru/stalker/soc/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 1891
    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1892
    iget-wide v4, v0, Lru/stalker/soc/MpLobby$6;->val$pts:J

    invoke-static {v4, v5}, Lru/stalker/soc/MpHq;->num(J)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " \u041e\u0427\u041a."

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v7, v8, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v3, 0x3f147ae1    # 0.58f

    mul-float/2addr v3, v10

    .line 1893
    iget-object v4, v0, Lru/stalker/soc/MpLobby$6;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v4, v5}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    .line 1894
    iget-object v5, v0, Lru/stalker/soc/MpLobby$6;->pp:Landroid/graphics/Paint;

    const v6, 0x40ffffff    # 7.9999995f

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    add-float v5, v3, v4

    .line 1895
    iget-object v6, v0, Lru/stalker/soc/MpLobby$6;->pp:Landroid/graphics/Paint;

    move v4, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v1, v3

    move v13, v5

    .line 1896
    iget v3, v0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    add-int/2addr v3, v11

    sget-object v5, Lru/stalker/soc/MpHq;->RANK_FROM:[I

    array-length v5, v5

    const/high16 v14, 0x3f800000    # 1.0f

    if-ge v3, v5, :cond_1

    iget-wide v5, v0, Lru/stalker/soc/MpLobby$6;->val$pts:J

    sget-object v3, Lru/stalker/soc/MpHq;->RANK_FROM:[I

    iget v7, v0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    aget v3, v3, v7

    int-to-long v7, v3

    sub-long/2addr v5, v7

    long-to-float v3, v5

    sget-object v5, Lru/stalker/soc/MpHq;->RANK_FROM:[I

    iget v6, v0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    add-int/2addr v6, v11

    aget v5, v5, v6

    sget-object v6, Lru/stalker/soc/MpHq;->RANK_FROM:[I

    iget v7, v0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    aget v6, v6, v7

    sub-int/2addr v5, v6

    int-to-float v5, v5

    div-float/2addr v3, v5

    move v15, v3

    goto :goto_1

    :cond_1
    move v15, v14

    .line 1897
    :goto_1
    iget-object v3, v0, Lru/stalker/soc/MpLobby$6;->pp:Landroid/graphics/Paint;

    move-object v5, v3

    move v3, v2

    new-instance v2, Landroid/graphics/LinearGradient;

    iget v6, v0, Lru/stalker/soc/MpLobby$6;->val$rc:I

    const v7, 0x3f0ccccd    # 0.55f

    const/16 v8, 0xff

    invoke-static {v6, v7, v8}, Lru/stalker/soc/MpLobby;->shade(IFI)I

    move-result v7

    iget v8, v0, Lru/stalker/soc/MpLobby$6;->val$rc:I

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v6, v5

    move v5, v4

    const/4 v4, 0x0

    move-object/from16 v16, v6

    const/4 v6, 0x0

    move-object/from16 v11, v16

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move v4, v3

    move-object v3, v2

    move v2, v4

    move v4, v5

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sub-float v7, v4, v2

    const v3, 0x3ca3d70a    # 0.02f

    .line 1898
    invoke-static {v14, v15}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v7, v3

    add-float v4, v2, v7

    iget-object v6, v0, Lru/stalker/soc/MpLobby$6;->pp:Landroid/graphics/Paint;

    move v3, v1

    move v5, v13

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1899
    iget-object v3, v0, Lru/stalker/soc/MpLobby$6;->pp:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1900
    iget-object v3, v0, Lru/stalker/soc/MpLobby$6;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v3}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetctx(Lru/stalker/soc/MpLobby;)Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41100000    # 9.0f

    const v5, -0x655852

    const/4 v6, 0x1

    invoke-static {v3, v4, v5, v6}, Lru/stalker/soc/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 1901
    iget v4, v0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    add-int/2addr v4, v6

    sget-object v5, Lru/stalker/soc/MpHq;->RANK_FROM:[I

    array-length v5, v5

    if-ge v4, v5, :cond_2

    .line 1902
    iget v4, v0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    add-int/2addr v4, v6

    .line 1901
    invoke-static {v4}, Lru/stalker/soc/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lru/stalker/soc/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lru/stalker/soc/MpHq;->RANK_FROM:[I

    iget v7, v0, Lru/stalker/soc/MpLobby$6;->val$ri:I

    add-int/2addr v7, v6

    aget v5, v5, v7

    int-to-long v5, v5

    iget-wide v7, v0, Lru/stalker/soc/MpLobby$6;->val$pts:J

    sub-long/2addr v5, v7

    .line 1902
    invoke-static {v5, v6}, Lru/stalker/soc/MpHq;->num(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0414\u041e \u0417\u0412\u0410\u041d\u0418\u042f \u00ab"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u00bb \u2014 "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_2
    const-string v4, "\u0412\u042b\u0421\u0428\u0415\u0415 \u0411\u041e\u0415\u0412\u041e\u0415 \u0417\u0412\u0410\u041d\u0418\u0415"

    :goto_2
    const v5, 0x3f6b851f    # 0.92f

    mul-float/2addr v10, v5

    .line 1901
    invoke-virtual {v1, v4, v2, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
