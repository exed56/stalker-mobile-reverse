.class final Lru/stalker/cop/DonateActivity$Podium;
.super Landroid/view/View;
.source "DonateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/DonateActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Podium"
.end annotation


# instance fields
.field private final art:Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/cop/DonateActivity;

.field private top:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lru/stalker/cop/DonateActivity;Landroid/content/Context;)V
    .locals 0

    .line 764
    iput-object p1, p0, Lru/stalker/cop/DonateActivity$Podium;->this$0:Lru/stalker/cop/DonateActivity;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const p2, 0x7f010430

    .line 760
    invoke-static {p1, p2}, Lru/stalker/cop/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$Podium;->art:Landroid/graphics/Bitmap;

    .line 761
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    .line 762
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$Podium;->r:Landroid/graphics/RectF;

    return-void
.end method

.method private medallionPortrait(Landroid/graphics/Canvas;Lorg/json/JSONObject;FFFLandroid/graphics/Paint;)V
    .locals 14

    move-object/from16 v0, p2

    .line 820
    const-string v1, "profile"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v8, 0x3

    const/4 v9, 0x0

    if-eqz v2, :cond_0

    .line 822
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$Podium;->this$0:Lru/stalker/cop/DonateActivity;

    const/4 v6, 0x0

    move-object v0, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v7, p6

    invoke-static/range {v0 .. v7}, Lru/stalker/cop/MpHq;->drawAvatar(Landroid/graphics/Canvas;Landroid/content/Context;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V

    move-object v10, v7

    .line 824
    new-instance v0, Landroid/graphics/RadialGradient;

    const/high16 v1, -0x67000000

    filled-new-array {v9, v9, v1}, [I

    move-result-object v4

    new-array v5, v8, [F

    fill-array-data v5, :array_0

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 826
    invoke-virtual {p1, v1, v2, v3, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 p1, 0x0

    .line 827
    invoke-virtual {v10, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :cond_0
    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move-object/from16 v10, p6

    .line 830
    const-string v4, "place"

    const/4 v5, 0x1

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 831
    const-string v6, "nick"

    const-string v8, "?"

    invoke-virtual {v0, v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 832
    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v6, 0x3f933333    # 1.15f

    mul-float/2addr v6, v3

    .line 833
    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v3

    const v11, 0x3d23d70a    # 0.04f

    mul-float/2addr v11, v3

    const/high16 v12, -0x1000000

    const/4 v13, 0x0

    .line 834
    invoke-virtual {v10, v6, v13, v11, v12}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 835
    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetMEDAL()[I

    move-result-object v6

    sub-int/2addr v4, v5

    aget v4, v6, v4

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 836
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v9, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_0
    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    invoke-virtual {p1, v8, v1, v0, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 837
    invoke-virtual {v10}, Landroid/graphics/Paint;->clearShadowLayer()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 772
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->art:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    return-void

    .line 773
    :cond_0
    invoke-virtual {v0}, Lru/stalker/cop/DonateActivity$Podium;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/cop/DonateActivity$Podium;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 774
    iget-object v4, v0, Lru/stalker/cop/DonateActivity$Podium;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v2, v4

    iget-object v5, v0, Lru/stalker/cop/DonateActivity$Podium;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float v5, v3, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 775
    iget-object v5, v0, Lru/stalker/cop/DonateActivity$Podium;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float v7, v5, v4

    iget-object v5, v0, Lru/stalker/cop/DonateActivity$Podium;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v8, v5, v4

    sub-float/2addr v2, v7

    const/high16 v9, 0x40000000    # 2.0f

    div-float v10, v2, v9

    sub-float v11, v3, v8

    .line 777
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    long-to-double v2, v2

    const-wide v4, 0x4085e00000000000L    # 700.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f400000    # 0.75f

    add-float/2addr v2, v3

    .line 778
    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetMEDALLION()[[F

    move-result-object v3

    const/4 v12, 0x0

    aget-object v3, v3, v12

    aget v3, v3, v12

    mul-float/2addr v3, v7

    add-float v14, v10, v3

    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetMEDALLION()[[F

    move-result-object v3

    aget-object v3, v3, v12

    const/16 v20, 0x1

    aget v3, v3, v20

    mul-float/2addr v3, v8

    add-float v15, v11, v3

    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetMEDALLION()[[F

    move-result-object v3

    aget-object v3, v3, v12

    const/16 v21, 0x2

    aget v3, v3, v21

    mul-float/2addr v3, v7

    const v4, 0x4019999a    # 2.4f

    mul-float v16, v3, v4

    .line 779
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/RadialGradient;

    const/high16 v4, 0x42cc0000    # 102.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v4, -0x3aa0

    invoke-static {v4, v2}, Lru/stalker/cop/MpLobby;->tint(II)I

    move-result v17

    const v18, 0xffc560

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v13 .. v19}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v2, v16

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 780
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v14, v15, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 781
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const/4 v13, 0x0

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 782
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->r:Landroid/graphics/RectF;

    add-float v3, v10, v7

    add-float v4, v11, v8

    invoke-virtual {v2, v10, v11, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 783
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->art:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/cop/DonateActivity$Podium;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    move v14, v12

    :goto_0
    const/4 v2, 0x3

    if-ge v14, v2, :cond_3

    .line 785
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$Podium;->top:Lorg/json/JSONArray;

    if-nez v3, :cond_1

    move-object v3, v13

    goto :goto_1

    :cond_1
    invoke-virtual {v3, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 786
    :goto_1
    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetMEDALLION()[[F

    move-result-object v4

    aget-object v4, v4, v14

    aget v4, v4, v12

    mul-float/2addr v4, v7

    add-float/2addr v4, v10

    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetMEDALLION()[[F

    move-result-object v5

    aget-object v5, v5, v14

    aget v5, v5, v20

    mul-float/2addr v5, v8

    add-float/2addr v5, v11

    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetMEDALLION()[[F

    move-result-object v6

    aget-object v6, v6, v14

    aget v6, v6, v21

    mul-float/2addr v6, v7

    const v15, 0x3f7851ec    # 0.97f

    mul-float/2addr v6, v15

    .line 787
    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetPLAQUE()[[F

    move-result-object v15

    aget-object v15, v15, v14

    aget v15, v15, v12

    mul-float/2addr v15, v7

    add-float/2addr v15, v10

    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetPLAQUE()[[F

    move-result-object v16

    aget-object v16, v16, v14

    aget v16, v16, v20

    mul-float v16, v16, v8

    add-float v16, v11, v16

    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetPLAQUE()[[F

    move-result-object v17

    aget-object v17, v17, v14

    aget v17, v17, v21

    mul-float v17, v17, v7

    add-float v17, v10, v17

    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetPLAQUE()[[F

    move-result-object v18

    aget-object v18, v18, v14

    aget v2, v18, v2

    mul-float/2addr v2, v8

    add-float/2addr v2, v11

    sub-float v18, v17, v15

    sub-float v19, v2, v16

    .line 789
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    move/from16 v22, v9

    sget-object v9, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 790
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-nez v3, :cond_2

    .line 792
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const v3, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, v6

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 793
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v3, v6

    const-string v9, "\u0421\u0412\u041e\u0411\u041e\u0414\u041d\u041e"

    invoke-static {v2, v9, v3}, Lru/stalker/cop/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 794
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const v3, -0x66121c3a

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    .line 795
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v4, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    :cond_2
    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    .line 798
    iget-object v6, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/DonateActivity$Podium;->medallionPortrait(Landroid/graphics/Canvas;Lorg/json/JSONObject;FFFLandroid/graphics/Paint;)V

    .line 800
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v4, v4, v19

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 801
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const v5, 0x3d23d70a    # 0.04f

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 802
    const-string v3, "nick"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 803
    iget-object v5, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const v6, 0x3f6147ae    # 0.88f

    mul-float v6, v6, v18

    invoke-static {v5, v3, v6}, Lru/stalker/cop/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 804
    iget-object v5, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const v9, 0x3e19999a    # 0.15f

    mul-float v9, v9, v19

    const/high16 v12, -0x1000000

    const/4 v13, 0x0

    invoke-virtual {v5, v9, v13, v13, v12}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 805
    iget-object v5, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const v9, -0x121c3a

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    add-float v15, v15, v17

    div-float v15, v15, v22

    add-float v4, v16, v4

    .line 806
    iget-object v5, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v15, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 807
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    const v4, 0x3ecccccd    # 0.4f

    mul-float v4, v4, v19

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 808
    const-string v3, "total"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Lru/stalker/cop/DonateActivity;->money(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u20bd"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 809
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-static {v3, v2, v6}, Lru/stalker/cop/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 810
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetMEDAL()[I

    move-result-object v4

    aget v4, v4, v14

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3f666666    # 0.9f

    mul-float v19, v19, v3

    add-float v3, v16, v19

    .line 811
    iget-object v4, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v15, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 812
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 813
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    :goto_2
    add-int/lit8 v14, v14, 0x1

    move/from16 v9, v22

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_0

    :cond_3
    const-wide/16 v1, 0x32

    .line 815
    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/DonateActivity$Podium;->postInvalidateDelayed(J)V

    return-void
.end method

.method set(Lorg/json/JSONArray;)V
    .locals 0

    .line 767
    iput-object p1, p0, Lru/stalker/cop/DonateActivity$Podium;->top:Lorg/json/JSONArray;

    .line 768
    invoke-virtual {p0}, Lru/stalker/cop/DonateActivity$Podium;->invalidate()V

    return-void
.end method
