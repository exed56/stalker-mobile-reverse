.class public final synthetic Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/hub/NsGithub;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/hub/NsGithub;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda1;->f$0:Lru/stalker/hub/NsGithub;

    iput-object p2, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda1;->f$0:Lru/stalker/hub/NsGithub;

    iget-object v1, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v2, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lru/stalker/hub/NsGithub;->lambda$run0$1$ru-stalker-hub-NsGithub(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;)V

    return-void
.end method
