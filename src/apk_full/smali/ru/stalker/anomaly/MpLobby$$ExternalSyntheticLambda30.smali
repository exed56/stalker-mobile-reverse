.class public final synthetic Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/MpLobby;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/MpLobby;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda30;->f$0:Lru/stalker/anomaly/MpLobby;

    iput-wide p2, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda30;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda30;->f$0:Lru/stalker/anomaly/MpLobby;

    iget-wide v1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda30;->f$1:J

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/MpLobby;->lambda$measurePing$3$ru-stalker-anomaly-MpLobby(J)V

    return-void
.end method
