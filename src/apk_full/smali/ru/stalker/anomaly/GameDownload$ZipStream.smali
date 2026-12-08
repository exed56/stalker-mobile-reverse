.class final Lru/stalker/anomaly/GameDownload$ZipStream;
.super Ljava/io/InputStream;
.source "GameDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/GameDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ZipStream"
.end annotation


# instance fields
.field private back:[B

.field private backLen:I

.field private backPos:I

.field private final in:Ljava/io/InputStream;

.field pos:J


# direct methods
.method constructor <init>(Ljava/io/InputStream;J)V
    .locals 2

    .line 1295
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    .line 1291
    new-array v0, v0, [B

    iput-object v0, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->back:[B

    .line 1296
    new-instance v0, Ljava/io/BufferedInputStream;

    const/high16 v1, 0x40000

    invoke-direct {v0, p1, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object v0, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->in:Ljava/io/InputStream;

    .line 1297
    iput-wide p2, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    return-void
.end method


# virtual methods
.method bytes(I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1330
    new-array v0, p1, [B

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    sub-int v2, p1, v1

    .line 1333
    invoke-virtual {p0, v0, v1, v2}, Lru/stalker/anomaly/GameDownload$ZipStream;->read([BII)I

    move-result v2

    if-lez v2, :cond_0

    add-int/2addr v1, v2

    goto :goto_0

    .line 1334
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1355
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 1311
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 1312
    invoke-virtual {p0, v1, v2, v0}, Lru/stalker/anomaly/GameDownload$ZipStream;->read([BII)I

    move-result v0

    if-gtz v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1317
    iget v0, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backPos:I

    iget v1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backLen:I

    if-ge v0, v1, :cond_0

    sub-int/2addr v1, v0

    .line 1318
    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 1319
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->back:[B

    iget v1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backPos:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1320
    iget p1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backPos:I

    goto :goto_0

    .line 1322
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p3

    if-gtz p3, :cond_1

    const/4 p1, -0x1

    return p1

    .line 1325
    :cond_1
    :goto_0
    iget-wide p1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    return p3
.end method

.method u16()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 1341
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/GameDownload$ZipStream;->bytes(I)[B

    move-result-object v0

    const/4 v1, 0x0

    .line 1342
    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method u32()J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 1346
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/GameDownload$ZipStream;->bytes(I)[B

    move-result-object v0

    const/4 v1, 0x0

    .line 1347
    aget-byte v1, v0, v1

    int-to-long v1, v1

    const-wide/16 v3, 0xff

    and-long/2addr v1, v3

    const/4 v5, 0x1

    aget-byte v5, v0, v5

    int-to-long v5, v5

    and-long/2addr v5, v3

    const/16 v7, 0x8

    shl-long/2addr v5, v7

    or-long/2addr v1, v5

    const/4 v5, 0x2

    aget-byte v5, v0, v5

    int-to-long v5, v5

    and-long/2addr v5, v3

    const/16 v7, 0x10

    shl-long/2addr v5, v7

    or-long/2addr v1, v5

    const/4 v5, 0x3

    aget-byte v0, v0, v5

    int-to-long v5, v0

    and-long/2addr v3, v5

    const/16 v0, 0x18

    shl-long/2addr v3, v0

    or-long v0, v1, v3

    return-wide v0
.end method

.method u64()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    .line 1351
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/GameDownload$ZipStream;->bytes(I)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameDownload;->-$$Nest$smle64([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method unread([BII)V
    .locals 4

    .line 1301
    iget v0, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backLen:I

    iget v1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backPos:I

    sub-int/2addr v0, v1

    add-int/2addr v0, p3

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 1302
    invoke-static {p1, p2, v1, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1303
    iget-object p1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->back:[B

    iget p2, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backPos:I

    iget v3, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backLen:I

    sub-int/2addr v3, p2

    invoke-static {p1, p2, v1, p3, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1304
    iput-object v1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->back:[B

    .line 1305
    iput v2, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backPos:I

    .line 1306
    iput v0, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->backLen:I

    .line 1307
    iget-wide p1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    int-to-long v0, p3

    sub-long/2addr p1, v0

    iput-wide p1, p0, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    return-void
.end method
