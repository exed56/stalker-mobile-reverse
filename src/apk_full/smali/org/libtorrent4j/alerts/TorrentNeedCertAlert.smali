.class public final Lorg/libtorrent4j/alerts/TorrentNeedCertAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "TorrentNeedCertAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/torrent_need_cert_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/torrent_need_cert_alert;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method
