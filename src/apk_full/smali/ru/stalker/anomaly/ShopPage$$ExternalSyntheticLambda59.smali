.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Ljava/util/Map;

.field public final synthetic f$4:[[I

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;ZLorg/json/JSONObject;Ljava/util/Map;[[IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-boolean p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$1:Z

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$3:Ljava/util/Map;

    iput-object p5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$4:[[I

    iput-boolean p6, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$5:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-boolean v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$1:Z

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$3:Ljava/util/Map;

    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$4:[[I

    iget-boolean v5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda59;->f$5:Z

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopPage;->lambda$loadServer$14$ru-stalker-anomaly-ShopPage(ZLorg/json/JSONObject;Ljava/util/Map;[[IZ)V

    return-void
.end method
