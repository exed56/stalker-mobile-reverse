.class public final Lorg/libtorrent4j/alerts/DhtImmutableItemAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "DhtImmutableItemAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/dht_immutable_item_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/dht_immutable_item_alert;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public item()Lorg/libtorrent4j/Entry;
    .locals 2

    .line 37
    new-instance v0, Lorg/libtorrent4j/Entry;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/DhtImmutableItemAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/dht_immutable_item_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/dht_immutable_item_alert;->getItem()Lorg/libtorrent4j/swig/entry;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Entry;-><init>(Lorg/libtorrent4j/swig/entry;)V

    return-object v0
.end method

.method public target()Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 28
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/DhtImmutableItemAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/dht_immutable_item_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/dht_immutable_item_alert;->getTarget()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method
