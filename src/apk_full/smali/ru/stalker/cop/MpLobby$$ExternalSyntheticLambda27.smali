.class public final synthetic Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/MpLobby$Host;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/MpLobby$Host;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda27;->f$0:Lru/stalker/cop/MpLobby$Host;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda27;->f$0:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method
