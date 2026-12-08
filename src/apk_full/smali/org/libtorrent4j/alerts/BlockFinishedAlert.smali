.class public final Lorg/libtorrent4j/alerts/BlockFinishedAlert;
.super Lorg/libtorrent4j/alerts/PeerAlert;
.source "BlockFinishedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/PeerAlert<",
        "Lorg/libtorrent4j/swig/block_finished_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/block_finished_alert;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/PeerAlert;-><init>(Lorg/libtorrent4j/swig/peer_alert;)V

    return-void
.end method


# virtual methods
.method public blockIndex()I
    .locals 1

    .line 21
    iget-object v0, p0, Lorg/libtorrent4j/alerts/BlockFinishedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/block_finished_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/block_finished_alert;->getBlock_index()I

    move-result v0

    return v0
.end method

.method public pieceIndex()I
    .locals 1

    .line 28
    iget-object v0, p0, Lorg/libtorrent4j/alerts/BlockFinishedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/block_finished_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/block_finished_alert;->getPiece_index()I

    move-result v0

    return v0
.end method
