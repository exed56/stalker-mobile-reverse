.class public final synthetic Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/MpLobby;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/MpLobby;ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/MpLobby;

    iput p2, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$1:I

    iput-object p3, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$3:Ljava/lang/String;

    iput-boolean p5, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/MpLobby;

    iget v1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$1:I

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$3:Ljava/lang/String;

    iget-boolean v4, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/MpLobby;->lambda$createAndStart$33$ru-stalker-anomaly-MpLobby(ILjava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
