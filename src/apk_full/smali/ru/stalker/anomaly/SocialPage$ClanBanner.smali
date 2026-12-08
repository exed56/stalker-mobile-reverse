.class final Lru/stalker/anomaly/SocialPage$ClanBanner;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ClanBanner"
.end annotation


# instance fields
.field final cl:Lorg/json/JSONObject;

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Lorg/json/JSONObject;)V
    .locals 1

    .line 9819
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    .line 9820
    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 9814
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    .line 9815
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    .line 9816
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$ClanBanner;->r:Landroid/graphics/RectF;

    .line 9817
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$ClanBanner;->path:Landroid/graphics/Path;

    .line 9821
    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 25

    move-object/from16 v0, p0

    .line 9825
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialPage$ClanBanner;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialPage$ClanBanner;->getHeight()I

    move-result v1

    int-to-float v5, v1

    .line 9826
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v13, "color"

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lru/stalker/anomaly/SocialArt;->clanColor(I)I

    move-result v14

    .line 9827
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    move v3, v5

    new-instance v5, Landroid/graphics/LinearGradient;

    const v2, 0x3f5c28f6    # 0.86f

    const/high16 v15, -0x1000000

    invoke-static {v14, v15, v2}, Lru/stalker/anomaly/SocialPage;->mix(IIF)I

    move-result v10

    const v11, -0xf5f6f8

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v9, v3

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move v5, v3

    const/4 v3, 0x0

    .line 9828
    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v3, v5

    .line 9829
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RadialGradient;

    const/high16 v12, 0x40000000    # 2.0f

    div-float v6, v4, v12

    const v2, 0x3e99999a    # 0.3f

    mul-float v7, v3, v2

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v8, v4, v2

    const v16, 0xffffff

    and-int v2, v14, v16

    const/high16 v9, 0x55000000

    or-int/2addr v9, v2

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move v7, v6

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move v5, v3

    const/4 v3, 0x0

    .line 9830
    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v17, v4

    move v3, v5

    .line 9831
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 9832
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x14000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 9833
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    neg-float v1, v3

    move v2, v1

    :goto_0
    cmpg-float v1, v2, v17

    const/high16 v9, 0x41a00000    # 20.0f

    if-gez v1, :cond_0

    add-float v4, v2, v3

    const/4 v5, 0x0

    .line 9834
    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v18, v3

    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v9}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v2, v1

    goto :goto_0

    :cond_0
    move/from16 v18, v3

    .line 9835
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 9837
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v3, "motto"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 9838
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    add-int/2addr v3, v5

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/16 v19, 0x0

    const/high16 v10, 0x41800000    # 16.0f

    if-eqz v5, :cond_1

    move/from16 v5, v19

    goto :goto_1

    :cond_1
    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v10}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    :goto_1
    add-int/2addr v3, v5

    int-to-float v3, v3

    const v5, 0x3eeb851f    # 0.46f

    mul-float v5, v5, v17

    const v11, 0x3f947ae1    # 1.16f

    mul-float/2addr v5, v11

    .line 9839
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v4, 0x42080000    # 34.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v6, 0x42500000    # 52.0f

    invoke-static {v4, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v18, v4

    sub-float/2addr v4, v3

    const v3, 0x3d23d70a    # 0.04f

    mul-float v3, v3, v18

    sub-float/2addr v4, v3

    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-static {v6, v15}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v4, v6

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v21

    div-float v2, v21, v11

    .line 9841
    invoke-static {}, Lru/stalker/anomaly/SocialViews;->phase()F

    move-result v4

    float-to-double v4, v4

    const-wide v22, 0x400921fb54442d18L    # Math.PI

    mul-double v4, v4, v22

    const-wide/high16 v22, 0x4000000000000000L    # 2.0

    mul-double v4, v4, v22

    .line 9842
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3ccccccd    # 0.025f

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v4, v5

    .line 9843
    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object v5

    move v6, v2

    move-object v2, v5

    mul-float v5, v6, v4

    div-float v22, v5, v12

    sub-float v22, v7, v22

    mul-float/2addr v6, v11

    mul-float/2addr v6, v4

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v11, "emblem"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    iget-object v11, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    move v13, v9

    iget-object v9, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    move/from16 v23, v10

    iget-object v10, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->r:Landroid/graphics/RectF;

    move-object/from16 v24, v8

    move v8, v11

    iget-object v11, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->path:Landroid/graphics/Path;

    move-object/from16 v20, v1

    move v13, v7

    const/4 v12, -0x1

    const/high16 v15, 0x41600000    # 14.0f

    move-object/from16 v1, p1

    move v7, v4

    move v4, v3

    move/from16 v3, v22

    invoke-static/range {v1 .. v11}, Lru/stalker/anomaly/SocialViews$Hex;->draw(Landroid/graphics/Canvas;Landroid/content/Context;FFFFIILandroid/graphics/Paint;Landroid/graphics/RectF;Landroid/graphics/Path;)V

    add-float v3, v4, v21

    .line 9844
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v15}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v3, v2

    .line 9845
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 9846
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 9847
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 9848
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    const v4, 0x3e8f5c29    # 0.28f

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 9849
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-static {v14, v12, v4}, Lru/stalker/anomaly/SocialPage;->mix(IIF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 9850
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v4, "tag"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v5, "rank"

    const-string v6, "\u041e\u0442\u0440\u044f\u0434"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 9851
    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v6, "open"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "\u0412\u0425\u041e\u0414 \u0421\u0412\u041e\u0411\u041e\u0414\u041d\u042b\u0419"

    goto :goto_2

    :cond_2
    const-string v5, "\u041f\u041e \u0417\u0410\u042f\u0412\u041a\u0410\u041c"

    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "[ "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ] \u00b7 "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v15}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v17, v5

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 9850
    invoke-static {v2, v4, v5, v6}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 9851
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 9850
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v13, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 9852
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    const v4, 0x3d4ccccd    # 0.05f

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 9853
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 9854
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    const v7, -0x1c2c14

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 9855
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v4, v8}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    const/4 v9, 0x0

    const/high16 v6, -0x1000000

    invoke-virtual {v2, v4, v9, v5, v6}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 9856
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v3, v2

    .line 9857
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v4, "name"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v5, v10}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v17, v5

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v4, v5, v6}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v13, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 9858
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 9859
    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/high16 v4, 0x41400000    # 12.0f

    if-nez v2, :cond_3

    .line 9860
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    sget-object v5, Lru/stalker/anomaly/SocialArt;->COND_IT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 9861
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v9}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 9862
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 9863
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    const v5, -0x3c4438

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 9864
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v10}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v3, v2

    .line 9865
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "\u00ab"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v5, v20

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u00bb"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v6, v10}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v17, v6

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v5, v6, v11}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v13, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 9867
    :cond_3
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v11, v18, v2

    .line 9868
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    const v3, 0x1affffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 9869
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-static {v3, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v11, v3

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v17, v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v6, 0x420c0000    # 35.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v11, v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 9870
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v3, "members"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v4, "online"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v6, "level"

    const/4 v12, 0x1

    invoke-virtual {v5, v6, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v13, "treasury"

    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v13

    invoke-static {v13, v14}, Lru/stalker/anomaly/SocialPage;->shortNum(J)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v2, v3, v5, v6}, [Ljava/lang/String;

    move-result-object v2

    .line 9871
    const-string v3, "\u0423\u0420\u041e\u0412\u0415\u041d\u042c"

    const-string v5, "\u041a\u0410\u0417\u041d\u0410"

    const-string v6, "\u0411\u041e\u0419\u0426\u041e\u0412"

    const-string v13, "\u0412 \u0421\u0415\u0422\u0418"

    filled-new-array {v6, v13, v3, v5}, [Ljava/lang/String;

    move-result-object v3

    .line 9872
    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    sget-object v6, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move/from16 v5, v19

    :goto_3
    const/4 v6, 0x4

    if-ge v5, v6, :cond_5

    int-to-float v6, v5

    const/high16 v13, 0x3f000000    # 0.5f

    add-float/2addr v6, v13

    mul-float v6, v6, v17

    div-float/2addr v6, v8

    .line 9875
    iget-object v13, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    iget-object v14, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v14, v10}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 9876
    iget-object v13, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    invoke-virtual {v13, v9}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 9877
    iget-object v13, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    if-ne v5, v12, :cond_4

    iget-object v14, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    if-lez v14, :cond_4

    const v14, -0x942395

    goto :goto_4

    :cond_4
    move v14, v7

    :goto_4
    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setColor(I)V

    .line 9878
    aget-object v13, v2, v5

    invoke-static {v13}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iget-object v14, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v15, 0x41500000    # 13.0f

    invoke-static {v14, v15}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v14

    int-to-float v14, v14

    sub-float v14, v11, v14

    iget-object v15, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v13, v6, v14, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 9879
    iget-object v13, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    iget-object v14, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v15, 0x41080000    # 8.5f

    invoke-static {v14, v15}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 9880
    iget-object v13, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    const v14, 0x3e0f5c29    # 0.14f

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 9881
    iget-object v13, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    const v14, -0x73798c

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setColor(I)V

    .line 9882
    aget-object v13, v3, v5

    invoke-static {v13}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iget-object v14, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v13, v6, v11, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 9884
    :cond_5
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 9885
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->cl:Lorg/json/JSONObject;

    const-string v3, "frame"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_6

    .line 9886
    sget-object v3, Lru/stalker/anomaly/SocialArt;->CLAN_FRAMES:[I

    array-length v3, v3

    if-ge v2, v3, :cond_6

    .line 9887
    sget-object v3, Lru/stalker/anomaly/SocialArt;->CLAN_FRAMES:[I

    aget v9, v3, v2

    .line 9888
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    long-to-double v2, v2

    const-wide v4, 0x4082c00000000000L    # 600.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide v4, 0x3fd999999999999aL    # 0.4

    mul-double/2addr v2, v4

    const-wide v4, 0x3fe3333333333333L    # 0.6

    add-double/2addr v2, v4

    double-to-float v2, v2

    .line 9889
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 9890
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 9891
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {v4, v11}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 9892
    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    and-int v4, v9, v16

    const/high16 v5, 0x43400000    # 192.0f

    mul-float/2addr v2, v5

    float-to-int v2, v2

    shl-int/lit8 v2, v2, 0x18

    or-int/2addr v2, v4

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 9893
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    sget-object v5, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v5}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 9894
    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v11}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v3, v11}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v4, v11}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v17, v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v11}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v18, v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v8, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v8, v7}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v8

    int-to-float v7, v8

    iget-object v8, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 9895
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 9896
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    iget-object v2, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 9897
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 9898
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v11}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v2, v1

    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v11}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v3, v1

    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v11}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v4, v17, v1

    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v11}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v5, v18, v1

    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v1, v7}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v6, v1

    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v7}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v7, v1

    iget-object v8, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 9899
    iget-object v1, v0, Lru/stalker/anomaly/SocialPage$ClanBanner;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_6
    const-wide/16 v1, 0x3c

    .line 9901
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SocialPage$ClanBanner;->postInvalidateDelayed(J)V

    return-void
.end method
