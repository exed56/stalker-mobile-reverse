.class public final Lorg/libtorrent4j/alerts/RequestDroppedAlert;
.super Lorg/libtorrent4j/alerts/PeerAlert;
.source "RequestDroppedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/PeerAlert<",
        "Lorg/libtorrent4j/swig/request_dropped_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/request_dropped_alert;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/PeerAlert;-><init>(Lorg/libtorrent4j/swig/peer_alert;)V

    return-void
.end method


# virtual methods
.method public getBlockIndex()I
    .locals 1

    .line 18
    iget-object v0, p0, Lorg/libtorrent4j/alerts/RequestDroppedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/request_dropped_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/request_dropped_alert;->getBlock_index()I

    move-result v0

    return v0
.end method

.method public getPieceIndex()I
    .locals 1

    .line 22
    iget-object v0, p0, Lorg/libtorrent4j/alerts/RequestDroppedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/request_dropped_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/request_dropped_alert;->getPiece_index()I

    move-result v0

    return v0
.end method
