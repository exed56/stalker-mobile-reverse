.class Lru/stalker/soc/SocialPage$23;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/soc/SocialPage;)V
    .locals 0

    .line 7913
    iput-object p1, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-soc-SocialPage$23(Lru/stalker/soc/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_2

    .line 7920
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgettab(Lru/stalker/soc/SocialPage;)I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 7921
    :cond_0
    iget-object v0, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v1}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetlastCoop(Lru/stalker/soc/SocialPage;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {p1}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetui(Lru/stalker/soc/SocialPage;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v0, 0x1770

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 7922
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lru/stalker/soc/SocialPage;->-$$Nest$mrenderCoop(Lru/stalker/soc/SocialPage;Lorg/json/JSONObject;)V

    return-void

    .line 7920
    :cond_2
    :goto_0
    iget-object p1, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {p1}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetui(Lru/stalker/soc/SocialPage;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v0, 0x2710

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public run()V
    .locals 5

    .line 7915
    iget-object v0, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetvisible(Lru/stalker/soc/SocialPage;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgettab(Lru/stalker/soc/SocialPage;)I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetme(Lru/stalker/soc/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 7918
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetstack(Lru/stalker/soc/SocialPage;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetlayer(Lru/stalker/soc/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 7919
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$mcoopPath(Lru/stalker/soc/SocialPage;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lru/stalker/soc/SocialPage$23$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lru/stalker/soc/SocialPage$23$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/SocialPage$23;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v3, v1, v4, v2}, Lru/stalker/soc/SocialPage;->-$$Nest$mcall(Lru/stalker/soc/SocialPage;ZLjava/lang/String;Lorg/json/JSONObject;Lru/stalker/soc/SocialPage$Reply;)V

    return-void

    .line 7918
    :cond_2
    :goto_0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$23;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetui(Lru/stalker/soc/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    :goto_1
    return-void
.end method
