.class public final Lorg/libtorrent4j/alerts/DhtStatsAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "DhtStatsAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/dht_stats_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/dht_stats_alert;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public activeRequests()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lorg/libtorrent4j/DhtLookup;",
            ">;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtStatsAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_stats_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_stats_alert;->getActive_requests()Lorg/libtorrent4j/swig/dht_lookup_vector;

    move-result-object v0

    .line 33
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_lookup_vector;->size()I

    move-result v1

    .line 35
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 38
    new-instance v4, Lorg/libtorrent4j/DhtLookup;

    invoke-virtual {v0, v3}, Lorg/libtorrent4j/swig/dht_lookup_vector;->get(I)Lorg/libtorrent4j/swig/dht_lookup;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/libtorrent4j/DhtLookup;-><init>(Lorg/libtorrent4j/swig/dht_lookup;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public localEndpoint()Lorg/libtorrent4j/UdpEndpoint;
    .locals 2

    .line 68
    new-instance v0, Lorg/libtorrent4j/UdpEndpoint;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/DhtStatsAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/dht_stats_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/dht_stats_alert;->get_local_endpoint()Lorg/libtorrent4j/swig/udp_endpoint;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/UdpEndpoint;-><init>(Lorg/libtorrent4j/swig/udp_endpoint;)V

    return-object v0
.end method

.method public routingTable()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lorg/libtorrent4j/DhtRoutingBucket;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtStatsAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_stats_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_stats_alert;->getRouting_table()Lorg/libtorrent4j/swig/dht_routing_bucket_vector;

    move-result-object v0

    .line 52
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_routing_bucket_vector;->size()I

    move-result v1

    .line 53
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 56
    new-instance v4, Lorg/libtorrent4j/DhtRoutingBucket;

    invoke-virtual {v0, v3}, Lorg/libtorrent4j/swig/dht_routing_bucket_vector;->get(I)Lorg/libtorrent4j/swig/dht_routing_bucket;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/libtorrent4j/DhtRoutingBucket;-><init>(Lorg/libtorrent4j/swig/dht_routing_bucket;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method
