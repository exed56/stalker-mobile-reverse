.class public final synthetic Lru/stalker/cop/WarPage$$ExternalSyntheticLambda93;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/WarPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/WarPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda93;->f$0:Lru/stalker/cop/WarPage;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda93;->f$0:Lru/stalker/cop/WarPage;

    invoke-virtual {v0, p1}, Lru/stalker/cop/WarPage;->lambda$reloadBattles$3$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
