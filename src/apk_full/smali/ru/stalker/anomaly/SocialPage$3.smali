.class Lru/stalker/anomaly/SocialPage$3;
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

    .line 799
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-anomaly-SocialPage$3(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 3

    .line 0
    if-eqz p1, :cond_0

    .line 808
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "tg"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 809
    const-string v0, "linked"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 810
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fputtgLink(Lru/stalker/anomaly/SocialPage;Lorg/json/JSONObject;)V

    .line 811
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fputtgWatch(Lru/stalker/anomaly/SocialPage;I)V

    .line 812
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    const-string v0, "\u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mtoast(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;Z)V

    .line 813
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgettgBox(Lru/stalker/anomaly/SocialPage;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgettgBox(Lru/stalker/anomaly/SocialPage;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mfillTg(Lru/stalker/anomaly/SocialPage;)V

    :cond_1
    return-void

    .line 814
    :cond_2
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetui(Lru/stalker/anomaly/SocialPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgettgCheck(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x1388

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$run$1$ru-stalker-anomaly-SocialPage$3(Ljava/lang/String;)V
    .locals 2

    .line 805
    :try_start_0
    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 807
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetui(Lru/stalker/anomaly/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/SocialPage$3$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/SocialPage$3$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SocialPage$3;Lru/stalker/anomaly/ShopApi$Reply;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public run()V
    .locals 3

    .line 801
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgettgWatch(Lru/stalker/anomaly/SocialPage;)I

    move-result v1

    add-int/lit8 v2, v1, -0x1

    invoke-static {v0, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fputtgWatch(Lru/stalker/anomaly/SocialPage;I)V

    if-lez v1, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mtgLinked(Lru/stalker/anomaly/SocialPage;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 802
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "me?id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 803
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$3;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetio(Lru/stalker/anomaly/SocialPage;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/SocialPage$3$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/SocialPage$3$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/SocialPage$3;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method
