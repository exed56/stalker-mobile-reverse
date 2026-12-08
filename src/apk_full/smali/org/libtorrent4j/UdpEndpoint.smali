.class public final Lorg/libtorrent4j/UdpEndpoint;
.super Ljava/lang/Object;
.source "UdpEndpoint.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private final endp:Lorg/libtorrent4j/swig/udp_endpoint;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    new-instance v0, Lorg/libtorrent4j/swig/udp_endpoint;

    invoke-direct {v0}, Lorg/libtorrent4j/swig/udp_endpoint;-><init>()V

    invoke-direct {p0, v0}, Lorg/libtorrent4j/UdpEndpoint;-><init>(Lorg/libtorrent4j/swig/udp_endpoint;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Lorg/libtorrent4j/swig/error_code;

    invoke-direct {v0}, Lorg/libtorrent4j/swig/error_code;-><init>()V

    .line 29
    invoke-static {p1, v0}, Lorg/libtorrent4j/swig/address;->from_string(Ljava/lang/String;Lorg/libtorrent4j/swig/error_code;)Lorg/libtorrent4j/swig/address;

    move-result-object p1

    .line 30
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/error_code;->value()I

    move-result v1

    if-nez v1, :cond_0

    .line 33
    new-instance v0, Lorg/libtorrent4j/swig/udp_endpoint;

    invoke-direct {v0, p1, p2}, Lorg/libtorrent4j/swig/udp_endpoint;-><init>(Lorg/libtorrent4j/swig/address;I)V

    iput-object v0, p0, Lorg/libtorrent4j/UdpEndpoint;->endp:Lorg/libtorrent4j/swig/udp_endpoint;

    return-void

    .line 31
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/error_code;->message()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lorg/libtorrent4j/Address;I)V
    .locals 1

    .line 24
    new-instance v0, Lorg/libtorrent4j/swig/udp_endpoint;

    invoke-virtual {p1}, Lorg/libtorrent4j/Address;->swig()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/libtorrent4j/swig/address;

    invoke-direct {v0, p1, p2}, Lorg/libtorrent4j/swig/udp_endpoint;-><init>(Lorg/libtorrent4j/swig/address;I)V

    invoke-direct {p0, v0}, Lorg/libtorrent4j/UdpEndpoint;-><init>(Lorg/libtorrent4j/swig/udp_endpoint;)V

    return-void
.end method

.method public constructor <init>(Lorg/libtorrent4j/swig/udp_endpoint;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/libtorrent4j/UdpEndpoint;->endp:Lorg/libtorrent4j/swig/udp_endpoint;

    return-void
.end method


# virtual methods
.method public address()Lorg/libtorrent4j/Address;
    .locals 2

    .line 41
    new-instance v0, Lorg/libtorrent4j/Address;

    iget-object v1, p0, Lorg/libtorrent4j/UdpEndpoint;->endp:Lorg/libtorrent4j/swig/udp_endpoint;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/udp_endpoint;->address()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 11
    invoke-virtual {p0}, Lorg/libtorrent4j/UdpEndpoint;->clone()Lorg/libtorrent4j/UdpEndpoint;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/libtorrent4j/UdpEndpoint;
    .locals 3

    .line 61
    new-instance v0, Lorg/libtorrent4j/UdpEndpoint;

    new-instance v1, Lorg/libtorrent4j/swig/udp_endpoint;

    iget-object v2, p0, Lorg/libtorrent4j/UdpEndpoint;->endp:Lorg/libtorrent4j/swig/udp_endpoint;

    invoke-direct {v1, v2}, Lorg/libtorrent4j/swig/udp_endpoint;-><init>(Lorg/libtorrent4j/swig/udp_endpoint;)V

    invoke-direct {v0, v1}, Lorg/libtorrent4j/UdpEndpoint;-><init>(Lorg/libtorrent4j/swig/udp_endpoint;)V

    return-object v0
.end method

.method public port()I
    .locals 1

    .line 51
    iget-object v0, p0, Lorg/libtorrent4j/UdpEndpoint;->endp:Lorg/libtorrent4j/swig/udp_endpoint;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/udp_endpoint;->port()I

    move-result v0

    return v0
.end method

.method public swig()Lorg/libtorrent4j/swig/udp_endpoint;
    .locals 1

    .line 37
    iget-object v0, p0, Lorg/libtorrent4j/UdpEndpoint;->endp:Lorg/libtorrent4j/swig/udp_endpoint;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "udp://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/libtorrent4j/UdpEndpoint;->endp:Lorg/libtorrent4j/swig/udp_endpoint;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/udp_endpoint;->address()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/address;->to_string()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/libtorrent4j/UdpEndpoint;->endp:Lorg/libtorrent4j/swig/udp_endpoint;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/udp_endpoint;->port()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
