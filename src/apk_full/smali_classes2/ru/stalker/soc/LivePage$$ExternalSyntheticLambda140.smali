.class public final synthetic Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LivePage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I

.field public final synthetic f$3:Lru/stalker/soc/LivePage$Done;

.field public final synthetic f$4:Lru/stalker/soc/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LivePage;ZILru/stalker/soc/LivePage$Done;Lru/stalker/soc/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$0:Lru/stalker/soc/LivePage;

    iput-boolean p2, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$1:Z

    iput p3, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$2:I

    iput-object p4, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$3:Lru/stalker/soc/LivePage$Done;

    iput-object p5, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$4:Lru/stalker/soc/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$0:Lru/stalker/soc/LivePage;

    iget-boolean v1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$1:Z

    iget v2, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$2:I

    iget-object v3, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$3:Lru/stalker/soc/LivePage$Done;

    iget-object v4, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda140;->f$4:Lru/stalker/soc/ShopApi$Reply;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/soc/LivePage;->lambda$call$0$ru-stalker-soc-LivePage(ZILru/stalker/soc/LivePage$Done;Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
