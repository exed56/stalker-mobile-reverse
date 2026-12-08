.class public final Lorg/libtorrent4j/alerts/BlockUploadedAlert;
.super Lorg/libtorrent4j/alerts/PeerAlert;
.source "BlockUploadedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/PeerAlert<",
        "Lorg/libtorrent4j/swig/block_uploaded_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/block_uploaded_alert;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/PeerAlert;-><init>(Lorg/libtorrent4j/swig/peer_alert;)V

    return-void
.end method


# virtual methods
.method public blockIndex()I
    .locals 1

    .line 24
    iget-object v0, p0, Lorg/libtorrent4j/alerts/BlockUploadedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/block_uploaded_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/block_uploaded_alert;->getBlock_index()I

    move-result v0

    return v0
.end method

.method public pieceIndex()I
    .locals 1

    .line 31
    iget-object v0, p0, Lorg/libtorrent4j/alerts/BlockUploadedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/block_uploaded_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/block_uploaded_alert;->getPiece_index()I

    move-result v0

    return v0
.end method
