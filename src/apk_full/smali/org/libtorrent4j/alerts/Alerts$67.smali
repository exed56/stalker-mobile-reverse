.class Lorg/libtorrent4j/alerts/Alerts$67;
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

    .line 431
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cast(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/alerts/Alert;
    .locals 1

    .line 434
    new-instance v0, Lorg/libtorrent4j/alerts/IncomingConnectionAlert;

    invoke-static {p1}, Lorg/libtorrent4j/swig/alert;->cast_to_incoming_connection_alert(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/swig/incoming_connection_alert;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/libtorrent4j/alerts/IncomingConnectionAlert;-><init>(Lorg/libtorrent4j/swig/incoming_connection_alert;)V

    return-object v0
.end method
