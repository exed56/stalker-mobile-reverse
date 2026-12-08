.class public final synthetic Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/MpLobby;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/MpLobby;ILorg/json/JSONObject;Ljava/util/Set;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda47;->f$0:Lru/stalker/soc/MpLobby;

    iput p2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda47;->f$1:I

    iput-object p3, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda47;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda47;->f$3:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda47;->f$0:Lru/stalker/soc/MpLobby;

    iget v1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda47;->f$1:I

    iget-object v2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda47;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda47;->f$3:Ljava/util/Set;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/soc/MpLobby;->lambda$findStep$54$ru-stalker-soc-MpLobby(ILorg/json/JSONObject;Ljava/util/Set;)V

    return-void
.end method
