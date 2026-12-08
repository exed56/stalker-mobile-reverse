.class public final synthetic Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/MpLobby;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:J

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;Lorg/json/JSONObject;JI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$0:Lru/stalker/cs/MpLobby;

    iput-object p2, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$2:Lorg/json/JSONObject;

    iput-wide p4, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$3:J

    iput p6, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$0:Lru/stalker/cs/MpLobby;

    iget-object v1, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$2:Lorg/json/JSONObject;

    iget-wide v3, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$3:J

    iget v5, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;->f$4:I

    invoke-virtual/range {v0 .. v5}, Lru/stalker/cs/MpLobby;->lambda$refresh$4$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;Lorg/json/JSONObject;JI)V

    return-void
.end method
