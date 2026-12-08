.class final Lru/stalker/cop/CoopTunnel;
.super Ljava/lang/Object;
.source "CoopTunnel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/CoopTunnel$Listener;,
        Lru/stalker/cop/CoopTunnel$DeniedException;,
        Lru/stalker/cop/CoopTunnel$Chan;,
        Lru/stalker/cop/CoopTunnel$Ring;
    }
.end annotation


# static fields
.field private static final DENIED_GIVE_UP_MS:J = 0xea60L

.field static final ENGINE_PORT:I = 0x1546

.field private static final HOST_PING_MS:J = 0x7530L

.field private static final RESUME_MS:J = 0x4650L

.field private static final RING_GUEST:I = 0x80000

.field private static final RING_HOST:I = 0x180000

.field private static final U32:J = 0xffffffffL


# instance fields
.field away:Ljava/util/function/BooleanSupplier;

.field private volatile awayClosed:Z

.field private final chanState:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lru/stalker/cop/CoopTunnel$Chan;",
            ">;"
        }
    .end annotation
.end field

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

.field private curOut:Ljava/io/OutputStream;

.field private final down:Ljava/util/concurrent/atomic/AtomicLong;

.field private volatile drops:I

.field private volatile flowing:Z

.field private final guestPort:I

.field private final host:Z

.field private volatile hostOut:Ljava/io/OutputStream;

.field private incomingAt:J

.field private final key:Ljava/lang/String;

.field private volatile lastDown:J

.field private final listener:Lru/stalker/cop/CoopTunnel$Listener;

.field private local:Ljava/net/ServerSocket;

.field private maxIncomingGap:J

.field private final outLock:Ljava/lang/Object;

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

.field player:Ljava/lang/String;

.field ready:Ljava/util/function/BooleanSupplier;

.field private volatile relay:Ljava/net/Socket;

.field private final relayHost:Ljava/lang/String;

.field private final relayPort:I

.field private final room:Ljava/lang/String;

.field private sampleAt:J

.field private sampleDown:J

.field private sampleUp:J

.field private volatile stopped:Z

