.class public final Lorg/libtorrent4j/PieceIndexBitfield;
.super Ljava/lang/Object;
.source "PieceIndexBitfield.java"


# instance fields
.field private final f:Lorg/libtorrent4j/swig/bitfield;

.field private final ts:Lorg/libtorrent4j/swig/torrent_status;


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/bitfield;)V
    .locals 1

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, v0}, Lorg/libtorrent4j/PieceIndexBitfield;-><init>(Lorg/libtorrent4j/swig/bitfield;Lorg/libtorrent4j/swig/torrent_status;)V

    return-void
.end method

.method constructor <init>(Lorg/libtorrent4j/swig/bitfield;Lorg/libtorrent4j/swig/torrent_status;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    .line 33
    iput-object p2, p0, Lorg/libtorrent4j/PieceIndexBitfield;->ts:Lorg/libtorrent4j/swig/torrent_status;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 171
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->clear()V

    return-void
.end method

.method public clearAll()V
    .locals 1

    .line 164
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->clear_all()V

    return-void
.end method

.method public clearBit(I)V
    .locals 1

    .line 68
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/bitfield;->clear_bit(I)V

    return-void
.end method

.method public count()I
    .locals 1

    .line 118
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->count()I

    move-result v0

    return v0
.end method

.method public findFirstSet()I
    .locals 1

    .line 125
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->find_first_set()I

    move-result v0

    return v0
.end method

.method public findLastClear()I
    .locals 1

    .line 132
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->find_last_clear()I

    move-result v0

    return v0
.end method

.method public getBit(I)Z
    .locals 1

    .line 61
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/bitfield;->get_bit(I)Z

    move-result p1

    return p1
.end method

.method public isAllSet()Z
    .locals 1

    .line 84
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->all_set()Z

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 109
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->empty()Z

    move-result v0

    return v0
.end method

.method public isNoneSet()Z
    .locals 1

    .line 91
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->none_set()Z

    move-result v0

    return v0
.end method

.method public resize(I)V
    .locals 1

    .line 150
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/bitfield;->resize(I)V

    return-void
.end method

.method public resize(IZ)V
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0, p1, p2}, Lorg/libtorrent4j/swig/bitfield;->resize(IZ)V

    return-void
.end method

.method public setAll()V
    .locals 1

    .line 157
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->set_all()V

    return-void
.end method

.method public setBit(I)V
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/bitfield;->set_bit(I)V

    return-void
.end method

.method public size()I
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/bitfield;->size()I

    move-result v0

    return v0
.end method

.method public swig()Lorg/libtorrent4j/swig/bitfield;
    .locals 1

    .line 40
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->f:Lorg/libtorrent4j/swig/bitfield;

    return-object v0
.end method

.method public ts()Lorg/libtorrent4j/swig/torrent_status;
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/libtorrent4j/PieceIndexBitfield;->ts:Lorg/libtorrent4j/swig/torrent_status;

    return-object v0
.end method
