.class public final synthetic Lru/stalker/cs/GoogleAuth$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/ShopApi$Reply;

.field public final synthetic f$1:Lru/stalker/cs/GoogleAuth$Done;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/ShopApi$Reply;Lru/stalker/cs/GoogleAuth$Done;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/GoogleAuth$$ExternalSyntheticLambda3;->f$0:Lru/stalker/cs/ShopApi$Reply;

    iput-object p2, p0, Lru/stalker/cs/GoogleAuth$$ExternalSyntheticLambda3;->f$1:Lru/stalker/cs/GoogleAuth$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/GoogleAuth$$ExternalSyntheticLambda3;->f$0:Lru/stalker/cs/ShopApi$Reply;

    iget-object v1, p0, Lru/stalker/cs/GoogleAuth$$ExternalSyntheticLambda3;->f$1:Lru/stalker/cs/GoogleAuth$Done;

    invoke-static {v0, v1}, Lru/stalker/cs/GoogleAuth;->lambda$sendToken$5(Lru/stalker/cs/ShopApi$Reply;Lru/stalker/cs/GoogleAuth$Done;)V

    return-void
.end method
