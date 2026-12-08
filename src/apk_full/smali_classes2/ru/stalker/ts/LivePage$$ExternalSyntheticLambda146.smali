.class public final synthetic Lru/stalker/ts/LivePage$$ExternalSyntheticLambda146;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/LivePage;

.field public final synthetic f$1:Lru/stalker/ts/ShopApi$Reply;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/LivePage;Lru/stalker/ts/ShopApi$Reply;ILjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda146;->f$0:Lru/stalker/ts/LivePage;

    iput-object p2, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda146;->f$1:Lru/stalker/ts/ShopApi$Reply;

    iput p3, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda146;->f$2:I

    iput-object p4, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda146;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda146;->f$0:Lru/stalker/ts/LivePage;

    iget-object v1, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda146;->f$1:Lru/stalker/ts/ShopApi$Reply;

    iget v2, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda146;->f$2:I

    iget-object v3, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda146;->f$3:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/ts/LivePage;->lambda$load$2$ru-stalker-ts-LivePage(Lru/stalker/ts/ShopApi$Reply;ILjava/lang/Runnable;)V

    return-void
.end method
