.class public final synthetic Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/MpLobby;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lru/stalker/soc/MpLobby$Done;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/MpLobby;Lorg/json/JSONObject;Lru/stalker/soc/MpLobby$Done;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda46;->f$0:Lru/stalker/soc/MpLobby;

    iput-object p2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda46;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda46;->f$2:Lru/stalker/soc/MpLobby$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda46;->f$0:Lru/stalker/soc/MpLobby;

    iget-object v1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda46;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda46;->f$2:Lru/stalker/soc/MpLobby$Done;

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/MpLobby;->lambda$post$71$ru-stalker-soc-MpLobby(Lorg/json/JSONObject;Lru/stalker/soc/MpLobby$Done;)V

    return-void
.end method
