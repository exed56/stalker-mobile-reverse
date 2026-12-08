.class Lru/stalker/anomaly/GameDownload$1;
.super Ljava/io/InputStream;
.source "GameDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GameDownload;->rangeStream(Ljava/lang/String;JJ)Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field left:J

.field final synthetic this$0:Lru/stalker/anomaly/GameDownload;

.field final synthetic val$c:Ljava/net/HttpURLConnection;

.field final synthetic val$len:J

.field final synthetic val$raw:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameDownload;JLjava/io/InputStream;Ljava/net/HttpURLConnection;)V
    .locals 0

    .line 561
    iput-object p1, p0, Lru/stalker/anomaly/GameDownload$1;->this$0:Lru/stalker/anomaly/GameDownload;

    iput-wide p2, p0, Lru/stalker/anomaly/GameDownload$1;->val$len:J

    iput-object p4, p0, Lru/stalker/anomaly/GameDownload$1;->val$raw:Ljava/io/InputStream;

    iput-object p5, p0, Lru/stalker/anomaly/GameDownload$1;->val$c:Ljava/net/HttpURLConnection;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 562
    iput-wide p2, p0, Lru/stalker/anomaly/GameDownload$1;->left:J

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 578
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$1;->val$c:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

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

    .line 565
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 566
    invoke-virtual {p0, v1, v2, v0}, Lru/stalker/anomaly/GameDownload$1;->read([BII)I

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

    .line 570
    iget-wide v0, p0, Lru/stalker/anomaly/GameDownload$1;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 571
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$1;->this$0:Lru/stalker/anomaly/GameDownload;

    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->-$$Nest$mcheck(Lru/stalker/anomaly/GameDownload;)V

    .line 572
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$1;->val$raw:Ljava/io/InputStream;

    int-to-long v1, p3

    iget-wide v3, p0, Lru/stalker/anomaly/GameDownload$1;->left:J

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int p3, v1

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-lez p1, :cond_1

    .line 573
    iget-wide p2, p0, Lru/stalker/anomaly/GameDownload$1;->left:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lru/stalker/anomaly/GameDownload$1;->left:J

    :cond_1
    return p1
.end method
