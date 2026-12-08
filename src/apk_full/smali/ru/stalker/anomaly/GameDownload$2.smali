.class Lru/stalker/anomaly/GameDownload$2;
.super Ljava/io/FilterInputStream;
.source "GameDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GameDownload;->unpackFolder(Lru/stalker/anomaly/GameDownload$Item;Lru/stalker/anomaly/SevenZip$Folder;Ljava/lang/String;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field got:J

.field final synthetic this$0:Lru/stalker/anomaly/GameDownload;

.field final synthetic val$packDone:J

.field final synthetic val$packTotal:J

.field final synthetic val$startPack:J

.field final synthetic val$w:Lru/stalker/anomaly/GameDownload$FolderWriter;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameDownload;Ljava/io/InputStream;Lru/stalker/anomaly/GameDownload$FolderWriter;JJJ)V
    .locals 0

    .line 654
    iput-object p1, p0, Lru/stalker/anomaly/GameDownload$2;->this$0:Lru/stalker/anomaly/GameDownload;

    iput-object p3, p0, Lru/stalker/anomaly/GameDownload$2;->val$w:Lru/stalker/anomaly/GameDownload$FolderWriter;

    iput-wide p4, p0, Lru/stalker/anomaly/GameDownload$2;->val$packDone:J

    iput-wide p6, p0, Lru/stalker/anomaly/GameDownload$2;->val$startPack:J

    iput-wide p8, p0, Lru/stalker/anomaly/GameDownload$2;->val$packTotal:J

    invoke-direct {p0, p2}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method

.method private tick(I)V
    .locals 8

    .line 670
    iget-wide v0, p0, Lru/stalker/anomaly/GameDownload$2;->got:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lru/stalker/anomaly/GameDownload$2;->got:J

    .line 671
    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$2;->this$0:Lru/stalker/anomaly/GameDownload;

    iget-object p1, p0, Lru/stalker/anomaly/GameDownload$2;->val$w:Lru/stalker/anomaly/GameDownload$FolderWriter;

    invoke-virtual {p1}, Lru/stalker/anomaly/GameDownload$FolderWriter;->currentName()Ljava/lang/String;

    move-result-object v3

    iget-wide v0, p0, Lru/stalker/anomaly/GameDownload$2;->val$packDone:J

    iget-wide v4, p0, Lru/stalker/anomaly/GameDownload$2;->val$startPack:J

    add-long/2addr v0, v4

    iget-wide v4, p0, Lru/stalker/anomaly/GameDownload$2;->got:J

    add-long/2addr v4, v0

    iget-wide v6, p0, Lru/stalker/anomaly/GameDownload$2;->val$packTotal:J

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/GameDownload;->-$$Nest$mprogress(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;JJ)V

    return-void
.end method


# virtual methods
.method public read()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 658
    invoke-super {p0}, Ljava/io/FilterInputStream;->read()I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v1, 0x1

    .line 659
    invoke-direct {p0, v1}, Lru/stalker/anomaly/GameDownload$2;->tick(I)V

    :cond_0
    return v0
.end method

.method public read([BII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 664
    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterInputStream;->read([BII)I

    move-result p1

    if-lez p1, :cond_0

    .line 665
    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameDownload$2;->tick(I)V

    :cond_0
    return p1
.end method
