.class public final Lorg/libtorrent4j/alerts/LogAlert;
.super Lorg/libtorrent4j/alerts/AbstractAlert;
.source "LogAlert.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/alerts/AbstractAlert<",
        "Lorg/libtorrent4j/swig/log_alert;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/log_alert;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lorg/libtorrent4j/alerts/AbstractAlert;-><init>(Lorg/libtorrent4j/swig/alert;)V

    return-void
.end method


# virtual methods
.method public logMessage()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lorg/libtorrent4j/alerts/LogAlert;->alert:Lorg/libtorrent4j/swig/alert;

    check-cast v0, Lorg/libtorrent4j/swig/log_alert;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/log_alert;->log_message()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
