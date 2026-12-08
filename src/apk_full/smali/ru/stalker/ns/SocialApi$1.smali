.class Lru/stalker/ns/SocialApi$1;
.super Ljava/lang/Object;
.source "SocialApi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ns/SocialApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 392
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Lru/stalker/ns/SocialApi$LevelSource;Ljava/lang/String;)V
    .locals 4

    .line 399
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Lru/stalker/ns/SocialApi;->-$$Nest$sfgetnoProfileUntil()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_5

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 400
    :cond_0
    invoke-interface {p0}, Lru/stalker/ns/SocialApi$LevelSource;->level()Ljava/lang/String;

    move-result-object p0

    .line 401
    :goto_0
    const-string v0, "state"

    const-string v1, "level"

    if-nez p0, :cond_1

    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_1
    filled-new-array {v0, p1, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/ns/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 403
    const-string p1, "g"

    const-string v0, "ns"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 404
    invoke-static {}, Lru/stalker/ns/SocialApi;->-$$Nest$sfgetappCtx()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 405
    invoke-static {p1}, Lru/stalker/ns/SocialApi;->legendOn(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "caps"

    const-string v0, "legend,legend2"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 406
    :cond_2
    sget-object p1, Lru/stalker/ns/SocialApi;->legendBeat:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 407
    const-string v0, "legend"

    if-eqz p1, :cond_3

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 408
    :cond_3
    const-string p1, "presence"

    invoke-static {p1, p0}, Lru/stalker/ns/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/ns/ShopApi$Reply;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 409
    invoke-virtual {p0}, Lru/stalker/ns/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lru/stalker/ns/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz p1, :cond_4

    .line 410
    iget-object p1, p0, Lru/stalker/ns/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    sput-object p1, Lru/stalker/ns/SocialApi;->legend:Lorg/json/JSONObject;

    .line 411
    iget-object p1, p0, Lru/stalker/ns/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "legendSoon"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    sput-object p1, Lru/stalker/ns/SocialApi;->legendSoon:Lorg/json/JSONObject;

    :cond_4
    if-eqz p0, :cond_5

    .line 414
    iget p0, p0, Lru/stalker/ns/ShopApi$Reply;->code:I

    const/16 p1, 0x194

    if-ne p0, p1, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    const-wide/32 v0, 0x1b7740

    add-long/2addr p0, v0

    invoke-static {p0, p1}, Lru/stalker/ns/SocialApi;->-$$Nest$sfputnoProfileUntil(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 417
    :catch_0
    :cond_5
    invoke-static {}, Lru/stalker/ns/SocialApi;->-$$Nest$smsendStats()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 394
    invoke-static {}, Lru/stalker/ns/SocialApi;->-$$Nest$sfgetrunning()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 395
    :cond_0
    invoke-static {}, Lru/stalker/ns/SocialApi;->-$$Nest$sfgetstate()Ljava/lang/String;

    move-result-object v0

    .line 396
    invoke-static {}, Lru/stalker/ns/SocialApi;->-$$Nest$sfgetlevels()Lru/stalker/ns/SocialApi$LevelSource;

    move-result-object v1

    .line 397
    invoke-static {}, Lru/stalker/ns/SocialApi;->-$$Nest$sfgetio()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    new-instance v3, Lru/stalker/ns/SocialApi$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, v0}, Lru/stalker/ns/SocialApi$1$$ExternalSyntheticLambda0;-><init>(Lru/stalker/ns/SocialApi$LevelSource;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 419
    invoke-static {}, Lru/stalker/ns/SocialApi;->-$$Nest$sfgetmain()Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0xea60

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
