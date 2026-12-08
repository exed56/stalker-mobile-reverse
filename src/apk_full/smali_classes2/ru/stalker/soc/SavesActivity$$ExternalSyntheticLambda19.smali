.class public final synthetic Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SavesActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SavesActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda19;->f$0:Lru/stalker/soc/SavesActivity;

    iput p2, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda19;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda19;->f$0:Lru/stalker/soc/SavesActivity;

    iget v1, p0, Lru/stalker/soc/SavesActivity$$ExternalSyntheticLambda19;->f$1:I

    invoke-virtual {v0, v1}, Lru/stalker/soc/SavesActivity;->lambda$cloudAction$15$ru-stalker-soc-SavesActivity(I)V

    return-void
.end method
