.class public final synthetic Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/MpLobby$Done;

.field public final synthetic f$1:Lru/stalker/ns/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/MpLobby$Done;Lru/stalker/ns/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda41;->f$0:Lru/stalker/ns/MpLobby$Done;

    iput-object p2, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda41;->f$1:Lru/stalker/ns/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda41;->f$0:Lru/stalker/ns/MpLobby$Done;

    iget-object v1, p0, Lru/stalker/ns/MpLobby$$ExternalSyntheticLambda41;->f$1:Lru/stalker/ns/ShopApi$Reply;

    invoke-static {v0, v1}, Lru/stalker/ns/MpLobby;->lambda$post$70(Lru/stalker/ns/MpLobby$Done;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
