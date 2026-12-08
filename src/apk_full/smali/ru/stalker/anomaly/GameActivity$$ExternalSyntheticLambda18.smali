.class public final synthetic Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/GameActivity;

.field public final synthetic f$1:Lorg/json/JSONArray;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/GameActivity;Lorg/json/JSONArray;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda18;->f$0:Lru/stalker/anomaly/GameActivity;

    iput-object p2, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda18;->f$1:Lorg/json/JSONArray;

    iput-object p3, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda18;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda18;->f$0:Lru/stalker/anomaly/GameActivity;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda18;->f$1:Lorg/json/JSONArray;

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda18;->f$2:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/GameActivity;->lambda$checkPackRestart$22$ru-stalker-anomaly-GameActivity(Lorg/json/JSONArray;Ljava/io/File;)V

    return-void
.end method
