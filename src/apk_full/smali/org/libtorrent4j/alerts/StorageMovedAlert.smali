.class public final Lorg/libtorrent4j/alerts/StorageMovedAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "StorageMovedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/storage_moved_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/storage_moved_alert;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public storagePath()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lorg/libtorrent4j/alerts/StorageMovedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/storage_moved_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/storage_moved_alert;->storage_path()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
