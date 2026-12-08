.class public final synthetic Lru/stalker/cs/LivePage$$ExternalSyntheticLambda85;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LivePage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LivePage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda85;->f$0:Lru/stalker/cs/LivePage;

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda85;->f$0:Lru/stalker/cs/LivePage;

    invoke-virtual {v0, p1}, Lru/stalker/cs/LivePage;->lambda$putKit$70$ru-stalker-cs-LivePage(Lru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
