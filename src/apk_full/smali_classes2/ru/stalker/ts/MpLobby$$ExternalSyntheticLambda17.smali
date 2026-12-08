.class public final synthetic Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/MpLobby;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/MpLobby;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda17;->f$0:Lru/stalker/ts/MpLobby;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda17;->f$0:Lru/stalker/ts/MpLobby;

    invoke-virtual {v0}, Lru/stalker/ts/MpLobby;->lambda$measurePing$7$ru-stalker-ts-MpLobby()V

    return-void
.end method
