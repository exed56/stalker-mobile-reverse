.class public final Lorg/libtorrent4j/alerts/ExternalIpAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "ExternalIpAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/external_ip_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/external_ip_alert;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public externalAddress()Lorg/libtorrent4j/Address;
    .locals 2

    .line 27
    new-instance v0, Lorg/libtorrent4j/Address;

    iget-object v1, p0, Lorg/libtorrent4j/alerts/ExternalIpAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v1, Lorg/libtorrent4j/swig/external_ip_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/external_ip_alert;->get_external_address()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    return-object v0
.end method
