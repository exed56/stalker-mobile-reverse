.class public final Lorg/libtorrent4j/alerts/PieceAvailabilityAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "PieceAvailabilityAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/piece_availability_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/piece_availability_alert;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public getPieceAvailability()[I
    .locals 1

    .line 29
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PieceAvailabilityAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/piece_availability_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/piece_availability_alert;->getPiece_availability()Lorg/libtorrent4j/swig/int_vector;

    move-result-object v0

    .line 30
    invoke-static {v0}, Lorg/libtorrent4j/Vectors;->int_vector2ints(Lorg/libtorrent4j/swig/int_vector;)[I

    move-result-object v0

    return-object v0
.end method
