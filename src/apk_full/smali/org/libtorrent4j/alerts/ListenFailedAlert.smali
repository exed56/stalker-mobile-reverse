.class public final Lorg/libtorrent4j/alerts/ListenFailedAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "ListenFailedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/listen_failed_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/listen_failed_alert;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public address()Lorg/libtorrent4j/Address;
    .locals 2

    .line 78
    new-instance v0, Lorg/libtorrent4j/Address;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/ListenFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/listen_failed_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/listen_failed_alert;->get_address()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    return-object v0
.end method

.method public error()Lorg/libtorrent4j/ErrorCode;
    .locals 2

    .line 50
    new-instance v0, Lorg/libtorrent4j/ErrorCode;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/ListenFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/listen_failed_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/listen_failed_alert;->getError()Lorg/libtorrent4j/swig/error_code;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/ErrorCode;-><init>(Lorg/libtorrent4j/swig/error_code;)V

    return-object v0
.end method

.method public listenInterface()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ListenFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/listen_failed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/listen_failed_alert;->listen_interface()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public operation()Lorg/libtorrent4j/Operation;
    .locals 1

    .line 59
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ListenFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/listen_failed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/listen_failed_alert;->getOp()Lorg/libtorrent4j/swig/operation_t;

    move-result-object v0

    invoke-static {v0}, Lorg/libtorrent4j/Operation;->fromSwig(Lorg/libtorrent4j/swig/operation_t;)Lorg/libtorrent4j/Operation;

    move-result-object v0

    return-object v0
.end method

.method public port()I
    .locals 1

    .line 88
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ListenFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/listen_failed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/listen_failed_alert;->getPort()I

    move-result v0

    return v0
.end method

.method public socketType()Lorg/libtorrent4j/alerts/SocketType;
    .locals 1

    .line 68
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ListenFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/listen_failed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/listen_failed_alert;->get_socket_type()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/alerts/SocketType;->fromSwig(I)Lorg/libtorrent4j/alerts/SocketType;

    move-result-object v0

    return-object v0
.end method
