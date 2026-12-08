.class public final synthetic Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/GameActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda12;->f$0:Lru/stalker/anomaly/GameActivity;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda12;->f$0:Lru/stalker/anomaly/GameActivity;

    invoke-virtual {v0}, Lru/stalker/anomaly/GameActivity;->lambda$makeLive$33$ru-stalker-anomaly-GameActivity()Lru/stalker/anomaly/LegendBanner;

    move-result-object v0

    return-object v0
.end method
