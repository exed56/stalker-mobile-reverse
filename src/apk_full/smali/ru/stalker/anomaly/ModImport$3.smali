.class Lru/stalker/anomaly/ModImport$3;
.super Ljava/lang/Object;
.source "ModImport.java"

# interfaces
.implements Lru/stalker/anomaly/SevenZip$FolderSink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModImport;->decodeSevenFolder(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/SevenZip$Folder;Ljava/util/List;Lru/stalker/anomaly/ModImport$DbWriter;Lru/stalker/anomaly/ModImport$Result;Lru/stalker/anomaly/ModImport$Progress;[JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$feeder:Lru/stalker/anomaly/ModImport$ChunkFeeder;

.field final synthetic val$pr:Lru/stalker/anomaly/ModImport$Progress;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModImport$Progress;Lru/stalker/anomaly/ModImport$ChunkFeeder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 985
    iput-object p1, p0, Lru/stalker/anomaly/ModImport$3;->val$pr:Lru/stalker/anomaly/ModImport$Progress;

    iput-object p2, p0, Lru/stalker/anomaly/ModImport$3;->val$feeder:Lru/stalker/anomaly/ModImport$ChunkFeeder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkpoint(JJ)V
    .locals 0

    return-void
.end method

.method public data([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 987
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$3;->val$pr:Lru/stalker/anomaly/ModImport$Progress;

    invoke-interface {v0}, Lru/stalker/anomaly/ModImport$Progress;->cancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 988
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$3;->val$feeder:Lru/stalker/anomaly/ModImport$ChunkFeeder;

    invoke-virtual {v0, p1, p2, p3}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->push([BII)V

    return-void

    .line 987
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u043e\u0442\u043c\u0435\u043d\u0435\u043d\u043e"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
