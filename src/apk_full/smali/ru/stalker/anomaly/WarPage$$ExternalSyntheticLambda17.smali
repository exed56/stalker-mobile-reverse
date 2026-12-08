.class public final synthetic Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/WarPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/WarPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda17;->f$0:Lru/stalker/anomaly/WarPage;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda17;->f$0:Lru/stalker/anomaly/WarPage;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/WarPage;->lambda$reloadBattles$3$ru-stalker-anomaly-WarPage(Lru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
