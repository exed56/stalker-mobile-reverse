.class public final synthetic Lru/stalker/cs/FallenPlaque$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/FallenPlaque;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/FallenPlaque;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/FallenPlaque$$ExternalSyntheticLambda3;->f$0:Lru/stalker/cs/FallenPlaque;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/FallenPlaque$$ExternalSyntheticLambda3;->f$0:Lru/stalker/cs/FallenPlaque;

    invoke-virtual {v0}, Lru/stalker/cs/FallenPlaque;->lambda$fetch$1$ru-stalker-cs-FallenPlaque()V

    return-void
.end method
