.class public final synthetic Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SavesActivity;

.field public final synthetic f$1:Lru/stalker/soc/SavesActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SavesActivity;Lru/stalker/soc/SavesActivity$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda15;->f$0:Lru/stalker/soc/SavesActivity;

    iput-object p2, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda15;->f$1:Lru/stalker/soc/SavesActivity$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda15;->f$0:Lru/stalker/soc/SavesActivity;

    iget-object v1, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda15;->f$1:Lru/stalker/soc/SavesActivity$Item;

    invoke-virtual {v0, v1}, Lru/stalker/soc/SavesActivity;->lambda$cloudAction$18$ru-stalker-soc-SavesActivity(Lru/stalker/soc/SavesActivity$Item;)V

    return-void
.end method
