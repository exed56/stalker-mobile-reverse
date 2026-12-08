.class public final synthetic Lru/stalker/cs/ShopPage$7$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/TopupWeb$Reply;

.field public final synthetic f$1:Lru/stalker/cs/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/TopupWeb$Reply;Lru/stalker/cs/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/ShopPage$7$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cs/TopupWeb$Reply;

    iput-object p2, p0, Lru/stalker/cs/ShopPage$7$$ExternalSyntheticLambda1;->f$1:Lru/stalker/cs/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/ShopPage$7$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cs/TopupWeb$Reply;

    iget-object v1, p0, Lru/stalker/cs/ShopPage$7$$ExternalSyntheticLambda1;->f$1:Lru/stalker/cs/ShopApi$Reply;

    invoke-static {v0, v1}, Lru/stalker/cs/ShopPage$7;->lambda$get$0(Lru/stalker/cs/TopupWeb$Reply;Lru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
