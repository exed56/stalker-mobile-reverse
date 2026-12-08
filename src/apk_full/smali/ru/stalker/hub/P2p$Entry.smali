.class final Lru/stalker/hub/P2p$Entry;
.super Ljava/lang/Object;
.source "P2p.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/P2p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final addedAt:J

.field downloading:Z

.field final save:Ljava/io/File;

.field seedOnly:Z

.field final share:Lru/stalker/hub/P2p$Share;

.field final stateDir:Ljava/io/File;

.field th:Lorg/libtorrent4j/TorrentHandle;


# direct methods
.method constructor <init>(Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/io/File;)V
    .locals 2

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 274
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/hub/P2p$Entry;->addedAt:J

    .line 275
    iput-object p1, p0, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iput-object p2, p0, Lru/stalker/hub/P2p$Entry;->save:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/hub/P2p$Entry;->stateDir:Ljava/io/File;

    return-void
.end method
