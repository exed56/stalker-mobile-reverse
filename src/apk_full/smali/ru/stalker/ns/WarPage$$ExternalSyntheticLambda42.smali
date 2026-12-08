.class public final synthetic Lru/stalker/ns/WarPage$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/WarPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/WarPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda42;->f$0:Lru/stalker/ns/WarPage;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda42;->f$0:Lru/stalker/ns/WarPage;

    invoke-virtual {v0, p1}, Lru/stalker/ns/WarPage;->lambda$reloadBattles$3$ru-stalker-ns-WarPage(Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
