.class public final synthetic Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/FallenPlaque$Gate;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/GameActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/GameActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda7;->f$0:Lru/stalker/cs/GameActivity;

    return-void
.end method


# virtual methods
.method public final open()Z
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda7;->f$0:Lru/stalker/cs/GameActivity;

    invoke-virtual {v0}, Lru/stalker/cs/GameActivity;->lambda$makeFallen$30$ru-stalker-cs-GameActivity()Z

    move-result v0

    return v0
.end method
