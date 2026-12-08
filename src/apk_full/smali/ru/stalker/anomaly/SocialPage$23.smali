.class Lru/stalker/anomaly/SocialPage$23;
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

    .line 7912
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-anomaly-SocialPage$23(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_2

    .line 7919
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgettab(Lru/stalker/anomaly/SocialPage;)I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 7920
    :cond_0
    iget-object v0, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetlastCoop(Lru/stalker/anomaly/SocialPage;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetui(Lru/stalker/anomaly/SocialPage;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v0, 0x1770

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 7921
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mrenderCoop(Lru/stalker/anomaly/SocialPage;Lorg/json/JSONObject;)V

    return-void

    .line 7919
    :cond_2
    :goto_0
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetui(Lru/stalker/anomaly/SocialPage;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v0, 0x2710

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public run()V
    .locals 5

    .line 7914
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetvisible(Lru/stalker/anomaly/SocialPage;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgettab(Lru/stalker/anomaly/SocialPage;)I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetme(Lru/stalker/anomaly/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 7917
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetstack(Lru/stalker/anomaly/SocialPage;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetlayer(Lru/stalker/anomaly/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 7918
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mcoopPath(Lru/stalker/anomaly/SocialPage;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/SocialPage$23$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/SocialPage$23$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SocialPage$23;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v3, v1, v4, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mcall(Lru/stalker/anomaly/SocialPage;ZLjava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/SocialPage$Reply;)V

    return-void

    .line 7917
    :cond_2
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$23;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetui(Lru/stalker/anomaly/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    :goto_1
    return-void
.end method
