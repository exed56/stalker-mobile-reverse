.class public final synthetic Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LivePage;

.field public final synthetic f$1:Lru/stalker/ns/ShopApi$Reply;

.field public final synthetic f$2:Lru/stalker/ns/ShopApi$Reply;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LivePage;Lru/stalker/ns/ShopApi$Reply;Lru/stalker/ns/ShopApi$Reply;ILjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$0:Lru/stalker/ns/LivePage;

    iput-object p2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$1:Lru/stalker/ns/ShopApi$Reply;

    iput-object p3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$2:Lru/stalker/ns/ShopApi$Reply;

    iput p4, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$4:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$0:Lru/stalker/ns/LivePage;

    iget-object v1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$1:Lru/stalker/ns/ShopApi$Reply;

    iget-object v2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$2:Lru/stalker/ns/ShopApi$Reply;

    iget v3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda0;->f$4:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/ns/LivePage;->lambda$fetchLoot$97$ru-stalker-ns-LivePage(Lru/stalker/ns/ShopApi$Reply;Lru/stalker/ns/ShopApi$Reply;ILjava/lang/Runnable;)V

    return-void
.end method
