.class public final Lorg/libtorrent4j/alerts/AddTorrentAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "AddTorrentAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/add_torrent_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/add_torrent_alert;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public error()Lorg/libtorrent4j/ErrorCode;
    .locals 2

    .line 41
    new-instance v0, Lorg/libtorrent4j/ErrorCode;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/AddTorrentAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/add_torrent_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/add_torrent_alert;->getError()Lorg/libtorrent4j/swig/error_code;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/ErrorCode;-><init>(Lorg/libtorrent4j/swig/error_code;)V

    return-object v0
.end method

.method public params()Lorg/libtorrent4j/AddTorrentParams;
    .locals 2

    .line 32
    new-instance v0, Lorg/libtorrent4j/AddTorrentParams;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/AddTorrentAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/add_torrent_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/add_torrent_alert;->getParams()Lorg/libtorrent4j/swig/add_torrent_params;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/AddTorrentParams;-><init>(Lorg/libtorrent4j/swig/add_torrent_params;)V

    return-object v0
.end method
