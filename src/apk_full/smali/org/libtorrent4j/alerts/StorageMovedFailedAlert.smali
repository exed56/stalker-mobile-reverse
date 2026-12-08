.class public final Lorg/libtorrent4j/alerts/StorageMovedFailedAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "StorageMovedFailedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/storage_moved_failed_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/storage_moved_failed_alert;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public error()Lorg/libtorrent4j/ErrorCode;
    .locals 2

    .line 24
    new-instance v0, Lorg/libtorrent4j/ErrorCode;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/StorageMovedFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/storage_moved_failed_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/storage_moved_failed_alert;->getError()Lorg/libtorrent4j/swig/error_code;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/ErrorCode;-><init>(Lorg/libtorrent4j/swig/error_code;)V

    return-object v0
.end method

.method public filePath()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/libtorrent4j/alerts/StorageMovedFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/storage_moved_failed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/storage_moved_failed_alert;->file_path()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public operation()Lorg/libtorrent4j/Operation;
    .locals 1

    .line 42
    iget-object v0, p0, Lorg/libtorrent4j/alerts/StorageMovedFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/storage_moved_failed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/storage_moved_failed_alert;->getOp()Lorg/libtorrent4j/swig/operation_t;

    move-result-object v0

    invoke-static {v0}, Lorg/libtorrent4j/Operation;->fromSwig(Lorg/libtorrent4j/swig/operation_t;)Lorg/libtorrent4j/Operation;

    move-result-object v0

    return-object v0
.end method
