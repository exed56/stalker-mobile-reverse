.class public final synthetic Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/MpLobby$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/MpLobby;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/MpLobby;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda21;->f$0:Lru/stalker/soc/MpLobby;

    iput p2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda21;->f$1:I

    iput-object p3, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda21;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/soc/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda21;->f$0:Lru/stalker/soc/MpLobby;

    iget v1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda21;->f$1:I

    iget-object v2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda21;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/soc/MpLobby;->lambda$createAndQueue$60$ru-stalker-soc-MpLobby(ILjava/lang/String;Ljava/lang/String;Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
