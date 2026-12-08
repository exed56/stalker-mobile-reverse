.class public final synthetic Lru/stalker/cs/LivePage$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LivePage;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:Lru/stalker/cs/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LivePage;Ljava/lang/Runnable;Lru/stalker/cs/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda42;->f$0:Lru/stalker/cs/LivePage;

    iput-object p2, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda42;->f$1:Ljava/lang/Runnable;

    iput-object p3, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda42;->f$2:Lru/stalker/cs/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda42;->f$0:Lru/stalker/cs/LivePage;

    iget-object v1, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda42;->f$1:Ljava/lang/Runnable;

    iget-object v2, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda42;->f$2:Lru/stalker/cs/ShopApi$Reply;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cs/LivePage;->lambda$loadRatings$113$ru-stalker-cs-LivePage(Ljava/lang/Runnable;Lru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
