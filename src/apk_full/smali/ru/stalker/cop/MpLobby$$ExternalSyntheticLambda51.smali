.class public final synthetic Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda51;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/MpLobby;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Lru/stalker/cop/MpLobby$SkinCard;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/MpLobby;Ljava/util/List;Lru/stalker/cop/MpLobby$SkinCard;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda51;->f$0:Lru/stalker/cop/MpLobby;

    iput-object p2, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda51;->f$1:Ljava/util/List;

    iput-object p3, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda51;->f$2:Lru/stalker/cop/MpLobby$SkinCard;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda51;->f$0:Lru/stalker/cop/MpLobby;

    iget-object v1, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda51;->f$1:Ljava/util/List;

    iget-object v2, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda51;->f$2:Lru/stalker/cop/MpLobby$SkinCard;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/cop/MpLobby;->lambda$addSkinRows$32$ru-stalker-cop-MpLobby(Ljava/util/List;Lru/stalker/cop/MpLobby$SkinCard;Landroid/view/View;)V

    return-void
.end method
