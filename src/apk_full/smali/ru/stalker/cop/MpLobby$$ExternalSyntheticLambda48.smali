.class public final synthetic Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/MpLobby;

.field public final synthetic f$1:Lru/stalker/cop/ShopApi$Reply;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/Runnable;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/MpLobby;Lru/stalker/cop/ShopApi$Reply;ILjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$0:Lru/stalker/cop/MpLobby;

    iput-object p2, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$1:Lru/stalker/cop/ShopApi$Reply;

    iput p3, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$2:I

    iput-object p4, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$4:Ljava/lang/Runnable;

    iput-object p6, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$6:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$0:Lru/stalker/cop/MpLobby;

    iget-object v1, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$1:Lru/stalker/cop/ShopApi$Reply;

    iget v2, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$2:I

    iget-object v3, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$4:Ljava/lang/Runnable;

    iget-object v5, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;->f$6:Ljava/lang/Runnable;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/cop/MpLobby;->lambda$buySkin$38$ru-stalker-cop-MpLobby(Lru/stalker/cop/ShopApi$Reply;ILjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
