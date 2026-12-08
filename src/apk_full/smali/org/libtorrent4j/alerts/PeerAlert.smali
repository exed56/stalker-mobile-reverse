.class public Lorg/libtorrent4j/alerts/PeerAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "PeerAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/libtorrent4j/swig/peer_alert;",
        ">",
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "TT;>;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/peer_alert;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public endpoint()Lorg/libtorrent4j/TcpEndpoint;
    .locals 2

    .line 34
    new-instance v0, Lorg/libtorrent4j/TcpEndpoint;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/PeerAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/peer_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/peer_alert;->get_endpoint()Lorg/libtorrent4j/swig/tcp_endpoint;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/TcpEndpoint;-><init>(Lorg/libtorrent4j/swig/tcp_endpoint;)V

    return-object v0
.end method

.method public peerId()Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 43
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/PeerAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/peer_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/peer_alert;->getPid()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method
