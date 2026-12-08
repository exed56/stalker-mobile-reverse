.class final Lru/stalker/anomaly/ModImport$ChunkFeeder;
.super Ljava/lang/Object;
.source "ModImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChunkFeeder"
.end annotation


# instance fields
.field private cancelled:Z

.field private cur:[B

.field private curPos:I

.field private ended:Z

.field error:Ljava/lang/Throwable;

.field private final q:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "[B>;"
        }
    .end annotation
.end field

.field private queued:J


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1034
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1035
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->q:Ljava/util/ArrayDeque;

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/ModImport-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ModImport$ChunkFeeder;-><init>()V

    return-void
.end method

.method private declared-synchronized fill()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 1067
    :goto_0
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->cur:[B

    if-eqz v0, :cond_1

    iget v1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->curPos:I

    array-length v0, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lt v1, v0, :cond_0

    goto :goto_1

    .line 1081
    :cond_0
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 1068
    :cond_1
    :goto_1
    :try_start_1
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->q:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 1069
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->q:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->cur:[B

    .line 1070
    iput v1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->curPos:I

    .line 1071
    iget-wide v1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->queued:J

    array-length v0, v0

    int-to-long v3, v0

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->queued:J

    .line 1072
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    goto :goto_0

    .line 1075
    :cond_2
    iget-boolean v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->ended:Z

    if-eqz v0, :cond_5

    .line 1076
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->error:Ljava/lang/Throwable;

    if-eqz v0, :cond_4

    new-instance v0, Ljava/io/IOException;

    iget-object v1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->error:Ljava/lang/Throwable;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->error:Ljava/lang/Throwable;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->error:Ljava/lang/Throwable;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1077
    :cond_4
    monitor-exit p0

    return v1

    .line 1079
    :cond_5
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043f\u0440\u0435\u0440\u0432\u0430\u043d\u043e"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method


# virtual methods
.method declared-synchronized cancel()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 1061
    :try_start_0
    iput-boolean v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->cancelled:Z

    .line 1062
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->q:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 1063
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1064
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method drain()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x10000

    .line 1102
    new-array v1, v0, [B

    :goto_0
    const/4 v2, 0x0

    .line 1103
    invoke-virtual {p0, v1, v2, v0}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->read([BII)I

    move-result v2

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method declared-synchronized end(Ljava/lang/Throwable;)V
    .locals 0

    monitor-enter p0

    .line 1055
    :try_start_0
    iput-object p1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->error:Ljava/lang/Throwable;

    const/4 p1, 0x1

    .line 1056
    iput-boolean p1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->ended:Z

    .line 1057
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1058
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method limited(J)Ljava/io/InputStream;
    .locals 1

    .line 1107
    new-instance v0, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;-><init>(Lru/stalker/anomaly/ModImport$ChunkFeeder;J)V

    return-object v0
.end method

.method declared-synchronized push([BII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 1043
    :goto_0
    :try_start_0
    iget-wide v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->queued:J

    const-wide/32 v2, 0x800000

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-boolean v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->cancelled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 1044
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u043f\u0440\u0435\u0440\u0432\u0430\u043d\u043e"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1046
    :cond_0
    iget-boolean v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->cancelled:Z

    if-nez v0, :cond_1

    .line 1047
    new-array v0, p3, [B

    const/4 v1, 0x0

    .line 1048
    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1049
    iget-object p1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->q:Ljava/util/ArrayDeque;

    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 1050
    iget-wide p1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->queued:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->queued:J

    .line 1051
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1052
    monitor-exit p0

    return-void

    .line 1046
    :cond_1
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u043e\u0442\u043c\u0435\u043d\u0435\u043d\u043e"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method read([BII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1085
    invoke-direct {p0}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->fill()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 1086
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->cur:[B

    array-length v0, v0

    iget v1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->curPos:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 1087
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->cur:[B

    iget v1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->curPos:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1088
    iget p1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->curPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder;->curPos:I

    return p3
.end method

.method skip(J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x10000

    .line 1093
    new-array v1, v0, [B

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-lez v2, :cond_1

    int-to-long v2, v0

    .line 1095
    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->read([BII)I

    move-result v2

    if-lez v2, :cond_0

    int-to-long v2, v2

    sub-long/2addr p1, v2

    goto :goto_0

    .line 1096
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-void
.end method
