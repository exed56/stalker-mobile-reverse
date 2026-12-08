.class Lru/stalker/soc/GameActivity$21;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/GameActivity;)V
    .locals 0

    .line 2059
    iput-object p1, p0, Lru/stalker/soc/GameActivity$21;->this$0:Lru/stalker/soc/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-soc-GameActivity$21(Lorg/json/JSONObject;)V
    .locals 1

    .line 2066
    iget-object v0, p0, Lru/stalker/soc/GameActivity$21;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetmedalToast(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/MedalToast;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/GameActivity$21;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetmedalToast(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/MedalToast;

    move-result-object v0

    invoke-virtual {v0, p1}, Lru/stalker/soc/MedalToast;->add(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$run$1$ru-stalker-soc-GameActivity$21()V
    .locals 5

    .line 2063
    invoke-static {}, Lru/stalker/soc/SocialApi;->sendStatsLive()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 2064
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2065
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2066
    iget-object v3, p0, Lru/stalker/soc/GameActivity$21;->this$0:Lru/stalker/soc/GameActivity;

    new-instance v4, Lru/stalker/soc/GameActivity$21$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v2}, Lru/stalker/soc/GameActivity$21$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/GameActivity$21;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v4}, Lru/stalker/soc/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public run()V
    .locals 3

    .line 2062
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity$21;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetmedalIo(Lru/stalker/soc/GameActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/GameActivity$21$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/soc/GameActivity$21$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/GameActivity$21;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2070
    :catchall_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity$21;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetpaceTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0x15f90

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
