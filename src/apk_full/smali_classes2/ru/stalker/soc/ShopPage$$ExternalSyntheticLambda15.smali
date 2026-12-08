.class public final synthetic Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/ShopPage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Ljava/util/Map;

.field public final synthetic f$3:[[I

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/ShopPage;Lorg/json/JSONObject;Ljava/util/Map;[[IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$0:Lru/stalker/soc/ShopPage;

    iput-object p2, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$2:Ljava/util/Map;

    iput-object p4, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$3:[[I

    iput-boolean p5, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$0:Lru/stalker/soc/ShopPage;

    iget-object v1, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$2:Ljava/util/Map;

    iget-object v3, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$3:[[I

    iget-boolean v4, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/soc/ShopPage;->lambda$loadServer$13$ru-stalker-soc-ShopPage(Lorg/json/JSONObject;Ljava/util/Map;[[IZ)V

    return-void
.end method
