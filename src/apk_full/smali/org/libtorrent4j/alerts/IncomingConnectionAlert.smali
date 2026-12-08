.class public final Lorg/libtorrent4j/alerts/IncomingConnectionAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "IncomingConnectionAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/incoming_connection_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/incoming_connection_alert;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public endpoint()Lorg/libtorrent4j/TcpEndpoint;
    .locals 2

    .line 45
    new-instance v0, Lorg/libtorrent4j/TcpEndpoint;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/IncomingConnectionAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/incoming_connection_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/incoming_connection_alert;->get_endpoint()Lorg/libtorrent4j/swig/tcp_endpoint;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/TcpEndpoint;-><init>(Lorg/libtorrent4j/swig/tcp_endpoint;)V

    return-object v0
.end method

.method public socketType()Lorg/libtorrent4j/alerts/SocketType;
    .locals 1

    .line 36
    iget-object v0, p0, Lorg/libtorrent4j/alerts/IncomingConnectionAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/incoming_connection_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/incoming_connection_alert;->getSocket_type()Lorg/libtorrent4j/swig/socket_type_t;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/socket_type_t;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/alerts/SocketType;->fromSwig(I)Lorg/libtorrent4j/alerts/SocketType;

    move-result-object v0

    return-object v0
.end method
