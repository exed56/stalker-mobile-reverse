.class public final synthetic Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/CloudSaves$Slot;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda14;->f$0:Lru/stalker/cop/CloudSaves$Slot;

    iput-object p2, p0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda14;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda14;->f$0:Lru/stalker/cop/CloudSaves$Slot;

    iget-object v1, p0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda14;->f$1:Ljava/util/List;

    invoke-static {v0, v1}, Lru/stalker/cop/CloudSaves;->lambda$restore$7(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V

    return-void
.end method
