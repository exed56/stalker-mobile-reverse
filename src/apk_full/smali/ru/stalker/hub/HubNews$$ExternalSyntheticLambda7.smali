.class public final synthetic Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/os/Handler;

.field public final synthetic f$3:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/util/List;Landroid/os/Handler;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    iput-object p3, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;->f$2:Landroid/os/Handler;

    iput-object p4, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;->f$3:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    iget-object v2, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;->f$2:Landroid/os/Handler;

    iget-object v3, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;->f$3:Ljava/util/function/Consumer;

    invoke-static {v0, v1, v2, v3}, Lru/stalker/hub/HubNews;->lambda$fetchAsync$2(Landroid/content/Context;Ljava/util/List;Landroid/os/Handler;Ljava/util/function/Consumer;)V

    return-void
.end method
