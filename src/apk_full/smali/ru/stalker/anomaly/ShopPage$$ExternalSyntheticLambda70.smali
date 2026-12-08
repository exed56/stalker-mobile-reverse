.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Ljava/util/Map;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/util/List;

.field public final synthetic f$5:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;Ljava/util/Map;Ljava/util/Map;ILjava/util/List;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$2:Ljava/util/Map;

    iput p4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$3:I

    iput-object p5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$4:Ljava/util/List;

    iput-object p6, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$5:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$1:Ljava/util/Map;

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$2:Ljava/util/Map;

    iget v3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$3:I

    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$4:Ljava/util/List;

    iget-object v5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda70;->f$5:Ljava/util/List;

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopPage;->lambda$parseArmory$48$ru-stalker-anomaly-ShopPage(Ljava/util/Map;Ljava/util/Map;ILjava/util/List;Ljava/util/List;)V

    return-void
.end method
