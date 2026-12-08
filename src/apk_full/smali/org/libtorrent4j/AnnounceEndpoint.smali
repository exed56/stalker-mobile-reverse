.class public final Lorg/libtorrent4j/AnnounceEndpoint;
.super Lorg/libtorrent4j/SwigObject;
.source "AnnounceEndpoint.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/SwigObject<",
        "Lorg/libtorrent4j/swig/announce_endpoint;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/announce_endpoint;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lorg/libtorrent4j/SwigObject;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public enabled()Z
    .locals 1

    .line 38
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEndpoint;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_endpoint;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_endpoint;->getEnabled()Z

    move-result v0

    return v0
.end method

.method public infohashV1()Lorg/libtorrent4j/AnnounceInfohash;
    .locals 2

    .line 50
    new-instance v0, Lorg/libtorrent4j/AnnounceInfohash;

    iget-object v1, p0, Lorg/libtorrent4j/AnnounceEndpoint;->h:Ljava/lang/Object;

    check-cast v1, Lorg/libtorrent4j/swig/announce_endpoint;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/announce_endpoint;->get_infohash_v1()Lorg/libtorrent4j/swig/announce_infohash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/AnnounceInfohash;-><init>(Lorg/libtorrent4j/swig/announce_infohash;)V

    return-object v0
.end method

.method public infohashV2()Lorg/libtorrent4j/AnnounceInfohash;
    .locals 2

    .line 62
    new-instance v0, Lorg/libtorrent4j/AnnounceInfohash;

    iget-object v1, p0, Lorg/libtorrent4j/AnnounceEndpoint;->h:Ljava/lang/Object;

    check-cast v1, Lorg/libtorrent4j/swig/announce_endpoint;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/announce_endpoint;->get_infohash_v2()Lorg/libtorrent4j/swig/announce_infohash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/AnnounceInfohash;-><init>(Lorg/libtorrent4j/swig/announce_infohash;)V

    return-object v0
.end method

.method public localEndpoint()Lorg/libtorrent4j/TcpEndpoint;
    .locals 2

    .line 31
    new-instance v0, Lorg/libtorrent4j/TcpEndpoint;

    iget-object v1, p0, Lorg/libtorrent4j/AnnounceEndpoint;->h:Ljava/lang/Object;

    check-cast v1, Lorg/libtorrent4j/swig/announce_endpoint;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/announce_endpoint;->getLocal_endpoint()Lorg/libtorrent4j/swig/tcp_endpoint;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/TcpEndpoint;-><init>(Lorg/libtorrent4j/swig/tcp_endpoint;)V

    return-object v0
.end method
