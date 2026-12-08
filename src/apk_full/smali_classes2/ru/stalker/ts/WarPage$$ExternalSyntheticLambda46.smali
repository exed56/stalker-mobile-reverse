.class public final synthetic Lru/stalker/ts/WarPage$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/WarPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/WarPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda46;->f$0:Lru/stalker/ts/WarPage;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda46;->f$0:Lru/stalker/ts/WarPage;

    invoke-virtual {v0, p1}, Lru/stalker/ts/WarPage;->lambda$reloadBattles$3$ru-stalker-ts-WarPage(Lru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
