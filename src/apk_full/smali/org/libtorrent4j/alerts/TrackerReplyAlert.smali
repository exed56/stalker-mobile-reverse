.class public final Lorg/libtorrent4j/alerts/TrackerReplyAlert;
.super Lorg/libtorrent4j/alerts/TrackerAlert;
.source "TrackerReplyAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TrackerAlert<",
        "Lorg/libtorrent4j/swig/tracker_reply_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/tracker_reply_alert;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TrackerAlert;-><init>(Lorg/libtorrent4j/swig/tracker_alert;)V

    return-void
.end method


# virtual methods
.method public numPeers()I
    .locals 1

    .line 27
    iget-object v0, p0, Lorg/libtorrent4j/alerts/TrackerReplyAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/tracker_reply_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/tracker_reply_alert;->getNum_peers()I

    move-result v0

    return v0
.end method
