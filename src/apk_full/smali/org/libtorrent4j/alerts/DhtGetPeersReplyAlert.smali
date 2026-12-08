.class public final Lorg/libtorrent4j/alerts/DhtGetPeersReplyAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "DhtGetPeersReplyAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/dht_get_peers_reply_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/dht_get_peers_reply_alert;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public infoHash()Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 26
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/DhtGetPeersReplyAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/dht_get_peers_reply_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/dht_get_peers_reply_alert;->getInfo_hash()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method

.method public numPeers()I
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtGetPeersReplyAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_get_peers_reply_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_get_peers_reply_alert;->num_peers()I

    move-result v0

    return v0
.end method

.method public peers()Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lorg/libtorrent4j/TcpEndpoint;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtGetPeersReplyAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_get_peers_reply_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_get_peers_reply_alert;->peers()Lorg/libtorrent4j/swig/tcp_endpoint_vector;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/tcp_endpoint_vector;->size()I

    move-result v1

    .line 44
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 47
    invoke-virtual {v0, v3}, Lorg/libtorrent4j/swig/tcp_endpoint_vector;->get(I)Lorg/libtorrent4j/swig/tcp_endpoint;

    move-result-object v4

    .line 48
    new-instance v5, Lorg/libtorrent4j/Address;

    invoke-virtual {v4}, Lorg/libtorrent4j/swig/tcp_endpoint;->address()Lorg/libtorrent4j/swig/address;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    invoke-virtual {v5}, Lorg/libtorrent4j/Address;->toString()Ljava/lang/String;

    move-result-object v5

    .line 49
    new-instance v6, Lorg/libtorrent4j/TcpEndpoint;

    invoke-virtual {v4}, Lorg/libtorrent4j/swig/tcp_endpoint;->port()I

    move-result v4

    invoke-direct {v6, v5, v4}, Lorg/libtorrent4j/TcpEndpoint;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method
