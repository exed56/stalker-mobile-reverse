.class public final synthetic Lru/stalker/anomaly/SevenZip$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/LzmaDecoder$Sink;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SevenZip$FolderSink;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SevenZip$FolderSink;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SevenZip$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SevenZip$FolderSink;

    return-void
.end method


# virtual methods
.method public final write([BII)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SevenZip$FolderSink;

    invoke-interface {v0, p1, p2, p3}, Lru/stalker/anomaly/SevenZip$FolderSink;->data([BII)V

    return-void
.end method
