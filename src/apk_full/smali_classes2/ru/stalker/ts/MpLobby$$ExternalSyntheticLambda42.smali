.class public final synthetic Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/MpLobby;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/MpLobby;ILjava/util/Set;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda42;->f$0:Lru/stalker/ts/MpLobby;

    iput p2, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda42;->f$1:I

    iput-object p3, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda42;->f$2:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda42;->f$0:Lru/stalker/ts/MpLobby;

    iget v1, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda42;->f$1:I

    iget-object v2, p0, Lru/stalker/ts/MpLobby$$ExternalSyntheticLambda42;->f$2:Ljava/util/Set;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ts/MpLobby;->lambda$findStep$55$ru-stalker-ts-MpLobby(ILjava/util/Set;)V

    return-void
.end method
