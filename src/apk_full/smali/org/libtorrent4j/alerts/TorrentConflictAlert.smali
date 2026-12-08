.class public final Lorg/libtorrent4j/alerts/TorrentConflictAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "TorrentConflictAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/torrent_conflict_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/torrent_conflict_alert;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public getConflictingTorrent()Lorg/libtorrent4j/TorrentHandle;
    .locals 2

    .line 37
    new-instance v0, Lorg/libtorrent4j/TorrentHandle;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/TorrentConflictAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/torrent_conflict_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/torrent_conflict_alert;->getConflicting_torrent()Lorg/libtorrent4j/swig/torrent_handle;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/TorrentHandle;-><init>(Lorg/libtorrent4j/swig/torrent_handle;)V

    return-object v0
.end method

.method public getMetadata()Lorg/libtorrent4j/TorrentInfo;
    .locals 2

    .line 46
    new-instance v0, Lorg/libtorrent4j/TorrentInfo;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/TorrentConflictAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/torrent_conflict_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/torrent_conflict_alert;->get_metadata()Lorg/libtorrent4j/swig/torrent_info;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/TorrentInfo;-><init>(Lorg/libtorrent4j/swig/torrent_info;)V

    return-object v0
.end method
