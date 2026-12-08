.class public final Lorg/libtorrent4j/alerts/DhtPktAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "DhtPktAlert.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/libtorrent4j/alerts/DhtPktAlert$Direction;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/dht_pkt_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/dht_pkt_alert;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public direction()Lorg/libtorrent4j/alerts/DhtPktAlert$Direction;
    .locals 1

    .line 39
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtPktAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_pkt_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_pkt_alert;->getDirection()Lorg/libtorrent4j/swig/dht_pkt_alert$direction_t;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_pkt_alert$direction_t;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/alerts/DhtPktAlert$Direction;->fromSwig(I)Lorg/libtorrent4j/alerts/DhtPktAlert$Direction;

    move-result-object v0

    return-object v0
.end method

.method public node()Lorg/libtorrent4j/UdpEndpoint;
    .locals 2

    .line 49
    new-instance v0, Lorg/libtorrent4j/UdpEndpoint;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/DhtPktAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/dht_pkt_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/dht_pkt_alert;->get_node()Lorg/libtorrent4j/swig/udp_endpoint;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/UdpEndpoint;-><init>(Lorg/libtorrent4j/swig/udp_endpoint;)V

    return-object v0
.end method

.method public pktBuf()[B
    .locals 1

    .line 30
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtPktAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_pkt_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_pkt_alert;->get_pkt_buf()Lorg/libtorrent4j/swig/byte_vector;

    move-result-object v0

    invoke-static {v0}, Lorg/libtorrent4j/Vectors;->byte_vector2bytes(Lorg/libtorrent4j/swig/byte_vector;)[B

    move-result-object v0

    return-object v0
.end method
