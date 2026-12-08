.class public final synthetic Lru/stalker/anomaly/HubViews$HubMap$$ExternalSyntheticLambda0;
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
    check-cast p1, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    check-cast p2, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    invoke-static {p1, p2}, Lru/stalker/anomaly/HubViews$HubMap;->lambda$onDraw$0(Lru/stalker/anomaly/HubViews$HubMap$Spot;Lru/stalker/anomaly/HubViews$HubMap$Spot;)I

    move-result p1

    return p1
.end method
