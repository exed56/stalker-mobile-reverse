.class public final synthetic Lru/stalker/ns/LivePage$$ExternalSyntheticLambda122;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LivePage;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LivePage;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda122;->f$0:Lru/stalker/ns/LivePage;

    iput p2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda122;->f$1:I

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda122;->f$0:Lru/stalker/ns/LivePage;

    iget v1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda122;->f$1:I

    invoke-virtual {v0, v1, p1}, Lru/stalker/ns/LivePage;->lambda$savePrice$61$ru-stalker-ns-LivePage(ILru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
