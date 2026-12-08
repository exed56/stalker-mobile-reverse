.class public final synthetic Lru/stalker/soc/InvOverlay$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/InvOverlay;

.field public final synthetic f$1:Lru/stalker/soc/InvOverlay$Tile;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/InvOverlay;Lru/stalker/soc/InvOverlay$Tile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/InvOverlay$$ExternalSyntheticLambda8;->f$0:Lru/stalker/soc/InvOverlay;

    iput-object p2, p0, Lru/stalker/soc/InvOverlay$$ExternalSyntheticLambda8;->f$1:Lru/stalker/soc/InvOverlay$Tile;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/InvOverlay$$ExternalSyntheticLambda8;->f$0:Lru/stalker/soc/InvOverlay;

    iget-object v1, p0, Lru/stalker/soc/InvOverlay$$ExternalSyntheticLambda8;->f$1:Lru/stalker/soc/InvOverlay$Tile;

    invoke-virtual {v0, v1}, Lru/stalker/soc/InvOverlay;->lambda$showDetail$5$ru-stalker-soc-InvOverlay(Lru/stalker/soc/InvOverlay$Tile;)V

    return-void
.end method
