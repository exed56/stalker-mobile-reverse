.class public final Lorg/libtorrent4j/alerts/ScrapeReplyAlert;
.super Lorg/libtorrent4j/alerts/TrackerAlert;
.source "ScrapeReplyAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/TrackerAlert<",
        "Lorg/libtorrent4j/swig/scrape_reply_alert;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/scrape_reply_alert;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/TrackerAlert;-><init>(Lorg/libtorrent4j/swig/tracker_alert;)V

    return-void
.end method


# virtual methods
.method public getComplete()I
    .locals 1

    .line 34
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ScrapeReplyAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/scrape_reply_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/scrape_reply_alert;->getComplete()I

    move-result v0

    return v0
.end method

.method public getIncomplete()I
    .locals 1

    .line 24
    iget-object v0, p0, Lorg/libtorrent4j/alerts/ScrapeReplyAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/scrape_reply_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/scrape_reply_alert;->getIncomplete()I

    move-result v0

    return v0
.end method
