.class public final Lorg/libtorrent4j/alerts/PortmapErrorAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "PortmapErrorAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/portmap_error_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/portmap_error_alert;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public error()Lorg/libtorrent4j/ErrorCode;
    .locals 2

    .line 44
    new-instance v0, Lorg/libtorrent4j/ErrorCode;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/PortmapErrorAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/portmap_error_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/portmap_error_alert;->getError()Lorg/libtorrent4j/swig/error_code;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/ErrorCode;-><init>(Lorg/libtorrent4j/swig/error_code;)V

    return-object v0
.end method

.method public mapTransport()Lorg/libtorrent4j/PortmapTransport;
    .locals 1

    .line 35
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PortmapErrorAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/portmap_error_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/portmap_error_alert;->getMap_transport()Lorg/libtorrent4j/swig/portmap_transport;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/portmap_transport;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/PortmapTransport;->fromSwig(I)Lorg/libtorrent4j/PortmapTransport;

    move-result-object v0

    return-object v0
.end method

.method public mapping()I
    .locals 1

    .line 31
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PortmapErrorAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/portmap_error_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/portmap_error_alert;->get_mapping()I

    move-result v0

    return v0
.end method
