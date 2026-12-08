.class public final Lorg/libtorrent4j/alerts/DhtLiveNodesAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "DhtLiveNodesAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/dht_live_nodes_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/dht_live_nodes_alert;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public nodeId()Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 27
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/DhtLiveNodesAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/dht_live_nodes_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/dht_live_nodes_alert;->getNode_id()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method

.method public nodes()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/libtorrent4j/Pair<",
            "Lorg/libtorrent4j/Sha1Hash;",
            "Lorg/libtorrent4j/UdpEndpoint;",
            ">;>;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtLiveNodesAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_live_nodes_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_live_nodes_alert;->nodes()Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->size()I

    move-result v1

    .line 45
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 48
    invoke-virtual {v0, v3}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->get(I)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    move-result-object v4

    .line 49
    new-instance v5, Lorg/libtorrent4j/Sha1Hash;

    invoke-virtual {v4}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;->getFirst()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    invoke-virtual {v5}, Lorg/libtorrent4j/Sha1Hash;->clone()Lorg/libtorrent4j/Sha1Hash;

    move-result-object v5

    .line 50
    new-instance v6, Lorg/libtorrent4j/UdpEndpoint;

    invoke-virtual {v4}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;->getSecond()Lorg/libtorrent4j/swig/udp_endpoint;

    move-result-object v4

    invoke-direct {v6, v4}, Lorg/libtorrent4j/UdpEndpoint;-><init>(Lorg/libtorrent4j/swig/udp_endpoint;)V

    invoke-virtual {v6}, Lorg/libtorrent4j/UdpEndpoint;->clone()Lorg/libtorrent4j/UdpEndpoint;

    move-result-object v4

    .line 51
    new-instance v6, Lorg/libtorrent4j/Pair;

    invoke-direct {v6, v5, v4}, Lorg/libtorrent4j/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public numNodes()I
    .locals 1

    .line 34
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtLiveNodesAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_live_nodes_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_live_nodes_alert;->num_nodes()I

    move-result v0

    return v0
.end method
