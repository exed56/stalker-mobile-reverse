.class Lru/stalker/cop/SocialPage$1;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Lru/stalker/cop/SocialViews$TopListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/SocialPage;-><init>(Landroid/content/Context;Lru/stalker/cop/SocialPage$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/SocialPage;

.field final synthetic val$host:Lru/stalker/cop/SocialPage$Host;


# direct methods
.method constructor <init>(Lru/stalker/cop/SocialPage;Lru/stalker/cop/SocialPage$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$1;->val$host:Lru/stalker/cop/SocialPage$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onDm$0$ru-stalker-cop-SocialPage$1()V
    .locals 2

    .line 151
    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/cop/SocialPage;->-$$Nest$mbuildDm(Lru/stalker/cop/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onMe$1$ru-stalker-cop-SocialPage$1()V
    .locals 1

    .line 153
    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0}, Lru/stalker/cop/SocialPage;->-$$Nest$mbuildJoin(Lru/stalker/cop/SocialPage;)V

    return-void
.end method

.method public onBack()V
    .locals 1

    .line 149
    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cop/SocialPage;->back()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->val$host:Lru/stalker/cop/SocialPage$Host;

    invoke-interface {v0}, Lru/stalker/cop/SocialPage$Host;->close()V

    :cond_0
    return-void
.end method

.method public onDm()V
    .locals 2

    .line 151
    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0}, Lru/stalker/cop/SocialPage;->-$$Nest$fgetme(Lru/stalker/cop/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    new-instance v1, Lru/stalker/cop/SocialPage$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/cop/SocialPage$1$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/SocialPage$1;)V

    invoke-static {v0, v1}, Lru/stalker/cop/SocialPage;->-$$Nest$mgo(Lru/stalker/cop/SocialPage;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onMe()V
    .locals 2

    .line 153
    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0}, Lru/stalker/cop/SocialPage;->-$$Nest$fgetme(Lru/stalker/cop/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    new-instance v1, Lru/stalker/cop/SocialPage$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lru/stalker/cop/SocialPage$1$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/SocialPage$1;)V

    invoke-static {v0, v1}, Lru/stalker/cop/SocialPage;->-$$Nest$mgo(Lru/stalker/cop/SocialPage;Ljava/lang/Runnable;)V

    return-void

    .line 154
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/cop/SocialPage;->-$$Nest$mshowTab(Lru/stalker/cop/SocialPage;I)V

    return-void
.end method

.method public onTab(I)V
    .locals 1

    .line 150
    iget-object v0, p0, Lru/stalker/cop/SocialPage$1;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cop/SocialPage;->-$$Nest$mshowTab(Lru/stalker/cop/SocialPage;I)V

    return-void
.end method
