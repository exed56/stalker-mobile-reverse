.class public final synthetic Lru/stalker/ns/LivePage$$ExternalSyntheticLambda126;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LivePage;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LivePage;[ZII)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda126;->f$0:Lru/stalker/ns/LivePage;

    iput-object p2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda126;->f$1:[Z

    iput p3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda126;->f$2:I

    iput p4, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda126;->f$3:I

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda126;->f$0:Lru/stalker/ns/LivePage;

    iget-object v1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda126;->f$1:[Z

    iget v2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda126;->f$2:I

    iget v3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda126;->f$3:I

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/ns/LivePage;->lambda$rateDialog$66$ru-stalker-ns-LivePage([ZIILru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
