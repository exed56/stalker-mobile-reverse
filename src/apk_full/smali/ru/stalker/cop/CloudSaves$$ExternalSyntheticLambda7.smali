.class public final synthetic Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda7;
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
    check-cast p1, Lru/stalker/cop/CloudSaves$Remote;

    check-cast p2, Lru/stalker/cop/CloudSaves$Remote;

    invoke-static {p1, p2}, Lru/stalker/cop/CloudSaves;->lambda$list$2(Lru/stalker/cop/CloudSaves$Remote;Lru/stalker/cop/CloudSaves$Remote;)I

    move-result p1

    return p1
.end method
