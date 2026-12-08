.class final Lru/stalker/anomaly/HubViews;
.super Ljava/lang/Object;
.source "HubViews.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/HubViews$LevelRing;,
        Lru/stalker/anomaly/HubViews$HubMap;,
        Lru/stalker/anomaly/HubViews$TabBar;,
        Lru/stalker/anomaly/HubViews$Panel;
    }
.end annotation


# static fields
.field private static final RU:Ljava/util/Locale;


# direct methods
.method static bridge synthetic -$$Nest$sfgetRU()Ljava/util/Locale;
    .locals 1

    sget-object v0, Lru/stalker/anomaly/HubViews;->RU:Ljava/util/Locale;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 46
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lru/stalker/anomaly/HubViews;->RU:Ljava/util/Locale;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static drawFrame(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 918
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x3fb5c28f    # 1.42f

    mul-float/2addr v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    mul-float/2addr p2, v3

    div-float/2addr p2, v4

    .line 919
    new-instance v3, Landroid/graphics/RectF;

    sub-float v4, v0, v2

    sub-float v5, v1, p2

    add-float/2addr v0, v2

    add-float/2addr v1, p2

    invoke-direct {v3, v4, v5, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p2, -0x1

    .line 920
    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 921
    invoke-static {p0, p1, v3, p3}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method static frameKey(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 888
    :cond_0
    const-string v1, "look"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 889
    const-string v1, "frame"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_2
    :goto_1
    move-object p0, v0

    :goto_2
    if-eqz p0, :cond_4

    .line 890
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    return-object p0

    :cond_4
    :goto_3
    return-object v0
.end method

.method static frameOf(Landroid/content/Context;Lorg/json/JSONObject;)Landroid/graphics/Bitmap;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    .line 895
    :cond_0
    const-string v1, "look"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_2

    .line 896
    const-string v1, "frame"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    :goto_1
    move-object p1, v0

    :goto_2
    if-eqz p1, :cond_4

    .line 897
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sc_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_3
    return-object v0
.end method

.method static gameColor(Ljava/lang/String;)I
    .locals 1

    .line 52
    const-string v0, "soc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p0, -0x904858

    return p0

    .line 53
    :cond_0
    const-string v0, "cs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p0, -0x805928

    return p0

    .line 54
    :cond_1
    const-string v0, "anomaly"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const p0, -0x2798a6

    return p0

    .line 55
    :cond_2
    const-string v0, "ns"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const p0, -0x563da6

    return p0

    .line 56
    :cond_3
    const-string v0, "ts"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const p0, -0x263e66

    return p0

    :cond_4
    const p0, -0x1776c4

    return p0
.end method

.method static locArt(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 33

    move-object/from16 v0, p1

    if-eqz v0, :cond_3

    .line 926
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_1

    .line 927
    :cond_0
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 928
    const-string v2, "escape"

    filled-new-array {v2, v2}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "y04_pole"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v4

    const-string v2, "garbage"

    filled-new-array {v2, v2}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "trucks"

    filled-new-array {v6, v2}, [Ljava/lang/String;

    move-result-object v6

    const-string v2, "agro"

    const-string v7, "agroprom"

    filled-new-array {v2, v7}, [Ljava/lang/String;

    move-result-object v7

    const-string v2, "darkvalley"

    filled-new-array {v2, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "labx18"

    filled-new-array {v9, v2}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "darkscape"

    filled-new-array {v10, v2}, [Ljava/lang/String;

    move-result-object v10

    const-string v2, "bar"

    filled-new-array {v2, v2}, [Ljava/lang/String;

    move-result-object v11

    const-string v2, "rostok"

    const-string v12, "wild"

    filled-new-array {v2, v12}, [Ljava/lang/String;

    move-result-object v12

    const-string v2, "yantar"

    filled-new-array {v2, v2}, [Ljava/lang/String;

    move-result-object v13

    const-string v14, "brainlab"

    filled-new-array {v14, v2}, [Ljava/lang/String;

    move-result-object v14

    const-string v2, "military"

    filled-new-array {v2, v2}, [Ljava/lang/String;

    move-result-object v15

    const-string v2, "radar"

    filled-new-array {v2, v2}, [Ljava/lang/String;

    move-result-object v16

    const/16 v32, 0x0

    const-string v1, "bunker"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v17

    const-string v1, "red_forest"

    const-string v2, "redforest"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v18

    const-string v1, "limansk"

    filled-new-array {v1, v1}, [Ljava/lang/String;

    move-result-object v19

    const-string v1, "hospital"

    const-string v2, "pripyat"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v20

    const-string v1, "labx8"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v21

    filled-new-array {v2, v2}, [Ljava/lang/String;

    move-result-object v22

    const-string v1, "stancia"

    const-string v2, "chnpp"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v23

    const-string v1, "sarcofag"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v24

    const-string v1, "monolith"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v25

    const-string v1, "generators"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v26

    const-string v1, "warlab"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v27

    const-string v1, "zaton"

    filled-new-array {v1, v1}, [Ljava/lang/String;

    move-result-object v28

    const-string v1, "jupiter"

    filled-new-array {v1, v1}, [Ljava/lang/String;

    move-result-object v29

    const-string v1, "marsh"

    filled-new-array {v1, v1}, [Ljava/lang/String;

    move-result-object v30

    const-string v1, "deadcity"

    filled-new-array {v1, v1}, [Ljava/lang/String;

    move-result-object v31

    filled-new-array/range {v3 .. v31}, [[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x1d

    if-ge v3, v4, :cond_2

    .line 934
    aget-object v4, v1, v3

    aget-object v5, v4, v2

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v0, 0x1

    aget-object v0, v4, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sc_loc_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v4, p0

    invoke-static {v4, v0}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_1
    move-object/from16 v4, p0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v32

    :cond_3
    :goto_1
    const/16 v32, 0x0

    return-object v32
.end method

.method static nickColor(Lorg/json/JSONObject;I)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 902
    :cond_0
    const-string v1, "look"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 903
    const-string v1, "color"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_1
    if-eqz v0, :cond_4

    .line 904
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_2

    .line 905
    :cond_3
    :try_start_0
    const-string p0, "#"

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 p1, -0x1000000

    or-int/2addr p0, p1

    return p0

    :catch_0
    :cond_4
    :goto_2
    return p1
.end method

.method static px(Landroid/content/Context;F)F
    .locals 0

    .line 48
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->dp(Landroid/content/Context;F)F

    move-result p0

    return p0
.end method

.method static titleOf(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 910
    :cond_0
    const-string v1, "look"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 911
    const-string v1, "title"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_2
    :goto_1
    move-object p0, v0

    :goto_2
    if-eqz p0, :cond_4

    .line 912
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    return-object p0

    :cond_4
    :goto_3
    return-object v0
.end method
