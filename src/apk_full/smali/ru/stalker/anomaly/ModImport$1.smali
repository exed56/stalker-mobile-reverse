.class Lru/stalker/anomaly/ModImport$1;
.super Ljava/io/InputStream;
.source "ModImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModImport;->stream(Ljava/nio/channels/FileChannel;JJ)Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field left:J

.field final one:[B

.field pos:J

.field final synthetic val$ch:Ljava/nio/channels/FileChannel;

.field final synthetic val$from:J

.field final synthetic val$length:J


# direct methods
.method constructor <init>(JJLjava/nio/channels/FileChannel;)V
    .locals 0

    .line 169
    iput-wide p1, p0, Lru/stalker/anomaly/ModImport$1;->val$from:J

    iput-wide p3, p0, Lru/stalker/anomaly/ModImport$1;->val$length:J

    iput-object p5, p0, Lru/stalker/anomaly/ModImport$1;->val$ch:Ljava/nio/channels/FileChannel;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 170
    iput-wide p1, p0, Lru/stalker/anomaly/ModImport$1;->pos:J

    iput-wide p3, p0, Lru/stalker/anomaly/ModImport$1;->left:J

    const/4 p1, 0x1

    .line 171
    new-array p1, p1, [B

    iput-object p1, p0, Lru/stalker/anomaly/ModImport$1;->one:[B

    return-void
.end method


# virtual methods
.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 174
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$1;->one:[B

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lru/stalker/anomaly/ModImport$1;->read([BII)I

    move-result v0

    if-gtz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 175
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$1;->one:[B

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    iget-wide v0, p0, Lru/stalker/anomaly/ModImport$1;->left:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const/4 v3, -0x1

    if-gtz v2, :cond_0

    return v3

    .line 180
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$1;->val$ch:Ljava/nio/channels/FileChannel;

    int-to-long v4, p3

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    invoke-static {p1, p2, p3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-wide p2, p0, Lru/stalker/anomaly/ModImport$1;->pos:J

    invoke-virtual {v2, p1, p2, p3}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result p1

    if-gtz p1, :cond_1

    return v3

    .line 182
    :cond_1
    iget-wide p2, p0, Lru/stalker/anomaly/ModImport$1;->pos:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lru/stalker/anomaly/ModImport$1;->pos:J

    .line 183
    iget-wide p2, p0, Lru/stalker/anomaly/ModImport$1;->left:J

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lru/stalker/anomaly/ModImport$1;->left:J

    return p1
.end method
