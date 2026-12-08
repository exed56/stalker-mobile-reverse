.class public final synthetic Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SavesActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lru/stalker/soc/SavesActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SavesActivity;ZLru/stalker/soc/SavesActivity$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda16;->f$0:Lru/stalker/soc/SavesActivity;

    iput-boolean p2, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda16;->f$1:Z

    iput-object p3, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda16;->f$2:Lru/stalker/soc/SavesActivity$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda16;->f$0:Lru/stalker/soc/SavesActivity;

    iget-boolean v1, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda16;->f$1:Z

    iget-object v2, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda16;->f$2:Lru/stalker/soc/SavesActivity$Item;

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/SavesActivity;->lambda$askDelete$19$ru-stalker-soc-SavesActivity(ZLru/stalker/soc/SavesActivity$Item;)V

    return-void
.end method
