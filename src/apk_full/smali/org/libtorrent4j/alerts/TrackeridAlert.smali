.class public final Lorg/libtorrent4j/alerts/TrackeridAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "TrackeridAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/trackerid_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/trackerid_alert;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public trackerId()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lorg/libtorrent4j/alerts/TrackeridAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/trackerid_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/trackerid_alert;->tracker_id()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
