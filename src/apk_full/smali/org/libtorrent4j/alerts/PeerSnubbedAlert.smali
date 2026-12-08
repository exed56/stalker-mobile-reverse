.class public final Lorg/libtorrent4j/alerts/PeerSnubbedAlert;
.super Lorg/libtorrent4j/alerts/PeerAlert;
.source "PeerSnubbedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/PeerAlert<",
        "Lorg/libtorrent4j/swig/peer_snubbed_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/peer_snubbed_alert;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/PeerAlert;-><init>(Lorg/libtorrent4j/swig/peer_alert;)V

    return-void
.end method
