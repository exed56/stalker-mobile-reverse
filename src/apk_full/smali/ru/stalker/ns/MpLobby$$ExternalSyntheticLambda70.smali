.class public final synthetic Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda70;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/MpLobby;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lru/stalker/ns/MpLobby$Done;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/MpLobby;Lorg/json/JSONObject;Lru/stalker/ns/MpLobby$Done;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda70;->f$0:Lru/stalker/ns/MpLobby;

    iput-object p2, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda70;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda70;->f$2:Lru/stalker/ns/MpLobby$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda70;->f$0:Lru/stalker/ns/MpLobby;

    iget-object v1, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda70;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda70;->f$2:Lru/stalker/ns/MpLobby$Done;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/MpLobby;->lambda$post$71$ru-stalker-ns-MpLobby(Lorg/json/JSONObject;Lru/stalker/ns/MpLobby$Done;)V

    return-void
.end method
