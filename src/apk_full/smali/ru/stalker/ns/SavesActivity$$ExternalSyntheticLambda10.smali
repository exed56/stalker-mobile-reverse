.class public final synthetic Lru/stalker/ns/SavesActivity$$ExternalSyntheticLambda10;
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
    check-cast p1, Lru/stalker/ns/SavesActivity$Item;

    check-cast p2, Lru/stalker/ns/SavesActivity$Item;

    invoke-static {p1, p2}, Lru/stalker/ns/SavesActivity;->lambda$merge$9(Lru/stalker/ns/SavesActivity$Item;Lru/stalker/ns/SavesActivity$Item;)I

    move-result p1

    return p1
.end method
