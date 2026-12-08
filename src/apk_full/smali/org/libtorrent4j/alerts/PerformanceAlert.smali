.class public final Lorg/libtorrent4j/alerts/PerformanceAlert;
.super Lorg/libtorrent4j/alerts/TorrentAlert;
.source "PerformanceAlert.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/libtorrent4j/alerts/PerformanceAlert$PerformanceWarning;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TorrentAlert<",
        "Lorg/libtorrent4j/swig/performance_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/performance_alert;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TorrentAlert;-><init>(Lorg/libtorrent4j/swig/torrent_alert;)V

    return-void
.end method


# virtual methods
.method public getWarningCode()Lorg/libtorrent4j/alerts/PerformanceAlert$PerformanceWarning;
    .locals 1

    .line 19
    iget-object v0, p0, Lorg/libtorrent4j/alerts/PerformanceAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/performance_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/performance_alert;->getWarning_code()Lorg/libtorrent4j/swig/performance_alert$performance_warning_t;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/performance_alert$performance_warning_t;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/alerts/PerformanceAlert$PerformanceWarning;->fromSwig(I)Lorg/libtorrent4j/alerts/PerformanceAlert$PerformanceWarning;

    move-result-object v0

    return-object v0
.end method
