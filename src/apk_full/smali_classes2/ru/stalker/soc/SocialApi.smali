.class final Lru/stalker/soc/SocialApi;
.super Ljava/lang/Object;
.source "SocialApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/SocialApi$LevelSource;
    }
.end annotation


# static fields
.field static final APP_VER:Ljava/lang/String; = "258"

.field static final LEGEND_PREF:Ljava/lang/String; = "legend_on"

.field private static final PERIOD_MS:J = 0xea60L

.field static final PLAQUES_PREF:Ljava/lang/String; = "legend_plaques"

.field static final PLAQUE_SCALE_PREF:Ljava/lang/String; = "plaque_scale"

.field static final PROFILE_PREF:Ljava/lang/String; = "social_profile"

.field static final QUIET_PREF:Ljava/lang/String; = "quiet_play"

.field static final SEED_PREF:Ljava/lang/String; = "social_seed"

.field private static appCtx:Landroid/content/Context;

.field private static cachedId:Ljava/lang/String;

.field private static cachedKey:Ljava/lang/String;

.field private static cachedOwn:Ljava/lang/String;

.field private static cachedSeed:Ljava/lang/String;

.field private static final io:Ljava/util/concurrent/ExecutorService;

.field static volatile legend:Lorg/json/JSONObject;

.field static volatile legendBeat:Ljava/lang/String;

.field static volatile legendPaid:Lorg/json/JSONArray;

.field static volatile legendSoon:Lorg/json/JSONObject;

.field private static levels:Lru/stalker/soc/SocialApi$LevelSource;

.field private static final main:Landroid/os/Handler;

.field private static volatile noProfileUntil:J

.field static volatile profileChangedAt:J

.field private static running:Z

.field private static sentMpEnd:Ljava/lang/String;

.field private static sentMpLive:Ljava/lang/String;

.field private static sentMpLiveAt:J

.field private static sentSeq:I

.field private static sentSession:Ljava/lang/String;

.field static shopDir:Ljava/io/File;

.field private static state:Ljava/lang/String;

.field static volatile statsFile:Ljava/io/File;

.field private static final tick:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$y4XUw_Mn03BlDityWg3-f3ce6z0()V
    .locals 0

    invoke-static {}, Lru/stalker/soc/SocialApi;->sendStats()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetappCtx()Landroid/content/Context;
    .locals 1

    sget-object v0, Lru/stalker/soc/SocialApi;->appCtx:Landroid/content/Context;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetio()Ljava/util/concurrent/ExecutorService;
    .locals 1

    sget-object v0, Lru/stalker/soc/SocialApi;->io:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetlevels()Lru/stalker/soc/SocialApi$LevelSource;
    .locals 1

    sget-object v0, Lru/stalker/soc/SocialApi;->levels:Lru/stalker/soc/SocialApi$LevelSource;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmain()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lru/stalker/soc/SocialApi;->main:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetnoProfileUntil()J
    .locals 2

    sget-wide v0, Lru/stalker/soc/SocialApi;->noProfileUntil:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetrunning()Z
    .locals 1

    sget-boolean v0, Lru/stalker/soc/SocialApi;->running:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetstate()Ljava/lang/String;
    .locals 1

    sget-object v0, Lru/stalker/soc/SocialApi;->state:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputnoProfileUntil(J)V
    .locals 0

    sput-wide p0, Lru/stalker/soc/SocialApi;->noProfileUntil:J

    return-void
.end method

