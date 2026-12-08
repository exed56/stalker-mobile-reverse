.class public final Lorg/libtorrent4j/alerts/DhtAnnounceAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "DhtAnnounceAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/dht_announce_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/dht_announce_alert;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public infoHash()Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 38
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/DhtAnnounceAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/dht_announce_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/dht_announce_alert;->getInfo_hash()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method

.method public ip()Lorg/libtorrent4j/Address;
    .locals 2

    .line 24
    new-instance v0, Lorg/libtorrent4j/Address;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/DhtAnnounceAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/dht_announce_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/dht_announce_alert;->get_ip()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    return-object v0
.end method

.method public port()I
    .locals 1

    .line 31
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtAnnounceAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_announce_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_announce_alert;->getPort()I

    move-result v0

    return v0
.end method
