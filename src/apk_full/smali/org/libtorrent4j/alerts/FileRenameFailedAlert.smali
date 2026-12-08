.class public final Lorg/libtorrent4j/alerts/FileRenameFailedAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "FileRenameFailedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/file_rename_failed_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/file_rename_failed_alert;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public getError()Lorg/libtorrent4j/ErrorCode;
    .locals 2

    .line 34
    new-instance v0, Lorg/libtorrent4j/ErrorCode;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/FileRenameFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/file_rename_failed_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/file_rename_failed_alert;->getError()Lorg/libtorrent4j/swig/error_code;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/ErrorCode;-><init>(Lorg/libtorrent4j/swig/error_code;)V

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 25
    iget-object v0, p0, Lorg/libtorrent4j/alerts/FileRenameFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/file_rename_failed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/file_rename_failed_alert;->getIndex()I

    move-result v0

    return v0
.end method
