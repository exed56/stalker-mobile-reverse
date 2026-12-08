.class public final Lorg/libtorrent4j/alerts/InvalidRequestAlert;
.super Lorg/libtorrent4j/alerts/PeerAlert;
.source "InvalidRequestAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/PeerAlert<",
        "Lorg/libtorrent4j/swig/invalid_request_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/invalid_request_alert;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/PeerAlert;-><init>(Lorg/libtorrent4j/swig/peer_alert;)V

    return-void
.end method


# virtual methods
.method public getRequest()Lorg/libtorrent4j/PeerRequest;
    .locals 2

    .line 21
    new-instance v0, Lorg/libtorrent4j/PeerRequest;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/InvalidRequestAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/invalid_request_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/invalid_request_alert;->getRequest()Lorg/libtorrent4j/swig/peer_request;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/PeerRequest;-><init>(Lorg/libtorrent4j/swig/peer_request;)V

    return-object v0
.end method
