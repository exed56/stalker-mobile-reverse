.class public final Lorg/libtorrent4j/alerts/DhtReplyAlert;
.super Lorg/libtorrent4j/alerts/TrackerAlert;
.source "DhtReplyAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TrackerAlert<",
        "Lorg/libtorrent4j/swig/dht_reply_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/dht_reply_alert;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TrackerAlert;-><init>(Lorg/libtorrent4j/swig/tracker_alert;)V

    return-void
.end method


# virtual methods
.method public numPeers()I
    .locals 1

    .line 24
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtReplyAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_reply_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_reply_alert;->getNum_peers()I

    move-result v0

    return v0
.end method
