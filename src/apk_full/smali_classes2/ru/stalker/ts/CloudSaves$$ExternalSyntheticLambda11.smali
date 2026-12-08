.class public final synthetic Lru/stalker/ts/CloudSaves$$ExternalSyntheticLambda11;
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
    check-cast p1, Lru/stalker/ts/CloudSaves$Remote;

    check-cast p2, Lru/stalker/ts/CloudSaves$Remote;

    invoke-static {p1, p2}, Lru/stalker/ts/CloudSaves;->lambda$list$2(Lru/stalker/ts/CloudSaves$Remote;Lru/stalker/ts/CloudSaves$Remote;)I

    move-result p1

    return p1
.end method
