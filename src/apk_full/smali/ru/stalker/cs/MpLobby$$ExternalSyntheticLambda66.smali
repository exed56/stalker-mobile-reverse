.class public final synthetic Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda66;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lru/stalker/cs/MpLobby$SkinCard;

    check-cast p2, Lru/stalker/cs/MpLobby$SkinCard;

    invoke-static {p1, p2}, Lru/stalker/cs/MpLobby;->lambda$buildGear$30(Lru/stalker/cs/MpLobby$SkinCard;Lru/stalker/cs/MpLobby$SkinCard;)I

    move-result p1

    return p1
.end method
