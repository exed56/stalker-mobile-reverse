.class Lru/stalker/anomaly/ModImport$ChunkFeeder$1;
.super Ljava/io/InputStream;
.source "ModImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModImport$ChunkFeeder;->limited(J)Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field left:J

.field final synthetic this$0:Lru/stalker/anomaly/ModImport$ChunkFeeder;

.field final synthetic val$size:J


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModImport$ChunkFeeder;J)V
    .locals 0

    .line 1107
    iput-object p1, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;->this$0:Lru/stalker/anomaly/ModImport$ChunkFeeder;

    iput-wide p2, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;->val$size:J

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 1108
    iput-wide p2, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;->left:J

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

    const/4 v0, 0x1

    .line 1111
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 1112
    invoke-virtual {p0, v1, v2, v0}, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;->read([BII)I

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
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1116
    iget-wide v0, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;->left:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const/4 p1, -0x1

    return p1

    .line 1117
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;->this$0:Lru/stalker/anomaly/ModImport$ChunkFeeder;

    int-to-long v3, p3

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    invoke-virtual {v2, p1, p2, p3}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->read([BII)I

    move-result p1

    if-lez p1, :cond_1

    .line 1118
    iget-wide p2, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;->left:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lru/stalker/anomaly/ModImport$ChunkFeeder$1;->left:J

    :cond_1
    return p1
.end method
