.class public final synthetic Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda97;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Lru/stalker/anomaly/LiveArt$Plate;


# direct methods
.method public synthetic constructor <init>([ZLru/stalker/anomaly/LiveArt$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda97;->f$0:[Z

    iput-object p2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda97;->f$1:Lru/stalker/anomaly/LiveArt$Plate;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda97;->f$0:[Z

    iget-object v1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda97;->f$1:Lru/stalker/anomaly/LiveArt$Plate;

    invoke-static {v0, v1}, Lru/stalker/anomaly/LivePage;->lambda$confirm$134([ZLru/stalker/anomaly/LiveArt$Plate;)V

    return-void
.end method
