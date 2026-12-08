.class public final synthetic Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/MpLobby$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/MpLobby;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/MpLobby;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda28;->f$0:Lru/stalker/cs/MpLobby;

    iput p2, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda28;->f$1:I

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda28;->f$0:Lru/stalker/cs/MpLobby;

    iget v1, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda28;->f$1:I

    invoke-virtual {v0, v1, p1}, Lru/stalker/cs/MpLobby;->lambda$joinAndStart$57$ru-stalker-cs-MpLobby(ILru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
