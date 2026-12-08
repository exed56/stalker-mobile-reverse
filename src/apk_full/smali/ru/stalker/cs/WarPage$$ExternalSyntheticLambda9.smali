.class public final synthetic Lru/stalker/cs/WarPage$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/WarPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/WarPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda9;->f$0:Lru/stalker/cs/WarPage;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda9;->f$0:Lru/stalker/cs/WarPage;

    invoke-virtual {v0, p1}, Lru/stalker/cs/WarPage;->lambda$reloadBattles$3$ru-stalker-cs-WarPage(Lru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