.field private final up:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method public static synthetic $r8$lambda$EnX6bz3HB8rxGnNPRU31cZR6M3U(Lru/stalker/cop/CoopTunnel;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/CoopTunnel;->runGuest()V

    return-void
.end method

.method public static synthetic $r8$lambda$FbNVo9jOYxm5cewLkged-lzlFgo(Lru/stalker/cop/CoopTunnel;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/CoopTunnel;->runHost()V

    return-void
.end method

.method public static synthetic $r8$lambda$nqtCk9FTkIWyV78f9V8PSVol1a8(Lru/stalker/cop/CoopTunnel;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/CoopTunnel;->hostPing()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;ZLjava/lang/String;ILjava/lang/String;Ljava/lang/String;Lru/stalker/cop/CoopTunnel$Listener;)V
    .locals 1

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    new-instance v0, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda5;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/CoopTunnel;->ready:Ljava/util/function/BooleanSupplier;

    .line 98
    new-instance v0, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda6;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/CoopTunnel;->away:Ljava/util/function/BooleanSupplier;

    .line 111
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    .line 113
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/CoopTunnel;->chanState:Ljava/util/Map;

    .line 117
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/CoopTunnel;->outLock:Ljava/lang/Object;

    .line 120
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    .line 126
    invoke-static {p1}, Lru/stalker/cop/CoopTunnel;->guestPort(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lru/stalker/cop/CoopTunnel;->guestPort:I

    .line 127
    iput-boolean p2, p0, Lru/stalker/cop/CoopTunnel;->host:Z

    .line 128
    iput-object p3, p0, Lru/stalker/cop/CoopTunnel;->relayHost:Ljava/lang/String;

    .line 129
    iput p4, p0, Lru/stalker/cop/CoopTunnel;->relayPort:I

    .line 130
    iput-object p5, p0, Lru/stalker/cop/CoopTunnel;->room:Ljava/lang/String;

    if-nez p6, :cond_0

    .line 131
    const-string p6, "-"

    :cond_0
    iput-object p6, p0, Lru/stalker/cop/CoopTunnel;->key:Ljava/lang/String;

    .line 132
    iput-object p7, p0, Lru/stalker/cop/CoopTunnel;->listener:Lru/stalker/cop/CoopTunnel$Listener;

    return-void
.end method

.method private channelCount()I
    .locals 2

    .line 531
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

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

    .line 210
    :try_start_0
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private closeChannel(ILjava/net/Socket;Ljava/io/ByteArrayOutputStream;)V
    .locals 5

    .line 605
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    .line 606
    :try_start_0
    iget-object p3, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p3, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, p2, :cond_1

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, p3, :cond_1

    :goto_0
    move p3, v1

    goto :goto_1

    :cond_1
    move p3, v2

    :goto_1
    if-eqz p3, :cond_2

    .line 608
    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 610
    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->chanState:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 612
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 613
    invoke-static {p2}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    if-nez p3, :cond_3

    return-void

    :cond_3
    int-to-byte p1, p1

    const/4 p2, 0x4

    .line 615
    new-array p2, p2, [B

    const/4 p3, 0x3

    aput-byte p3, p2, v2

    aput-byte p1, p2, v1

    const/4 p1, 0x2

    aput-byte v2, p2, p1

    aput-byte v2, p2, p3

    invoke-direct {p0, p2}, Lru/stalker/cop/CoopTunnel;->sendCtl([B)V

    return-void

    :catchall_0
    move-exception p1

    .line 612
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private dropAllChannels()V
    .locals 3

    .line 152
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0

    .line 153
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/Socket;

    invoke-static {v2}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    goto :goto_0

    .line 154
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 155
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 156
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->chanState:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 157
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static guestPort(Landroid/content/Context;)I
    .locals 1

    .line 29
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

.method private hasPending()Z
    .locals 2

    .line 358
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private hostFrame(II[B)V
    .locals 5

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 364
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u0431\u043e\u0435\u0446 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u043b\u0441\u044f, \u043a\u0430\u043d\u0430\u043b "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 365
    invoke-direct {p0, p2}, Lru/stalker/cop/CoopTunnel;->openChannel(I)V

    return-void

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_4

    .line 367
    iget-object p1, p0, Lru/stalker/cop/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    array-length v0, p3

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 368
    array-length p1, p3

    if-lez p1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/CoopTunnel;->sampleIncoming(J)V

    .line 370
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0

    .line 371
    :try_start_0
    iget-object p1, p0, Lru/stalker/cop/CoopTunnel;->chanState:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cop/CoopTunnel$Chan;

    if-eqz p1, :cond_2

    .line 372
    iget-wide v1, p1, Lru/stalker/cop/CoopTunnel$Chan;->recv:J

    array-length v3, p3

    int-to-long v3, v3

    add-long/2addr v1, v3

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    iput-wide v1, p1, Lru/stalker/cop/CoopTunnel$Chan;->recv:J

    .line 373
    :cond_2
    iget-object p1, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/net/Socket;

    .line 374
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/ByteArrayOutputStream;

    if-nez p1, :cond_3

    if-eqz v1, :cond_3

    .line 375
    array-length v2, p3

    const/4 v3, 0x0

    invoke-virtual {v1, p3, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 376
    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_5

    .line 379
    :try_start_1
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    const/4 p3, 0x0

    .line 381
    invoke-direct {p0, p2, p1, p3}, Lru/stalker/cop/CoopTunnel;->closeChannel(ILjava/net/Socket;Ljava/io/ByteArrayOutputStream;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 376
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :cond_4
    const/4 p3, 0x3

    if-ne p1, p3, :cond_5

    .line 386
    iget-object p1, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter p1

    .line 387
    :try_start_3
    iget-object p3, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/net/Socket;

    .line 388
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->chanState:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 391
    invoke-static {p3}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 392
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u0431\u043e\u0435\u0446 \u0443\u0448\u0451\u043b \u0441 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438, \u043a\u0430\u043d\u0430\u043b "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 393
    const-string p1, "\u0411\u043e\u0435\u0446 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u043e\u0442\u0440\u044f\u0434\u0430"

    invoke-direct {p0}, Lru/stalker/cop/CoopTunnel;->channelCount()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    return-void

    :catchall_1
    move-exception p2

    .line 390
    :try_start_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p2

    :cond_5
    :goto_0
    return-void
.end method

.method private hostPing()V
    .locals 8

    .line 509
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 510
    :goto_0
    iget-boolean v2, p0, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v2, :cond_4

    const-wide/16 v2, 0x3e8

    .line 511
    invoke-static {v2, v3}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    .line 512
    iget-object v2, p0, Lru/stalker/cop/CoopTunnel;->hostOut:Ljava/io/OutputStream;

    if-nez v2, :cond_0

    goto :goto_0

    .line 515
    :cond_0
    iget-object v2, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_2

    .line 516
    iget-object v2, p0, Lru/stalker/cop/CoopTunnel;->away:Ljava/util/function/BooleanSupplier;

    invoke-interface {v2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 517
    const-string v2, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u0438\u0433\u0440\u0430 \u0441\u0432\u0451\u0440\u043d\u0443\u0442\u0430 \u043d\u0430\u0434\u043e\u043b\u0433\u043e, \u0431\u043e\u0439\u0446\u043e\u0432 \u043d\u0435\u0442 \u2014 \u0441\u043d\u0438\u043c\u0430\u0435\u043c \u043e\u0442\u0440\u044f\u0434 \u0441 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438"

    invoke-static {v2}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 518
    iput-boolean v4, p0, Lru/stalker/cop/CoopTunnel;->awayClosed:Z

    const/4 v2, 0x0

    .line 519
    iput-object v2, p0, Lru/stalker/cop/CoopTunnel;->hostOut:Ljava/io/OutputStream;

    .line 520
    iget-object v2, p0, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v2}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    goto :goto_0

    .line 523
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long v4, v2, v0

    const-wide/16 v6, 0x7530

    cmp-long v4, v4, v6

    if-gez v4, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x4

    .line 526
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    invoke-direct {p0, v0}, Lru/stalker/cop/CoopTunnel;->sendCtl([B)V

    move-wide v0, v2

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 515
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_4
    return-void

    :array_0
    .array-data 1
        0x4t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method private joinRelay()Ljava/net/Socket;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 801
    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move v3, v2

    :goto_0
    const/16 v5, 0x5a

    const-string v6, "NOROOM"

    if-ge v3, v5, :cond_4

    iget-boolean v5, p0, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v5, :cond_4

    const-wide/16 v4, 0x7d0

    .line 805
    :try_start_0
    const-string v7, "JOIN"

    const-string v8, "v2"

    invoke-direct {p0, v7, v8}, Lru/stalker/cop/CoopTunnel;->openRelay(Ljava/lang/String;Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v7
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 813
    :try_start_1
    invoke-virtual {v7}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    invoke-static {v8}, Lru/stalker/cop/CoopTunnel;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v3, :cond_0

    .line 821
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

    invoke-static {v8}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 822
    :cond_1
    const-string v8, "OK"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    return-object v7

    .line 823
    :cond_2
    invoke-static {v7}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 824
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    move-object v4, v1

    goto :goto_3

    .line 825
    :cond_3
    const-string v6, "\u0416\u0434\u0451\u043c, \u043f\u043e\u043a\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442 \u0417\u043e\u043d\u0443"

    invoke-direct {p0, v6, v2}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 826
    invoke-static {v4, v5}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    move-object v4, v1

    goto :goto_2

    :catch_0
    move-exception v6

    .line 815
    invoke-static {v7}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 817
    invoke-static {v4, v5}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    goto :goto_1

    :catch_1
    move-exception v6

    .line 808
    const-string v7, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u043f\u0435\u0440\u0435\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u043c\u0441\u044f"

    invoke-direct {p0, v7, v2}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 809
    invoke-static {v4, v5}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    :goto_1
    move-object v4, v6

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    if-eqz v4, :cond_6

    .line 828
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    throw v4

    .line 829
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
    invoke-direct {p0, v0, v2}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    return-object v1
.end method

.method static synthetic lambda$new$0()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$new$1()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private openChannel(I)V
    .locals 5

    .line 535
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 536
    new-instance v1, Lru/stalker/cop/CoopTunnel$Chan;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lru/stalker/cop/CoopTunnel$Chan;-><init>(Lru/stalker/cop/CoopTunnel-IA;)V

    .line 537
    iget-object v2, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v2

    .line 538
    :try_start_0
    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 539
    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->chanState:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 540
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 541
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1, v0, v1}, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/CoopTunnel;ILjava/io/ByteArrayOutputStream;Lru/stalker/cop/CoopTunnel$Chan;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "coop-chan-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 595
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void

    :catchall_0
    move-exception p1

    .line 540
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private openRelay(Ljava/lang/String;)Ljava/net/Socket;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 215
    invoke-direct {p0, p1, v0}, Lru/stalker/cop/CoopTunnel;->openRelay(Ljava/lang/String;Ljava/lang/String;)Ljava/net/Socket;

    move-result-object p1

    return-object p1
.end method

.method private openRelay(Ljava/lang/String;Ljava/lang/String;)Ljava/net/Socket;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 221
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 223
    :try_start_0
    new-instance v3, Ljava/net/InetSocketAddress;

    iget-object v4, p0, Lru/stalker/cop/CoopTunnel;->relayHost:Ljava/lang/String;

    iget v5, p0, Lru/stalker/cop/CoopTunnel;->relayPort:I

    invoke-direct {v3, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0x1f40

    invoke-virtual {v0, v3, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x1

    .line 229
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 230
    const-string v3, "JOIN"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-direct {p0}, Lru/stalker/cop/CoopTunnel;->playerMark()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 232
    :goto_0
    const-string v4, ""

    const-string v5, " "

    if-eqz v3, :cond_2

    if-eqz p2, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    const-string v3, "HOST"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    if-eqz p2, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 233
    :cond_3
    :goto_1
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->room:Ljava/lang/String;

    iget-object v6, p0, Lru/stalker/cop/CoopTunnel;->key:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/io/OutputStream;->write([B)V

    .line 234
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-virtual {v0}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430: \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0437\u0430 "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u043c\u0441, "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    return-object v0

    :catch_0
    move-exception p2

    .line 225
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->relayHost:Ljava/lang/String;

    iget v2, p0, Lru/stalker/cop/CoopTunnel;->relayPort:I

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": \u043d\u0435\u0442 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f ("

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "), "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 226
    invoke-static {v0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 227
    throw p2
.end method

.method private playerMark()Ljava/lang/String;
    .locals 7

    const-string v0, "stalker-coop:"

    .line 240
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->player:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 242
    :cond_0
    :try_start_0
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->room:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/cop/CoopTunnel;->player:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 243
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_1

    .line 244
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v5, "%02x"

    aget-byte v6, v0, v3

    and-int/lit16 v6, v6, 0xff

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 245
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    :cond_2
    :goto_1
    return-object v2
.end method

.method static probe(Ljava/lang/String;)J
    .locals 10

    if-nez p0, :cond_0

    .line 847
    const-string p0, "stalker-mobile.ru:5450"

    :cond_0
    const/16 v0, 0x3a

    .line 848
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 849
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, p0

    :goto_0
    const/16 v3, 0x154a

    if-lez v0, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 851
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    const-wide/16 v4, -0x1

    :goto_1
    const/4 p0, 0x2

    if-ge v1, p0, :cond_5

    .line 854
    new-instance p0, Ljava/net/Socket;

    invoke-direct {p0}, Ljava/net/Socket;-><init>()V

    .line 855
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 857
    :try_start_1
    new-instance v0, Ljava/net/InetSocketAddress;

    invoke-direct {v0, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v8, 0x1770

    invoke-virtual {p0, v0, v8}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 858
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sub-long/2addr v8, v6

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-ltz v0, :cond_3

    cmp-long v0, v8, v4

    if-gez v0, :cond_4

    :cond_3
    move-wide v4, v8

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 863
    invoke-static {p0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 864
    throw v0

    .line 863
    :catch_1
    :cond_4
    :goto_2
    invoke-static {p0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    return-wide v4
.end method

.method static probeText(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    .line 871
    const-string p0, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0440\u044f\u0434\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u0441 \u0432\u0430\u0448\u0435\u0439 \u0441\u0435\u0442\u0438 \u2014 \u0431\u043e\u0439\u0446\u044b \u043d\u0435 \u0441\u043c\u043e\u0433\u0443\u0442 \u0441\u043e\u0435\u0434\u0438\u043d\u0438\u0442\u044c\u0441\u044f. \u041e\u0442\u0440\u044f\u0434 \u0438\u0434\u0451\u0442 \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e \u043a \u0441\u0435\u0440\u0432\u0435\u0440\u0443 (\u043f\u043e\u0440\u0442 5450), \u00ab\u0421\u0432\u044f\u0437\u044c \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2192 \u0427\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441\u00bb \u0435\u043c\u0443 \u043d\u0435 \u043f\u043e\u043c\u043e\u0433\u0430\u0435\u0442. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0443\u044e \u0441\u0435\u0442\u044c (\u0432\u0430\u0439\u0444\u0430\u0439 \u0438\u043b\u0438 \u043c\u043e\u0431\u0438\u043b\u044c\u043d\u044b\u0439 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442) \u0438\u043b\u0438 \u0412\u041f\u041d."

    return-object p0

    :cond_0
    const-wide/16 v0, 0x78

    cmp-long v0, p0, v0

    if-gtz v0, :cond_1

    .line 875
    const-string v0, "\u0445\u043e\u0440\u043e\u0448\u0430\u044f"

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x12c

    cmp-long v0, p0, v0

    if-gtz v0, :cond_2

    const-string v0, "\u0441\u0440\u0435\u0434\u043d\u044f\u044f \u2014 \u041d\u041f\u0421 \u0443 \u0431\u043e\u0439\u0446\u043e\u0432 \u043c\u043e\u0433\u0443\u0442 \u0447\u0443\u0442\u044c \u0437\u0430\u043f\u0430\u0437\u0434\u044b\u0432\u0430\u0442\u044c"

    goto :goto_0

    .line 876
    :cond_2
    const-string v0, "\u043f\u043b\u043e\u0445\u0430\u044f \u2014 \u0443 \u0431\u043e\u0439\u0446\u043e\u0432 \u041d\u041f\u0421 \u0438 \u043c\u0430\u0448\u0438\u043d\u044b \u0431\u0443\u0434\u0443\u0442 \u0441\u0438\u043b\u044c\u043d\u043e \u0437\u0430\u043f\u0430\u0437\u0434\u044b\u0432\u0430\u0442\u044c, \u043b\u0443\u0447\u0448\u0435 \u0434\u0440\u0443\u0433\u0430\u044f \u0441\u0435\u0442\u044c"

    .line 877
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u0432\u044f\u0437\u044c \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u043c\u0441, "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ". \u0417\u0430\u0434\u0435\u0440\u0436\u043a\u0430 \u0443 \u0431\u043e\u0439\u0446\u0430 \u2014 \u0435\u0433\u043e \u0441\u0432\u044f\u0437\u044c \u043f\u043b\u044e\u0441 \u0441\u0432\u044f\u0437\u044c \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 834
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 836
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

    .line 837
    :cond_0
    const-string p0, "UTF-8"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private resumeGuest(Ljava/lang/Object;[Ljava/net/Socket;[J[JLru/stalker/cop/CoopTunnel$Ring;)Ljava/net/Socket;
    .locals 12

    .line 759
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 760
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u043c"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v3}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 761
    :goto_0
    iget-boolean v0, p0, Lru/stalker/cop/CoopTunnel;->stopped:Z

    const/4 v4, 0x0

    if-nez v0, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v1

    const-wide/16 v7, 0x4650

    cmp-long v0, v5, v7

    if-gez v0, :cond_3

    .line 765
    :try_start_0
    monitor-enter p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    aget-wide v5, p4, v3

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 766
    :try_start_2
    const-string v0, "JOIN"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "v2r "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v0, v5}, Lru/stalker/cop/CoopTunnel;->openRelay(Ljava/lang/String;Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v5
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 767
    :try_start_3
    invoke-virtual {v5}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CoopTunnel;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 768
    const-string v6, "OK "

    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x3

    .line 769
    invoke-virtual {v0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    .line 770
    monitor-enter p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_0

    .line 771
    :try_start_4
    aget-wide v10, p3, v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    sub-long/2addr v10, v6

    and-long v6, v10, v8

    move-object/from16 v8, p5

    :try_start_5
    invoke-virtual {v8, v6, v7}, Lru/stalker/cop/CoopTunnel$Ring;->tail(J)[B

    move-result-object v0

    if-nez v0, :cond_0

    .line 773
    const-string v0, "\u0431\u043e\u0435\u0446: \u0432\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u0432 \u043a\u0430\u043d\u0430\u043b \u043d\u0435\u043b\u044c\u0437\u044f \u2014 \u043d\u0443\u0436\u043d\u043e\u0433\u043e \u043a\u0443\u0441\u043a\u0430 \u0443\u0436\u0435 \u043d\u0435\u0442"

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 774
    invoke-static {v5}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 775
    monitor-exit p1

    return-object v4

    .line 777
    :cond_0
    invoke-virtual {v5}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/io/OutputStream;->write([B)V

    .line 778
    aput-object v5, p2, v3

    .line 779
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 780
    :try_start_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0431\u043e\u0435\u0446: \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f \u0432 \u0441\u0432\u043e\u0439 \u043a\u0430\u043d\u0430\u043b \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " \u043c\u0441"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_6} :catch_1

    return-object v5

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object/from16 v8, p5

    .line 779
    :goto_1
    :try_start_7
    monitor-exit p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    throw v0

    :cond_1
    move-object/from16 v8, p5

    .line 783
    invoke-static {v5}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 784
    const-string v6, "NOROOM"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 785
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0431\u043e\u0435\u0446: \u0432\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u0432 \u043a\u0430\u043d\u0430\u043b \u043d\u0435\u043b\u044c\u0437\u044f: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_8} :catch_1

    return-object v4

    :catch_0
    move-object/from16 v8, p5

    :catch_1
    move-object v4, v5

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object/from16 v8, p5

    .line 765
    :goto_2
    :try_start_9
    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :try_start_a
    throw v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_3
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_a} :catch_3

    :catchall_3
    move-exception v0

    goto :goto_2

    :catch_2
    move-object/from16 v8, p5

    .line 789
    :catch_3
    :goto_3
    invoke-static {v4}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    :cond_2
    const-wide/16 v4, 0x3e8

    .line 791
    invoke-static {v4, v5}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    goto/16 :goto_0

    .line 793
    :cond_3
    const-string p1, "\u0431\u043e\u0435\u0446: \u0432\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u0432 \u043a\u0430\u043d\u0430\u043b \u0437\u0430 18 \u0441 \u043d\u0435 \u0432\u044b\u0448\u043b\u043e"

    invoke-static {p1}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    return-object v4
.end method

.method private resumeHost(Ljava/net/Socket;Ljava/io/DataInputStream;Ljava/io/OutputStream;)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p3

    const/4 v3, 0x0

    .line 404
    new-array v4, v3, [B

    const/16 v5, 0xbb8

    .line 405
    invoke-virtual {v0, v5}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 407
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    .line 408
    invoke-virtual/range {p2 .. p2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v6
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 409
    :try_start_1
    invoke-virtual/range {p2 .. p2}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v7

    new-array v4, v7, [B

    move-object/from16 v7, p2

    .line 410
    invoke-virtual {v7, v4}, Ljava/io/DataInputStream;->readFully([B)V
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move v6, v3

    :catch_1
    const/4 v5, -0x1

    .line 414
    :goto_0
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    const/4 v0, 0x6

    if-ne v5, v0, :cond_8

    .line 415
    array-length v7, v4

    if-nez v7, :cond_0

    goto/16 :goto_8

    .line 423
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move v5, v3

    :goto_1
    add-int/lit8 v6, v5, 0x5

    .line 424
    array-length v7, v4

    const/16 v9, 0x18

    const/16 v10, 0x8

    if-gt v6, v7, :cond_1

    .line 425
    aget-byte v7, v4, v5

    and-int/lit16 v7, v7, 0xff

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    add-int/lit8 v11, v5, 0x1

    aget-byte v11, v4, v11

    int-to-long v11, v11

    const-wide/16 v13, 0xff

    and-long/2addr v11, v13

    shl-long/2addr v11, v9

    add-int/lit8 v9, v5, 0x2

    aget-byte v9, v4, v9

    const/16 p1, 0x10

    int-to-long v8, v9

    and-long/2addr v8, v13

    shl-long v8, v8, p1

    or-long/2addr v8, v11

    add-int/lit8 v11, v5, 0x3

    aget-byte v11, v4, v11

    int-to-long v11, v11

    and-long/2addr v11, v13

    shl-long v10, v11, v10

    or-long/2addr v8, v10

    add-int/lit8 v5, v5, 0x4

    aget-byte v5, v4, v5

    int-to-long v10, v5

    and-long/2addr v10, v13

    or-long/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v5, v6

    goto :goto_1

    :cond_1
    const/16 p1, 0x10

    .line 427
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 428
    iget-object v7, v1, Lru/stalker/cop/CoopTunnel;->outLock:Ljava/lang/Object;

    monitor-enter v7

    .line 429
    :try_start_2
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 430
    iget-object v6, v1, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 431
    :try_start_3
    iget-object v8, v1, Lru/stalker/cop/CoopTunnel;->chanState:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v11, v3

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const/16 v16, 0x1

    if-eqz v12, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .line 432
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    move/from16 p2, v9

    move-object/from16 v9, v17

    check-cast v9, Ljava/lang/Integer;

    move/from16 v17, v10

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 433
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lru/stalker/cop/CoopTunnel$Chan;

    .line 434
    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Long;

    if-nez v18, :cond_2

    const/16 v18, 0x0

    move/from16 v20, v3

    move-object/from16 v21, v4

    const/16 v19, 0x3

    :goto_3
    move-object/from16 v3, v18

    goto :goto_4

    :cond_2
    const/16 v19, 0x3

    .line 435
    iget-object v14, v12, Lru/stalker/cop/CoopTunnel$Chan;->ring:Lru/stalker/cop/CoopTunnel$Ring;

    move/from16 v20, v3

    move-object/from16 v21, v4

    iget-wide v3, v12, Lru/stalker/cop/CoopTunnel$Chan;->sent:J

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Long;->longValue()J

    move-result-wide v22

    sub-long v3, v3, v22

    const-wide v22, 0xffffffffL

    and-long v3, v3, v22

    invoke-virtual {v14, v3, v4}, Lru/stalker/cop/CoopTunnel$Ring;->tail(J)[B

    move-result-object v18

    goto :goto_3

    :goto_4
    if-nez v3, :cond_3

    move-object/from16 v4, v21

    .line 437
    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v9, p2

    move/from16 v10, v17

    move/from16 v3, v20

    goto :goto_2

    :cond_3
    move-object/from16 v4, v21

    move/from16 v9, v20

    .line 440
    :goto_5
    array-length v14, v3

    if-ge v9, v14, :cond_4

    .line 441
    array-length v14, v3

    sub-int/2addr v14, v9

    const/16 v18, 0x2

    const v15, 0xffff

    invoke-static {v15, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    move/from16 v21, v15

    int-to-byte v15, v10

    shr-int/lit8 v13, v14, 0x8

    int-to-byte v13, v13

    move-object/from16 v23, v0

    int-to-byte v0, v14

    move/from16 v24, v0

    move-object/from16 v25, v4

    const/4 v0, 0x4

    .line 442
    new-array v4, v0, [B

    aput-byte v18, v4, v20

    aput-byte v15, v4, v16

    aput-byte v13, v4, v18

    aput-byte v24, v4, v19

    invoke-virtual {v2, v4}, Ljava/io/OutputStream;->write([B)V

    .line 443
    invoke-virtual {v2, v3, v9, v14}, Ljava/io/OutputStream;->write([BII)V

    add-int v9, v9, v21

    move-object/from16 v0, v23

    move-object/from16 v4, v25

    goto :goto_5

    :cond_4
    move-object/from16 v23, v0

    move-object/from16 v25, v4

    .line 445
    invoke-virtual {v5, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 446
    iget-wide v3, v12, Lru/stalker/cop/CoopTunnel$Chan;->recv:J

    shr-long v3, v3, p2

    long-to-int v0, v3

    invoke-virtual {v5, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 447
    iget-wide v3, v12, Lru/stalker/cop/CoopTunnel$Chan;->recv:J

    shr-long v3, v3, p1

    long-to-int v0, v3

    invoke-virtual {v5, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 448
    iget-wide v3, v12, Lru/stalker/cop/CoopTunnel$Chan;->recv:J

    shr-long v3, v3, v17

    long-to-int v0, v3

    invoke-virtual {v5, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 449
    iget-wide v3, v12, Lru/stalker/cop/CoopTunnel$Chan;->recv:J

    long-to-int v0, v3

    invoke-virtual {v5, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v11, v11, 0x1

    move/from16 v9, p2

    move/from16 v10, v17

    move/from16 v3, v20

    move-object/from16 v0, v23

    move-object/from16 v4, v25

    goto/16 :goto_2

    :cond_5
    move/from16 v20, v3

    move-object/from16 v25, v4

    move/from16 v17, v10

    const/16 v18, 0x2

    const/16 v19, 0x3

    .line 452
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 453
    iget-object v4, v1, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/Socket;

    invoke-static {v4}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 454
    iget-object v4, v1, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    iget-object v4, v1, Lru/stalker/cop/CoopTunnel;->chanState:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 457
    :cond_6
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 458
    :try_start_4
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 459
    array-length v3, v0

    shr-int/lit8 v3, v3, 0x8

    int-to-byte v3, v3

    array-length v4, v0

    int-to-byte v4, v4

    const/4 v5, 0x4

    new-array v5, v5, [B

    const/4 v6, 0x7

    aput-byte v6, v5, v20

    aput-byte v20, v5, v16

    aput-byte v3, v5, v18

    aput-byte v4, v5, v19

    invoke-virtual {v2, v5}, Ljava/io/OutputStream;->write([B)V

    .line 460
    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 461
    iput-object v2, v1, Lru/stalker/cop/CoopTunnel;->curOut:Ljava/io/OutputStream;

    .line 462
    monitor-exit v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 463
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, ""

    goto :goto_7

    :cond_7
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ", \u0437\u0430\u043a\u0440\u044b\u0442\u043e "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_7
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u0432\u0435\u0440\u043d\u0443\u043b\u0438\u0441\u044c \u0432 \u043e\u0442\u0440\u044f\u0434 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u0440\u044b\u0432\u0430, \u043a\u0430\u043d\u0430\u043b\u043e\u0432 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 464
    const-string v0, "\u0421\u0432\u044f\u0437\u044c \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430"

    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->channelCount()I

    move-result v2

    invoke-direct {v1, v0, v2}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    return-void

    :catchall_0
    move-exception v0

    .line 457
    :try_start_5
    monitor-exit v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0

    :catchall_1
    move-exception v0

    .line 462
    monitor-exit v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw v0

    :cond_8
    :goto_8
    move/from16 v20, v3

    if-gez v5, :cond_9

    .line 416
    const-string v3, "\u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 \u0441\u0442\u0430\u0440\u0430\u044f"

    goto :goto_9

    :cond_9
    if-ne v5, v0, :cond_a

    const-string v3, "\u043e\u0442\u0440\u044f\u0434\u0430 \u0443\u0436\u0435 \u043d\u0435\u0442"

    goto :goto_9

    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "\u043a\u0430\u0434\u0440 "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_9
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u0432\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u0432 \u043f\u0440\u0435\u0436\u043d\u0438\u0439 \u043e\u0442\u0440\u044f\u0434 \u043d\u0435 \u0432\u044b\u0448\u043b\u043e ("

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ") \u2014 \u0431\u043e\u0439\u0446\u044b \u0432\u043e\u0439\u0434\u0443\u0442 \u0437\u0430\u043d\u043e\u0432\u043e"

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 417
    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->dropAllChannels()V

    .line 418
    iget-object v3, v1, Lru/stalker/cop/CoopTunnel;->outLock:Ljava/lang/Object;

    monitor-enter v3

    :try_start_7
    iput-object v2, v1, Lru/stalker/cop/CoopTunnel;->curOut:Ljava/io/OutputStream;

    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 419
    const-string v2, "\u041e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u044b\u0442 \u2014 \u0436\u0434\u0451\u043c \u0431\u043e\u0439\u0446\u043e\u0432"

    move/from16 v3, v20

    invoke-direct {v1, v2, v3}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    if-ltz v5, :cond_b

    if-eq v5, v0, :cond_b

    .line 420
    invoke-direct {v1, v5, v6, v4}, Lru/stalker/cop/CoopTunnel;->hostFrame(II[B)V

    :cond_b
    return-void

    :catchall_2
    move-exception v0

    .line 418
    :try_start_8
    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw v0
.end method

.method private runGuest()V
    .locals 7

    const-string v0, "\u0431\u043e\u0435\u0446: \u043f\u043e\u0440\u0442 \u0442\u0443\u043d\u043d\u0435\u043b\u044f "

    const/4 v1, 0x0

    .line 622
    :try_start_0
    new-instance v2, Ljava/net/ServerSocket;

    invoke-direct {v2}, Ljava/net/ServerSocket;-><init>()V

    iput-object v2, p0, Lru/stalker/cop/CoopTunnel;->local:Ljava/net/ServerSocket;

    const/4 v3, 0x1

    .line 623
    invoke-virtual {v2, v3}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 624
    iget-object v2, p0, Lru/stalker/cop/CoopTunnel;->local:Ljava/net/ServerSocket;

    new-instance v4, Ljava/net/InetSocketAddress;

    const-string v5, "127.0.0.1"

    invoke-static {v5}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    iget v6, p0, Lru/stalker/cop/CoopTunnel;->guestPort:I

    invoke-direct {v4, v5, v6}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v2, v4}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;)V

    .line 625
    iget v2, p0, Lru/stalker/cop/CoopTunnel;->guestPort:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043e\u0442\u043a\u0440\u044b\u0442"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 626
    const-string v2, "\u0416\u0434\u0451\u043c \u0438\u0433\u0440\u0443"

    invoke-direct {p0, v2, v1}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 632
    :goto_0
    iget-boolean v0, p0, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 635
    :try_start_1
    iget-object v2, p0, Lru/stalker/cop/CoopTunnel;->local:Ljava/net/ServerSocket;

    invoke-virtual {v2}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 636
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 637
    const-string v2, "\u0431\u043e\u0435\u0446: \u0434\u0432\u0438\u0436\u043e\u043a \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u043b\u0441\u044f \u043a \u0442\u0443\u043d\u043d\u0435\u043b\u044e"

    invoke-static {v2}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 638
    invoke-direct {p0, v0}, Lru/stalker/cop/CoopTunnel;->serveEngine(Ljava/net/Socket;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 640
    iget-boolean v4, p0, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v4, :cond_0

    .line 641
    iget v4, p0, Lru/stalker/cop/CoopTunnel;->drops:I

    add-int/2addr v4, v3

    iput v4, p0, Lru/stalker/cop/CoopTunnel;->drops:I

    .line 642
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0431\u043e\u0435\u0446: \u0441\u0431\u043e\u0439 \u0442\u0443\u043d\u043d\u0435\u043b\u044f: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 643
    const-string v2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430"

    invoke-direct {p0, v2, v1}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    :cond_0
    const-wide/16 v4, 0x3e8

    .line 645
    invoke-static {v4, v5}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    .line 647
    :goto_1
    invoke-static {v0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    goto :goto_0

    :cond_1
    return-void

    :catch_1
    move-exception v2

    .line 628
    iget v3, p0, Lru/stalker/cop/CoopTunnel;->guestPort:I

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

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 629
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043f\u043e\u0440\u0442 \u043e\u0442\u0440\u044f\u0434\u0430"

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    return-void
.end method

.method private runHost()V
    .locals 18

    move-object/from16 v1, p0

    .line 260
    :goto_0
    iget-boolean v0, v1, Lru/stalker/cop/CoopTunnel;->stopped:Z

    const-wide/16 v2, 0x3e8

    const/4 v4, 0x0

    if-nez v0, :cond_0

    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->ready:Ljava/util/function/BooleanSupplier;

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-nez v0, :cond_0

    .line 261
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u043c \u0417\u043e\u043d\u0443 \u2014 \u043e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438"

    invoke-direct {v1, v0, v4}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 262
    invoke-static {v2, v3}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    goto :goto_0

    .line 264
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v5, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda4;

    invoke-direct {v5, v1}, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cop/CoopTunnel;)V

    const-string v6, "coop-ping"

    invoke-direct {v0, v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v5, 0x1

    .line 265
    invoke-virtual {v0, v5}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 266
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const-wide/16 v6, 0x0

    move v10, v4

    move-wide v8, v6

    move-wide v11, v8

    .line 267
    :goto_1
    iget-boolean v0, v1, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v0, :cond_12

    .line 268
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->away:Ljava/util/function/BooleanSupplier;

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 269
    const-string v0, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u0438\u0433\u0440\u0430 \u0441\u0432\u0451\u0440\u043d\u0443\u0442\u0430 \u043d\u0430\u0434\u043e\u043b\u0433\u043e \u2014 \u043e\u0442\u0440\u044f\u0434 \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0442 \u043d\u0430 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435 \u0434\u043e \u0432\u043e\u0437\u0432\u0440\u0430\u0442\u0430"

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 270
    :goto_2
    iget-boolean v0, v1, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v0, :cond_1

    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->away:Ljava/util/function/BooleanSupplier;

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 271
    const-string v0, "\u0418\u0433\u0440\u0430 \u0441\u0432\u0451\u0440\u043d\u0443\u0442\u0430 \u2014 \u043e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f, \u043a\u043e\u0433\u0434\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u0435\u0440\u043d\u0451\u0442\u0441\u044f"

    invoke-direct {v1, v0, v4}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 272
    invoke-static {v2, v3}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    goto :goto_2

    .line 274
    :cond_1
    iget-boolean v0, v1, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-eqz v0, :cond_2

    goto/16 :goto_f

    .line 275
    :cond_2
    const-string v0, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f \u0432 \u0438\u0433\u0440\u0443 \u2014 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u043c \u043e\u0442\u0440\u044f\u0434 \u0441\u043d\u043e\u0432\u0430"

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 278
    :cond_3
    :try_start_0
    const-string v0, "HOST"

    cmp-long v13, v8, v6

    if-lez v13, :cond_4

    const-string v14, "v2r"

    goto :goto_3

    :cond_4
    const-string v14, "v2"

    :goto_3
    invoke-direct {v1, v0, v14}, Lru/stalker/cop/CoopTunnel;->openRelay(Ljava/lang/String;Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v0

    iput-object v0, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 280
    :try_start_1
    new-instance v0, Ljava/io/DataInputStream;

    iget-object v10, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-virtual {v10}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v0, v10}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 281
    iget-object v10, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-virtual {v10}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v10

    if-lez v13, :cond_5

    .line 283
    iget-object v13, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-direct {v1, v13, v0, v10}, Lru/stalker/cop/CoopTunnel;->resumeHost(Ljava/net/Socket;Ljava/io/DataInputStream;Ljava/io/OutputStream;)V

    move-wide v8, v6

    goto :goto_4

    .line 286
    :cond_5
    iget-object v13, v1, Lru/stalker/cop/CoopTunnel;->outLock:Ljava/lang/Object;

    monitor-enter v13
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iput-object v10, v1, Lru/stalker/cop/CoopTunnel;->curOut:Ljava/io/OutputStream;

    monitor-exit v13
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 287
    :try_start_3
    const-string v13, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u043e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u044b\u0442 \u043d\u0430 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435"

    invoke-static {v13}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 288
    const-string v13, "\u041e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u044b\u0442 \u2014 \u0436\u0434\u0451\u043c \u0431\u043e\u0439\u0446\u043e\u0432"

    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->channelCount()I

    move-result v14

    invoke-direct {v1, v13, v14}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 290
    :goto_4
    iput-object v10, v1, Lru/stalker/cop/CoopTunnel;->hostOut:Ljava/io/OutputStream;

    move v10, v5

    .line 292
    :goto_5
    iget-boolean v13, v1, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v13, :cond_8

    .line 293
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v13

    if-eqz v10, :cond_7

    const/16 v10, 0x44

    if-eq v13, v10, :cond_6

    goto :goto_6

    .line 295
    :cond_6
    new-instance v0, Lru/stalker/cop/CoopTunnel$DeniedException;

    invoke-direct {v0}, Lru/stalker/cop/CoopTunnel$DeniedException;-><init>()V

    throw v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 298
    :cond_7
    :goto_6
    :try_start_4
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v10

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v11

    .line 299
    new-array v11, v11, [B

    .line 300
    invoke-virtual {v0, v11}, Ljava/io/DataInputStream;->readFully([B)V

    .line 301
    invoke-direct {v1, v13, v10, v11}, Lru/stalker/cop/CoopTunnel;->hostFrame(II[B)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move v10, v4

    move-wide v11, v6

    goto :goto_5

    :catch_0
    move-exception v0

    move v10, v4

    move-wide v11, v6

    goto :goto_7

    .line 352
    :cond_8
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    move-wide/from16 v16, v2

    move v10, v4

    goto/16 :goto_d

    :catchall_0
    move-exception v0

    .line 286
    :try_start_5
    monitor-exit v13
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catch_1
    move-exception v0

    move v10, v4

    goto :goto_7

    :catchall_1
    move-exception v0

    goto/16 :goto_e

    :catch_2
    move-exception v0

    .line 304
    :goto_7
    :try_start_7
    iget-object v13, v1, Lru/stalker/cop/CoopTunnel;->outLock:Ljava/lang/Object;

    monitor-enter v13
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    const/4 v14, 0x0

    :try_start_8
    iput-object v14, v1, Lru/stalker/cop/CoopTunnel;->curOut:Ljava/io/OutputStream;

    monitor-exit v13
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 305
    :try_start_9
    iput-object v14, v1, Lru/stalker/cop/CoopTunnel;->hostOut:Ljava/io/OutputStream;

    .line 306
    iget-boolean v13, v1, Lru/stalker/cop/CoopTunnel;->stopped:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    if-eqz v13, :cond_9

    .line 352
    :goto_8
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    return-void

    .line 307
    :cond_9
    :try_start_a
    instance-of v13, v0, Lru/stalker/cop/CoopTunnel$DeniedException;

    if-eqz v13, :cond_c

    .line 308
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    cmp-long v0, v11, v6

    if-nez v0, :cond_a

    .line 311
    const-string v0, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u0435\u0442 \u0432 \u043e\u0442\u0440\u044f\u0434 (DENIED) \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d \u043d\u0430 \u0441\u0430\u0439\u0442\u0435?"

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    move-wide v11, v8

    :cond_a
    sub-long/2addr v8, v11

    const-wide/32 v13, 0xea60

    cmp-long v0, v8, v13

    if-ltz v0, :cond_b

    .line 314
    const-string v0, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u0435\u0442 60 \u0441 \u2014 \u043e\u0442\u0440\u044f\u0434 \u0437\u0430\u043a\u0440\u044b\u0442, \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u043c\u0441\u044f"

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 315
    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->dropAllChannels()V

    .line 316
    const-string v0, "\u0411\u043e\u0439 \u0437\u0430\u043a\u0440\u044b\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u0432 \u043b\u0430\u0443\u043d\u0447\u0435\u0440"

    invoke-direct {v1, v0, v4}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    goto :goto_8

    .line 320
    :cond_b
    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->dropAllChannels()V

    .line 321
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u043f\u0435\u0440\u0435\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u043c\u0441\u044f"

    invoke-direct {v1, v0, v4}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    const-wide/16 v8, 0x1388

    .line 322
    invoke-static {v8, v9}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    goto :goto_9

    .line 325
    :cond_c
    iget-boolean v13, v1, Lru/stalker/cop/CoopTunnel;->awayClosed:Z

    if-eqz v13, :cond_d

    .line 326
    iput-boolean v4, v1, Lru/stalker/cop/CoopTunnel;->awayClosed:Z

    .line 328
    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->dropAllChannels()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 352
    :goto_9
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    move-wide v8, v6

    goto/16 :goto_1

    .line 331
    :cond_d
    :try_start_b
    iget v13, v1, Lru/stalker/cop/CoopTunnel;->drops:I

    add-int/2addr v13, v5

    iput v13, v1, Lru/stalker/cop/CoopTunnel;->drops:I

    .line 332
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    .line 333
    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->channelCount()I

    move-result v15

    if-gtz v15, :cond_f

    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->hasPending()Z

    move-result v15

    if-eqz v15, :cond_e

    goto :goto_a

    :cond_e
    move-wide/from16 v16, v2

    goto :goto_c

    :cond_f
    :goto_a
    cmp-long v15, v8, v6

    if-nez v15, :cond_10

    .line 336
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->channelCount()I

    move-result v9

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v16, v2

    const-string v2, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u043e\u0431\u0440\u044b\u0432 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438 ("

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "), \u0431\u043e\u0439\u0446\u043e\u0432 "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u2014 \u0434\u0435\u0440\u0436\u0438\u043c \u043a\u0430\u043d\u0430\u043b\u044b \u0438 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0430\u0435\u043c\u0441\u044f"

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    move-wide v8, v13

    goto :goto_b

    :cond_10
    move-wide/from16 v16, v2

    :goto_b
    sub-long/2addr v13, v8

    const-wide/16 v2, 0x4650

    cmp-long v2, v13, v2

    if-gez v2, :cond_11

    .line 339
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u043c, \u0438\u0433\u0440\u0430 \u043d\u0430 \u043f\u0430\u0443\u0437\u0435"

    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->channelCount()I

    move-result v2

    invoke-direct {v1, v0, v2}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    .line 340
    invoke-static/range {v16 .. v17}, Lru/stalker/cop/CoopTunnel;->sleep(J)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 352
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    goto :goto_d

    .line 343
    :cond_11
    :try_start_c
    const-string v2, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u0432\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u0437\u0430 18 \u0441 \u043d\u0435 \u0432\u044b\u0448\u043b\u043e \u2014 \u043e\u0442\u0440\u044f\u0434 \u043d\u0430\u0447\u0438\u043d\u0430\u0435\u0442\u0441\u044f \u0437\u0430\u043d\u043e\u0432\u043e"

    invoke-static {v2}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 346
    :goto_c
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->channelCount()I

    move-result v2

    add-int/lit8 v10, v10, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u043e\u0431\u0440\u044b\u0432 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438 ("

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "), \u0431\u043e\u0439\u0446\u043e\u0432 \u0431\u044b\u043b\u043e "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", \u043f\u043e\u043f\u044b\u0442\u043a\u0430 "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 347
    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->dropAllChannels()V

    .line 348
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u043f\u0435\u0440\u0435\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u043c\u0441\u044f"

    invoke-direct {v1, v0, v4}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    int-to-long v2, v10

    mul-long v2, v2, v16

    const-wide/16 v8, 0x2710

    .line 350
    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-static {v2, v3}, Lru/stalker/cop/CoopTunnel;->sleep(J)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 352
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    move-wide v8, v6

    :goto_d
    move-wide/from16 v2, v16

    goto/16 :goto_1

    :catchall_2
    move-exception v0

    .line 304
    :try_start_d
    monitor-exit v13
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :try_start_e
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 352
    :goto_e
    iget-object v2, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v2}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 353
    throw v0

    :cond_12
    :goto_f
    return-void
.end method

.method private sampleIncoming(J)V
    .locals 18

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    .line 176
    monitor-enter p0

    .line 177
    :try_start_0
    iget-wide v4, v1, Lru/stalker/cop/CoopTunnel;->sampleAt:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_0

    .line 178
    iput-wide v2, v1, Lru/stalker/cop/CoopTunnel;->incomingAt:J

    iput-wide v2, v1, Lru/stalker/cop/CoopTunnel;->sampleAt:J

    .line 179
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    iput-wide v2, v1, Lru/stalker/cop/CoopTunnel;->sampleUp:J

    .line 180
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    iput-wide v2, v1, Lru/stalker/cop/CoopTunnel;->sampleDown:J

    .line 181
    monitor-exit p0

    return-void

    .line 183
    :cond_0
    iget-wide v4, v1, Lru/stalker/cop/CoopTunnel;->maxIncomingGap:J

    iget-wide v8, v1, Lru/stalker/cop/CoopTunnel;->incomingAt:J

    sub-long v8, v2, v8

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v1, Lru/stalker/cop/CoopTunnel;->maxIncomingGap:J

    .line 184
    iput-wide v2, v1, Lru/stalker/cop/CoopTunnel;->incomingAt:J

    .line 185
    iget-wide v4, v1, Lru/stalker/cop/CoopTunnel;->sampleAt:J

    sub-long v4, v2, v4

    const-wide/16 v8, 0x3a98

    cmp-long v0, v4, v8

    if-gez v0, :cond_1

    .line 186
    monitor-exit p0

    return-void

    .line 187
    :cond_1
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v8

    .line 188
    iget-object v0, v1, Lru/stalker/cop/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    .line 189
    iget-wide v12, v1, Lru/stalker/cop/CoopTunnel;->sampleUp:J

    sub-long v12, v8, v12

    iget-wide v14, v1, Lru/stalker/cop/CoopTunnel;->sampleDown:J

    sub-long v14, v10, v14

    .line 190
    iput-wide v8, v1, Lru/stalker/cop/CoopTunnel;->sampleUp:J

    .line 191
    iput-wide v10, v1, Lru/stalker/cop/CoopTunnel;->sampleDown:J

    .line 194
    iput-wide v2, v1, Lru/stalker/cop/CoopTunnel;->sampleAt:J

    .line 195
    iget-wide v2, v1, Lru/stalker/cop/CoopTunnel;->maxIncomingGap:J

    .line 196
    iput-wide v6, v1, Lru/stalker/cop/CoopTunnel;->maxIncomingGap:J

    .line 197
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 198
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "%s: \u0437\u0430 %.1f \u0441 \u043a \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435 %.1f \u041a\u0411/\u0441, \u043e\u0442 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438 %.1f \u041a\u0411/\u0441; \u0441\u0430\u043c\u044b\u0439 \u0434\u043e\u043b\u0433\u0438\u0439 \u043f\u0440\u043e\u043c\u0435\u0436\u0443\u0442\u043e\u043a \u043c\u0435\u0436\u0434\u0443 \u0432\u0445\u043e\u0434\u044f\u0449\u0438\u043c\u0438 \u0434\u0430\u043d\u043d\u044b\u043c\u0438 %d \u043c\u0441"

    .line 200
    iget-boolean v7, v1, Lru/stalker/cop/CoopTunnel;->host:Z

    if-eqz v7, :cond_2

    const-string v7, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440"

    goto :goto_0

    :cond_2
    const-string v7, "\u0431\u043e\u0435\u0446"

    :goto_0
    long-to-double v8, v4

    const-wide v10, 0x408f400000000000L    # 1000.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    long-to-double v12, v12

    mul-double/2addr v12, v10

    const-wide/16 v16, 0x400

    mul-long v4, v4, v16

    long-to-double v4, v4

    div-double/2addr v12, v4

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    long-to-double v12, v14

    mul-double/2addr v12, v10

    div-double/2addr v12, v4

    .line 201
    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v7, v8, v9, v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 198
    invoke-static {v0, v6, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    .line 197
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private sendCtl([B)V
    .locals 2

    .line 493
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->outLock:Ljava/lang/Object;

    monitor-enter v0

    .line 494
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->curOut:Ljava/io/OutputStream;

    if-nez v1, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 496
    :cond_0
    :try_start_1
    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 498
    :try_start_2
    iput-object p1, p0, Lru/stalker/cop/CoopTunnel;->curOut:Ljava/io/OutputStream;

    .line 499
    iget-object p1, p0, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {p1}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 501
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private sendData(ILru/stalker/cop/CoopTunnel$Chan;[BI)V
    .locals 5

    .line 469
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->outLock:Ljava/lang/Object;

    monitor-enter v0

    .line 470
    :try_start_0
    iget-wide v1, p2, Lru/stalker/cop/CoopTunnel$Chan;->sent:J

    int-to-long v3, p4

    add-long/2addr v1, v3

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    iput-wide v1, p2, Lru/stalker/cop/CoopTunnel$Chan;->sent:J

    .line 471
    iget-object p2, p2, Lru/stalker/cop/CoopTunnel$Chan;->ring:Lru/stalker/cop/CoopTunnel$Ring;

    const/4 v1, 0x0

    invoke-virtual {p2, p3, v1, p4}, Lru/stalker/cop/CoopTunnel$Ring;->push([BII)V

    .line 472
    iget-object p2, p0, Lru/stalker/cop/CoopTunnel;->curOut:Ljava/io/OutputStream;

    if-nez p2, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_0
    add-int/lit8 p2, p4, 0x4

    .line 477
    :try_start_1
    new-array p2, p2, [B

    const/4 v2, 0x2

    .line 478
    aput-byte v2, p2, v1

    const/4 v3, 0x1

    int-to-byte p1, p1

    .line 479
    aput-byte p1, p2, v3

    shr-int/lit8 p1, p4, 0x8

    int-to-byte p1, p1

    .line 480
    aput-byte p1, p2, v2

    const/4 p1, 0x3

    int-to-byte v2, p4

    .line 481
    aput-byte v2, p2, p1

    const/4 p1, 0x4

    .line 482
    invoke-static {p3, v1, p2, p1, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 483
    iget-object p1, p0, Lru/stalker/cop/CoopTunnel;->curOut:Ljava/io/OutputStream;

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 485
    :try_start_2
    iput-object p1, p0, Lru/stalker/cop/CoopTunnel;->curOut:Ljava/io/OutputStream;

    .line 486
    iget-object p1, p0, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {p1}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 488
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private serveEngine(Ljava/net/Socket;)V
    .locals 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 657
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 658
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/4 v9, 0x1

    .line 659
    new-array v3, v9, [Ljava/net/Socket;

    .line 660
    new-array v4, v9, [Z

    const/4 v10, 0x0

    aput-boolean v10, v4, v10

    .line 662
    new-array v6, v9, [J

    const-wide/16 v11, 0x0

    aput-wide v11, v6, v10

    new-array v13, v9, [J

    aput-wide v11, v13, v10

    .line 663
    new-instance v7, Lru/stalker/cop/CoopTunnel$Ring;

    const/high16 v0, 0x80000

    invoke-direct {v7, v0}, Lru/stalker/cop/CoopTunnel$Ring;-><init>(I)V

    .line 664
    new-instance v14, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda0;

    move-object/from16 v1, p0

    move-object v8, v3

    move-object v3, v2

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/CoopTunnel;Ljava/net/Socket;Ljava/lang/Object;[ZLjava/io/ByteArrayOutputStream;[JLru/stalker/cop/CoopTunnel$Ring;[Ljava/net/Socket;)V

    move-object v2, v3

    move-object v3, v8

    move-object v8, v4

    move-object v4, v6

    move-object v6, v7

    move-object v7, v5

    const-string v5, "coop-up"

    invoke-direct {v14, v0, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 686
    invoke-virtual {v14}, Ljava/lang/Thread;->start()V

    move v15, v10

    const/4 v0, 0x0

    .line 688
    :goto_0
    iget-boolean v5, v1, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v5, :cond_b

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->isClosed()Z

    move-result v5

    if-nez v5, :cond_b

    if-eqz v0, :cond_0

    move-object v5, v0

    goto :goto_1

    .line 689
    :cond_0
    invoke-direct {v1}, Lru/stalker/cop/CoopTunnel;->joinRelay()Ljava/net/Socket;

    move-result-object v5

    :goto_1
    if-nez v5, :cond_1

    .line 691
    invoke-static/range {p1 .. p1}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    return-void

    :cond_1
    if-nez v0, :cond_3

    .line 696
    monitor-enter v2

    .line 697
    :try_start_0
    aput-object v5, v3, v10

    .line 698
    invoke-virtual {v6}, Lru/stalker/cop/CoopTunnel$Ring;->clear()V

    .line 699
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    move-wide/from16 v16, v11

    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v11

    invoke-virtual {v6, v0, v10, v11}, Lru/stalker/cop/CoopTunnel$Ring;->push([BII)V

    .line 700
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    int-to-long v11, v0

    aput-wide v11, v4, v10

    .line 701
    aput-wide v16, v13, v10

    .line 702
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {v5}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/io/OutputStream;->write([B)V

    .line 703
    :cond_2
    monitor-exit v2

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_3
    move-wide/from16 v16, v11

    .line 706
    :goto_2
    iput-object v5, v1, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    .line 707
    const-string v0, "\u0412 \u043e\u0442\u0440\u044f\u0434\u0435"

    invoke-direct {v1, v0, v9}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    if-lez v15, :cond_4

    .line 708
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, ", \u043f\u043e\u0432\u0442\u043e\u0440 "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", \u043f\u0440\u0438\u0432\u0435\u0442\u0441\u0442\u0432\u0438\u0435 "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0431\u0430\u0439\u0442"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    const-string v0, ""

    :goto_3
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u0431\u043e\u0435\u0446: \u0432\u043e\u0448\u0451\u043b \u0432 \u043e\u0442\u0440\u044f\u0434 \u043d\u0430 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    const/16 v0, 0x4000

    .line 709
    new-array v0, v0, [B

    .line 710
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 711
    const-string v18, "\u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435"

    const/16 v19, 0x0

    .line 713
    :try_start_1
    invoke-virtual {v5}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v14

    move/from16 v20, v10

    .line 714
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v10
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4

    move/from16 v23, v9

    move-wide/from16 v21, v16

    .line 716
    :goto_4
    :try_start_2
    invoke-virtual {v14, v0}, Ljava/io/InputStream;->read([B)I

    move-result v9
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    if-lez v9, :cond_6

    move-object/from16 v24, v3

    move-object/from16 v25, v4

    .line 717
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v1, Lru/stalker/cop/CoopTunnel;->lastDown:J

    .line 718
    aget-boolean v3, v8, v20

    if-nez v3, :cond_5

    iget-wide v3, v1, Lru/stalker/cop/CoopTunnel;->lastDown:J
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    sub-long/2addr v3, v11

    move-object/from16 v26, v5

    :try_start_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    move-object/from16 v27, v6

    :try_start_5
    const-string v6, "\u0431\u043e\u0435\u0446: \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " \u043c\u0441"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_7

    :cond_5
    move-object/from16 v26, v5

    move-object/from16 v27, v6

    .line 719
    :goto_5
    monitor-enter v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 720
    :try_start_6
    aput-boolean v23, v8, v20

    .line 721
    aget-wide v3, v13, v20

    int-to-long v5, v9

    add-long/2addr v3, v5

    const-wide v28, 0xffffffffL

    and-long v3, v3, v28

    aput-wide v3, v13, v20

    .line 722
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move/from16 v3, v23

    .line 723
    :try_start_7
    iput-boolean v3, v1, Lru/stalker/cop/CoopTunnel;->flowing:Z

    .line 724
    iget-object v3, v1, Lru/stalker/cop/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 725
    iget-wide v3, v1, Lru/stalker/cop/CoopTunnel;->lastDown:J

    invoke-direct {v1, v3, v4}, Lru/stalker/cop/CoopTunnel;->sampleIncoming(J)V

    add-long v21, v21, v5

    move/from16 v3, v20

    .line 727
    invoke-virtual {v10, v0, v3, v9}, Ljava/io/OutputStream;->write([BII)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    move-object/from16 v3, v24

    move-object/from16 v4, v25

    move-object/from16 v5, v26

    move-object/from16 v6, v27

    const/16 v20, 0x0

    const/16 v23, 0x1

    goto :goto_4

    :catchall_1
    move-exception v0

    .line 722
    :try_start_8
    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    throw v0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1

    :catch_1
    move-exception v0

    goto :goto_8

    :catch_2
    move-exception v0

    goto :goto_6

    :cond_6
    move-object/from16 v24, v3

    move-object/from16 v25, v4

    move-object/from16 v26, v5

    move-object/from16 v27, v6

    goto :goto_9

    :catch_3
    move-exception v0

    move-object/from16 v24, v3

    move-object/from16 v25, v4

    :goto_6
    move-object/from16 v26, v5

    :goto_7
    move-object/from16 v27, v6

    goto :goto_8

    :catch_4
    move-exception v0

    move-object/from16 v24, v3

    move-object/from16 v25, v4

    move-object/from16 v26, v5

    move-object/from16 v27, v6

    move-wide/from16 v21, v16

    .line 730
    :goto_8
    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v18

    :goto_9
    move-object/from16 v0, v18

    const/4 v3, 0x0

    .line 732
    iput-boolean v3, v1, Lru/stalker/cop/CoopTunnel;->flowing:Z

    .line 733
    iget v3, v1, Lru/stalker/cop/CoopTunnel;->drops:I

    const/16 v23, 0x1

    add-int/lit8 v3, v3, 0x1

    iput v3, v1, Lru/stalker/cop/CoopTunnel;->drops:I

    const/16 v3, 0xa

    shr-long v3, v21, v3

    .line 734
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v11

    const-wide/16 v9, 0x3e8

    div-long/2addr v5, v9

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->isClosed()Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v9, "\u0437\u0430\u043a\u0440\u044b\u043b \u0442\u0443\u043d\u043d\u0435\u043b\u044c"

    goto :goto_a

    :cond_7
    const-string v9, "\u0436\u0434\u0451\u0442"

    :goto_a
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u0431\u043e\u0435\u0446: \u0441\u0432\u044f\u0437\u044c \u0441 \u043e\u0442\u0440\u044f\u0434\u043e\u043c \u0437\u0430\u043a\u0440\u044b\u0442\u0430: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \u043f\u043e\u043b\u0443\u0447\u0435\u043d\u043e "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u041a\u0411 \u0437\u0430 "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u0441, \u0434\u0432\u0438\u0436\u043e\u043a "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 736
    monitor-enter v2

    const/16 v20, 0x0

    .line 737
    :try_start_a
    aput-object v19, v24, v20

    .line 738
    aget-boolean v0, v8, v20

    .line 739
    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 740
    invoke-static/range {v26 .. v26}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    if-eqz v0, :cond_8

    .line 741
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->isClosed()Z

    move-result v3

    if-nez v3, :cond_8

    iget-boolean v3, v1, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v3, :cond_8

    move-object v5, v13

    move-object/from16 v3, v24

    move-object/from16 v4, v25

    move-object/from16 v6, v27

    .line 742
    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/CoopTunnel;->resumeGuest(Ljava/lang/Object;[Ljava/net/Socket;[J[JLru/stalker/cop/CoopTunnel$Ring;)Ljava/net/Socket;

    move-result-object v9

    if-eqz v9, :cond_9

    goto :goto_b

    :cond_8
    move-object v5, v13

    move-object/from16 v3, v24

    move-object/from16 v4, v25

    move-object/from16 v6, v27

    move-object/from16 v9, v19

    :cond_9
    if-nez v0, :cond_b

    .line 745
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_b

    const/16 v0, 0x5a

    if-lt v15, v0, :cond_a

    goto :goto_c

    .line 746
    :cond_a
    const-string v0, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442 \u0417\u043e\u043d\u0443 \u2014 \u0436\u0434\u0451\u043c"

    const/4 v10, 0x0

    invoke-direct {v1, v0, v10}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    const-wide/16 v10, 0x7d0

    .line 747
    invoke-static {v10, v11}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    :goto_b
    move-object v0, v9

    add-int/lit8 v15, v15, 0x1

    move-object v13, v5

    move-wide/from16 v11, v16

    move/from16 v9, v23

    const/4 v10, 0x0

    goto/16 :goto_0

    :catchall_2
    move-exception v0

    .line 739
    :try_start_b
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    throw v0

    .line 749
    :cond_b
    :goto_c
    invoke-static/range {p1 .. p1}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 750
    const-string v0, "\u0421\u0432\u044f\u0437\u044c \u0441 \u043e\u0442\u0440\u044f\u0434\u043e\u043c \u043f\u043e\u0442\u0435\u0440\u044f\u043d\u0430"

    const/4 v3, 0x0

    invoke-direct {v1, v0, v3}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    return-void
.end method

.method private static sleep(J)V
    .locals 0

    .line 882
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private state(Ljava/lang/String;I)V
    .locals 1

    .line 205
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->listener:Lru/stalker/cop/CoopTunnel$Listener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lru/stalker/cop/CoopTunnel$Listener;->onState(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method


# virtual methods
.method synthetic lambda$openChannel$2$ru-stalker-cop-CoopTunnel(ILjava/io/ByteArrayOutputStream;Lru/stalker/cop/CoopTunnel$Chan;)V
    .locals 12

    .line 543
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v5, v2

    move v4, v3

    :goto_0
    const/16 v6, 0x168

    if-ge v3, v6, :cond_0

    .line 546
    iget-boolean v6, p0, Lru/stalker/cop/CoopTunnel;->stopped:Z

    if-nez v6, :cond_0

    if-nez v5, :cond_0

    .line 548
    :try_start_0
    new-instance v6, Ljava/net/Socket;

    invoke-direct {v6}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 549
    :try_start_1
    new-instance v5, Ljava/net/InetSocketAddress;

    const-string v7, "127.0.0.1"

    invoke-static {v7}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v7

    const/16 v8, 0x1546

    invoke-direct {v5, v7, v8}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    const/16 v7, 0x7d0

    invoke-virtual {v6, v5, v7}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    const/4 v5, 0x1

    .line 550
    invoke-virtual {v6, v5}, Ljava/net/Socket;->setTcpNoDelay(Z)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v5, v6

    goto :goto_1

    :catch_0
    move-object v5, v6

    .line 552
    :catch_1
    invoke-static {v5}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    const-wide/16 v5, 0x1f4

    .line 554
    invoke-static {v5, v6}, Lru/stalker/cop/CoopTunnel;->sleep(J)V

    move-object v5, v2

    :goto_1
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    if-nez v5, :cond_1

    .line 558
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u043a\u0430\u043d\u0430\u043b "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ": \u0434\u0432\u0438\u0436\u043e\u043a \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430 \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b \u0431\u043e\u0439\u0446\u0430 \u0437\u0430 "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043f\u043e\u043f\u044b\u0442\u043e\u043a"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 559
    invoke-direct {p0, p1, v2, p2}, Lru/stalker/cop/CoopTunnel;->closeChannel(ILjava/net/Socket;Ljava/io/ByteArrayOutputStream;)V

    return-void

    .line 562
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043a\u0430\u043d\u0430\u043b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": \u0434\u0432\u0438\u0436\u043e\u043a \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430 \u043f\u0440\u0438\u043d\u044f\u043b \u0431\u043e\u0439\u0446\u0430 \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u043c\u0441 (\u043f\u043e\u043f\u044b\u0442\u043e\u043a "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 564
    :try_start_2
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    monitor-enter v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    .line 566
    :try_start_3
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p2, :cond_2

    .line 567
    invoke-static {v5}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 568
    monitor-exit v0

    return-void

    .line 570
    :cond_2
    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->pending:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 571
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v5}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 572
    :cond_3
    iget-object p2, p0, Lru/stalker/cop/CoopTunnel;->channels:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 578
    const-string p2, "\u0411\u043e\u0435\u0446 \u0432 \u043e\u0442\u0440\u044f\u0434\u0435"

    invoke-direct {p0}, Lru/stalker/cop/CoopTunnel;->channelCount()I

    move-result v0

    invoke-direct {p0, p2, v0}, Lru/stalker/cop/CoopTunnel;->state(Ljava/lang/String;I)V

    const/16 p2, 0x4000

    .line 579
    new-array p2, p2, [B

    .line 580
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 581
    const-string v3, "\u0434\u0432\u0438\u0436\u043e\u043a \u0437\u0430\u043a\u0440\u044b\u043b \u043a\u0430\u043d\u0430\u043b"

    const-wide/16 v6, 0x0

    .line 583
    :try_start_4
    invoke-virtual {v5}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    .line 585
    :goto_2
    invoke-virtual {v4, p2}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_4

    .line 586
    iget-object v9, p0, Lru/stalker/cop/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v10, v8

    invoke-virtual {v9, v10, v11}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    add-long/2addr v6, v10

    .line 588
    invoke-direct {p0, p1, p3, p2, v8}, Lru/stalker/cop/CoopTunnel;->sendData(ILru/stalker/cop/CoopTunnel$Chan;[BI)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_2
    move-exception p2

    .line 591
    invoke-virtual {p2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_4
    const/16 p2, 0xa

    shr-long p2, v6, p2

    .line 593
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr v6, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043a\u0430\u043d\u0430\u043b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0437\u0430\u043a\u0440\u044b\u0442: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e \u0431\u043e\u0439\u0446\u0443 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " \u041a\u0411 \u0437\u0430 "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " \u0441"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/cop/CoopLog;->ev(Ljava/lang/String;)V

    .line 594
    invoke-direct {p0, p1, v5, v2}, Lru/stalker/cop/CoopTunnel;->closeChannel(ILjava/net/Socket;Ljava/io/ByteArrayOutputStream;)V

    return-void

    :catchall_0
    move-exception p2

    .line 573
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p2
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 575
    :catch_3
    invoke-direct {p0, p1, v5, v2}, Lru/stalker/cop/CoopTunnel;->closeChannel(ILjava/net/Socket;Ljava/io/ByteArrayOutputStream;)V

    return-void
.end method

.method synthetic lambda$serveEngine$3$ru-stalker-cop-CoopTunnel(Ljava/net/Socket;Ljava/lang/Object;[ZLjava/io/ByteArrayOutputStream;[JLru/stalker/cop/CoopTunnel$Ring;[Ljava/net/Socket;)V
    .locals 9

    .line 0
    const/16 v0, 0x4000

    .line 665
    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 667
    :try_start_0
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 669
    :goto_0
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_2

    .line 670
    iget-object v4, p0, Lru/stalker/cop/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v5, v3

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 671
    monitor-enter p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 672
    :try_start_1
    aget-boolean v4, p3, v1

    if-nez v4, :cond_0

    invoke-virtual {p4, v0, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 673
    :cond_0
    aget-wide v7, p5, v1

    add-long/2addr v7, v5

    const-wide v4, 0xffffffffL

    and-long/2addr v4, v7

    aput-wide v4, p5, v1

    .line 674
    invoke-virtual {p6, v0, v1, v3}, Lru/stalker/cop/CoopTunnel$Ring;->push([BII)V

    .line 675
    aget-object v4, p7, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_1

    .line 677
    :try_start_2
    invoke-virtual {v4}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-virtual {v4, v0, v1, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 680
    :catch_0
    :cond_1
    :try_start_3
    monitor-exit p2

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p3, v0

    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 683
    :catch_1
    :cond_2
    invoke-static {p1}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 684
    monitor-enter p2

    :try_start_5
    aget-object p1, p7, v1

    invoke-static {p1}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    monitor-exit p2

    return-void

    :catchall_1
    move-exception v0

    move-object p1, v0

    monitor-exit p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1
.end method

.method quietMs()J
    .locals 4

    .line 165
    iget-boolean v0, p0, Lru/stalker/cop/CoopTunnel;->flowing:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/cop/CoopTunnel;->lastDown:J

    sub-long/2addr v0, v2

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method start()V
    .locals 3

    .line 136
    new-instance v0, Ljava/lang/Thread;

    iget-boolean v1, p0, Lru/stalker/cop/CoopTunnel;->host:Z

    if-eqz v1, :cond_0

    new-instance v1, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/CoopTunnel;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lru/stalker/cop/CoopTunnel$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/CoopTunnel;)V

    :goto_0
    const-string v2, "coop-tunnel"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 137
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 138
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method stats()Ljava/lang/String;
    .locals 5

    .line 170
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v1, p0, Lru/stalker/cop/CoopTunnel;->up:Ljava/util/concurrent/atomic/AtomicLong;

    .line 171
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    long-to-float v1, v1

    const/high16 v2, 0x44800000    # 1024.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v3, p0, Lru/stalker/cop/CoopTunnel;->down:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    long-to-float v3, v3

    div-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget v3, p0, Lru/stalker/cop/CoopTunnel;->drops:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0}, Lru/stalker/cop/CoopTunnel;->channelCount()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 170
    const-string v2, "\u043a \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435 %.1f \u041a\u0411, \u043e\u0442 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438 %.1f \u041a\u0411, \u043e\u0431\u0440\u044b\u0432\u043e\u0432 %d, \u043a\u0430\u043d\u0430\u043b\u043e\u0432 %d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method stop()V
    .locals 1

    const/4 v0, 0x1

    .line 142
    iput-boolean v0, p0, Lru/stalker/cop/CoopTunnel;->stopped:Z

    .line 143
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->relay:Ljava/net/Socket;

    invoke-static {v0}, Lru/stalker/cop/CoopTunnel;->close(Ljava/net/Socket;)V

    .line 145
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/CoopTunnel;->local:Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    :catch_0
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/CoopTunnel;->dropAllChannels()V

    return-void
.end method
