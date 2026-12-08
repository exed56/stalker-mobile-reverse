.class public final synthetic Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SavesActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lru/stalker/cs/SavesActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SavesActivity;ZLru/stalker/cs/SavesActivity$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda17;->f$0:Lru/stalker/cs/SavesActivity;

    iput-boolean p2, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda17;->f$1:Z

    iput-object p3, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda17;->f$2:Lru/stalker/cs/SavesActivity$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda17;->f$0:Lru/stalker/cs/SavesActivity;

    iget-boolean v1, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda17;->f$1:Z

    iget-object v2, p0, Lru/stalker/cs/SavesActivity$$ExternalSyntheticLambda17;->f$2:Lru/stalker/cs/SavesActivity$Item;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cs/SavesActivity;->lambda$askDelete$19$ru-stalker-cs-SavesActivity(ZLru/stalker/cs/SavesActivity$Item;)V

    return-void
.end method
