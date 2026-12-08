.class public final Lorg/libtorrent4j/alerts/ReadPieceAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "ReadPieceAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/read_piece_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/read_piece_alert;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public bufferPtr()J
    .locals 2

    .line 38
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ReadPieceAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/read_piece_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/read_piece_alert;->buffer_ptr()J

    move-result-wide v0

    return-wide v0
.end method

.method public error()Lorg/libtorrent4j/ErrorCode;
    .locals 2

    .line 31
    new-instance v0, Lorg/libtorrent4j/ErrorCode;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/ReadPieceAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/read_piece_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/read_piece_alert;->getError()Lorg/libtorrent4j/swig/error_code;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/ErrorCode;-><init>(Lorg/libtorrent4j/swig/error_code;)V

    return-object v0
.end method

.method public piece()I
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ReadPieceAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/read_piece_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/read_piece_alert;->getPiece()I

    move-result v0

    return v0
.end method

.method public size()I
    .locals 1

    .line 52
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ReadPieceAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/read_piece_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/read_piece_alert;->getSize()I

    move-result v0

    return v0
.end method
