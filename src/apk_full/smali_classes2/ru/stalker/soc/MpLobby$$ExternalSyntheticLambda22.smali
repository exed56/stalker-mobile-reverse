.class public final synthetic Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/MpLobby;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Lru/stalker/soc/MpLobby$SkinCard;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/MpLobby;Ljava/util/List;Lru/stalker/soc/MpLobby$SkinCard;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda22;->f$0:Lru/stalker/soc/MpLobby;

    iput-object p2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda22;->f$1:Ljava/util/List;

    iput-object p3, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda22;->f$2:Lru/stalker/soc/MpLobby$SkinCard;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda22;->f$0:Lru/stalker/soc/MpLobby;

    iget-object v1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda22;->f$1:Ljava/util/List;

    iget-object v2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda22;->f$2:Lru/stalker/soc/MpLobby$SkinCard;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/soc/MpLobby;->lambda$addSkinRows$32$ru-stalker-soc-MpLobby(Ljava/util/List;Lru/stalker/soc/MpLobby$SkinCard;Landroid/view/View;)V

    return-void
.end method
