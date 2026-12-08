.class Lru/stalker/anomaly/SevenZip$2;
.super Ljava/lang/Object;
.source "SevenZip.java"

# interfaces
.implements Lru/stalker/anomaly/SevenZip$FolderSink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SevenZip;->decodeFolderFrom(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JJLru/stalker/anomaly/SevenZip$FolderSink;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$sink:Lru/stalker/anomaly/SevenZip$FolderSink;

.field final synthetic val$unpackOffset:J


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SevenZip$FolderSink;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 561
    iput-object p1, p0, Lru/stalker/anomaly/SevenZip$2;->val$sink:Lru/stalker/anomaly/SevenZip$FolderSink;

    iput-wide p2, p0, Lru/stalker/anomaly/SevenZip$2;->val$unpackOffset:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkpoint(JJ)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 564
    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$2;->val$sink:Lru/stalker/anomaly/SevenZip$FolderSink;

    iget-wide v1, p0, Lru/stalker/anomaly/SevenZip$2;->val$unpackOffset:J

    add-long/2addr v1, p3

    invoke-interface {v0, p1, p2, v1, v2}, Lru/stalker/anomaly/SevenZip$FolderSink;->checkpoint(JJ)V

    return-void
.end method

.method public data([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 562
    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$2;->val$sink:Lru/stalker/anomaly/SevenZip$FolderSink;

    invoke-interface {v0, p1, p2, p3}, Lru/stalker/anomaly/SevenZip$FolderSink;->data([BII)V

    return-void
.end method
