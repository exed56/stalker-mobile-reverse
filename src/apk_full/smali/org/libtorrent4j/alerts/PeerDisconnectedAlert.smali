.class public final Lorg/libtorrent4j/alerts/PeerDisconnectedAlert;
.super Lorg/libtorrent4j/alerts/PeerAlert;
.source "PeerDisconnectedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/PeerAlert<",
        "Lorg/libtorrent4j/swig/peer_disconnected_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/peer_disconnected_alert;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/PeerAlert;-><init>(Lorg/libtorrent4j/swig/peer_alert;)V

    return-void
.end method


# virtual methods
.method public error()Lorg/libtorrent4j/ErrorCode;
    .locals 2

    .line 44
    new-instance v0, Lorg/libtorrent4j/ErrorCode;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/PeerDisconnectedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/peer_disconnected_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/peer_disconnected_alert;->getError()Lorg/libtorrent4j/swig/error_code;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/ErrorCode;-><init>(Lorg/libtorrent4j/swig/error_code;)V

    return-object v0
.end method

.method public operation()Lorg/libtorrent4j/Operation;
    .locals 1

    .line 35
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PeerDisconnectedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/peer_disconnected_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/peer_disconnected_alert;->getOp()Lorg/libtorrent4j/swig/operation_t;

    move-result-object v0

    invoke-static {v0}, Lorg/libtorrent4j/Operation;->fromSwig(Lorg/libtorrent4j/swig/operation_t;)Lorg/libtorrent4j/Operation;

    move-result-object v0

    return-object v0
.end method

.method public reason()Lorg/libtorrent4j/alerts/CloseReason;
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PeerDisconnectedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/peer_disconnected_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/peer_disconnected_alert;->getReason()Lorg/libtorrent4j/swig/close_reason_t;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/close_reason_t;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/alerts/CloseReason;->fromSwig(I)Lorg/libtorrent4j/alerts/CloseReason;

    move-result-object v0

    return-object v0
.end method

.method public socketType()I
    .locals 1

    .line 26
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PeerDisconnectedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/peer_disconnected_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/peer_disconnected_alert;->getSocket_type()Lorg/libtorrent4j/swig/socket_type_t;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/socket_type_t;->swigValue()I

    move-result v0

    return v0
.end method
