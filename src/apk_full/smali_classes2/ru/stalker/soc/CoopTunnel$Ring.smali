.class final Lru/stalker/soc/CoopTunnel$Ring;
.super Ljava/lang/Object;
.source "CoopTunnel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/CoopTunnel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Ring"
.end annotation


# instance fields
.field private final cap:I

.field private len:J

.field private final parts:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(I)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/CoopTunnel$Ring;->parts:Ljava/util/ArrayDeque;

    .line 47
    iput p1, p0, Lru/stalker/soc/CoopTunnel$Ring;->cap:I

    return-void
.end method


# virtual methods
.method clear()V
    .locals 2

    .line 57
    iget-object v0, p0, Lru/stalker/soc/CoopTunnel$Ring;->parts:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const-wide/16 v0, 0x0

    .line 58
    iput-wide v0, p0, Lru/stalker/soc/CoopTunnel$Ring;->len:J

    return-void
.end method

.method push([BII)V
    .locals 2

    if-gtz p3, :cond_0

    goto :goto_1

    .line 51
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/CoopTunnel$Ring;->parts:Ljava/util/ArrayDeque;

    add-int v1, p2, p3

    invoke-static {p1, p2, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 52
    iget-wide p1, p0, Lru/stalker/soc/CoopTunnel$Ring;->len:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lru/stalker/soc/CoopTunnel$Ring;->len:J

    .line 53
    :goto_0
    iget-object p1, p0, Lru/stalker/soc/CoopTunnel$Ring;->parts:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->size()I

    move-result p1

    const/4 p2, 0x1

    if-le p1, p2, :cond_1

    iget-wide p1, p0, Lru/stalker/soc/CoopTunnel$Ring;->len:J

    iget-object p3, p0, Lru/stalker/soc/CoopTunnel$Ring;->parts:Ljava/util/ArrayDeque;

    invoke-virtual {p3}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    array-length p3, p3

    int-to-long v0, p3

    sub-long/2addr p1, v0

    iget p3, p0, Lru/stalker/soc/CoopTunnel$Ring;->cap:I

    int-to-long v0, p3

    cmp-long p1, p1, v0

    if-ltz p1, :cond_1

    iget-wide p1, p0, Lru/stalker/soc/CoopTunnel$Ring;->len:J

    iget-object p3, p0, Lru/stalker/soc/CoopTunnel$Ring;->parts:Ljava/util/ArrayDeque;

    invoke-virtual {p3}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    array-length p3, p3

    int-to-long v0, p3

    sub-long/2addr p1, v0

    iput-wide p1, p0, Lru/stalker/soc/CoopTunnel$Ring;->len:J

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method tail(J)[B
    .locals 4

    .line 63
    iget-wide v0, p0, Lru/stalker/soc/CoopTunnel$Ring;->len:J

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    long-to-int p1, p1

    .line 64
    new-array p2, p1, [B

    .line 66
    iget-object v0, p0, Lru/stalker/soc/CoopTunnel$Ring;->parts:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->descendingIterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    if-lez p1, :cond_1

    .line 67
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 68
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 69
    array-length v2, v1

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 70
    array-length v3, v1

    sub-int/2addr v3, v2

    sub-int/2addr p1, v2

    invoke-static {v1, v3, p2, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    :cond_1
    return-object p2
.end method
