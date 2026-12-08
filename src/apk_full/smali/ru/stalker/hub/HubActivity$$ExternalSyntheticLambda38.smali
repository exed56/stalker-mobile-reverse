.class public final synthetic Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/hub/HubActivity;

.field public final synthetic f$1:Lru/stalker/hub/HubNews$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/hub/HubActivity;Lru/stalker/hub/HubNews$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda38;->f$0:Lru/stalker/hub/HubActivity;

    iput-object p2, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda38;->f$1:Lru/stalker/hub/HubNews$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda38;->f$0:Lru/stalker/hub/HubActivity;

    iget-object v1, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda38;->f$1:Lru/stalker/hub/HubNews$Item;

    invoke-virtual {v0, v1}, Lru/stalker/hub/HubActivity;->lambda$openNewsExtra$10$ru-stalker-hub-HubActivity(Lru/stalker/hub/HubNews$Item;)V

    return-void
.end method
