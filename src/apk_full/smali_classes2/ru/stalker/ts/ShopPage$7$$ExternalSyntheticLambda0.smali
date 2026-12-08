.class public final synthetic Lru/stalker/ts/ShopPage$7$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/TopupWeb$Reply;

.field public final synthetic f$1:Lru/stalker/ts/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/TopupWeb$Reply;Lru/stalker/ts/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/ShopPage$7$$ExternalSyntheticLambda0;->f$0:Lru/stalker/ts/TopupWeb$Reply;

    iput-object p2, p0, Lru/stalker/ts/ShopPage$7$$ExternalSyntheticLambda0;->f$1:Lru/stalker/ts/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/ShopPage$7$$ExternalSyntheticLambda0;->f$0:Lru/stalker/ts/TopupWeb$Reply;

    iget-object v1, p0, Lru/stalker/ts/ShopPage$7$$ExternalSyntheticLambda0;->f$1:Lru/stalker/ts/ShopApi$Reply;

    invoke-static {v0, v1}, Lru/stalker/ts/ShopPage$7;->lambda$get$0(Lru/stalker/ts/TopupWeb$Reply;Lru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
