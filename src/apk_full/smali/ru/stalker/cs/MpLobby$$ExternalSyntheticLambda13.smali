.class public final synthetic Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/MpLobby$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/MpLobby;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/MpLobby;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;->f$0:Lru/stalker/cs/MpLobby;

    iput p2, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;->f$1:I

    iput-object p3, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;->f$0:Lru/stalker/cs/MpLobby;

    iget v1, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;->f$1:I

    iget-object v2, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/cs/MpLobby;->lambda$createAndQueue$60$ru-stalker-cs-MpLobby(ILjava/lang/String;Ljava/lang/String;Lru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
