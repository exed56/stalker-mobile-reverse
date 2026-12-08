.class public final synthetic Lru/stalker/anomaly/SquadHud$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SquadHud;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SquadHud;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SquadHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SquadHud;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SquadHud;

    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->lambda$update$0$ru-stalker-anomaly-SquadHud()V

    return-void
.end method
