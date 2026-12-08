.class public final synthetic Lru/stalker/ts/SavesActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SavesActivity;

.field public final synthetic f$1:Lru/stalker/ts/CloudSaves$Cloud;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SavesActivity;Lru/stalker/ts/CloudSaves$Cloud;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SavesActivity$$ExternalSyntheticLambda17;->f$0:Lru/stalker/ts/SavesActivity;

    iput-object p2, p0, Lru/stalker/ts/SavesActivity$$ExternalSyntheticLambda17;->f$1:Lru/stalker/ts/CloudSaves$Cloud;

    iput-object p3, p0, Lru/stalker/ts/SavesActivity$$ExternalSyntheticLambda17;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SavesActivity$$ExternalSyntheticLambda17;->f$0:Lru/stalker/ts/SavesActivity;

    iget-object v1, p0, Lru/stalker/ts/SavesActivity$$ExternalSyntheticLambda17;->f$1:Lru/stalker/ts/CloudSaves$Cloud;

    iget-object v2, p0, Lru/stalker/ts/SavesActivity$$ExternalSyntheticLambda17;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ts/SavesActivity;->lambda$reload$6$ru-stalker-ts-SavesActivity(Lru/stalker/ts/CloudSaves$Cloud;Ljava/util/List;)V

    return-void
.end method
