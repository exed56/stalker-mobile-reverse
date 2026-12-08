.class public final synthetic Lru/stalker/cs/LivePage$$ExternalSyntheticLambda113;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LivePage;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LivePage;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda113;->f$0:Lru/stalker/cs/LivePage;

    iput-object p2, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda113;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda113;->f$0:Lru/stalker/cs/LivePage;

    iget-object v1, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda113;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lru/stalker/cs/LivePage;->lambda$lootAct$108$ru-stalker-cs-LivePage(Ljava/lang/String;Lru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
