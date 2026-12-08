.class public final Lorg/libtorrent4j/AnnounceEntry;
.super Lorg/libtorrent4j/SwigObject;
.source "AnnounceEntry.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/SwigObject<",
        "Lorg/libtorrent4j/swig/announce_entry;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 40
    new-instance v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-direct {v0, p1}, Lorg/libtorrent4j/swig/announce_entry;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/libtorrent4j/SwigObject;-><init>(Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lorg/libtorrent4j/swig/announce_entry;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lorg/libtorrent4j/SwigObject;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public endpoints()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/libtorrent4j/AnnounceEndpoint;",
            ">;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_entry;->getEndpoints()Lorg/libtorrent4j/swig/announce_endpoint_vector;

    move-result-object v0

    .line 45
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_endpoint_vector;->size()I

    move-result v1

    .line 46
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 48
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_endpoint_vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/swig/announce_endpoint;

    .line 49
    new-instance v3, Lorg/libtorrent4j/AnnounceEndpoint;

    invoke-direct {v3, v1}, Lorg/libtorrent4j/AnnounceEndpoint;-><init>(Lorg/libtorrent4j/swig/announce_endpoint;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public failLimit()I
    .locals 1

    .line 103
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_entry;->getFail_limit()S

    move-result v0

    return v0
.end method

.method public failLimit(S)V
    .locals 1

    .line 107
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/announce_entry;->setFail_limit(S)V

    return-void
.end method

.method public isVerified()Z
    .locals 1

    .line 126
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_entry;->getVerified()Z

    move-result v0

    return v0
.end method

.method public source()I
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_entry;->getSource()S

    move-result v0

    return v0
.end method

.method public tier()I
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_entry;->getTier()S

    move-result v0

    return v0
.end method

.method public tier(S)V
    .locals 1

    .line 93
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/announce_entry;->setTier(S)V

    return-void
.end method

.method public trackerId()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_entry;->getTrackerid()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public trackerId(Ljava/lang/String;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/announce_entry;->setTrackerid(Ljava/lang/String;)V

    return-void
.end method

.method public url()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_entry;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public url(Ljava/lang/String;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceEntry;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_entry;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/announce_entry;->setUrl(Ljava/lang/String;)V

    return-void
.end method
