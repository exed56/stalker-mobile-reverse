.class public final synthetic Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage$14;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage$14;Lorg/json/JSONObject;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/SocialPage$14;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/SocialPage$14;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/anomaly/SocialPage$14;->lambda$honor$0$ru-stalker-anomaly-SocialPage$14(Lorg/json/JSONObject;Ljava/lang/Runnable;Lru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
