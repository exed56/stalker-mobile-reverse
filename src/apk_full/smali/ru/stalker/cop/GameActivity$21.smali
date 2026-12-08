.class Lru/stalker/cop/GameActivity$21;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/GameActivity;)V
    .locals 0

    .line 1983
    iput-object p1, p0, Lru/stalker/cop/GameActivity$21;->this$0:Lru/stalker/cop/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-cop-GameActivity$21(Lorg/json/JSONObject;)V
    .locals 1

    .line 1990
    iget-object v0, p0, Lru/stalker/cop/GameActivity$21;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetmedalToast(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/MedalToast;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/GameActivity$21;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetmedalToast(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/MedalToast;

    move-result-object v0

    invoke-virtual {v0, p1}, Lru/stalker/cop/MedalToast;->add(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$run$1$ru-stalker-cop-GameActivity$21()V
    .locals 5

    .line 1987
    invoke-static {}, Lru/stalker/cop/SocialApi;->sendStatsLive()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 1988
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1989
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1990
    iget-object v3, p0, Lru/stalker/cop/GameActivity$21;->this$0:Lru/stalker/cop/GameActivity;

    new-instance v4, Lru/stalker/cop/GameActivity$21$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v2}, Lru/stalker/cop/GameActivity$21$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/GameActivity$21;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v4}, Lru/stalker/cop/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public run()V
    .locals 3

    .line 1986
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/GameActivity$21;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetmedalIo(Lru/stalker/cop/GameActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/GameActivity$21$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/cop/GameActivity$21$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/GameActivity$21;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1994
    :catchall_0
    iget-object v0, p0, Lru/stalker/cop/GameActivity$21;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetpaceTick(Lru/stalker/cop/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0x15f90

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
