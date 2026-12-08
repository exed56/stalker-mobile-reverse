.class public final synthetic Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LivePage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I

.field public final synthetic f$3:Lru/stalker/ns/LivePage$Done;

.field public final synthetic f$4:Lru/stalker/ns/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LivePage;ZILru/stalker/ns/LivePage$Done;Lru/stalker/ns/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$0:Lru/stalker/ns/LivePage;

    iput-boolean p2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$1:Z

    iput p3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$2:I

    iput-object p4, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$3:Lru/stalker/ns/LivePage$Done;

    iput-object p5, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$4:Lru/stalker/ns/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$0:Lru/stalker/ns/LivePage;

    iget-boolean v1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$1:Z

    iget v2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$2:I

    iget-object v3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$3:Lru/stalker/ns/LivePage$Done;

    iget-object v4, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda58;->f$4:Lru/stalker/ns/ShopApi$Reply;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/ns/LivePage;->lambda$call$0$ru-stalker-ns-LivePage(ZILru/stalker/ns/LivePage$Done;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
