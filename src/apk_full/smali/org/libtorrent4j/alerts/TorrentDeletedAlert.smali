.class public final Lorg/libtorrent4j/alerts/TorrentDeletedAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "TorrentDeletedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/torrent_deleted_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/torrent_deleted_alert;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public getInfoHashes()Lorg/libtorrent4j/InfoHash;
    .locals 2

    .line 33
    new-instance v0, Lorg/libtorrent4j/InfoHash;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/TorrentDeletedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/torrent_deleted_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/torrent_deleted_alert;->getInfo_hashes()Lorg/libtorrent4j/swig/info_hash_t;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/InfoHash;-><init>(Lorg/libtorrent4j/swig/info_hash_t;)V

    return-object v0
.end method
