.class public final synthetic Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage$6;

.field public final synthetic f$1:Ljava/util/function/Consumer;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage$6;Ljava/util/function/Consumer;Lorg/json/JSONObject;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/ShopPage$6;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/Consumer;

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;->f$2:Lorg/json/JSONObject;

    iput-boolean p4, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/ShopPage$6;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/Consumer;

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;->f$2:Lorg/json/JSONObject;

    iget-boolean v3, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/ShopPage$6;->lambda$daily$0$ru-stalker-anomaly-ShopPage$6(Ljava/util/function/Consumer;Lorg/json/JSONObject;Z)V

    return-void
.end method
