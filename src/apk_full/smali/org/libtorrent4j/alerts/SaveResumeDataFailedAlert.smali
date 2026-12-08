.class public final Lorg/libtorrent4j/alerts/SaveResumeDataFailedAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "SaveResumeDataFailedAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/save_resume_data_failed_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/save_resume_data_failed_alert;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public error()Lorg/libtorrent4j/ErrorCode;
    .locals 2

    .line 20
    new-instance v0, Lorg/libtorrent4j/ErrorCode;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/SaveResumeDataFailedAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/save_resume_data_failed_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/save_resume_data_failed_alert;->getError()Lorg/libtorrent4j/swig/error_code;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/ErrorCode;-><init>(Lorg/libtorrent4j/swig/error_code;)V

    return-object v0
.end method
