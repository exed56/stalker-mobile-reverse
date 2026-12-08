.class Lru/stalker/anomaly/SocialPage$4;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;)V
    .locals 0

    .line 843
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-anomaly-SocialPage$4(Lru/stalker/anomaly/ShopApi$Reply;Ljava/lang/String;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_0

    .line 854
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetdmPeer(Lru/stalker/anomaly/SocialPage;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "list"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mdmAppend(Lru/stalker/anomaly/SocialPage;Lorg/json/JSONArray;)V

    .line 855
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetdmPeer(Lru/stalker/anomaly/SocialPage;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetui(Lru/stalker/anomaly/SocialPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetdmPoll(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method synthetic lambda$run$1$ru-stalker-anomaly-SocialPage$4(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 851
    :try_start_0
    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 853
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetui(Lru/stalker/anomaly/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/SocialPage$4$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/anomaly/SocialPage$4$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SocialPage$4;Lru/stalker/anomaly/ShopApi$Reply;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public run()V
    .locals 6

    .line 845
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetvisible(Lru/stalker/anomaly/SocialPage;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetdmPeer(Lru/stalker/anomaly/SocialPage;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetdmList(Lru/stalker/anomaly/SocialPage;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetme(Lru/stalker/anomaly/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 846
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetdmList(Lru/stalker/anomaly/SocialPage;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fputdmPeer(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;)V

    return-void

    .line 847
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetdmPeer(Lru/stalker/anomaly/SocialPage;)Ljava/lang/String;

    move-result-object v0

    .line 848
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetme(Lru/stalker/anomaly/SocialPage;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetdmLast(Lru/stalker/anomaly/SocialPage;)J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "dm?id="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&with="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&after="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 849
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$4;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetio(Lru/stalker/anomaly/SocialPage;)Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    new-instance v3, Lru/stalker/anomaly/SocialPage$4$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v1, v0}, Lru/stalker/anomaly/SocialPage$4$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/SocialPage$4;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method
