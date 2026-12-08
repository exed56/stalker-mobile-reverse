.class public final Lorg/libtorrent4j/alerts/SessionStatsAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "SessionStatsAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/session_stats_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/session_stats_alert;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public value(I)J
    .locals 2

    .line 38
    iget-object v0, p0, Lorg/libtorrent4j/alerts/SessionStatsAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/session_stats_alert;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/session_stats_alert;->get_value(I)J

    move-result-wide v0

    return-wide v0
.end method