.method static bridge synthetic -$$Nest$smsendStats()V
    .locals 0

    invoke-static {}, Lru/stalker/soc/SocialApi;->sendStats()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 376
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/SocialApi;->io:Ljava/util/concurrent/ExecutorService;

    .line 377
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lru/stalker/soc/SocialApi;->main:Landroid/os/Handler;

    .line 390
    new-instance v0, Lru/stalker/soc/SocialApi$1;

    invoke-direct {v0}, Lru/stalker/soc/SocialApi$1;-><init>()V

    sput-object v0, Lru/stalker/soc/SocialApi;->tick:Ljava/lang/Runnable;

    const/4 v0, -0x1

    .line 474
    sput v0, Lru/stalker/soc/SocialApi;->sentSeq:I

    .line 584
    const-string v0, ""

    sput-object v0, Lru/stalker/soc/SocialApi;->sentMpEnd:Ljava/lang/String;

    sput-object v0, Lru/stalker/soc/SocialApi;->sentMpLive:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static base()Ljava/lang/String;
    .locals 3

    .line 214
    sget-object v0, Lru/stalker/soc/SocialApi;->shopDir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/soc/ShopApi;->base(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 215
    const-string v1, "/shop/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "social/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "https://stalker-mobile.ru/api/social/"

    return-object v0
.end method

.method static varargs body([Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 4

    .line 293
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 295
    :try_start_0
    const-string v1, "id"

    sget-object v2, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 296
    const-string v1, "g"

    const-string v2, "soc"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    .line 297
    array-length v3, p0

    if-ge v2, v3, :cond_0

    aget-object v3, p0, v1

    check-cast v3, Ljava/lang/String;

    aget-object v2, p0, v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method static declared-synchronized borrowed(Landroid/content/Context;)Z
    .locals 2

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    .line 204
    :try_start_0
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lru/stalker/soc/SocialApi;->ownId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/lit8 p0, p0, 0x1

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static bytes(Ljava/lang/String;)[B
    .locals 3

    const/4 v0, 0x0

    .line 239
    :try_start_0
    invoke-static {}, Lru/stalker/soc/SocialApi;->base()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/soc/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v1, 0x1f40

    .line 241
    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x4e20

    .line 242
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 244
    const-class v1, Lru/stalker/soc/SocialApi;

    monitor-enter v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    sget-object v2, Lru/stalker/soc/SocialApi;->cachedKey:Ljava/lang/String;

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v2, :cond_0

    .line 245
    :try_start_3
    const-string v1, "X-Social-Key"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    :cond_0
    const-string v1, "X-App-Ver"

    const-string v2, "258"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_1

    .line 250
    :try_start_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    return-object v0

    .line 248
    :cond_1
    :try_start_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :try_start_6
    invoke-static {v1}, Lru/stalker/soc/SocialApi;->readAll(Ljava/io/InputStream;)[B

    move-result-object v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v1, :cond_2

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 250
    :cond_2
    :try_start_8
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    return-object v2

    :catchall_0
    move-exception v2

    if-eqz v1, :cond_3

    .line 248
    :try_start_9
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_a
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_2
    move-exception v2

    .line 244
    :try_start_b
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :try_start_c
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :catchall_3
    move-exception v1

    .line 250
    :try_start_d
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 251
    throw v1
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_0

    :catch_0
    return-object v0
.end method

.method private static call(Ljava/lang/String;Lorg/json/JSONObject;[B)Lru/stalker/soc/ShopApi$Reply;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x4e20

    .line 315
    invoke-static {p0, p1, p2, v0}, Lru/stalker/soc/SocialApi;->call(Ljava/lang/String;Lorg/json/JSONObject;[BI)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p0

    return-object p0
.end method

.method private static call(Ljava/lang/String;Lorg/json/JSONObject;[BI)Lru/stalker/soc/ShopApi$Reply;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    .line 318
    invoke-static {p0}, Lru/stalker/soc/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    const/16 v1, 0x1f40

    .line 320
    :try_start_0
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 321
    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 322
    const-string p3, "Accept"

    const-string v1, "application/json"

    invoke-virtual {p0, p3, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    const-class p3, Lru/stalker/soc/SocialApi;

    monitor-enter p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    :try_start_1
    sget-object v1, Lru/stalker/soc/SocialApi;->cachedKey:Ljava/lang/String;

    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v1, :cond_0

    .line 325
    :try_start_2
    const-string p3, "X-Social-Key"

    invoke-virtual {p0, p3, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    :cond_0
    const-string p3, "X-App-Ver"

    const-string v1, "258"

    invoke-virtual {p0, p3, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    invoke-static {}, Lru/stalker/soc/ShopApi;->key()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 328
    const-string v1, "X-Shop-Key"

    invoke-virtual {p0, v1, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-nez p1, :cond_2

    if-eqz p2, :cond_5

    .line 330
    :cond_2
    const-string p3, "POST"

    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 p3, 0x1

    .line 331
    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 332
    const-string p3, "Content-Type"

    if-eqz p2, :cond_3

    const-string v1, "image/png"

    goto :goto_0

    :cond_3
    const-string v1, "application/json; charset=utf-8"

    :goto_0
    invoke-virtual {p0, p3, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    if-eqz p2, :cond_4

    goto :goto_1

    .line 334
    :cond_4
    :try_start_3
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    :goto_1
    invoke-virtual {p3, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p3, :cond_5

    .line 335
    :try_start_4
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    .line 337
    :cond_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p2, 0x190

    if-lt p1, p2, :cond_6

    .line 338
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_2

    :cond_6
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 339
    :goto_2
    const-string p3, ""
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    if-eqz p2, :cond_8

    .line 342
    :try_start_5
    new-instance p3, Ljava/lang/String;

    invoke-static {p2}, Lru/stalker/soc/SocialApi;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p3, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz p2, :cond_8

    .line 343
    :try_start_6
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_4

    :catchall_0
    move-exception p1

    if-eqz p2, :cond_7

    .line 341
    :try_start_7
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p2

    :try_start_8
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 347
    :cond_8
    :goto_4
    :try_start_9
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_9

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    goto :goto_5

    :cond_9
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_5

    .line 349
    :catch_0
    :try_start_a
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :goto_5
    const/16 p3, 0x1f4

    if-lt p1, p3, :cond_b

    const/16 p3, 0x1f6

    if-eq p1, p3, :cond_b

    const/16 p3, 0x1f7

    if-ne p1, p3, :cond_a

    goto :goto_6

    .line 351
    :cond_a
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 352
    :cond_b
    :goto_6
    new-instance p3, Lru/stalker/soc/ShopApi$Reply;

    invoke-direct {p3, p1, p2}, Lru/stalker/soc/ShopApi$Reply;-><init>(ILorg/json/JSONObject;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 354
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p3

    :catchall_2
    move-exception p1

    if-eqz p3, :cond_c

    .line 333
    :try_start_b
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception p2

    :try_start_c
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_7
    throw p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_4
    move-exception p1

    .line 324
    :try_start_d
    monitor-exit p3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :try_start_e
    throw p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    :catchall_5
    move-exception p1

    .line 354
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 355
    throw p1
.end method

.method static error(Lru/stalker/soc/ShopApi$Reply;)Ljava/lang/String;
    .locals 3

    .line 360
    iget-object v0, p0, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "error"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 361
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget p0, p0, Lru/stalker/soc/ShopApi$Reply;->code:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 362
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/4 v1, 0x0

    const/4 v2, -0x1

    sparse-switch p0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string p0, "no profile"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v2, 0x8

    goto/16 :goto_0

    :sswitch_1
    const-string p0, "slow down"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x7

    goto :goto_0

    :sswitch_2
    const-string p0, "price"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x6

    goto :goto_0

    :sswitch_3
    const-string p0, "funds"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_4
    const-string p0, "item"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_5
    const-string p0, "qty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_6
    const-string p0, "key"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_7
    const-string p0, "not found"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_8
    const-string p0, "banned"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    move v2, v1

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 372
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result p0

    if-nez p0, :cond_b

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v1, 0x7f

    if-le p0, v1, :cond_a

    goto :goto_1

    :cond_a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    :goto_1
    return-object v0

    .line 371
    :pswitch_0
    const-string p0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0441\u043e\u0437\u0434\u0430\u0439\u0442\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    return-object p0

    .line 366
    :pswitch_1
    const-string p0, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u0447\u0430\u0441\u0442\u043e \u2014 \u043f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u043d\u0435\u043c\u043d\u043e\u0433\u043e"

    return-object p0

    .line 368
    :pswitch_2
    const-string p0, "\u0426\u0435\u043d\u0430 \u0438\u0437\u043c\u0435\u043d\u0438\u043b\u0430\u0441\u044c \u2014 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043c\u0430\u0433\u0430\u0437\u0438\u043d \u0437\u0430\u043d\u043e\u0432\u043e"

    return-object p0

    .line 363
    :pswitch_3
    const-string p0, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    return-object p0

    .line 370
    :pswitch_4
    const-string p0, "\u042d\u0442\u043e\u0433\u043e \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u0430 \u043d\u0435\u0442 \u0432 \u043f\u0440\u043e\u0434\u0430\u0436\u0435"

    return-object p0

    .line 369
    :pswitch_5
    const-string p0, "\u0421\u0442\u043e\u043b\u044c\u043a\u043e \u0437\u0430 \u0440\u0430\u0437 \u043d\u0435\u043b\u044c\u0437\u044f"

    return-object p0

    .line 364
    :pswitch_6
    const-string p0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0443"

    return-object p0

    .line 367
    :pswitch_7
    const-string p0, "\u041d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e"

    return-object p0

    .line 365
    :pswitch_8
    const-string p0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u0437\u0430\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u043d"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x533a80e2 -> :sswitch_8
        -0xb36540b -> :sswitch_7
        0x19e5f -> :sswitch_6
        0x1b6b6 -> :sswitch_5
        0x317b13 -> :sswitch_4
        0x5d4364e -> :sswitch_3
        0x65fb149 -> :sswitch_2
        0x2a934361 -> :sswitch_1
        0x2aeee24a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static get(Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 224
    invoke-static {}, Lru/stalker/soc/SocialApi;->base()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lru/stalker/soc/SocialApi;->call(Ljava/lang/String;Lorg/json/JSONObject;[B)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized id(Landroid/content/Context;)Ljava/lang/String;
    .locals 9

    const-string v0, "stalker-social-key:"

    const-string v1, "stalker-social:"

    const-class v2, Lru/stalker/soc/SocialApi;

    monitor-enter v2

    .line 132
    :try_start_0
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->seedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "social_seed"

    const-string v5, ""

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 133
    sget-object v4, Lru/stalker/soc/SocialApi;->cachedSeed:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    .line 134
    sput-object v3, Lru/stalker/soc/SocialApi;->cachedSeed:Ljava/lang/String;

    .line 135
    sput-object v5, Lru/stalker/soc/SocialApi;->cachedOwn:Ljava/lang/String;

    .line 137
    :cond_0
    sget-object v4, Lru/stalker/soc/SocialApi;->cachedOwn:Ljava/lang/String;

    const/4 v6, 0x4

    if-nez v4, :cond_5

    .line 138
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v7, "android_id"

    invoke-static {v4, v7}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 139
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "9774d56d682e549c"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 140
    :cond_1
    const-string v4, "launcher"

    invoke-virtual {p0, v4, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/soc/CrashReporter;->installId(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v4

    .line 141
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    const-string v8, ".*\\.guest\\d*"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 142
    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "#"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 143
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/soc/SocialApi;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/16 v7, 0x28

    invoke-virtual {v1, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lru/stalker/soc/SocialApi;->cachedOwn:Ljava/lang/String;

    .line 144
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/SocialApi;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/SocialApi;->cachedKey:Ljava/lang/String;

    .line 149
    :cond_5
    const-string v0, "launcher"

    invoke-virtual {p0, v0, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "social_profile"

    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 150
    const-string v0, "[0-9a-f]{40}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    :cond_6
    sget-object p0, Lru/stalker/soc/SocialApi;->cachedOwn:Ljava/lang/String;

    :goto_0
    sput-object p0, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    monitor-exit v2

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static init(Landroid/content/Context;Ljava/io/File;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 124
    sput-object p1, Lru/stalker/soc/SocialApi;->shopDir:Ljava/io/File;

    .line 125
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lru/stalker/soc/SocialApi;->appCtx:Landroid/content/Context;

    .line 126
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    .line 127
    invoke-static {p0}, Lru/stalker/soc/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    return-void
.end method

.method static declared-synchronized key()Ljava/lang/String;
    .locals 2

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    .line 219
    :try_start_0
    sget-object v1, Lru/stalker/soc/SocialApi;->cachedKey:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static legendOn(Landroid/content/Context;)Z
    .locals 2

    .line 44
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "legend_on"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static mpKey(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    .line 587
    const-string v0, "r"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "n"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "end"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static otherGame(Lorg/json/JSONObject;)Z
    .locals 2

    .line 466
    const-string v0, "g"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 468
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "soc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static declared-synchronized ownId(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    .line 198
    :try_start_0
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    .line 199
    sget-object p0, Lru/stalker/soc/SocialApi;->cachedOwn:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static plaqueScale(Landroid/content/Context;)F
    .locals 2

    .line 79
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "plaque_scale"

    const/16 v1, 0x64

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x82

    .line 80
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x50

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    return p0
.end method

.method static plaquesOn(Landroid/content/Context;)Z
    .locals 2

    .line 56
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->quiet(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "legend_plaques"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static pokeLegend()V
    .locals 2

    .line 441
    sget-boolean v0, Lru/stalker/soc/SocialApi;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 442
    :cond_0
    sget-object v0, Lru/stalker/soc/SocialApi;->main:Landroid/os/Handler;

    sget-object v1, Lru/stalker/soc/SocialApi;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 443
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static pokePresence()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 432
    sput-wide v0, Lru/stalker/soc/SocialApi;->noProfileUntil:J

    .line 433
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lru/stalker/soc/SocialApi;->profileChangedAt:J

    .line 434
    sget-boolean v0, Lru/stalker/soc/SocialApi;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 435
    :cond_0
    sget-object v0, Lru/stalker/soc/SocialApi;->main:Landroid/os/Handler;

    sget-object v1, Lru/stalker/soc/SocialApi;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 436
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    invoke-static {}, Lru/stalker/soc/SocialApi;->base()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lru/stalker/soc/SocialApi;->call(Ljava/lang/String;Lorg/json/JSONObject;[B)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p0

    return-object p0
.end method

.method private static postMp(Ljava/lang/String;Lorg/json/JSONObject;Z)Lru/stalker/soc/ShopApi$Reply;
    .locals 3

    const-string v0, "\u0438\u0442\u043e\u0433\u0438 \u0431\u043e\u044f: \u043e\u0442\u043a\u0430\u0437 "

    .line 601
    :try_start_0
    const-string v1, "id"

    sget-object v2, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 602
    const-string v1, "room"

    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p2, :cond_0

    .line 603
    const-string p0, "x"

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 604
    :cond_0
    const-string p0, "mp"

    invoke-static {p0, p1}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 607
    invoke-virtual {p0}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p2

    if-nez p2, :cond_2

    .line 608
    iget p2, p0, Lru/stalker/soc/ShopApi$Reply;->code:I

    invoke-static {p0}, Lru/stalker/soc/SocialApi;->error(Lru/stalker/soc/ShopApi$Reply;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "end"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, " (\u043a\u043e\u043d\u0435\u0446 \u0431\u043e\u044f)"

    goto :goto_0

    :cond_1
    const-string p1, ""

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static postSlow(Ljava/lang/String;Lorg/json/JSONObject;I)Lru/stalker/soc/ShopApi$Reply;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 312
    invoke-static {}, Lru/stalker/soc/SocialApi;->base()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lru/stalker/soc/SocialApi;->call(Ljava/lang/String;Lorg/json/JSONObject;[BI)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p0

    return-object p0
.end method

.method static q(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 304
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method static quiet(Landroid/content/Context;)Z
    .locals 2

    .line 68
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "quiet_play"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static ratingRules(Z)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_0

    .line 97
    const-string v0, " \u0438 \u0441 \u043c\u043e\u0434\u0430\u043c\u0438 \u0438\u0437 \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0430 \u00ab\u041c\u043e\u0434\u044b\u00bb \u2192 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0441\u043a\u0430\u0447\u0430\u043b \u0438 \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u043b \u0441\u0430\u043c \u043b\u0430\u0443\u043d\u0447\u0435\u0440 (\u043f\u043e\u0441\u0442\u0430\u0432\u043b\u0435\u043d\u043d\u044b\u0435 \u0434\u043e 20.11 \u2014 \u043f\u0435\u0440\u0435\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0438\u0437 \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0430). \u041c\u043e\u0434\u044b \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0430, \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u044b\u0435 \u0432 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435, \u0437\u0430\u0441\u0447\u0438\u0442\u044b\u0432\u0430\u044e\u0442\u0441\u044f, \u0435\u0441\u043b\u0438 \u0432 \u043d\u0438\u0445 \u0442\u043e\u043b\u044c\u043a\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b, \u043c\u043e\u0434\u0435\u043b\u0438 \u0438 \u0437\u0432\u0443\u043a\u0438."

    goto :goto_0

    .line 100
    :cond_0
    const-string v0, ". \u041c\u043e\u0434\u044b, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0441\u0442\u0430\u0432\u0438\u0442 \u0441\u0430\u043c \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041c\u043e\u0434\u044b\u00bb (\u00ab\u0424\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u00bb, \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u00bb), \u0442\u043e\u0436\u0435 \u0437\u0430\u0441\u0447\u0438\u0442\u044b\u0432\u0430\u044e\u0442\u0441\u044f."

    .line 102
    :goto_0
    const-string v1, ""

    if-eqz p0, :cond_1

    const-string v2, " (\u0441\u0432\u043e\u0439 \u0430\u0440\u0445\u0438\u0432 \u0447\u0435\u0440\u0435\u0437 \u00ab\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0434\u00bb, \u0438\u0437\u043c\u0435\u043d\u0451\u043d\u043d\u044b\u0435 \u0444\u0430\u0439\u043b\u044b \u043c\u043e\u0434\u0430, \u043c\u043e\u0434 \u043d\u0435 \u0438\u0437 \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0430)"

    goto :goto_1

    :cond_1
    move-object v2, v1

    :goto_1
    if-eqz p0, :cond_2

    .line 105
    const-string v1, ", MCM"

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "\u0427\u0422\u041e \u0418\u0414\u0401\u0422 \u0412 \u0420\u0415\u0419\u0422\u0418\u041d\u0413\n\u041e\u043f\u044b\u0442, \u0440\u0435\u0439\u0442\u0438\u043d\u0433, \u043c\u0435\u0434\u0430\u043b\u0438, \u043a\u043e\u043d\u0442\u0440\u0430\u043a\u0442\u044b \u0438 \u0441\u0435\u0437\u043e\u043d \u0437\u0430\u0441\u0447\u0438\u0442\u044b\u0432\u0430\u044e\u0442\u0441\u044f \u0437\u0430 \u0438\u0433\u0440\u0443 \u0431\u0435\u0437 \u0441\u0442\u043e\u0440\u043e\u043d\u043d\u0438\u0445 \u043c\u043e\u0434\u043e\u0432"

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n\u00ab\u0421 \u041c\u041e\u0414\u0410\u041c\u0418\u00bb \u2014 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u0438\u0433\u0440\u0430 \u0431\u044b\u043b\u0430 \u0441 \u043c\u043e\u0434\u0430\u043c\u0438, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u043d\u0435 \u0437\u0430\u0441\u0447\u0438\u0442\u044b\u0432\u0430\u044e\u0442\u0441\u044f"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". \u042d\u0442\u043e \u043d\u0435 \u043d\u0430\u043a\u0430\u0437\u0430\u043d\u0438\u0435: \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0442\u0430\u043a\u0438\u0435 \u043c\u043e\u0434\u044b \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041c\u043e\u0434\u044b\u00bb \u2014 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0430\u044f \u0438\u0433\u0440\u0430 \u0431\u0435\u0437 \u043d\u0438\u0445 \u0441\u043d\u043e\u0432\u0430 \u043f\u043e\u0439\u0434\u0451\u0442 \u0432 \u0440\u0435\u0439\u0442\u0438\u043d\u0433.\n\n\u00ab\u0412\u041d\u0415 \u0420\u0415\u0419\u0422\u0418\u041d\u0413\u0410\u00bb \u2014 \u043f\u043e\u043c\u0435\u0442\u043a\u0430 \u043f\u043e\u0434\u043e\u0437\u0440\u0435\u043d\u0438\u044f \u0432 \u0447\u0438\u0442\u0430\u0445: \u043a\u043e\u043d\u0441\u043e\u043b\u044c, \u043e\u0442\u043b\u0430\u0434\u043e\u0447\u043d\u043e\u0435 \u043c\u0435\u043d\u044e, \u0443\u0441\u043a\u043e\u0440\u0435\u043d\u0438\u0435 \u0432\u0440\u0435\u043c\u0435\u043d\u0438, \u0437\u0430\u043d\u0438\u0436\u0435\u043d\u043d\u044b\u0435 \u0440\u0430\u0437\u0431\u0440\u043e\u0441 \u0438\u043b\u0438 \u0438\u0437\u043d\u043e\u0441 \u043e\u0440\u0443\u0436\u0438\u044f \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 (user.ltx"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "). \u0421\u0430\u043c\u0430 \u043e\u043d\u0430 \u043d\u0435 \u0441\u043d\u0438\u043c\u0430\u0435\u0442\u0441\u044f \u2014 \u043d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u043e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u0438\u0437 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 \u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u0441\u0432\u043e\u0439 \u043d\u0438\u043a.\n\n\u0418\u0442\u043e\u0433\u0438 \u043f\u0440\u0438\u043d\u0438\u043c\u0430\u044e\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u043e\u0442 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 1.0.51 \u0438 \u043d\u043e\u0432\u0435\u0435: \u0435\u0441\u043b\u0438 \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0437\u0430\u0441\u0447\u0438\u0442\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u2014 \u0441\u043d\u0430\u0447\u0430\u043b\u0430 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0435\u0441\u044c."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 618
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 619
    new-array v1, v1, [B

    .line 621
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 622
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readMp(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 5

    .line 590
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 591
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 592
    :try_start_1
    new-instance p0, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/soc/SocialApi;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 593
    const-string v2, "r"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "sig"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_2

    :cond_1
    move-object p0, v1

    .line 594
    :cond_2
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 591
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-object v1
.end method

.method static declared-synchronized resetMp(Ljava/io/File;)V
    .locals 3

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    .line 576
    :try_start_0
    const-string v1, ""

    sput-object v1, Lru/stalker/soc/SocialApi;->sentMpLive:Ljava/lang/String;

    sput-object v1, Lru/stalker/soc/SocialApi;->sentMpEnd:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 577
    sput-wide v1, Lru/stalker/soc/SocialApi;->sentMpLiveAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    .line 578
    monitor-exit v0

    return-void

    .line 579
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/File;

    const-string v2, "mp.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 580
    new-instance v1, Ljava/io/File;

    const-string v2, "mp_end.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 581
    new-instance v1, Ljava/io/File;

    const-string v2, "mp_ranks.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 582
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method static seed(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 176
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->seedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "social_seed"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static seedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 171
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized sendMp(Ljava/lang/String;Ljava/io/File;Z)Lorg/json/JSONObject;
    .locals 8

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p1, :cond_5

    if-eqz p0, :cond_5

    .line 550
    :try_start_0
    sget-object v2, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 552
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "mp_end.json"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    const-string v4, "mp.json"

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 553
    invoke-static {v2}, Lru/stalker/soc/SocialApi;->readMp(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 554
    invoke-static {p1}, Lru/stalker/soc/SocialApi;->mpKey(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lru/stalker/soc/SocialApi;->sentMpEnd:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x0

    .line 555
    invoke-static {p0, p1, v2}, Lru/stalker/soc/SocialApi;->postMp(Ljava/lang/String;Lorg/json/JSONObject;Z)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 556
    invoke-virtual {v2}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v4

    if-nez v4, :cond_1

    iget v4, v2, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 v5, 0x190

    if-eq v4, v5, :cond_1

    iget v4, v2, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 v5, 0x193

    if-ne v4, v5, :cond_2

    .line 557
    :cond_1
    invoke-static {p1}, Lru/stalker/soc/SocialApi;->mpKey(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lru/stalker/soc/SocialApi;->sentMpEnd:Ljava/lang/String;

    .line 558
    invoke-virtual {v2}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, v2, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz p1, :cond_2

    iget-object p1, v2, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "points"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object v1, v2, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    .line 561
    :cond_2
    invoke-static {v3}, Lru/stalker/soc/SocialApi;->readMp(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object p1

    .line 562
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    if-eqz p1, :cond_4

    .line 563
    invoke-static {p1}, Lru/stalker/soc/SocialApi;->mpKey(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lru/stalker/soc/SocialApi;->sentMpLive:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    if-nez p2, :cond_3

    sget-wide v4, Lru/stalker/soc/SocialApi;->sentMpLiveAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x7530

    cmp-long v4, v4, v6

    if-lez v4, :cond_4

    .line 564
    :cond_3
    invoke-static {p0, p1, p2}, Lru/stalker/soc/SocialApi;->postMp(Ljava/lang/String;Lorg/json/JSONObject;Z)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 566
    invoke-static {p1}, Lru/stalker/soc/SocialApi;->mpKey(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lru/stalker/soc/SocialApi;->sentMpLive:Ljava/lang/String;

    .line 567
    sput-wide v2, Lru/stalker/soc/SocialApi;->sentMpLiveAt:J

    if-eqz p2, :cond_4

    .line 568
    invoke-virtual {p0}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "points"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    if-nez v1, :cond_4

    iget-object v1, p0, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 571
    :cond_4
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 550
    :cond_5
    :goto_0
    monitor-exit v0

    return-object v1
.end method

.method private static declared-synchronized sendStats()V
    .locals 10

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    .line 478
    :try_start_0
    sget-object v1, Lru/stalker/soc/SocialApi;->statsFile:Ljava/io/File;

    if-eqz v1, :cond_c

    .line 479
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_c

    sget-object v2, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 482
    :cond_0
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-static {v2}, Lru/stalker/soc/SocialApi;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 483
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 484
    const-string v1, "s"

    const-string v3, ""

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 485
    const-string v3, "n"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 486
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    sget-object v5, Lru/stalker/soc/SocialApi;->sentSession:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    sget v5, Lru/stalker/soc/SocialApi;->sentSeq:I

    if-gt v3, v5, :cond_1

    goto/16 :goto_3

    .line 487
    :cond_1
    invoke-static {v2}, Lru/stalker/soc/SocialApi;->otherGame(Lorg/json/JSONObject;)Z

    move-result v5
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v5, :cond_2

    monitor-exit v0

    return-void

    .line 488
    :cond_2
    :try_start_4
    const-string v5, "id"

    invoke-static {v2}, Lru/stalker/soc/SocialApi;->signedId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 489
    const-string v5, "g"

    const-string v6, "g"

    const-string v7, ""

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "soc"

    goto :goto_0

    :cond_3
    const-string v6, "g"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_0
    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 490
    const-string v5, "stats"

    invoke-static {v5, v2}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v5

    .line 491
    invoke-virtual {v5}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v6

    if-nez v6, :cond_4

    iget v6, v5, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 v7, 0x190

    if-ne v6, v7, :cond_5

    .line 492
    :cond_4
    sput-object v1, Lru/stalker/soc/SocialApi;->sentSession:Ljava/lang/String;

    .line 493
    sput v3, Lru/stalker/soc/SocialApi;->sentSeq:I

    .line 496
    :cond_5
    const-string v6, "ev"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 497
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    :goto_1
    if-eqz v6, :cond_7

    .line 498
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v4, v8, :cond_7

    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "v:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 v8, 0x20

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 499
    :cond_7
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_9

    sget-object v4, Lru/stalker/soc/SocialApi;->shopDir:Ljava/io/File;

    const-string v6, "fl"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v7

    if-eqz v7, :cond_8

    const-string v7, "\u043f\u0440\u0438\u043d\u044f\u0442\u043e"

    goto :goto_2

    :cond_8
    iget v7, v5, Lru/stalker/soc/ShopApi$Reply;->code:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u043a\u043e\u0434 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "stats: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " fl="

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2192 "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lru/stalker/soc/LiveSync;->log(Ljava/io/File;Ljava/lang/String;)V

    .line 500
    :cond_9
    invoke-virtual {v5}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, v5, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz v1, :cond_b

    iget-object v1, v5, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "legend"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_b

    iget-object v1, v5, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "legend"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    sput-object v1, Lru/stalker/soc/SocialApi;->legendPaid:Lorg/json/JSONArray;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_5

    .line 486
    :cond_a
    :goto_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 482
    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catch_0
    move-exception v1

    .line 502
    :try_start_7
    sget-object v2, Lru/stalker/soc/SocialApi;->shopDir:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "stats: \u043d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e \u2014 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lru/stalker/soc/LiveSync;->log(Ljava/io/File;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 504
    :cond_b
    :goto_5
    monitor-exit v0

    return-void

    .line 479
    :cond_c
    :goto_6
    monitor-exit v0

    return-void

    :catchall_2
    move-exception v1

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw v1
.end method

.method static declared-synchronized sendStatsLive()Lorg/json/JSONArray;
    .locals 11

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    .line 511
    :try_start_0
    sget-object v1, Lru/stalker/soc/SocialApi;->statsFile:Ljava/io/File;

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    .line 512
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_d

    sget-object v3, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v3, :cond_0

    goto/16 :goto_5

    .line 515
    :cond_0
    :try_start_1
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-static {v3}, Lru/stalker/soc/SocialApi;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 516
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v1, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 517
    const-string v1, "s"

    const-string v4, ""

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 518
    const-string v4, "n"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 519
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_c

    sget-object v6, Lru/stalker/soc/SocialApi;->sentSession:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    sget v6, Lru/stalker/soc/SocialApi;->sentSeq:I

    if-gt v4, v6, :cond_1

    goto/16 :goto_3

    .line 520
    :cond_1
    invoke-static {v3}, Lru/stalker/soc/SocialApi;->otherGame(Lorg/json/JSONObject;)Z

    move-result v6
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v6, :cond_2

    monitor-exit v0

    return-object v2

    .line 521
    :cond_2
    :try_start_4
    const-string v6, "id"

    invoke-static {v3}, Lru/stalker/soc/SocialApi;->signedId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 522
    const-string v6, "g"

    const-string v7, "g"

    const-string v8, ""

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v7, "soc"

    goto :goto_0

    :cond_3
    const-string v7, "g"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_0
    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 523
    const-string v6, "medals"

    const/4 v7, 0x1

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 524
    const-string v6, "stats"

    invoke-static {v6, v3}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v6

    .line 525
    invoke-virtual {v6}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v7

    if-nez v7, :cond_4

    iget v7, v6, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 v8, 0x190

    if-ne v7, v8, :cond_5

    .line 526
    :cond_4
    sput-object v1, Lru/stalker/soc/SocialApi;->sentSession:Ljava/lang/String;

    .line 527
    sput v4, Lru/stalker/soc/SocialApi;->sentSeq:I

    .line 530
    :cond_5
    const-string v7, "ev"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 531
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    :goto_1
    if-eqz v7, :cond_7

    .line 532
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v5, v9, :cond_7

    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "v:"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6

    const/16 v9, 0x20

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 533
    :cond_7
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_9

    sget-object v5, Lru/stalker/soc/SocialApi;->shopDir:Ljava/io/File;

    const-string v7, "fl"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v8

    if-eqz v8, :cond_8

    const-string v8, "\u043f\u0440\u0438\u043d\u044f\u0442\u043e"

    goto :goto_2

    :cond_8
    iget v8, v6, Lru/stalker/soc/ShopApi$Reply;->code:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u043a\u043e\u0434 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "stats: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " fl="

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2192 "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lru/stalker/soc/LiveSync;->log(Ljava/io/File;Ljava/lang/String;)V

    .line 534
    :cond_9
    invoke-virtual {v6}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, v6, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz v1, :cond_a

    iget-object v1, v6, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "legend"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v1, v6, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "legend"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    sput-object v1, Lru/stalker/soc/SocialApi;->legendPaid:Lorg/json/JSONArray;

    .line 535
    :cond_a
    invoke-virtual {v6}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, v6, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "medals"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_b
    monitor-exit v0

    return-object v2

    .line 519
    :cond_c
    :goto_3
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception v1

    .line 515
    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v3

    :try_start_6
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 537
    :catch_0
    monitor-exit v0

    return-object v2

    .line 512
    :cond_d
    :goto_5
    monitor-exit v0

    return-object v2

    :catchall_2
    move-exception v1

    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw v1
.end method

.method static setPlaques(Landroid/content/Context;Z)V
    .locals 2

    .line 84
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "legend_plaques"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static setQuiet(Landroid/content/Context;Z)V
    .locals 2

    .line 72
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "quiet_play"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static sha256(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 627
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 628
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 629
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    const-string v4, "%02x"

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 630
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 632
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static signedId(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2

    .line 158
    const-string v0, "sid"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 159
    const-string v0, "[0-9a-f]{40}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;

    return-object p0
.end method

.method static site(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 233
    invoke-static {}, Lru/stalker/soc/SocialApi;->base()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/social/"

    const-string v2, "/"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lru/stalker/soc/SocialApi;->call(Ljava/lang/String;Lorg/json/JSONObject;[B)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized startFresh(Landroid/content/Context;)V
    .locals 5

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    .line 180
    :try_start_0
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1}, Ljava/security/SecureRandom;->nextLong()J

    move-result-wide v1

    const-wide/high16 v3, -0x8000000000000000L

    or-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    .line 181
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->seedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "social_seed"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "social_profile"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const/4 v1, 0x0

    .line 182
    sput-object v1, Lru/stalker/soc/SocialApi;->cachedOwn:Ljava/lang/String;

    .line 183
    sput-object v1, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;

    .line 184
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static startPresence(Ljava/lang/String;Lru/stalker/soc/SocialApi$LevelSource;)V
    .locals 0

    .line 423
    sput-object p0, Lru/stalker/soc/SocialApi;->state:Ljava/lang/String;

    .line 424
    sput-object p1, Lru/stalker/soc/SocialApi;->levels:Lru/stalker/soc/SocialApi$LevelSource;

    .line 425
    sget-boolean p0, Lru/stalker/soc/SocialApi;->running:Z

    if-eqz p0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x1

    .line 426
    sput-boolean p0, Lru/stalker/soc/SocialApi;->running:Z

    .line 427
    sget-object p0, Lru/stalker/soc/SocialApi;->main:Landroid/os/Handler;

    sget-object p1, Lru/stalker/soc/SocialApi;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static statsNow()V
    .locals 2

    .line 448
    sget-object v0, Lru/stalker/soc/SocialApi;->statsFile:Ljava/io/File;

    if-eqz v0, :cond_0

    sget-object v0, Lru/stalker/soc/SocialApi;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/soc/SocialApi$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lru/stalker/soc/SocialApi$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method static stopPresence()V
    .locals 3

    .line 452
    sget-boolean v0, Lru/stalker/soc/SocialApi;->running:Z

    const/4 v1, 0x0

    .line 453
    sput-boolean v1, Lru/stalker/soc/SocialApi;->running:Z

    .line 454
    sget-object v1, Lru/stalker/soc/SocialApi;->main:Landroid/os/Handler;

    sget-object v2, Lru/stalker/soc/SocialApi;->tick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz v0, :cond_0

    .line 455
    sget-object v0, Lru/stalker/soc/SocialApi;->statsFile:Ljava/io/File;

    if-eqz v0, :cond_0

    sget-object v0, Lru/stalker/soc/SocialApi;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/soc/SocialApi$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lru/stalker/soc/SocialApi$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method static upload(Ljava/lang/String;Ljava/util/Map;[BLjava/lang/String;)Lru/stalker/soc/ShopApi$Reply;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B",
            "Ljava/lang/String;",
            ")",
            "Lru/stalker/soc/ShopApi$Reply;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 259
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "----stalker"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 260
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 261
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 262
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "--"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\r\nContent-Disposition: form-data; name=\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\"\r\n\r\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\r\n"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    goto :goto_0

    .line 263
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "--"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\r\nContent-Disposition: form-data; name=\"file\"; filename=\""

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\"\r\nContent-Type: image/jpeg\r\n\r\n"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 264
    invoke-virtual {v1, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 265
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\r\n--"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "--\r\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 266
    invoke-static {}, Lru/stalker/soc/SocialApi;->base()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/soc/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    const/16 p1, 0x1f40

    .line 268
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const p1, 0xea60

    .line 269
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 270
    const-string p1, "Accept"

    const-string p2, "application/json"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    const-class p1, Lru/stalker/soc/SocialApi;

    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    :try_start_1
    sget-object p2, Lru/stalker/soc/SocialApi;->cachedKey:Ljava/lang/String;

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz p2, :cond_1

    .line 273
    :try_start_2
    const-string p1, "X-Social-Key"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    :cond_1
    const-string p1, "X-App-Ver"

    const-string p2, "258"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    const-string p1, "POST"

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 276
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 277
    const-string p1, "Content-Type"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "multipart/form-data; boundary="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_2

    :try_start_4
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 279
    :cond_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p2, 0x190

    if-lt p1, p2, :cond_3

    .line 280
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 281
    :goto_1
    const-string p3, ""
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    if-eqz p2, :cond_5

    .line 282
    :try_start_5
    new-instance p3, Ljava/lang/String;

    invoke-static {p2}, Lru/stalker/soc/SocialApi;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p3, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz p2, :cond_5

    :try_start_6
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_3

    :catchall_0
    move-exception p1

    if-eqz p2, :cond_4

    :try_start_7
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    :try_start_8
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 284
    :cond_5
    :goto_3
    :try_start_9
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_6

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    goto :goto_4

    :cond_6
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_4

    :catch_0
    :try_start_a
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :goto_4
    const/16 p3, 0x1f4

    if-lt p1, p3, :cond_8

    const/16 p3, 0x1f6

    if-eq p1, p3, :cond_8

    const/16 p3, 0x1f7

    if-ne p1, p3, :cond_7

    goto :goto_5

    .line 285
    :cond_7
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 286
    :cond_8
    :goto_5
    new-instance p3, Lru/stalker/soc/ShopApi$Reply;

    invoke-direct {p3, p1, p2}, Lru/stalker/soc/ShopApi$Reply;-><init>(ILorg/json/JSONObject;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 288
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p3

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_9

    .line 278
    :try_start_b
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception p1

    :try_start_c
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_6
    throw p2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_4
    move-exception p2

    .line 272
    :try_start_d
    monitor-exit p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :try_start_e
    throw p2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    :catchall_5
    move-exception p1

    .line 288
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 289
    throw p1
.end method

.method static declared-synchronized useOwnProfile(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    .line 209
    :try_start_0
    const-string v1, "launcher"

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "social_profile"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 210
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->ownId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 211
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static declared-synchronized useProfile(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-class v0, Lru/stalker/soc/SocialApi;

    monitor-enter v0

    if-eqz p1, :cond_1

    .line 191
    :try_start_0
    const-string v1, "[0-9a-f]{40}"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 192
    :cond_0
    const-string v1, "launcher"

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "social_profile"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 193
    sput-object p1, Lru/stalker/soc/SocialApi;->cachedId:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 191
    :cond_1
    :goto_0
    monitor-exit v0

    return-void
.end method
