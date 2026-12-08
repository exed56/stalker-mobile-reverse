.class public final synthetic Lru/stalker/ns/InvOverlay$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/InvOverlay;

.field public final synthetic f$1:Lru/stalker/ns/InvOverlay$Tile;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/InvOverlay;Lru/stalker/ns/InvOverlay$Tile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/InvOverlay$$ExternalSyntheticLambda14;->f$0:Lru/stalker/ns/InvOverlay;

    iput-object p2, p0, Lru/stalker/ns/InvOverlay$$ExternalSyntheticLambda14;->f$1:Lru/stalker/ns/InvOverlay$Tile;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/InvOverlay$$ExternalSyntheticLambda14;->f$0:Lru/stalker/ns/InvOverlay;

    iget-object v1, p0, Lru/stalker/ns/InvOverlay$$ExternalSyntheticLambda14;->f$1:Lru/stalker/ns/InvOverlay$Tile;

    invoke-virtual {v0, v1}, Lru/stalker/ns/InvOverlay;->lambda$showDetail$5$ru-stalker-ns-InvOverlay(Lru/stalker/ns/InvOverlay$Tile;)V

    return-void
.end method
