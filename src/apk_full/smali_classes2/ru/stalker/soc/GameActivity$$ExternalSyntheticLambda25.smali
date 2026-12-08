.class public final synthetic Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/FallenPlaque$Gate;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/GameActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/GameActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda25;->f$0:Lru/stalker/soc/GameActivity;

    return-void
.end method


# virtual methods
.method public final open()Z
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda25;->f$0:Lru/stalker/soc/GameActivity;

    invoke-virtual {v0}, Lru/stalker/soc/GameActivity;->lambda$makeFallen$31$ru-stalker-soc-GameActivity()Z

    move-result v0

    return v0
.end method
