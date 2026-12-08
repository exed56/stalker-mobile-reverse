.class public final Lorg/libtorrent4j/alerts/StateChangedAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "StateChangedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/state_changed_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/state_changed_alert;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public getPrevState()Lorg/libtorrent4j/TorrentStatus$State;
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/libtorrent4j/alerts/StateChangedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/state_changed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/state_changed_alert;->getPrev_state()Lorg/libtorrent4j/swig/torrent_status$state_t;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/TorrentStatus$State;->fromSwig(I)Lorg/libtorrent4j/TorrentStatus$State;

    move-result-object v0

    return-object v0
.end method

.method public getState()Lorg/libtorrent4j/TorrentStatus$State;
    .locals 1

    .line 24
    iget-object v0, p0, Lorg/libtorrent4j/alerts/StateChangedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/state_changed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/state_changed_alert;->getState()Lorg/libtorrent4j/swig/torrent_status$state_t;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/TorrentStatus$State;->fromSwig(I)Lorg/libtorrent4j/TorrentStatus$State;

    move-result-object v0

    return-object v0
.end method
