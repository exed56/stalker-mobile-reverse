.class public final synthetic Lru/stalker/cop/LivePage$$ExternalSyntheticLambda95;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LivePage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LivePage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda95;->f$0:Lru/stalker/cop/LivePage;

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda95;->f$0:Lru/stalker/cop/LivePage;

    invoke-virtual {v0, p1}, Lru/stalker/cop/LivePage;->lambda$putKit$70$ru-stalker-cop-LivePage(Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
