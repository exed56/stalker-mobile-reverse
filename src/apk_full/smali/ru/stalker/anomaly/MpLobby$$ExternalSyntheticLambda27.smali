.class public final synthetic Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/MpLobby;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/MpLobby;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda27;->f$0:Lru/stalker/anomaly/MpLobby;

    iput-object p2, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda27;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda27;->f$0:Lru/stalker/anomaly/MpLobby;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda27;->f$1:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/MpLobby;->lambda$savePortrait$17$ru-stalker-anomaly-MpLobby(Lorg/json/JSONObject;)V

    return-void
.end method
