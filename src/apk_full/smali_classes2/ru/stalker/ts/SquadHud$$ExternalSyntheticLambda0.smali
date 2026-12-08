.class public final synthetic Lru/stalker/ts/SquadHud$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SquadHud;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SquadHud;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SquadHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/ts/SquadHud;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SquadHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/ts/SquadHud;

    invoke-virtual {v0}, Lru/stalker/ts/SquadHud;->lambda$update$0$ru-stalker-ts-SquadHud()V

    return-void
.end method
