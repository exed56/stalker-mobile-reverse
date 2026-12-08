.class public final synthetic Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/MpLobby;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/MpLobby;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda25;->f$0:Lru/stalker/anomaly/MpLobby;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda25;->f$0:Lru/stalker/anomaly/MpLobby;

    invoke-virtual {v0}, Lru/stalker/anomaly/MpLobby;->lambda$measurePing$4$ru-stalker-anomaly-MpLobby()V

    return-void
.end method
