.class public final Lorg/libtorrent4j/alerts/PortmapAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "PortmapAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/portmap_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/portmap_alert;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public externalPort()I
    .locals 1

    .line 38
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PortmapAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/portmap_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/portmap_alert;->getExternal_port()I

    move-result v0

    return v0
.end method

.method public mapProtocol()Lorg/libtorrent4j/PortmapProtocol;
    .locals 1

    .line 51
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PortmapAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/portmap_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/portmap_alert;->getMap_protocol()Lorg/libtorrent4j/swig/portmap_protocol;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/portmap_protocol;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/PortmapProtocol;->fromSwig(I)Lorg/libtorrent4j/PortmapProtocol;

    move-result-object v0

    return-object v0
.end method

.method public mapTransport()Lorg/libtorrent4j/PortmapTransport;
    .locals 1

    .line 42
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PortmapAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/portmap_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/portmap_alert;->getMap_transport()Lorg/libtorrent4j/swig/portmap_transport;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/portmap_transport;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/PortmapTransport;->fromSwig(I)Lorg/libtorrent4j/PortmapTransport;

    move-result-object v0

    return-object v0
.end method

.method public mapping()I
    .locals 1

    .line 29
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PortmapAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/portmap_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/portmap_alert;->get_mapping()I

    move-result v0

    return v0
.end method
