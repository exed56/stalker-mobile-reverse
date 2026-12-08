.class public final Lorg/libtorrent4j/alerts/UrlSeedAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "UrlSeedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/url_seed_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/url_seed_alert;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public error()Lorg/libtorrent4j/ErrorCode;
    .locals 2

    .line 25
    new-instance v0, Lorg/libtorrent4j/ErrorCode;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/UrlSeedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/url_seed_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/url_seed_alert;->getError()Lorg/libtorrent4j/swig/error_code;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/ErrorCode;-><init>(Lorg/libtorrent4j/swig/error_code;)V

    return-object v0
.end method

.method public errorMessage()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lorg/libtorrent4j/alerts/UrlSeedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/url_seed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/url_seed_alert;->error_message()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public serverUrl()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lorg/libtorrent4j/alerts/UrlSeedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/url_seed_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/url_seed_alert;->server_url()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
