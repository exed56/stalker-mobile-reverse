.class public interface abstract Lru/stalker/hub/TorrentDownload$Listener;
.super Ljava/lang/Object;
.source "TorrentDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/TorrentDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onProgress(Lru/stalker/hub/TorrentDownload$Progress;)V
.end method

.method public abstract onStatus(Ljava/lang/String;)V
.end method
