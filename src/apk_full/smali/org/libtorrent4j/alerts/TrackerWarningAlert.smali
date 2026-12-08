.class public final Lorg/libtorrent4j/alerts/TrackerWarningAlert;
.super Lorg/libtorrent4j/alerts/TrackerAlert;
.source "TrackerWarningAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TrackerAlert<",
        "Lorg/libtorrent4j/swig/tracker_warning_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/tracker_warning_alert;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TrackerAlert;-><init>(Lorg/libtorrent4j/swig/tracker_alert;)V

    return-void
.end method


# virtual methods
.method public warningMessage()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lorg/libtorrent4j/alerts/TrackerWarningAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/tracker_warning_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/tracker_warning_alert;->warning_message()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
