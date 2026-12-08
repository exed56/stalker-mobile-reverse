.class public final Lorg/libtorrent4j/alerts/PieceInfoAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "PieceInfoAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/piece_info_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/piece_info_alert;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public getBlockData()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lorg/libtorrent4j/BlockInfo;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PieceInfoAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/piece_info_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/piece_info_alert;->getBlock_data()Lorg/libtorrent4j/swig/block_info_vector;

    move-result-object v0

    .line 48
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/block_info_vector;->size()I

    move-result v1

    .line 49
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 52
    invoke-virtual {v0, v3}, Lorg/libtorrent4j/swig/block_info_vector;->get(I)Lorg/libtorrent4j/swig/block_info;

    move-result-object v4

    .line 53
    new-instance v5, Lorg/libtorrent4j/BlockInfo;

    invoke-direct {v5, v4}, Lorg/libtorrent4j/BlockInfo;-><init>(Lorg/libtorrent4j/swig/block_info;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public getPieceInfo()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lorg/libtorrent4j/PartialPieceInfo;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PieceInfoAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/piece_info_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/piece_info_alert;->getPiece_info()Lorg/libtorrent4j/swig/partial_piece_info_vector;

    move-result-object v0

    .line 32
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/partial_piece_info_vector;->size()I

    move-result v1

    .line 33
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 36
    invoke-virtual {v0, v3}, Lorg/libtorrent4j/swig/partial_piece_info_vector;->get(I)Lorg/libtorrent4j/swig/partial_piece_info;

    move-result-object v4

    .line 37
    new-instance v5, Lorg/libtorrent4j/PartialPieceInfo;

    invoke-direct {v5, v4}, Lorg/libtorrent4j/PartialPieceInfo;-><init>(Lorg/libtorrent4j/swig/partial_piece_info;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method
