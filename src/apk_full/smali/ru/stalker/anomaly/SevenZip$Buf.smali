.class final Lru/stalker/anomaly/SevenZip$Buf;
.super Ljava/lang/Object;
.source "SevenZip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SevenZip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Buf"
.end annotation


# instance fields
.field final b:[B

.field p:I


# direct methods
.method constructor <init>([B)V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SevenZip$Buf;->b:[B

    return-void
.end method


# virtual methods
.method bits(I)[Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    new-array v0, p1, [Z

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v2, p1, :cond_2

    if-nez v3, :cond_0

    .line 138
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v4

    const/16 v3, 0x80

    :cond_0
    and-int v5, v4, v3

    if-eqz v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    move v5, v1

    .line 141
    :goto_1
    aput-boolean v5, v0, v2

    ushr-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method bytes(I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 122
    iget v0, p0, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    add-int v1, v0, p1

    iget-object v2, p0, Lru/stalker/anomaly/SevenZip$Buf;->b:[B

    array-length v3, v2

    if-gt v1, v3, :cond_0

    add-int v1, v0, p1

    .line 123
    invoke-static {v2, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 124
    iget v1, p0, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    add-int/2addr v1, p1

    iput v1, p0, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    return-object v0

    .line 122
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "7z: \u0437\u0430\u0433\u043e\u043b\u043e\u0432\u043e\u043a \u043e\u0431\u043e\u0440\u0432\u0430\u043d"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method count()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->num()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    const-wide/32 v2, 0x1000000

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    long-to-int v0, v0

    return v0

    .line 117
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u043d\u0435\u0432\u0435\u0440\u043d\u043e\u0435 \u0447\u0438\u0441\u043b\u043e \u0432 \u0437\u0430\u0433\u043e\u043b\u043e\u0432\u043a\u0435"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method defined(I)[Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v0

    if-eqz v0, :cond_0

    .line 149
    new-array p1, p1, [Z

    const/4 v0, 0x1

    .line 150
    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([ZZ)V

    return-object p1

    .line 153
    :cond_0
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/SevenZip$Buf;->bits(I)[Z

    move-result-object p1

    return-object p1
.end method

.method num()J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v0

    const/16 v1, 0x80

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x8

    if-ge v4, v5, :cond_1

    and-int v6, v0, v1

    if-nez v6, :cond_0

    add-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    int-to-long v0, v0

    mul-int/2addr v4, v5

    shl-long/2addr v0, v4

    or-long/2addr v0, v2

    return-wide v0

    .line 109
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v5

    int-to-long v5, v5

    mul-int/lit8 v7, v4, 0x8

    shl-long/2addr v5, v7

    or-long/2addr v2, v5

    ushr-int/lit8 v1, v1, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-wide v2
.end method

.method skip(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    .line 129
    iget v0, p0, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    int-to-long v1, v0

    add-long/2addr v1, p1

    iget-object v3, p0, Lru/stalker/anomaly/SevenZip$Buf;->b:[B

    array-length v3, v3

    int-to-long v3, v3

    cmp-long v1, v1, v3

    if-gtz v1, :cond_0

    long-to-int p1, p1

    add-int/2addr v0, p1

    .line 130
    iput v0, p0, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    return-void

    .line 129
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "7z: \u0437\u0430\u0433\u043e\u043b\u043e\u0432\u043e\u043a \u043e\u0431\u043e\u0440\u0432\u0430\u043d"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method u32()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    .line 94
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    int-to-long v3, v3

    mul-int/lit8 v5, v2, 0x8

    shl-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method u64()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    .line 100
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    int-to-long v3, v3

    mul-int/lit8 v5, v2, 0x8

    shl-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method u8()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    iget v0, p0, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    iget-object v1, p0, Lru/stalker/anomaly/SevenZip$Buf;->b:[B

    array-length v2, v1

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    .line 89
    iput v2, p0, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    return v0

    .line 88
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u0437\u0430\u0433\u043e\u043b\u043e\u0432\u043e\u043a \u043e\u0431\u043e\u0440\u0432\u0430\u043d"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
