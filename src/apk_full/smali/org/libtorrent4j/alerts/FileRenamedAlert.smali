.class public final Lorg/libtorrent4j/alerts/FileRenamedAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "FileRenamedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/file_renamed_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/file_renamed_alert;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public index()I
    .locals 1

    .line 29
    iget-object v0, p0, Lorg/libtorrent4j/alerts/FileRenamedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/file_renamed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/file_renamed_alert;->getIndex()I

    move-result v0

    return v0
.end method

.method public newName()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lorg/libtorrent4j/alerts/FileRenamedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/file_renamed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/file_renamed_alert;->new_name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
