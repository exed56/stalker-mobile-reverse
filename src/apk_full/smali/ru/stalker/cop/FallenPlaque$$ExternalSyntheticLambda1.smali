.class public final synthetic Lru/stalker/cop/FallenPlaque$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/FallenPlaque;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/FallenPlaque;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/FallenPlaque$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cop/FallenPlaque;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/FallenPlaque$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cop/FallenPlaque;

    invoke-virtual {v0}, Lru/stalker/cop/FallenPlaque;->lambda$fetch$1$ru-stalker-cop-FallenPlaque()V

    return-void
.end method
