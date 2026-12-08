.class public final synthetic Lru/stalker/soc/WarPage$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/WarPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/WarPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda3;->f$0:Lru/stalker/soc/WarPage;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/soc/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda3;->f$0:Lru/stalker/soc/WarPage;

    invoke-virtual {v0, p1}, Lru/stalker/soc/WarPage;->lambda$reloadBattles$3$ru-stalker-soc-WarPage(Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
