.class final Lru/stalker/anomaly/CoopTunnel;
.super Ljava/lang/Object;
.source "CoopTunnel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/CoopTunnel$Listener;
    }
.end annotation


# static fields
.field static final ENGINE_PORT:I = 0x1546


# instance fields
.field private final channels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/net/Socket;",
            ">;"
        }
    .end annotation
.end field

.field private final down:Ljava/util/concurrent/atomic/AtomicLong;

.field private volatile drops:I

.field private final guestPort:I

.field private final host:Z

.field private final key:Ljava/lang/String;

.field private final listener:Lru/stalker/anomaly/CoopTunnel$Listener;

.field private local:Ljava/net/ServerSocket;

.field private final pending:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/io/ByteArrayOutputStream;",
            ">;"
        }
    .end annotation
.end field

.field ready:Ljava/util/function/BooleanSupplier;

.field private relay:Ljava/net/Socket;

.field private final relayHost:Ljava/lang/String;

.field private final relayPort:I

.field private final room:Ljava/lang/String;

.field private volatile stopped:Z

.field private final up:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method public static synthetic $r8$lambda$5pWymBS417FpQrTek-uoivnT94Q(Lru/stalker/anomaly/CoopTunnel;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/CoopTunnel;->runHost()V

    return-void
.end method

.method public static synthetic $r8$lambda$tWcBbOTrusZnXop7z3MXoKbE82g(Lru/stalker/anomaly/CoopTunnel;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/CoopTunnel;->runGuest()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;ZLjava/lang/String;ILjava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/CoopTunnel$Listener;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda3;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->ready:Ljava/util/function/BooleanSupplier;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->pending:Ljava/util/Map;

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    .line 53
    invoke-static {p1}, Lru/stalker/anomaly/CoopTunnel;->guestPort(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CoopTunnel;->guestPort:I

    .line 54
    iput-boolean p2, p0, Lru/stalker/anomaly/CoopTunnel;->host:Z

    .line 55
    iput-object p3, p0, Lru/stalker/anomaly/CoopTunnel;->relayHost:Ljava/lang/String;

    .line 56
    iput p4, p0, Lru/stalker/anomaly/CoopTunnel;->relayPort:I

    .line 57
    iput-object p5, p0, Lru/stalker/anomaly/CoopTunnel;->room:Ljava/lang/String;

    if-nez p6, :cond_0

    .line 58
    const-string p6, "-"

    :cond_0
    iput-object p6, p0, Lru/stalker/anomaly/CoopTunnel;->key:Ljava/lang/String;

    .line 59
    iput-object p7, p0, Lru/stalker/anomaly/CoopTunnel;->listener:Lru/stalker/anomaly/CoopTunnel$Listener;

    return-void
.end method

.method private channelCount()I
    .locals 2

    .line 180
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static close(Ljava/net/Socket;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 92
    :try_start_0
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private closeChannel(ILjava/io/OutputStream;)V
    .locals 4

    .line 247
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0

    .line 248
    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/Socket;

    .line 249
    iget-object v2, p0, Lru/stalker/anomaly/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 251
    invoke-static {v1}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 253
    :try_start_1
    monitor-enter p2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    int-to-byte p1, p1

    const/4 v0, 0x4

    :try_start_2
    new-array v0, v0, [B

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    const/4 v3, 0x1

    aput-byte p1, v0, v3

    const/4 p1, 0x2

    aput-byte v2, v0, p1

    aput-byte v2, v0, v1

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write([B)V

    monitor-exit p2

    return-void

    :goto_0
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    return-void

    :catchall_1
    move-exception p1

    .line 250
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method

.method static guestPort(Landroid/content/Context;)I
    .locals 1

    .line 26
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".guest2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x1548

    return p0

    :cond_0
    const/16 p0, 0x1547

    return p0
.end method

.method private joinRelay()Ljava/net/Socket;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move v3, v2

    :goto_0
    const/16 v5, 0x5a

    const-string v6, "NOROOM"

    if-ge v3, v5, :cond_4

    iget-boolean v5, p0, Lru/stalker/anomaly/CoopTunnel;->stopped:Z

    if-nez v5, :cond_4

    const-wide/16 v4, 0x7d0

    .line 375
    :try_start_0
    const-string v7, "JOIN"

    invoke-direct {p0, v7}, Lru/stalker/anomaly/CoopTunnel;->openRelay(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v7
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 383
    :try_start_1
    invoke-virtual {v7}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    invoke-static {v8}, Lru/stalker/anomaly/CoopTunnel;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v3, :cond_0

    .line 391
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    :cond_0
    add-int/lit8 v8, v3, 0x1

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 \u043e\u0442\u0432\u0435\u0442\u0438\u043b\u0430 \u0431\u043e\u0439\u0446\u0443: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " (\u043f\u043e\u043f\u044b\u0442\u043a\u0430 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 392
    :cond_1
    const-string v8, "OK"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    return-object v7

    .line 393
    :cond_2
    invoke-static {v7}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 394
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    move-object v4, v1

    goto :goto_3

    .line 395
    :cond_3
    const-string v6, "\u0416\u0434\u0451\u043c, \u043f\u043e\u043a\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442 \u0417\u043e\u043d\u0443"

    invoke-direct {p0, v6, v2}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 396
    invoke-static {v4, v5}, Lru/stalker/anomaly/CoopTunnel;->sleep(J)V

    move-object v4, v1

    goto :goto_2

    :catch_0
    move-exception v6

    .line 385
    invoke-static {v7}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 387
    invoke-static {v4, v5}, Lru/stalker/anomaly/CoopTunnel;->sleep(J)V

    goto :goto_1

    :catch_1
    move-exception v6

    .line 378
    const-string v7, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u043f\u0435\u0440\u0435\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u043c\u0441\u044f"

    invoke-direct {p0, v7, v2}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 379
    invoke-static {v4, v5}, Lru/stalker/anomaly/CoopTunnel;->sleep(J)V

    :goto_1
    move-object v4, v6

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    if-eqz v4, :cond_6

    .line 398
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    throw v4

    .line 399
    :cond_6
    :goto_4
    const-string v3, "FULL"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v0, "\u041e\u0442\u0440\u044f\u0434 \u0443\u0436\u0435 \u043f\u043e\u043b\u043d\u044b\u0439"

    goto :goto_5

    :cond_7
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "\u041e\u0442\u0440\u044f\u0434 \u0437\u0430\u043a\u0440\u044b\u0442"

    goto :goto_5

    :cond_8
    const-string v0, "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043e\u0442\u0440\u044f\u0434\u0443"

    :goto_5
    invoke-direct {p0, v0, v2}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    return-object v1
.end method

.method static synthetic lambda$new$0()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method private openChannel(ILjava/io/OutputStream;)V
    .locals 4

    .line 184
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/CoopTunnel;ILjava/io/OutputStream;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "coop-chan-"

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 242
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :catchall_0
    move-exception p1

    .line 184
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private openRelay(Ljava/lang/String;)Ljava/net/Socket;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 98
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 100
    :try_start_0
    new-instance v3, Ljava/net/InetSocketAddress;

    iget-object v4, p0, Lru/stalker/anomaly/CoopTunnel;->relayHost:Ljava/lang/String;

    iget v5, p0, Lru/stalker/anomaly/CoopTunnel;->relayPort:I

    invoke-direct {v3, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0x1f40

    invoke-virtual {v0, v3, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x1

    .line 106
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 107
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    iget-object v4, p0, Lru/stalker/anomaly/CoopTunnel;->room:Ljava/lang/String;

    iget-object v5, p0, Lru/stalker/anomaly/CoopTunnel;->key:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V

    .line 108
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-virtual {v0}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "\u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430: \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0437\u0430 "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u043c\u0441, "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    return-object v0

    :catch_0
    move-exception v1

    .line 102
    iget-object v2, p0, Lru/stalker/anomaly/CoopTunnel;->relayHost:Ljava/lang/String;

    iget v3, p0, Lru/stalker/anomaly/CoopTunnel;->relayPort:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": \u043d\u0435\u0442 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f ("

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "), "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 103
    invoke-static {v0}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 104
    throw v1
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 404
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 406
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    if-ltz v1, :cond_0

    const/16 v2, 0xa

    if-eq v1, v2, :cond_0

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    const/16 v3, 0x40

    if-ge v2, v3, :cond_0

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 407
    :cond_0
    const-string p0, "UTF-8"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private runGuest()V
    .locals 7

    const-string v0, "\u0431\u043e\u0435\u0446: \u043f\u043e\u0440\u0442 \u0442\u0443\u043d\u043d\u0435\u043b\u044f "

    const/4 v1, 0x0

    .line 261
    :try_start_0
    new-instance v2, Ljava/net/ServerSocket;

    invoke-direct {v2}, Ljava/net/ServerSocket;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/CoopTunnel;->local:Ljava/net/ServerSocket;

    const/4 v3, 0x1

    .line 262
    invoke-virtual {v2, v3}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 263
    iget-object v2, p0, Lru/stalker/anomaly/CoopTunnel;->local:Ljava/net/ServerSocket;

    new-instance v4, Ljava/net/InetSocketAddress;

    const-string v5, "127.0.0.1"

    invoke-static {v5}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    iget v6, p0, Lru/stalker/anomaly/CoopTunnel;->guestPort:I

    invoke-direct {v4, v5, v6}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v2, v4}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;)V

    .line 264
    iget v2, p0, Lru/stalker/anomaly/CoopTunnel;->guestPort:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043e\u0442\u043a\u0440\u044b\u0442"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 265
    const-string v2, "\u0416\u0434\u0451\u043c \u0438\u0433\u0440\u0443"

    invoke-direct {p0, v2, v1}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 271
    :goto_0
    iget-boolean v0, p0, Lru/stalker/anomaly/CoopTunnel;->stopped:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 274
    :try_start_1
    iget-object v2, p0, Lru/stalker/anomaly/CoopTunnel;->local:Ljava/net/ServerSocket;

    invoke-virtual {v2}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 275
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 276
    const-string v2, "\u0431\u043e\u0435\u0446: \u0434\u0432\u0438\u0436\u043e\u043a \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u043b\u0441\u044f \u043a \u0442\u0443\u043d\u043d\u0435\u043b\u044e"

    invoke-static {v2}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 277
    invoke-direct {p0, v0}, Lru/stalker/anomaly/CoopTunnel;->serveEngine(Ljava/net/Socket;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 279
    iget-boolean v4, p0, Lru/stalker/anomaly/CoopTunnel;->stopped:Z

    if-nez v4, :cond_0

    .line 280
    iget v4, p0, Lru/stalker/anomaly/CoopTunnel;->drops:I

    add-int/2addr v4, v3

    iput v4, p0, Lru/stalker/anomaly/CoopTunnel;->drops:I

    .line 281
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0431\u043e\u0435\u0446: \u0441\u0431\u043e\u0439 \u0442\u0443\u043d\u043d\u0435\u043b\u044f: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 282
    const-string v2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430"

    invoke-direct {p0, v2, v1}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    :cond_0
    const-wide/16 v4, 0x3e8

    .line 284
    invoke-static {v4, v5}, Lru/stalker/anomaly/CoopTunnel;->sleep(J)V

    .line 286
    :goto_1
    invoke-static {v0}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    goto :goto_0

    :cond_1
    return-void

    :catch_1
    move-exception v2

    .line 267
    iget v3, p0, Lru/stalker/anomaly/CoopTunnel;->guestPort:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u0441\u044f: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 268
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043f\u043e\u0440\u0442 \u043e\u0442\u0440\u044f\u0434\u0430"

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    return-void
.end method

.method private runHost()V
    .locals 14

    .line 116
    :goto_0
    iget-boolean v0, p0, Lru/stalker/anomaly/CoopTunnel;->stopped:Z

    const-wide/16 v1, 0x3e8

    const/4 v3, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->ready:Ljava/util/function/BooleanSupplier;

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-nez v0, :cond_0

    .line 117
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u043c \u0417\u043e\u043d\u0443 \u2014 \u043e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438"

    invoke-direct {p0, v0, v3}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 118
    invoke-static {v1, v2}, Lru/stalker/anomaly/CoopTunnel;->sleep(J)V

    goto :goto_0

    :cond_0
    :goto_1
    move v0, v3

    .line 120
    :goto_2
    iget-boolean v4, p0, Lru/stalker/anomaly/CoopTunnel;->stopped:Z

    if-nez v4, :cond_8

    const/4 v4, 0x1

    .line 122
    :try_start_0
    const-string v5, "HOST"

    invoke-direct {p0, v5}, Lru/stalker/anomaly/CoopTunnel;->openRelay(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v5

    iput-object v5, p0, Lru/stalker/anomaly/CoopTunnel;->relay:Ljava/net/Socket;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 124
    :try_start_1
    const-string v0, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u043e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u044b\u0442 \u043d\u0430 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435"

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 125
    const-string v0, "\u041e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u044b\u0442 \u2014 \u0436\u0434\u0451\u043c \u0431\u043e\u0439\u0446\u043e\u0432"

    invoke-direct {p0}, Lru/stalker/anomaly/CoopTunnel;->channelCount()I

    move-result v5

    invoke-direct {p0, v0, v5}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 126
    new-instance v0, Ljava/io/DataInputStream;

    iget-object v5, p0, Lru/stalker/anomaly/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-virtual {v5}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 127
    iget-object v5, p0, Lru/stalker/anomaly/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-virtual {v5}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    .line 128
    :cond_1
    :goto_3
    iget-boolean v6, p0, Lru/stalker/anomaly/CoopTunnel;->stopped:Z

    if-nez v6, :cond_5

    .line 129
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v6

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v7

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v8

    .line 130
    new-array v9, v8, [B

    .line 131
    invoke-virtual {v0, v9}, Ljava/io/DataInputStream;->readFully([B)V

    if-ne v6, v4, :cond_2

    .line 133
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u0431\u043e\u0435\u0446 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u043b\u0441\u044f, \u043a\u0430\u043d\u0430\u043b "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 134
    invoke-direct {p0, v7, v5}, Lru/stalker/anomaly/CoopTunnel;->openChannel(ILjava/io/OutputStream;)V

    goto :goto_3

    :cond_2
    const/4 v10, 0x2

    if-ne v6, v10, :cond_4

    .line 136
    iget-object v6, p0, Lru/stalker/anomaly/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v10, v8

    invoke-virtual {v6, v10, v11}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 138
    iget-object v6, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v6
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 139
    :try_start_2
    iget-object v10, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/net/Socket;

    .line 140
    iget-object v11, p0, Lru/stalker/anomaly/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/io/ByteArrayOutputStream;

    if-nez v10, :cond_3

    if-eqz v11, :cond_3

    .line 141
    invoke-virtual {v11, v9, v3, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 142
    :cond_3
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v10, :cond_1

    .line 145
    :try_start_3
    invoke-virtual {v10}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/io/OutputStream;->write([B)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    .line 147
    :catch_0
    :try_start_4
    invoke-direct {p0, v7, v5}, Lru/stalker/anomaly/CoopTunnel;->closeChannel(ILjava/io/OutputStream;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 142
    :try_start_5
    monitor-exit v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0

    :cond_4
    const/4 v8, 0x3

    if-ne v6, v8, :cond_1

    .line 152
    iget-object v6, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v6
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 153
    :try_start_7
    iget-object v8, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/net/Socket;

    .line 154
    iget-object v9, p0, Lru/stalker/anomaly/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    monitor-exit v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 156
    :try_start_8
    invoke-static {v8}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 157
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u0431\u043e\u0435\u0446 \u0443\u0448\u0451\u043b \u0441 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438, \u043a\u0430\u043d\u0430\u043b "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 158
    const-string v6, "\u0411\u043e\u0435\u0446 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u043e\u0442\u0440\u044f\u0434\u0430"

    invoke-direct {p0}, Lru/stalker/anomaly/CoopTunnel;->channelCount()I

    move-result v7

    invoke-direct {p0, v6, v7}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto/16 :goto_3

    :catchall_1
    move-exception v0

    .line 155
    :try_start_9
    monitor-exit v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    throw v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 174
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    goto/16 :goto_1

    :catch_1
    move-exception v0

    move v5, v3

    goto :goto_4

    :catchall_2
    move-exception v0

    goto/16 :goto_6

    :catch_2
    move-exception v5

    move-object v13, v5

    move v5, v0

    move-object v0, v13

    .line 162
    :goto_4
    :try_start_b
    iget-boolean v6, p0, Lru/stalker/anomaly/CoopTunnel;->stopped:Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    if-eqz v6, :cond_6

    .line 174
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    return-void

    .line 163
    :cond_6
    :try_start_c
    iget v6, p0, Lru/stalker/anomaly/CoopTunnel;->drops:I

    add-int/2addr v6, v4

    iput v6, p0, Lru/stalker/anomaly/CoopTunnel;->drops:I

    .line 164
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lru/stalker/anomaly/CoopTunnel;->channelCount()I

    move-result v6

    add-int/2addr v5, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u043e\u0431\u0440\u044b\u0432 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438 ("

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "), \u0431\u043e\u0439\u0446\u043e\u0432 \u0431\u044b\u043b\u043e "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", \u043f\u043e\u043f\u044b\u0442\u043a\u0430 "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 165
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 166
    :try_start_d
    iget-object v4, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/net/Socket;

    invoke-static {v6}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    goto :goto_5

    .line 167
    :cond_7
    iget-object v4, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->clear()V

    .line 168
    iget-object v4, p0, Lru/stalker/anomaly/CoopTunnel;->pending:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->clear()V

    .line 169
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 170
    :try_start_e
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u043f\u0435\u0440\u0435\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u043c\u0441\u044f"

    invoke-direct {p0, v0, v3}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    int-to-long v6, v5

    mul-long/2addr v6, v1

    const-wide/16 v8, 0x2710

    .line 172
    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-static {v6, v7}, Lru/stalker/anomaly/CoopTunnel;->sleep(J)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 174
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    move v0, v5

    goto/16 :goto_2

    :catchall_3
    move-exception v1

    .line 169
    :try_start_f
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    :try_start_10
    throw v1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    .line 174
    :goto_6
    iget-object v1, p0, Lru/stalker/anomaly/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v1}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 175
    throw v0

    :cond_8
    return-void
.end method

.method private serveEngine(Ljava/net/Socket;)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 297
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const/4 v7, 0x1

    .line 298
    new-array v6, v7, [Ljava/net/Socket;

    .line 299
    new-array v4, v7, [Z

    const/4 v8, 0x0

    aput-boolean v8, v4, v8

    .line 300
    new-instance v9, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda4;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/CoopTunnel;Ljava/net/Socket;Ljava/lang/Object;[ZLjava/io/ByteArrayOutputStream;[Ljava/net/Socket;)V

    const-string v2, "coop-up"

    invoke-direct {v9, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 320
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    move v2, v8

    .line 321
    :goto_0
    iget-boolean v0, v1, Lru/stalker/anomaly/CoopTunnel;->stopped:Z

    if-nez v0, :cond_7

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_7

    .line 322
    invoke-direct {v1}, Lru/stalker/anomaly/CoopTunnel;->joinRelay()Ljava/net/Socket;

    move-result-object v9

    if-nez v9, :cond_0

    .line 324
    invoke-static/range {p1 .. p1}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    return-void

    .line 327
    :cond_0
    monitor-enter v3

    .line 328
    :try_start_0
    aput-object v9, v6, v8

    .line 329
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {v9}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/io/OutputStream;->write([B)V

    .line 330
    :cond_1
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 331
    iput-object v9, v1, Lru/stalker/anomaly/CoopTunnel;->relay:Ljava/net/Socket;

    .line 332
    const-string v0, "\u0412 \u043e\u0442\u0440\u044f\u0434\u0435"

    invoke-direct {v1, v0, v7}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    if-lez v2, :cond_2

    .line 333
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, ", \u043f\u043e\u0432\u0442\u043e\u0440 "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", \u043f\u0440\u0438\u0432\u0435\u0442\u0441\u0442\u0432\u0438\u0435 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0431\u0430\u0439\u0442"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    :goto_1
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u0431\u043e\u0435\u0446: \u0432\u043e\u0448\u0451\u043b \u0432 \u043e\u0442\u0440\u044f\u0434 \u043d\u0430 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    const/16 v0, 0x4000

    .line 334
    new-array v0, v0, [B

    .line 335
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 336
    const-string v12, "\u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435"

    const-wide/16 v13, 0x0

    .line 338
    :try_start_1
    invoke-virtual {v9}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v15
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    move/from16 v16, v7

    .line 339
    :try_start_2
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v7

    move/from16 v17, v8

    .line 341
    :goto_2
    invoke-virtual {v15, v0}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_4

    .line 342
    aget-boolean v18, v4, v17

    if-nez v18, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    move-object/from16 v21, v4

    move-object/from16 v20, v5

    sub-long v4, v18, v10

    move-object/from16 v18, v6

    :try_start_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    move-object/from16 v19, v9

    :try_start_4
    const-string v9, "\u0431\u043e\u0435\u0446: \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " \u043c\u0441"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_4

    :cond_3
    move-object/from16 v21, v4

    move-object/from16 v20, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v9

    .line 343
    :goto_3
    aput-boolean v16, v21, v17

    .line 344
    iget-object v4, v1, Lru/stalker/anomaly/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v5, v8

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    add-long/2addr v13, v5

    move/from16 v4, v17

    .line 346
    invoke-virtual {v7, v0, v4, v8}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    move-object/from16 v6, v18

    move-object/from16 v9, v19

    move-object/from16 v5, v20

    move-object/from16 v4, v21

    const/16 v17, 0x0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_5

    :cond_4
    move-object/from16 v21, v4

    move-object/from16 v20, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v9

    goto :goto_6

    :catch_2
    move-exception v0

    move-object/from16 v21, v4

    move-object/from16 v20, v5

    move-object/from16 v18, v6

    goto :goto_4

    :catch_3
    move-exception v0

    move-object/from16 v21, v4

    move-object/from16 v20, v5

    move-object/from16 v18, v6

    move/from16 v16, v7

    :goto_4
    move-object/from16 v19, v9

    .line 349
    :goto_5
    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v12

    .line 351
    :goto_6
    iget v0, v1, Lru/stalker/anomaly/CoopTunnel;->drops:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lru/stalker/anomaly/CoopTunnel;->drops:I

    const/16 v0, 0xa

    shr-long v4, v13, v0

    .line 352
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v10

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "\u0437\u0430\u043a\u0440\u044b\u043b \u0442\u0443\u043d\u043d\u0435\u043b\u044c"

    goto :goto_7

    :cond_5
    const-string v0, "\u0436\u0434\u0451\u0442"

    :goto_7
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0431\u043e\u0435\u0446: \u0441\u0432\u044f\u0437\u044c \u0441 \u043e\u0442\u0440\u044f\u0434\u043e\u043c \u0437\u0430\u043a\u0440\u044b\u0442\u0430: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", \u043f\u043e\u043b\u0443\u0447\u0435\u043d\u043e "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " \u041a\u0411 \u0437\u0430 "

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " \u0441, \u0434\u0432\u0438\u0436\u043e\u043a "

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 354
    monitor-enter v3

    const/4 v0, 0x0

    const/16 v17, 0x0

    .line 355
    :try_start_5
    aput-object v0, v18, v17

    .line 356
    aget-boolean v0, v21, v17

    .line 357
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 358
    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    if-nez v0, :cond_7

    .line 359
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_7

    const/16 v0, 0x5a

    if-lt v2, v0, :cond_6

    goto :goto_8

    .line 360
    :cond_6
    const-string v0, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442 \u0417\u043e\u043d\u0443 \u2014 \u0436\u0434\u0451\u043c"

    const/4 v4, 0x0

    invoke-direct {v1, v0, v4}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    const-wide/16 v4, 0x7d0

    .line 361
    invoke-static {v4, v5}, Lru/stalker/anomaly/CoopTunnel;->sleep(J)V

    add-int/lit8 v2, v2, 0x1

    move/from16 v7, v16

    move-object/from16 v6, v18

    move-object/from16 v5, v20

    move-object/from16 v4, v21

    const/4 v8, 0x0

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    .line 357
    :try_start_6
    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    .line 330
    :try_start_7
    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw v0

    .line 363
    :cond_7
    :goto_8
    invoke-static/range {p1 .. p1}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 364
    const-string v0, "\u0421\u0432\u044f\u0437\u044c \u0441 \u043e\u0442\u0440\u044f\u0434\u043e\u043c \u043f\u043e\u0442\u0435\u0440\u044f\u043d\u0430"

    const/4 v4, 0x0

    invoke-direct {v1, v0, v4}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    return-void
.end method

.method private static sleep(J)V
    .locals 0

    .line 412
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private state(Ljava/lang/String;I)V
    .locals 1

    .line 87
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->listener:Lru/stalker/anomaly/CoopTunnel$Listener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lru/stalker/anomaly/CoopTunnel$Listener;->onState(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method


# virtual methods
.method synthetic lambda$openChannel$1$ru-stalker-anomaly-CoopTunnel(ILjava/io/OutputStream;)V
    .locals 18

    .line 0
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    .line 187
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const/4 v0, 0x0

    const/4 v6, 0x0

    move-object v8, v0

    move v7, v6

    move v9, v7

    :goto_0
    const/16 v10, 0x168

    const/4 v11, 0x1

    if-ge v7, v10, :cond_0

    .line 190
    iget-boolean v10, v1, Lru/stalker/anomaly/CoopTunnel;->stopped:Z

    if-nez v10, :cond_0

    if-nez v8, :cond_0

    .line 192
    :try_start_0
    new-instance v10, Ljava/net/Socket;

    invoke-direct {v10}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 193
    :try_start_1
    new-instance v8, Ljava/net/InetSocketAddress;

    const-string v12, "127.0.0.1"

    invoke-static {v12}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v12

    const/16 v13, 0x1546

    invoke-direct {v8, v12, v13}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    const/16 v12, 0x7d0

    invoke-virtual {v10, v8, v12}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 194
    invoke-virtual {v10, v11}, Ljava/net/Socket;->setTcpNoDelay(Z)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v8, v10

    goto :goto_1

    :catch_0
    move-object v8, v10

    .line 196
    :catch_1
    invoke-static {v8}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    const-wide/16 v10, 0x1f4

    .line 198
    invoke-static {v10, v11}, Lru/stalker/anomaly/CoopTunnel;->sleep(J)V

    move-object v8, v0

    :goto_1
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_0
    if-nez v8, :cond_1

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "\u043a\u0430\u043d\u0430\u043b "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ": \u0434\u0432\u0438\u0436\u043e\u043a \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430 \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b \u0431\u043e\u0439\u0446\u0430 \u0437\u0430 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u043f\u043e\u043f\u044b\u0442\u043e\u043a"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 203
    invoke-direct/range {p0 .. p2}, Lru/stalker/anomaly/CoopTunnel;->closeChannel(ILjava/io/OutputStream;)V

    return-void

    .line 206
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    sub-long/2addr v12, v4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "\u043a\u0430\u043d\u0430\u043b "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ": \u0434\u0432\u0438\u0436\u043e\u043a \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430 \u043f\u0440\u0438\u043d\u044f\u043b \u0431\u043e\u0439\u0446\u0430 \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " \u043c\u0441 (\u043f\u043e\u043f\u044b\u0442\u043e\u043a "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 208
    :try_start_2
    iget-object v4, v1, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v4
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    .line 209
    :try_start_3
    iget-object v0, v1, Lru/stalker/anomaly/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/ByteArrayOutputStream;

    if-nez v0, :cond_2

    .line 211
    invoke-static {v8}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 212
    monitor-exit v4

    return-void

    .line 214
    :cond_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {v8}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/OutputStream;->write([B)V

    .line 215
    :cond_3
    iget-object v0, v1, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 221
    const-string v0, "\u0411\u043e\u0435\u0446 \u0432 \u043e\u0442\u0440\u044f\u0434\u0435"

    invoke-direct {v1}, Lru/stalker/anomaly/CoopTunnel;->channelCount()I

    move-result v4

    invoke-direct {v1, v0, v4}, Lru/stalker/anomaly/CoopTunnel;->state(Ljava/lang/String;I)V

    const/16 v0, 0x4000

    .line 222
    new-array v0, v0, [B

    .line 223
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 224
    const-string v7, "\u0434\u0432\u0438\u0436\u043e\u043a \u0437\u0430\u043a\u0440\u044b\u043b \u043a\u0430\u043d\u0430\u043b"

    const-wide/16 v9, 0x0

    .line 226
    :try_start_4
    invoke-virtual {v8}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    .line 228
    :goto_2
    invoke-virtual {v8, v0}, Ljava/io/InputStream;->read([B)I

    move-result v12

    if-lez v12, :cond_4

    .line 229
    iget-object v13, v1, Lru/stalker/anomaly/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v14, v12

    invoke-virtual {v13, v14, v15}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    add-long/2addr v9, v14

    int-to-byte v13, v2

    shr-int/lit8 v14, v12, 0x8

    int-to-byte v14, v14

    int-to-byte v15, v12

    move/from16 v16, v11

    const/4 v11, 0x4

    .line 231
    new-array v11, v11, [B

    const/16 v17, 0x2

    aput-byte v17, v11, v6

    aput-byte v13, v11, v16

    aput-byte v14, v11, v17

    const/4 v13, 0x3

    aput-byte v15, v11, v13

    .line 232
    monitor-enter p2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 233
    :try_start_5
    invoke-virtual {v3, v11}, Ljava/io/OutputStream;->write([B)V

    .line 234
    invoke-virtual {v3, v0, v6, v12}, Ljava/io/OutputStream;->write([BII)V

    .line 235
    monitor-exit p2

    move/from16 v11, v16

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    :catch_2
    move-exception v0

    .line 238
    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_4
    const/16 v0, 0xa

    shr-long v8, v9, v0

    .line 240
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    sub-long/2addr v10, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v10, v4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "\u043a\u0430\u043d\u0430\u043b "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u0437\u0430\u043a\u0440\u044b\u0442: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e \u0431\u043e\u0439\u0446\u0443 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " \u041a\u0411 \u0437\u0430 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " \u0441"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 241
    invoke-direct/range {p0 .. p2}, Lru/stalker/anomaly/CoopTunnel;->closeChannel(ILjava/io/OutputStream;)V

    return-void

    :catchall_1
    move-exception v0

    .line 216
    :try_start_7
    monitor-exit v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    .line 218
    :catch_3
    invoke-direct/range {p0 .. p2}, Lru/stalker/anomaly/CoopTunnel;->closeChannel(ILjava/io/OutputStream;)V

    return-void
.end method

.method synthetic lambda$serveEngine$2$ru-stalker-anomaly-CoopTunnel(Ljava/net/Socket;Ljava/lang/Object;[ZLjava/io/ByteArrayOutputStream;[Ljava/net/Socket;)V
    .locals 7

    .line 0
    const/16 v0, 0x4000

    .line 301
    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 303
    :try_start_0
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 305
    :goto_0
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_2

    .line 306
    iget-object v4, p0, Lru/stalker/anomaly/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v5, v3

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 307
    monitor-enter p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 308
    :try_start_1
    aget-boolean v4, p3, v1

    if-nez v4, :cond_0

    invoke-virtual {p4, v0, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 309
    :cond_0
    aget-object v4, p5, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_1

    .line 311
    :try_start_2
    invoke-virtual {v4}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-virtual {v4, v0, v1, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 314
    :catch_0
    :cond_1
    :try_start_3
    monitor-exit p2

    goto :goto_0

    :catchall_0
    move-exception p3

    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 317
    :catch_1
    :cond_2
    invoke-static {p1}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 318
    monitor-enter p2

    :try_start_5
    aget-object p1, p5, v1

    invoke-static {p1}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    monitor-exit p2

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1
.end method

.method start()V
    .locals 3

    .line 63
    new-instance v0, Ljava/lang/Thread;

    iget-boolean v1, p0, Lru/stalker/anomaly/CoopTunnel;->host:Z

    if-eqz v1, :cond_0

    new-instance v1, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CoopTunnel;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/CoopTunnel$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/CoopTunnel;)V

    :goto_0
    const-string v2, "coop-tunnel"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 65
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method stats()Ljava/lang/String;
    .locals 5

    .line 82
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v1, p0, Lru/stalker/anomaly/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    .line 83
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    long-to-float v1, v1

    const/high16 v2, 0x44800000    # 1024.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v3, p0, Lru/stalker/anomaly/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    long-to-float v3, v3

    div-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget v3, p0, Lru/stalker/anomaly/CoopTunnel;->drops:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0}, Lru/stalker/anomaly/CoopTunnel;->channelCount()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 82
    const-string v2, "\u043a \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435 %.1f \u041a\u0411, \u043e\u0442 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438 %.1f \u041a\u0411, \u043e\u0431\u0440\u044b\u0432\u043e\u0432 %d, \u043a\u0430\u043d\u0430\u043b\u043e\u0432 %d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method stop()V
    .locals 3

    const/4 v0, 0x1

    .line 69
    iput-boolean v0, p0, Lru/stalker/anomaly/CoopTunnel;->stopped:Z

    .line 70
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 72
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->local:Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 74
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0

    .line 75
    :try_start_1
    iget-object v1, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/Socket;

    invoke-static {v2}, Lru/stalker/anomaly/CoopTunnel;->close(Ljava/net/Socket;)V

    goto :goto_0

    .line 76
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/CoopTunnel;->channels:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 77
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
