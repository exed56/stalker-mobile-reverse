.class public final synthetic Lru/stalker/cs/SquadHud$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SquadHud;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SquadHud;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SquadHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/cs/SquadHud;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SquadHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/cs/SquadHud;

    invoke-virtual {v0}, Lru/stalker/cs/SquadHud;->lambda$update$0$ru-stalker-cs-SquadHud()V

    return-void
.end method
