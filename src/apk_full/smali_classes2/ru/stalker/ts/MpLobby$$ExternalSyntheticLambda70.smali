.class public final synthetic Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda70;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/MpLobby$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/MpLobby;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/MpLobby;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda70;->f$0:Lru/stalker/ts/MpLobby;

    iput p2, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda70;->f$1:I

    iput-object p3, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda70;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda70;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda70;->f$0:Lru/stalker/ts/MpLobby;

    iget v1, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda70;->f$1:I

    iget-object v2, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda70;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda70;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/ts/MpLobby;->lambda$createAndQueue$60$ru-stalker-ts-MpLobby(ILjava/lang/String;Ljava/lang/String;Lru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
