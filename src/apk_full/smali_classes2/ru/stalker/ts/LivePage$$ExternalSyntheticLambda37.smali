.class public final synthetic Lru/stalker/ts/LivePage$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/LivePage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/LivePage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda37;->f$0:Lru/stalker/ts/LivePage;

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda37;->f$0:Lru/stalker/ts/LivePage;

    invoke-virtual {v0, p1}, Lru/stalker/ts/LivePage;->lambda$putKit$70$ru-stalker-ts-LivePage(Lru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
