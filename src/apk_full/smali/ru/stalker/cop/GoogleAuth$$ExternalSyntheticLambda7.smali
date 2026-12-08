.class public final synthetic Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ShopApi$Reply;

.field public final synthetic f$1:Lru/stalker/cop/GoogleAuth$Done;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ShopApi$Reply;Lru/stalker/cop/GoogleAuth$Done;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda7;->f$0:Lru/stalker/cop/ShopApi$Reply;

    iput-object p2, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda7;->f$1:Lru/stalker/cop/GoogleAuth$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda7;->f$0:Lru/stalker/cop/ShopApi$Reply;

    iget-object v1, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda7;->f$1:Lru/stalker/cop/GoogleAuth$Done;

    invoke-static {v0, v1}, Lru/stalker/cop/GoogleAuth;->lambda$sendToken$5(Lru/stalker/cop/ShopApi$Reply;Lru/stalker/cop/GoogleAuth$Done;)V

    return-void
.end method
