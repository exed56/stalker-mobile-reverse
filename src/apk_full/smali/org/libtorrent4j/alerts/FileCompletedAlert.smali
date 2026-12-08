.class public final Lorg/libtorrent4j/alerts/FileCompletedAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "FileCompletedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/file_completed_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/file_completed_alert;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public index()I
    .locals 1

    .line 24
    iget-object v0, p0, Lorg/libtorrent4j/alerts/FileCompletedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/file_completed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/file_completed_alert;->getIndex()I

    move-result v0

    return v0
.end method
