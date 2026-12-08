.class final Lru/stalker/cop/DonateActivity$RecentRow;
.super Landroid/view/View;
.source "DonateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/DonateActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "RecentRow"
.end annotation


# instance fields
.field private final o:Lorg/json/JSONObject;

.field private final p:Landroid/graphics/Paint;

.field private final plate:Landroid/graphics/Bitmap;

.field final synthetic this$0:Lru/stalker/cop/DonateActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/DonateActivity;Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 1

    .line 903
    iput-object p1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->this$0:Lru/stalker/cop/DonateActivity;

    .line 904
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 900
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const p2, 0x7f010433

    .line 901
    invoke-static {p1, p2}, Lru/stalker/cop/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->plate:Landroid/graphics/Bitmap;

    .line 905
    iput-object p3, p0, Lru/stalker/cop/DonateActivity$RecentRow;->o:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 909
    invoke-virtual {p0}, Lru/stalker/cop/DonateActivity$RecentRow;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/cop/DonateActivity$RecentRow;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, Lru/stalker/cop/DonateActivity$RecentRow;->this$0:Lru/stalker/cop/DonateActivity;

    const/high16 v1, 0x42380000    # 46.0f

    invoke-static {v0, v1}, Lru/stalker/cop/DonateActivity;->-$$Nest$mpx(Lru/stalker/cop/DonateActivity;F)I

    move-result v0

    int-to-float v8, v0

    .line 910
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->plate:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    iget-object v6, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Lru/stalker/cop/DonateActivity;->slice3(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFLandroid/graphics/Paint;)V

    move v9, v4

    move v10, v5

    .line 911
    iget-object v0, p0, Lru/stalker/cop/DonateActivity$RecentRow;->this$0:Lru/stalker/cop/DonateActivity;

    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->o:Lorg/json/JSONObject;

    const v1, 0x3f733333    # 0.95f

    mul-float v3, v8, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v4, v8, v1

    const v1, 0x3ea3d70a    # 0.32f

    mul-float v5, v8, v1

    const v6, -0x365da6

    iget-object v7, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lru/stalker/cop/DonateActivity;->-$$Nest$mavatar(Lru/stalker/cop/DonateActivity;Landroid/graphics/Canvas;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V

    .line 912
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    sget-object v2, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 913
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 914
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v8

    const/4 v3, 0x0

    const/high16 v4, -0x1000000

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 915
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->o:Lorg/json/JSONObject;

    const-string v2, "rub"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lru/stalker/cop/DonateActivity;->money(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "+"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u20bd"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 916
    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v8

    sub-float v4, v9, v2

    .line 917
    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float v2, v4, v2

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v8

    sub-float/2addr v2, v5

    const v5, 0x3fb9999a    # 1.45f

    mul-float/2addr v5, v8

    sub-float/2addr v2, v5

    .line 918
    iget-object v6, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const v7, 0x3eae147b    # 0.34f

    mul-float/2addr v7, v8

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 919
    iget-object v6, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const v7, -0x121c3a

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 920
    iget-object v6, p0, Lru/stalker/cop/DonateActivity$RecentRow;->o:Lorg/json/JSONObject;

    const-string v7, "nick"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 921
    iget-object v7, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-static {v7, v6, v2}, Lru/stalker/cop/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const v7, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v7, v8

    .line 922
    iget-object v11, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v5, v7, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 923
    iget-object v6, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const v7, 0x3e6b851f    # 0.23f

    mul-float/2addr v7, v8

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 924
    iget-object v6, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const v7, -0x4c5772

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 925
    iget-object v6, p0, Lru/stalker/cop/DonateActivity$RecentRow;->o:Lorg/json/JSONObject;

    const-string v7, "at"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v6, v7}, Lru/stalker/cop/DonateActivity;->ago(J)Ljava/lang/String;

    move-result-object v6

    .line 926
    iget-object v7, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-static {v7, v6, v2}, Lru/stalker/cop/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const v2, 0x3f47ae14    # 0.78f

    mul-float/2addr v2, v8

    .line 927
    iget-object v7, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v5, v2, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 928
    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 929
    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 930
    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const v3, -0xf4ab8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v8

    .line 931
    iget-object v3, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 932
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->o:Lorg/json/JSONObject;

    const-string v2, "message"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const-string v3, ""

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->o:Lorg/json/JSONObject;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 933
    :goto_0
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 934
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 935
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    sget-object v2, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 936
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->this$0:Lru/stalker/cop/DonateActivity;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-static {v2, v4}, Lru/stalker/cop/DonateActivity;->-$$Nest$mpx(Lru/stalker/cop/DonateActivity;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 937
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    const v2, -0x263250

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 938
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u00ab"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0x40066666    # 2.1f

    mul-float/2addr v8, v2

    sub-float v4, v9, v8

    .line 940
    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    cmpl-float v2, v2, v4

    if-lez v2, :cond_2

    .line 941
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x4

    const-string v6, "\u2026\u00bb"

    if-le v2, v3, :cond_1

    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    cmpl-float v2, v2, v4

    if-lez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 942
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 944
    :cond_2
    iget-object v2, p0, Lru/stalker/cop/DonateActivity$RecentRow;->this$0:Lru/stalker/cop/DonateActivity;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {v2, v3}, Lru/stalker/cop/DonateActivity;->-$$Nest$mpx(Lru/stalker/cop/DonateActivity;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v10, v2

    iget-object v3, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v5, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 946
    :cond_3
    iget-object v0, p0, Lru/stalker/cop/DonateActivity$RecentRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    return-void
.end method
