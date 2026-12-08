.class public final Lorg/libtorrent4j/alerts/StateUpdateAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "StateUpdateAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/state_update_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/state_update_alert;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public status()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/libtorrent4j/TorrentStatus;",
            ">;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lorg/libtorrent4j/alerts/StateUpdateAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/state_update_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/state_update_alert;->getStatus()Lorg/libtorrent4j/swig/torrent_status_vector;

    move-result-object v0

    .line 36
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/torrent_status_vector;->size()I

    move-result v1

    .line 38
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 40
    new-instance v4, Lorg/libtorrent4j/TorrentStatus;

    invoke-virtual {v0, v3}, Lorg/libtorrent4j/swig/torrent_status_vector;->get(I)Lorg/libtorrent4j/swig/torrent_status;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/libtorrent4j/TorrentStatus;-><init>(Lorg/libtorrent4j/swig/torrent_status;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method
