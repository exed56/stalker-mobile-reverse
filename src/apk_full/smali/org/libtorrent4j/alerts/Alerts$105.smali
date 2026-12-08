.class Lorg/libtorrent4j/alerts/Alerts$105;
.super Ljava/lang/Object;
.source "Alerts.java"

# interfaces
.implements Lorg/libtorrent4j/alerts/Alerts$CastLambda;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/libtorrent4j/alerts/Alerts;->buildTable()[Lorg/libtorrent4j/alerts/Alerts$CastLambda;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 659
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cast(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/alerts/Alert;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/libtorrent4j/swig/alert;",
            ")",
            "Lorg/libtorrent4j/alerts/Alert<",
            "*>;"
        }
    .end annotation

    .line 662
    new-instance v0, Lorg/libtorrent4j/alerts/TrackerListAlert;

    invoke-static {p1}, Lorg/libtorrent4j/swig/alert;->cast_to_tracker_list_alert(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/swig/tracker_list_alert;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/libtorrent4j/alerts/TrackerListAlert;-><init>(Lorg/libtorrent4j/swig/tracker_list_alert;)V

    return-object v0
.end method
