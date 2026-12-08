.class final Lru/stalker/cop/DonateActivity$DonorRow;
.super Landroid/view/View;
.source "DonateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/DonateActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "DonorRow"
.end annotation


# instance fields
.field private final best:I

.field private final o:Lorg/json/JSONObject;

.field private final p:Landroid/graphics/Paint;

.field private final plate:Landroid/graphics/Bitmap;

.field final synthetic this$0:Lru/stalker/cop/DonateActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/DonateActivity;Landroid/content/Context;Lorg/json/JSONObject;I)V
    .locals 1

    .line 848
    iput-object p1, p0, Lru/stalker/cop/DonateActivity$DonorRow;->this$0:Lru/stalker/cop/DonateActivity;

    .line 849
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 845
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    .line 850
    iput-object p3, p0, Lru/stalker/cop/DonateActivity$DonorRow;->o:Lorg/json/JSONObject;

    .line 851
    iput p4, p0, Lru/stalker/cop/DonateActivity$DonorRow;->best:I

    .line 852
    const-string p1, "place"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    const p1, 0x7f010435

    goto :goto_0

    :cond_0
    const/4 p3, 0x2

    if-ne p1, p3, :cond_1

    const p1, 0x7f010436

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    const p1, 0x7f010434

    goto :goto_0

    :cond_2
    const p1, 0x7f010433

    .line 853
    :goto_0
    invoke-static {p2, p1}, Lru/stalker/cop/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$DonorRow;->plate:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    .line 858
    invoke-virtual {v0}, Lru/stalker/cop/DonateActivity$DonorRow;->getWidth()I

    move-result v1

    int-to-float v5, v1

    invoke-virtual {v0}, Lru/stalker/cop/DonateActivity$DonorRow;->getHeight()I

    move-result v1

    int-to-float v6, v1

    .line 859
    iget-object v1, v0, Lru/stalker/cop/DonateActivity$DonorRow;->o:Lorg/json/JSONObject;

    const-string v2, "place"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    sget-object v1, Lru/stalker/cop/DonateActivity;->TIER:[I

    iget-object v2, v0, Lru/stalker/cop/DonateActivity$DonorRow;->o:Lorg/json/JSONObject;

    const-string v3, "tier"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget v10, v1, v2

    const/4 v12, 0x3

    if-gt v9, v12, :cond_0

    .line 860
    invoke-static {}, Lru/stalker/cop/DonateActivity;->-$$Nest$sfgetMEDAL()[I

    move-result-object v1

    add-int/lit8 v2, v9, -0x1

    aget v1, v1, v2

    move v13, v1

    goto :goto_0

    :cond_0
    const v13, -0x121c3a

    .line 861
    :goto_0
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$DonorRow;->plate:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    iget-object v7, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v7}, Lru/stalker/cop/DonateActivity;->slice3(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFLandroid/graphics/Paint;)V

    move v14, v5

    move v15, v6

    .line 863
    iget-object v1, v0, Lru/stalker/cop/DonateActivity$DonorRow;->o:Lorg/json/JSONObject;

    const-string v7, "total"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    iget v2, v0, Lru/stalker/cop/DonateActivity$DonorRow;->best:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3d23d70a    # 0.04f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 864
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    const v16, -0xf4ab8

    if-gt v9, v12, :cond_1

    move v3, v13

    goto :goto_1

    :cond_1
    move/from16 v3, v16

    :goto_1
    const/16 v4, 0x70

    invoke-static {v3, v4}, Lru/stalker/cop/MpLobby;->tint(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v15

    const v3, 0x3f570a3d    # 0.84f

    mul-float/2addr v3, v15

    sub-float v5, v14, v15

    mul-float/2addr v5, v1

    add-float v4, v2, v5

    const v1, 0x3f6147ae    # 0.88f

    mul-float v5, v15, v1

    .line 865
    iget-object v6, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 866
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 867
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 868
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    const v4, 0x3ee147ae    # 0.44f

    mul-float v6, v15, v4

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 869
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    const v4, 0x3da3d70a    # 0.08f

    mul-float v6, v15, v4

    const/high16 v4, -0x1000000

    const/4 v5, 0x0

    invoke-virtual {v3, v6, v5, v5, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 870
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    if-gt v9, v12, :cond_2

    move v4, v13

    goto :goto_2

    :cond_2
    const v4, -0x4c5772

    :goto_2
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 871
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x3f47ae14    # 0.78f

    mul-float/2addr v4, v15

    const v5, 0x3f28f5c3    # 0.66f

    mul-float v6, v15, v5

    iget-object v5, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v6, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 872
    iget-object v1, v0, Lru/stalker/cop/DonateActivity$DonorRow;->this$0:Lru/stalker/cop/DonateActivity;

    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->o:Lorg/json/JSONObject;

    const v5, 0x3fcccccd    # 1.6f

    mul-float v6, v15, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v15, v5

    const v8, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v8, v15

    if-gt v9, v12, :cond_3

    move/from16 v17, v13

    goto :goto_3

    :cond_3
    const v17, -0x365da6

    :goto_3
    move/from16 v18, v4

    move v4, v6

    move v6, v8

    iget-object v8, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    move v12, v2

    move-object v11, v7

    move/from16 v7, v17

    move/from16 v19, v18

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v8}, Lru/stalker/cop/DonateActivity;->-$$Nest$mavatar(Lru/stalker/cop/DonateActivity;Landroid/graphics/Canvas;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V

    move-object v1, v2

    .line 874
    iget-object v2, v0, Lru/stalker/cop/DonateActivity$DonorRow;->o:Lorg/json/JSONObject;

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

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

    .line 875
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    const v4, 0x3ed70a3d    # 0.42f

    mul-float v6, v15, v4

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v3, v15

    sub-float v5, v14, v3

    .line 876
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    sub-float v3, v5, v3

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v4, v15

    sub-float/2addr v3, v4

    const v4, 0x40066666    # 2.1f

    mul-float/2addr v4, v15

    sub-float/2addr v3, v4

    .line 877
    iget-object v7, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 878
    iget-object v7, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    const v8, 0x3eb851ec    # 0.36f

    mul-float/2addr v8, v15

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 879
    iget-object v7, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    const v8, -0x121c3a

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 880
    iget-object v7, v0, Lru/stalker/cop/DonateActivity$DonorRow;->o:Lorg/json/JSONObject;

    const-string v8, "nick"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 881
    iget-object v8, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    invoke-static {v8, v7, v3}, Lru/stalker/cop/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 882
    iget-object v8, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v4, v12, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 883
    iget-object v7, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    const v8, 0x3e6b851f    # 0.23f

    mul-float/2addr v8, v15

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 884
    iget-object v7, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 885
    iget-object v7, v0, Lru/stalker/cop/DonateActivity$DonorRow;->o:Lorg/json/JSONObject;

    const-string v8, "count"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    .line 886
    iget-object v8, v0, Lru/stalker/cop/DonateActivity$DonorRow;->o:Lorg/json/JSONObject;

    const-string v10, "tierTitle"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v10, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v8, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x1

    if-le v7, v10, :cond_4

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "  \u00b7  \u0414\u041e\u041d\u0410\u0422\u041e\u0412: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_4

    :cond_4
    const-string v7, ""

    :goto_4
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 887
    iget-object v8, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    invoke-static {v8, v7, v3}, Lru/stalker/cop/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 888
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    move/from16 v8, v19

    invoke-virtual {v1, v7, v4, v8, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 889
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 890
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 891
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    const/4 v4, 0x3

    if-gt v9, v4, :cond_5

    goto :goto_5

    :cond_5
    move/from16 v13, v16

    :goto_5
    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3f266666    # 0.65f

    mul-float v6, v15, v3

    .line 892
    iget-object v3, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 893
    iget-object v1, v0, Lru/stalker/cop/DonateActivity$DonorRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    return-void
.end method
