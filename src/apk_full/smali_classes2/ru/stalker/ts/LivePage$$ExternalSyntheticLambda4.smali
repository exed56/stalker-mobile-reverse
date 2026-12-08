.class public final synthetic Lru/stalker/ts/LivePage$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/LivePage;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/LivePage;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda4;->f$0:Lru/stalker/ts/LivePage;

    iput p2, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda4;->f$1:I

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda4;->f$0:Lru/stalker/ts/LivePage;

    iget v1, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda4;->f$1:I

    invoke-virtual {v0, v1, p1}, Lru/stalker/ts/LivePage;->lambda$savePrice$61$ru-stalker-ts-LivePage(ILru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
