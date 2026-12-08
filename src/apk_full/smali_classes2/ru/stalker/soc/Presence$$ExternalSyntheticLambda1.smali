.class public final synthetic Lru/stalker/soc/Presence$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/Presence$Result;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/Presence$Result;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/Presence$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/Presence$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/Presence$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/Presence$Result;

    invoke-static {v0}, Lru/stalker/soc/Presence;->lambda$fetch$2(Lru/stalker/soc/Presence$Result;)V

    return-void
.end method
