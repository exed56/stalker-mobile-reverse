.class final Lru/stalker/anomaly/CoopLog;
.super Ljava/lang/Object;
.source "CoopLog.java"


# static fields
.field private static final CLOCK:Ljava/text/SimpleDateFormat;

.field private static final ENGINE_CHUNK:I = 0x2bf20

.field private static final SIDE_CHUNK:I = 0x9c40

.field private static final TUNNEL_MAX:I = 0x61a80

.field private static activityOff:J

.field private static app:Landroid/content/Context;

.field private static crashPath:Ljava/lang/String;

.field private static engineName:Ljava/lang/String;

.field private static engineOff:J

.field private static logsDir:Ljava/io/File;

.field private static perfOff:J

.field private static relay:Ljava/lang/String;

.field private static role:Ljava/lang/String;

.field private static room:Ljava/lang/String;

.field private static sender:Ljava/lang/Thread;

.field private static seq:I

.field private static session:Ljava/lang/String;

.field private static stateDir:Ljava/io/File;

.field static volatile status:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile stop:Z

.field private static final t0:J

.field private static final tunnel:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sput-object v0, Lru/stalker/anomaly/CoopLog;->tunnel:Ljava/lang/StringBuilder;

    .line 32
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lru/stalker/anomaly/CoopLog;->t0:J

    .line 33
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss.SSS"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lru/stalker/anomaly/CoopLog;->CLOCK:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static chunk(ZLjava/lang/String;)Lorg/json/JSONObject;
    .locals 9

    const-string v0, "\n\u0434\u043e \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438: "

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 121
    :try_start_0
    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v3}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 122
    const-class v4, Lru/stalker/anomaly/CoopLog;

    monitor-enter v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 123
    :try_start_1
    const-string v5, "room"

    sget-object v6, Lru/stalker/anomaly/CoopLog;->room:Ljava/lang/String;

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 124
    const-string v5, "session"

    sget-object v6, Lru/stalker/anomaly/CoopLog;->session:Ljava/lang/String;

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    const-string v5, "role"

    sget-object v6, Lru/stalker/anomaly/CoopLog;->role:Ljava/lang/String;

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 126
    const-string v5, "seq"

    sget v6, Lru/stalker/anomaly/CoopLog;->seq:I

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 127
    const-string v5, "final"

    invoke-virtual {v3, v5, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 128
    const-string p0, "reason"

    invoke-virtual {v3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 129
    const-string p0, "launcher"

    invoke-static {}, Lru/stalker/anomaly/CoopLog;->version()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 130
    sget p0, Lru/stalker/anomaly/CoopLog;->seq:I

    if-nez p0, :cond_0

    const-string p0, "device"

    invoke-static {}, Lru/stalker/anomaly/CoopLog;->device()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 131
    :cond_0
    sget p0, Lru/stalker/anomaly/CoopLog;->seq:I

    const/4 p1, 0x1

    add-int/2addr p0, p1

    sput p0, Lru/stalker/anomaly/CoopLog;->seq:I

    .line 132
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 134
    :try_start_2
    sget-object p0, Lru/stalker/anomaly/CoopLog;->tunnel:Ljava/lang/StringBuilder;

    monitor-enter p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 135
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 136
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 137
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 138
    :try_start_4
    const-string p0, "tunnel"

    invoke-virtual {v3, p0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 139
    const-string p0, "engine"

    invoke-static {}, Lru/stalker/anomaly/CoopLog;->engineTail()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, p0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 140
    const-class p0, Lru/stalker/anomaly/CoopLog;

    monitor-enter p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 141
    :try_start_5
    new-array p1, p1, [J

    sget-wide v4, Lru/stalker/anomaly/CoopLog;->activityOff:J

    aput-wide v4, p1, v2

    .line 142
    const-string v4, "activity"

    sget-object v5, Lru/stalker/anomaly/CoopLog;->logsDir:Ljava/io/File;

    if-nez v5, :cond_1

    move-object v5, v1

    goto :goto_0

    :cond_1
    new-instance v5, Ljava/io/File;

    sget-object v6, Lru/stalker/anomaly/CoopLog;->logsDir:Ljava/io/File;

    const-string v7, "activity.txt"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    const v6, 0x9c40

    invoke-static {v5, p1, v6}, Lru/stalker/anomaly/CoopLog;->readFrom(Ljava/io/File;[JI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 143
    aget-wide v4, p1, v2

    sput-wide v4, Lru/stalker/anomaly/CoopLog;->activityOff:J

    .line 144
    sget-wide v4, Lru/stalker/anomaly/CoopLog;->perfOff:J

    aput-wide v4, p1, v2

    .line 145
    const-string v4, "perf"

    sget-object v5, Lru/stalker/anomaly/CoopLog;->logsDir:Ljava/io/File;

    if-nez v5, :cond_2

    move-object v5, v1

    goto :goto_1

    :cond_2
    new-instance v5, Ljava/io/File;

    sget-object v7, Lru/stalker/anomaly/CoopLog;->logsDir:Ljava/io/File;

    const-string v8, "perf.txt"

    invoke-direct {v5, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_1
    invoke-static {v5, p1, v6}, Lru/stalker/anomaly/CoopLog;->readFrom(Ljava/io/File;[JI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 146
    aget-wide v4, p1, v2

    sput-wide v4, Lru/stalker/anomaly/CoopLog;->perfOff:J

    .line 147
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 148
    :try_start_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 149
    sget-object p1, Lru/stalker/anomaly/CoopLog;->status:Ljava/util/function/Supplier;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    const/16 v2, 0xa

    if-eqz p1, :cond_3

    .line 152
    :try_start_7
    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 154
    :try_start_8
    const-string v4, "\u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435: "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 157
    :cond_3
    :goto_2
    const-string p1, "\u0441\u0435\u0442\u044c: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lru/stalker/anomaly/CoopLog;->network()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    invoke-static {}, Lru/stalker/anomaly/CoopLog;->relayPing()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 159
    const-string p1, "status"

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 160
    invoke-static {}, Lru/stalker/anomaly/CoopLog;->saveState()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    return-object v3

    :catchall_1
    move-exception p1

    .line 147
    :try_start_9
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    throw p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    :catchall_2
    move-exception p1

    .line 137
    :try_start_b
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :try_start_c
    throw p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    :catchall_3
    move-exception p0

    .line 132
    :try_start_d
    monitor-exit v4
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    :try_start_e
    throw p0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0

    :catch_0
    return-object v1
.end method

.method private static device()Lorg/json/JSONObject;
    .locals 8

    .line 223
    :try_start_0
    sget-object v0, Lru/stalker/anomaly/CoopLog;->app:Landroid/content/Context;

    const-string v1, "launcher_anomaly"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "coop"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lru/stalker/anomaly/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    .line 224
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 225
    const-string v2, "device"

    const-string v3, "android"

    const-string v4, "gpu"

    const-string v5, "settings"

    const-string v6, "launcher_version"

    const-string v7, "version_code"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x6

    if-ge v3, v4, :cond_1

    aget-object v4, v2, v3

    .line 226
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v1

    .line 229
    :catch_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method private static engineTail()Ljava/lang/String;
    .locals 6

    .line 169
    sget-object v0, Lru/stalker/anomaly/CoopLog;->logsDir:Ljava/io/File;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->newestLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    .line 170
    const-string v0, ""

    return-object v0

    .line 171
    :cond_1
    const-class v1, Lru/stalker/anomaly/CoopLog;

    monitor-enter v1

    .line 172
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lru/stalker/anomaly/CoopLog;->engineName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    sget-wide v4, Lru/stalker/anomaly/CoopLog;->engineOff:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_3

    .line 173
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lru/stalker/anomaly/CoopLog;->engineName:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 174
    sput-wide v2, Lru/stalker/anomaly/CoopLog;->engineOff:J

    :cond_3
    const/4 v2, 0x1

    .line 176
    new-array v2, v2, [J

    sget-wide v3, Lru/stalker/anomaly/CoopLog;->engineOff:J

    const/4 v5, 0x0

    aput-wide v3, v2, v5

    const v3, 0x2bf20

    .line 177
    invoke-static {v0, v2, v3}, Lru/stalker/anomaly/CoopLog;->readFrom(Ljava/io/File;[JI)Ljava/lang/String;

    move-result-object v0

    .line 178
    aget-wide v3, v2, v5

    sput-wide v3, Lru/stalker/anomaly/CoopLog;->engineOff:J

    .line 179
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    .line 180
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method static ev(Ljava/lang/String;)V
    .locals 8

    .line 48
    const-string v0, "StalkerCoop"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    sget-object v0, Lru/stalker/anomaly/CoopLog;->CLOCK:Ljava/text/SimpleDateFormat;

    monitor-enter v0

    .line 51
    :try_start_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "%s %7.2f %s\n"

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v6, Lru/stalker/anomaly/CoopLog;->t0:J

    sub-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v3, v4, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, v2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 52
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 53
    sget-object v1, Lru/stalker/anomaly/CoopLog;->tunnel:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 54
    :try_start_1
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const v0, 0x61a80

    if-le p0, v0, :cond_0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const v0, 0x493e0

    sub-int/2addr p0, v0

    const/4 v0, 0x0

    invoke-virtual {v1, v0, p0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 56
    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 52
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method static finish(Ljava/lang/String;)V
    .locals 4

    .line 98
    const-class v0, Lru/stalker/anomaly/CoopLog;

    monitor-enter v0

    .line 99
    :try_start_0
    sget-object v1, Lru/stalker/anomaly/CoopLog;->sender:Ljava/lang/Thread;

    if-eqz v1, :cond_2

    sget-boolean v1, Lru/stalker/anomaly/CoopLog;->stop:Z

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    .line 100
    sput-boolean v1, Lru/stalker/anomaly/CoopLog;->stop:Z

    .line 101
    sget-object v2, Lru/stalker/anomaly/CoopLog;->sender:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 102
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0432\u044b\u0445\u043e\u0434: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 104
    invoke-static {v1, p0}, Lru/stalker/anomaly/CoopLog;->chunk(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 106
    :cond_1
    invoke-static {p0}, Lru/stalker/anomaly/CoopLog;->keep(Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object v0

    .line 107
    new-instance v1, Ljava/io/File;

    sget-object v2, Lru/stalker/anomaly/CoopLog;->stateDir:Ljava/io/File;

    const-string v3, "active.json"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 108
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda3;-><init>(Lorg/json/JSONObject;Ljava/io/File;)V

    const-string p0, "coop-log-final"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 111
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const-wide/16 v2, 0x9c4

    .line 113
    :try_start_1
    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :goto_0
    return-void

    .line 99
    :cond_2
    :goto_1
    :try_start_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 102
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static keep(Lorg/json/JSONObject;)Ljava/io/File;
    .locals 7

    .line 284
    :try_start_0
    sget-object v0, Lru/stalker/anomaly/CoopLog;->stateDir:Ljava/io/File;

    new-instance v1, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 285
    array-length v1, v0

    const/16 v2, 0x14

    if-lt v1, v2, :cond_0

    .line 286
    new-instance v1, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    const/4 v1, 0x0

    .line 287
    :goto_0
    array-length v3, v0

    sub-int/2addr v3, v2

    if-gt v1, v3, :cond_0

    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 289
    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lru/stalker/anomaly/CoopLog;->stateDir:Ljava/io/File;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string v4, "seq"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "chunk-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".json"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 290
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 291
    :try_start_1
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 292
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 290
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$finish$1(Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 0

    .line 109
    invoke-static {p0}, Lru/stalker/anomaly/CoopLog;->post(Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$keep$2(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 284
    const-string p0, "chunk-"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$keep$3(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 286
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$recover$4(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 409
    const-string p0, "chunk-"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$recover$5(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 411
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$recover$6(Ljava/io/File;ZLandroid/content/Context;)V
    .locals 19

    move-object/from16 v1, p0

    .line 359
    const-string v0, "seq"

    const-string v2, "role"

    const-string v3, "session"

    const-string v4, "room"

    const-string v5, "crash"

    const-string v6, "engine"

    new-instance v7, Ljava/io/File;

    const-string v8, "active.json"

    invoke-direct {v7, v1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 360
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_b

    if-nez p1, :cond_b

    .line 362
    :try_start_0
    new-instance v8, Lorg/json/JSONObject;

    new-instance v10, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v11

    invoke-static {v11}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v11

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v11, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v8, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 363
    new-instance v10, Ljava/io/File;

    const-string v11, "logs"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 364
    new-array v11, v9, [Ljava/lang/Object;

    invoke-static {v11}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v11

    .line 365
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 366
    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 367
    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 368
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 369
    const-string v0, "final"

    const/4 v2, 0x1

    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 370
    const-string v0, "device"

    invoke-static {}, Lru/stalker/anomaly/CoopLog;->device()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 372
    :try_start_1
    const-string v0, "launcher"

    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 374
    :catch_0
    :try_start_2
    new-instance v0, Ljava/io/File;

    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v10, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 375
    new-array v3, v2, [J

    const-string v4, "engine_off"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    aput-wide v12, v3, v9

    .line 376
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v4

    const-wide/16 v12, 0x0

    if-eqz v4, :cond_0

    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 377
    :cond_0
    invoke-static {v10}, Lru/stalker/anomaly/CoopLog;->newestLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 378
    aput-wide v12, v3, v9
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 380
    :cond_1
    const-string v4, ""

    if-nez v0, :cond_2

    move-object v0, v4

    goto :goto_0

    :cond_2
    const v14, 0x2bf20

    :try_start_3
    invoke-static {v0, v3, v14}, Lru/stalker/anomaly/CoopLog;->readFrom(Ljava/io/File;[JI)Ljava/lang/String;

    move-result-object v0

    .line 381
    :goto_0
    invoke-virtual {v11, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 382
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v6, 0x0

    goto :goto_1

    :cond_3
    new-instance v6, Ljava/io/File;

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v6, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 384
    :goto_1
    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v14
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    const-wide/32 v16, 0xea60

    sub-long v14, v14, v16

    move/from16 v16, v9

    move-object/from16 v9, p2

    :try_start_4
    invoke-static {v9, v14, v15}, Lru/stalker/anomaly/CoopLog;->systemExitReason(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v9

    .line 385
    const-string v14, "reason"

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v17

    cmp-long v6, v17, v12

    if-lez v6, :cond_4

    const-string v9, "\u0432\u044b\u043b\u0435\u0442 \u0438\u0433\u0440\u044b"

    goto :goto_3

    .line 386
    :cond_4
    const-string v6, "KERNEL:QUIT"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "fast exit"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    if-eqz v9, :cond_6

    goto :goto_3

    .line 388
    :cond_6
    const-string v9, "\u043f\u0440\u043e\u0446\u0435\u0441\u0441 \u0438\u0433\u0440\u044b \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0441\u044f \u0431\u0435\u0437 \u0432\u044b\u0445\u043e\u0434\u0430 (\u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0438\u0433\u0440\u0443 \u0438\u043b\u0438 \u0432\u044b\u043b\u0435\u0442 \u0431\u0435\u0437 \u043e\u0442\u0447\u0451\u0442\u0430)"

    goto :goto_3

    .line 386
    :cond_7
    :goto_2
    const-string v9, "\u0438\u0433\u0440\u043e\u043a \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b \u0447\u0435\u0440\u0435\u0437 \u043c\u0435\u043d\u044e"

    .line 385
    :goto_3
    invoke-virtual {v11, v14, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 389
    const-string v0, "activity_off"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    aput-wide v14, v3, v16

    .line 390
    const-string v0, "activity"

    new-instance v6, Ljava/io/File;

    const-string v9, "activity.txt"

    invoke-direct {v6, v10, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const v9, 0x9c40

    invoke-static {v6, v3, v9}, Lru/stalker/anomaly/CoopLog;->readFrom(Ljava/io/File;[JI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 391
    const-string v0, "perf_off"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    aput-wide v14, v3, v16

    .line 392
    const-string v0, "perf"

    new-instance v6, Ljava/io/File;

    const-string v14, "perf.txt"

    invoke-direct {v6, v10, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v6, v3, v9}, Lru/stalker/anomaly/CoopLog;->readFrom(Ljava/io/File;[JI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 393
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 394
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/io/File;

    const-string v6, "signals.txt"

    invoke-direct {v5, v10, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/io/File;

    const-string v8, "hang.txt"

    invoke-direct {v6, v10, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/io/File;

    const-string v14, "status.txt"

    invoke-direct {v8, v10, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v3, v5, v6, v8}, [Ljava/lang/String;

    move-result-object v3

    move/from16 v5, v16

    :goto_4
    const/4 v6, 0x4

    if-ge v5, v6, :cond_a

    aget-object v6, v3, v5

    .line 395
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_8

    goto :goto_5

    .line 396
    :cond_8
    new-array v8, v2, [J

    aput-wide v12, v8, v16

    .line 397
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v8, v9}, Lru/stalker/anomaly/CoopLog;->readFrom(Ljava/io/File;[JI)Ljava/lang/String;

    move-result-object v8

    .line 398
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_9

    const-string v10, "=== "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " ===\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_9
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 400
    :cond_a
    const-string v2, "tunnel"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 401
    const-string v0, "status"

    invoke-virtual {v11, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 402
    new-instance v0, Ljava/io/File;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "chunk-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "-recover.json"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 403
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 404
    :try_start_5
    invoke-virtual {v11}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 405
    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v3, v0

    .line 403
    :try_start_7
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    :try_start_8
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v3
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    :catch_1
    move/from16 v16, v9

    .line 407
    :catch_2
    :goto_7
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    goto :goto_8

    :cond_b
    move/from16 v16, v9

    .line 409
    :goto_8
    new-instance v0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v1, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_c

    goto :goto_b

    .line 411
    :cond_c
    new-instance v1, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 412
    array-length v1, v0

    move/from16 v9, v16

    :goto_9
    if-ge v9, v1, :cond_e

    aget-object v2, v0, v9

    .line 414
    :try_start_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/32 v5, 0xf731400

    cmp-long v3, v3, v5

    if-lez v3, :cond_d

    .line 415
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_a

    .line 418
    :cond_d
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 419
    invoke-static {v3}, Lru/stalker/anomaly/CoopLog;->post(Lorg/json/JSONObject;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    goto :goto_a

    .line 422
    :catch_3
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :goto_a
    add-int/lit8 v9, v9, 0x1

    goto :goto_9

    :cond_e
    :goto_b
    return-void
.end method

.method static synthetic lambda$start$0()V
    .locals 5

    const/16 v0, 0x14

    .line 79
    :goto_0
    sget-boolean v1, Lru/stalker/anomaly/CoopLog;->stop:Z

    if-nez v1, :cond_3

    const/4 v1, 0x0

    move v2, v1

    :goto_1
    mul-int/lit8 v3, v0, 0xa

    if-ge v2, v3, :cond_0

    .line 80
    sget-boolean v3, Lru/stalker/anomaly/CoopLog;->stop:Z

    if-nez v3, :cond_0

    const-wide/16 v3, 0x64

    .line 82
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 87
    :cond_0
    sget-boolean v0, Lru/stalker/anomaly/CoopLog;->stop:Z

    if-eqz v0, :cond_1

    goto :goto_2

    .line 88
    :cond_1
    const-string v0, ""

    invoke-static {v1, v0}, Lru/stalker/anomaly/CoopLog;->chunk(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 89
    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->post(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->keep(Lorg/json/JSONObject;)Ljava/io/File;

    :cond_2
    const/16 v0, 0x3c

    goto :goto_0

    :catch_0
    :cond_3
    :goto_2
    return-void
.end method

.method private static network()Ljava/lang/String;
    .locals 5

    .line 243
    const-string v0, " \u0447\u0435\u0440\u0435\u0437 \u0412\u041f\u041d"

    :try_start_0
    sget-object v1, Lru/stalker/anomaly/CoopLog;->app:Landroid/content/Context;

    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v3, v2

    goto :goto_0

    .line 244
    :cond_0
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v3

    :goto_0
    if-nez v3, :cond_1

    goto :goto_1

    .line 245
    :cond_1
    invoke-virtual {v1, v3}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v2

    :goto_1
    if-nez v2, :cond_2

    .line 246
    const-string v0, "\u043d\u0435\u0442 \u0441\u0435\u0442\u0438"

    return-object v0

    :cond_2
    const/4 v1, 0x1

    .line 247
    invoke-virtual {v2, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "\u0447\u0435\u0440\u0435\u0437 \u0412\u041f\u041d"

    const/4 v4, 0x4

    if-eqz v1, :cond_3

    :try_start_1
    const-string v1, "\u0432\u0430\u0439\u0444\u0430\u0439"

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    .line 248
    invoke-virtual {v2, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "\u043c\u043e\u0431\u0438\u043b\u044c\u043d\u0430\u044f"

    goto :goto_2

    .line 249
    :cond_4
    invoke-virtual {v2, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_5

    move-object v1, v3

    goto :goto_2

    :cond_5
    const-string v1, "\u0434\u0440\u0443\u0433\u0430\u044f"

    .line 250
    :goto_2
    invoke-virtual {v2, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 251
    :cond_6
    invoke-virtual {v2}, Landroid/net/NetworkCapabilities;->getLinkDownstreamBandwidthKbps()I

    move-result v0

    invoke-virtual {v2}, Landroid/net/NetworkCapabilities;->getLinkUpstreamBandwidthKbps()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", \u0432\u043d\u0438\u0437 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043a\u0431\u0438\u0442/\u0441, \u0432\u0432\u0435\u0440\u0445 "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043a\u0431\u0438\u0442/\u0441"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    .line 253
    :catchall_0
    const-string v0, "?"

    return-object v0
.end method

.method private static newestLog(Ljava/io/File;)Ljava/io/File;
    .locals 8

    .line 184
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 187
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 188
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".log"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-lez v4, :cond_1

    :cond_0
    move-object v0, v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static post(Lorg/json/JSONObject;)Z
    .locals 3

    const/4 v0, 0x0

    .line 275
    :try_start_0
    const-string v1, "coop-log"

    invoke-static {v1, p0}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 276
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v1

    if-nez v1, :cond_0

    iget v1, p0, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 v2, 0x193

    if-eq v1, v2, :cond_0

    iget v1, p0, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 v2, 0x190

    if-eq v1, v2, :cond_0

    iget p0, p0, Lru/stalker/anomaly/ShopApi$Reply;->code:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v1, 0x19d

    if-ne p0, v1, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_1
    return v0
.end method

.method static readFrom(Ljava/io/File;[JI)Ljava/lang/String;
    .locals 12

    .line 194
    const-string v0, ""

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 195
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const/4 p0, 0x0

    .line 197
    aget-wide v4, p1, p0

    cmp-long v4, v2, v4

    const-wide/16 v5, 0x0

    if-gez v4, :cond_1

    aput-wide v5, p1, p0

    .line 198
    :cond_1
    aget-wide v7, p1, p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sub-long v9, v2, v7

    cmp-long v4, v9, v5

    if-gtz v4, :cond_2

    .line 216
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :cond_2
    int-to-long v4, p2

    cmp-long v6, v9, v4

    if-gtz v6, :cond_3

    long-to-int p2, v9

    .line 202
    :try_start_3
    new-array p2, p2, [B

    .line 203
    invoke-virtual {v1, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 204
    invoke-virtual {v1, p2}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 205
    new-instance v4, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, p2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_0

    .line 207
    :cond_3
    div-int/lit8 v6, p2, 0x4

    new-array v6, v6, [B

    div-int/lit8 v11, p2, 0x4

    sub-int/2addr p2, v11

    new-array v11, p2, [B

    .line 208
    invoke-virtual {v1, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 209
    invoke-virtual {v1, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    int-to-long v7, p2

    sub-long v7, v2, v7

    .line 210
    invoke-virtual {v1, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 211
    invoke-virtual {v1, v11}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 212
    new-instance p2, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, v6, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    sub-long/2addr v9, v4

    new-instance v4, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v11, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n\u2026 \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u043e "

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " \u0431\u0430\u0439\u0442 \u2026\n"

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 214
    :goto_0
    aput-wide v2, p1, p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 216
    :try_start_4
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-object v4

    :catchall_0
    move-exception p0

    .line 195
    :try_start_5
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    :cond_4
    :goto_2
    return-object v0
.end method

.method static recover(Landroid/content/Context;Z)V
    .locals 3

    .line 355
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 356
    new-instance v0, Ljava/io/File;

    const-string v1, "files_anomaly"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    const-string v2, "coop-logs"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 357
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 358
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, p1, p0}, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;ZLandroid/content/Context;)V

    const-string p0, "coop-log-recover"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 425
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static relayPing()Ljava/lang/String;
    .locals 7

    .line 259
    sget-object v0, Lru/stalker/anomaly/CoopLog;->relay:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 260
    const-string v0, "?"

    return-object v0

    :cond_0
    const/16 v1, 0x3a

    .line 261
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 262
    :try_start_0
    new-instance v2, Ljava/net/Socket;

    invoke-direct {v2}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 263
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 264
    new-instance v5, Ljava/net/InetSocketAddress;

    if-lez v1, :cond_1

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_1
    move-object v6, v0

    :goto_0
    if-lez v1, :cond_2

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_2
    const/16 v0, 0x154a

    :goto_1
    invoke-direct {v5, v6, v0}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v0, 0x1388

    invoke-virtual {v2, v5, v0}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 265
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u043c\u0441"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 266
    :try_start_2
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 262
    :try_start_3
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    .line 267
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u043d\u0435\u0442 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static declared-synchronized saveState()V
    .locals 6

    const-class v0, Lru/stalker/anomaly/CoopLog;

    monitor-enter v0

    .line 300
    :try_start_0
    sget-object v1, Lru/stalker/anomaly/CoopLog;->stateDir:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 302
    :cond_0
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 303
    const-string v2, "room"

    sget-object v3, Lru/stalker/anomaly/CoopLog;->room:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 304
    const-string v2, "session"

    sget-object v3, Lru/stalker/anomaly/CoopLog;->session:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    const-string v2, "role"

    sget-object v3, Lru/stalker/anomaly/CoopLog;->role:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 306
    const-string v2, "seq"

    sget v3, Lru/stalker/anomaly/CoopLog;->seq:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 307
    const-string v2, "logs"

    sget-object v3, Lru/stalker/anomaly/CoopLog;->logsDir:Ljava/io/File;

    if-nez v3, :cond_1

    const-string v3, ""

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 308
    const-string v2, "crash"

    sget-object v3, Lru/stalker/anomaly/CoopLog;->crashPath:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v3, ""

    :cond_2
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 309
    const-string v2, "engine"

    sget-object v3, Lru/stalker/anomaly/CoopLog;->engineName:Ljava/lang/String;

    if-nez v3, :cond_3

    const-string v3, ""

    :cond_3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 310
    const-string v2, "engine_off"

    sget-wide v3, Lru/stalker/anomaly/CoopLog;->engineOff:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 311
    const-string v2, "activity_off"

    sget-wide v3, Lru/stalker/anomaly/CoopLog;->activityOff:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 312
    const-string v2, "perf_off"

    sget-wide v3, Lru/stalker/anomaly/CoopLog;->perfOff:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 313
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v3, Ljava/io/File;

    sget-object v4, Lru/stalker/anomaly/CoopLog;->stateDir:Ljava/io/File;

    const-string v5, "active.json"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 314
    :try_start_2
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 315
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception v1

    .line 313
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_5
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 317
    :catch_0
    :goto_2
    monitor-exit v0

    return-void

    :catchall_2
    move-exception v1

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v1
.end method

.method static declared-synchronized start(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-class v0, Lru/stalker/anomaly/CoopLog;

    monitor-enter v0

    .line 60
    :try_start_0
    sget-object v1, Lru/stalker/anomaly/CoopLog;->sender:Ljava/lang/Thread;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 61
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lru/stalker/anomaly/CoopLog;->app:Landroid/content/Context;

    .line 62
    new-instance v1, Ljava/io/File;

    sget-object v2, Lru/stalker/anomaly/CoopLog;->app:Landroid/content/Context;

    const-string v3, "files_anomaly"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v2

    const-string v3, "coop-logs"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lru/stalker/anomaly/CoopLog;->stateDir:Ljava/io/File;

    .line 63
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 64
    sput-object p2, Lru/stalker/anomaly/CoopLog;->logsDir:Ljava/io/File;

    .line 65
    sput-object p3, Lru/stalker/anomaly/CoopLog;->crashPath:Ljava/lang/String;

    .line 66
    sput-object p4, Lru/stalker/anomaly/CoopLog;->room:Ljava/lang/String;

    .line 67
    sput-object p5, Lru/stalker/anomaly/CoopLog;->role:Ljava/lang/String;

    .line 68
    sput-object p6, Lru/stalker/anomaly/CoopLog;->relay:Ljava/lang/String;

    const/16 p2, 0x8

    .line 69
    new-array p3, p2, [B

    .line 70
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1, p3}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move v2, v4

    :goto_0
    if-ge v2, p2, :cond_1

    .line 72
    aget-byte v3, p3, v2

    const-string v5, "%02x"

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 73
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lru/stalker/anomaly/CoopLog;->session:Ljava/lang/String;

    .line 74
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 75
    sget-object p0, Lru/stalker/anomaly/CoopLog;->session:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u043e\u0442\u0440\u044f\u0434 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", \u0440\u043e\u043b\u044c "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", \u0441\u0435\u0430\u043d\u0441 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 76
    invoke-static {}, Lru/stalker/anomaly/CoopLog;->saveState()V

    .line 77
    sput-boolean v4, Lru/stalker/anomaly/CoopLog;->stop:Z

    .line 78
    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda6;

    invoke-direct {p1}, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda6;-><init>()V

    const-string p2, "coop-log"

    invoke-direct {p0, p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    sput-object p0, Lru/stalker/anomaly/CoopLog;->sender:Ljava/lang/Thread;

    const/4 p1, 0x1

    .line 92
    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 93
    sget-object p0, Lru/stalker/anomaly/CoopLog;->sender:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 94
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

.method static systemExitReason(Landroid/content/Context;J)Ljava/lang/String;
    .locals 7

    .line 322
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return-object v2

    .line 324
    :cond_0
    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 325
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/16 v4, 0xa

    invoke-virtual {v0, v1, v3, v4}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ApplicationExitInfo;

    .line 326
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":game_anomaly"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v1}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5

    cmp-long v3, v5, p1

    if-gez v3, :cond_2

    goto :goto_0

    .line 327
    :cond_2
    invoke-virtual {v1}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 328
    invoke-virtual {v1}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p2, 0x1

    if-eq p1, p2, :cond_a

    const-string p2, "\u0438\u0433\u0440\u043e\u043a \u0437\u0430\u043a\u0440\u044b\u043b \u0438\u0433\u0440\u0443 \u0438\u0437 \u0441\u043f\u0438\u0441\u043a\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    if-eq p1, v4, :cond_9

    const/4 v0, 0x3

    if-eq p1, v0, :cond_8

    const/4 v0, 0x4

    if-eq p1, v0, :cond_7

    const/4 v0, 0x5

    if-eq p1, v0, :cond_7

    const/4 v0, 0x6

    if-eq p1, v0, :cond_6

    .line 341
    :try_start_1
    const-string p1, "swipe"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "remove task"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "SwipeUp"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    .line 343
    :cond_3
    invoke-virtual {v1}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result p1

    const-string p2, "null"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p0, ""

    goto :goto_1

    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ", "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0438\u0433\u0440\u0443 (\u043f\u0440\u0438\u0447\u0438\u043d\u0430 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_2
    return-object p2

    .line 335
    :cond_6
    const-string p0, "\u0438\u0433\u0440\u0430 \u043d\u0435 \u043e\u0442\u0432\u0435\u0447\u0430\u043b\u0430, \u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0435\u0451 \u0437\u0430\u043a\u0440\u044b\u043b\u0430"

    return-object p0

    .line 333
    :cond_7
    const-string p0, "\u0432\u044b\u043b\u0435\u0442 \u0438\u0433\u0440\u044b \u0431\u0435\u0437 \u043e\u0442\u0447\u0451\u0442\u0430 \u0434\u0432\u0438\u0436\u043a\u0430"

    return-object p0

    .line 330
    :cond_8
    const-string p0, "\u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0438\u0433\u0440\u0443: \u043d\u0435 \u0445\u0432\u0430\u0442\u0438\u043b\u043e \u043f\u0430\u043c\u044f\u0442\u0438"

    return-object p0

    :cond_9
    return-object p2

    .line 339
    :cond_a
    const-string p0, "\u0438\u0433\u0440\u0430 \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0430\u0441\u044c \u0441\u0430\u043c\u0430, \u0431\u0435\u0437 \u043e\u0442\u0447\u0451\u0442\u0430 \u043e \u0432\u044b\u043b\u0435\u0442\u0435"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    :cond_b
    return-object v2
.end method

.method private static version()Ljava/lang/String;
    .locals 3

    .line 235
    :try_start_0
    sget-object v0, Lru/stalker/anomaly/CoopLog;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    sget-object v1, Lru/stalker/anomaly/CoopLog;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 237
    :catch_0
    const-string v0, ""

    return-object v0
.end method
