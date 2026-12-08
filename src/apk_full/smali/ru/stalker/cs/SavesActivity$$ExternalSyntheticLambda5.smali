.class public final synthetic Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SavesActivity;

.field public final synthetic f$1:Lru/stalker/cs/CloudSaves$Cloud;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SavesActivity;Lru/stalker/cs/CloudSaves$Cloud;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cs/SavesActivity;

    iput-object p2, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda5;->f$1:Lru/stalker/cs/CloudSaves$Cloud;

    iput-object p3, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda5;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cs/SavesActivity;

    iget-object v1, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda5;->f$1:Lru/stalker/cs/CloudSaves$Cloud;

    iget-object v2, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda5;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cs/SavesActivity;->lambda$reload$6$ru-stalker-cs-SavesActivity(Lru/stalker/cs/CloudSaves$Cloud;Ljava/util/List;)V

    return-void
.end method
