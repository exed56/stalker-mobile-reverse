.class public final synthetic Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/GameActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/GameActivity;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda14;->f$0:Lru/stalker/cop/GameActivity;

    iput-object p2, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda14;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda14;->f$0:Lru/stalker/cop/GameActivity;

    iget-object v1, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda14;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/GameActivity;->lambda$ack$27$ru-stalker-cop-GameActivity(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method
