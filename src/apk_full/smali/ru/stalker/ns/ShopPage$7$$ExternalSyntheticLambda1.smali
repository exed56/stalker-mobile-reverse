.class public final synthetic Lru/stalker/ns/ShopPage$7$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/TopupWeb$Reply;

.field public final synthetic f$1:Lru/stalker/ns/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/TopupWeb$Reply;Lru/stalker/ns/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/ShopPage$7$$ExternalSyntheticLambda1;->f$0:Lru/stalker/ns/TopupWeb$Reply;

    iput-object p2, p0, Lru/stalker/ns/ShopPage$7$$ExternalSyntheticLambda1;->f$1:Lru/stalker/ns/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/ShopPage$7$$ExternalSyntheticLambda1;->f$0:Lru/stalker/ns/TopupWeb$Reply;

    iget-object v1, p0, Lru/stalker/ns/ShopPage$7$$ExternalSyntheticLambda1;->f$1:Lru/stalker/ns/ShopApi$Reply;

    invoke-static {v0, v1}, Lru/stalker/ns/ShopPage$7;->lambda$get$0(Lru/stalker/ns/TopupWeb$Reply;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
