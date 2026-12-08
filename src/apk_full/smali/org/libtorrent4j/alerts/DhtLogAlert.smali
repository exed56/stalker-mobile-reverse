.class public final Lorg/libtorrent4j/alerts/DhtLogAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "DhtLogAlert.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/libtorrent4j/alerts/DhtLogAlert$DhtModule;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/dht_log_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/dht_log_alert;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public logMessage()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtLogAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_log_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_log_alert;->log_message()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public module()Lorg/libtorrent4j/alerts/DhtLogAlert$DhtModule;
    .locals 1

    .line 30
    iget-object v0, p0, Lorg/libtorrent4j/alerts/DhtLogAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/dht_log_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_log_alert;->getModule()Lorg/libtorrent4j/swig/dht_log_alert$dht_module_t;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/dht_log_alert$dht_module_t;->swigValue()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/alerts/DhtLogAlert$DhtModule;->fromSwig(I)Lorg/libtorrent4j/alerts/DhtLogAlert$DhtModule;

    move-result-object v0

    return-object v0
.end method
