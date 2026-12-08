.class final Lru/stalker/anomaly/ModApi;
.super Ljava/lang/Object;
.source "ModApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModApi$Stat;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static body(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 83
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 85
    :try_start_0
    const-string v1, "w"

    invoke-static {p0}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 86
    const-string p0, "mod"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private static body(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 0

    .line 75
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModApi;->body(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 77
    :try_start_0
    const-string p1, "stars"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method static installed(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/ModApi$Stat;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-static {p0, p2}, Lru/stalker/anomaly/ModApi;->body(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 49
    :try_start_0
    const-string p2, "version"

    if-nez p3, :cond_0

    const-string p3, ""

    :cond_0
    invoke-virtual {p0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    :catch_0
    const-string p2, "mods/installed"

    invoke-static {p1, p2, p0}, Lru/stalker/anomaly/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p0

    .line 52
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 53
    iget-object p0, p0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p1, "stat"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    .line 54
    :cond_1
    invoke-static {p0}, Lru/stalker/anomaly/ModApi;->parse(Lorg/json/JSONObject;)Lru/stalker/anomaly/ModApi$Stat;

    move-result-object p0

    :goto_0
    return-object p0

    .line 52
    :cond_2
    new-instance p1, Ljava/io/IOException;

    iget p0, p0, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static parse(Lorg/json/JSONObject;)Lru/stalker/anomaly/ModApi$Stat;
    .locals 4

    .line 92
    new-instance v0, Lru/stalker/anomaly/ModApi$Stat;

    invoke-direct {v0}, Lru/stalker/anomaly/ModApi$Stat;-><init>()V

    .line 93
    const-string v1, "downloads"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lru/stalker/anomaly/ModApi$Stat;->downloads:I

    .line 94
    const-string v1, "votes"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    .line 95
    const-string v1, "mine"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lru/stalker/anomaly/ModApi$Stat;->mine:I

    .line 96
    const-string v1, "rating"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    iput-wide v1, v0, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    .line 97
    const-string v1, "installed"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lru/stalker/anomaly/ModApi$Stat;->installed:Z

    .line 98
    const-string v1, "dist"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    if-eqz p0, :cond_0

    const/4 v2, 0x5

    if-ge v1, v2, :cond_0

    .line 99
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, v0, Lru/stalker/anomaly/ModApi$Stat;->dist:[I

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method static rate(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;I)Lru/stalker/anomaly/ModApi$Stat;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-static {p0, p2}, Lru/stalker/anomaly/ModApi;->body(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 61
    :try_start_0
    const-string v1, "stars"

    invoke-virtual {v0, v1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    :catch_0
    const-string v1, "mods/rate"

    invoke-static {p1, v1, v0}, Lru/stalker/anomaly/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0

    .line 64
    iget v2, v0, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 v3, 0x199

    if-ne v2, v3, :cond_0

    .line 65
    invoke-static {p0, p1, p2, p3}, Lru/stalker/anomaly/ModApi;->installed(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/ModApi$Stat;

    .line 66
    invoke-static {p0, p2, p4}, Lru/stalker/anomaly/ModApi;->body(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p1, v1, p0}, Lru/stalker/anomaly/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0

    .line 68
    :cond_0
    iget p0, v0, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 p1, 0x1ad

    if-eq p0, p1, :cond_3

    .line 69
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 70
    iget-object p0, v0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p1, "stat"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    .line 71
    :cond_1
    invoke-static {p0}, Lru/stalker/anomaly/ModApi;->parse(Lorg/json/JSONObject;)Lru/stalker/anomaly/ModApi$Stat;

    move-result-object p0

    :goto_0
    return-object p0

    .line 69
    :cond_2
    new-instance p0, Ljava/io/IOException;

    iget p1, v0, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 68
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0447\u0430\u0441\u0442\u043e, \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u043e\u0437\u0436\u0435"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static stats(Landroid/content/Context;Ljava/io/File;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/ModApi$Stat;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-static {p0}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mods?w="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lru/stalker/anomaly/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p0

    .line 32
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 33
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 34
    iget-object p0, p0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "mods"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_1

    .line 36
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 37
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 38
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    .line 39
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 40
    invoke-static {v3}, Lru/stalker/anomaly/ModApi;->parse(Lorg/json/JSONObject;)Lru/stalker/anomaly/ModApi$Stat;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object p1

    .line 32
    :cond_3
    new-instance p1, Ljava/io/IOException;

    iget p0, p0, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
