.class public final Lorg/libtorrent4j/alerts/ListenSucceededAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "ListenSucceededAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/listen_succeeded_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/listen_succeeded_alert;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public address()Lorg/libtorrent4j/Address;
    .locals 2

    .line 27
    new-instance v0, Lorg/libtorrent4j/Address;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/ListenSucceededAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/listen_succeeded_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/listen_succeeded_alert;->get_address()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    return-object v0
.end method

.method public port()I
    .locals 1

    .line 36
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ListenSucceededAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/listen_succeeded_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/listen_succeeded_alert;->getPort()I

    move-result v0

    return v0
.end method

.method public socketType()Lorg/libtorrent4j/alerts/SocketType;
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ListenSucceededAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/listen_succeeded_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/listen_succeeded_alert;->get_socket_type()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/alerts/SocketType;->fromSwig(I)Lorg/libtorrent4j/alerts/SocketType;

    move-result-object v0

    return-object v0
.end method
