.class Lru/stalker/anomaly/ModImport$2;
.super Ljava/lang/Object;
.source "ModImport.java"

# interfaces
.implements Lru/stalker/anomaly/SevenZip$FolderSink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModImport;->readSmall(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Item;)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field pos:J

.field final synthetic val$e:Lru/stalker/anomaly/SevenZip$Entry;

.field final synthetic val$out:Ljava/io/ByteArrayOutputStream;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SevenZip$Entry;Ljava/io/ByteArrayOutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 415
    iput-object p1, p0, Lru/stalker/anomaly/ModImport$2;->val$e:Lru/stalker/anomaly/SevenZip$Entry;

    iput-object p2, p0, Lru/stalker/anomaly/ModImport$2;->val$out:Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 p1, 0x0

    .line 416
    iput-wide p1, p0, Lru/stalker/anomaly/ModImport$2;->pos:J

    return-void
.end method


# virtual methods
.method public checkpoint(JJ)V
    .locals 0

    return-void
.end method

.method public data([BII)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 419
    iget-wide v0, p0, Lru/stalker/anomaly/ModImport$2;->pos:J

    iget-object v2, p0, Lru/stalker/anomaly/ModImport$2;->val$e:Lru/stalker/anomaly/SevenZip$Entry;

    iget-wide v2, v2, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/anomaly/ModImport$2;->pos:J

    int-to-long v4, p3

    add-long/2addr v2, v4

    iget-object p3, p0, Lru/stalker/anomaly/ModImport$2;->val$e:Lru/stalker/anomaly/SevenZip$Entry;

    iget-wide v6, p3, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    iget-object p3, p0, Lru/stalker/anomaly/ModImport$2;->val$e:Lru/stalker/anomaly/SevenZip$Entry;

    iget-wide v8, p3, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    add-long/2addr v6, v8

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    cmp-long p3, v2, v0

    if-lez p3, :cond_0

    .line 420
    iget-object p3, p0, Lru/stalker/anomaly/ModImport$2;->val$out:Ljava/io/ByteArrayOutputStream;

    iget-wide v6, p0, Lru/stalker/anomaly/ModImport$2;->pos:J

    sub-long v6, v0, v6

    long-to-int v6, v6

    add-int/2addr p2, v6

    sub-long/2addr v2, v0

    long-to-int v0, v2

    invoke-virtual {p3, p1, p2, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 421
    :cond_0
    iget-wide p1, p0, Lru/stalker/anomaly/ModImport$2;->pos:J

    add-long/2addr p1, v4

    iput-wide p1, p0, Lru/stalker/anomaly/ModImport$2;->pos:J

    .line 422
    iget-object p3, p0, Lru/stalker/anomaly/ModImport$2;->val$e:Lru/stalker/anomaly/SevenZip$Entry;

    iget-wide v0, p3, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    iget-object p3, p0, Lru/stalker/anomaly/ModImport$2;->val$e:Lru/stalker/anomaly/SevenZip$Entry;

    iget-wide v2, p3, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    add-long/2addr v0, v2

    cmp-long p1, p1, v0

    if-gez p1, :cond_1

    return-void

    :cond_1
    new-instance p1, Lru/stalker/anomaly/ModImport$StopDecode;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lru/stalker/anomaly/ModImport$StopDecode;-><init>(Lru/stalker/anomaly/ModImport-IA;)V

    throw p1
.end method
