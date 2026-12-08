.class Lru/stalker/cs/SocialPage$24;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Lru/stalker/cs/WarPage$Bridge;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/SocialPage;->war()Lru/stalker/cs/WarPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/cs/SocialPage;)V
    .locals 0

    .line 8349
    iput-object p1, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 8359
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0, p1, p2}, Lru/stalker/cs/SocialPage;->-$$Nest$msetError(Lru/stalker/cs/SocialPage;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public get(Ljava/lang/String;Lru/stalker/cs/WarPage$Callback;)V
    .locals 3

    .line 8350
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lru/stalker/cs/SocialPage$24$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2}, Lru/stalker/cs/SocialPage$24$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cs/WarPage$Callback;)V

    const/4 p2, 0x0

    const/4 v2, 0x0

    invoke-static {v0, p2, p1, v2, v1}, Lru/stalker/cs/SocialPage;->-$$Nest$mcall(Lru/stalker/cs/SocialPage;ZLjava/lang/String;Lorg/json/JSONObject;Lru/stalker/cs/SocialPage$Reply;)V

    return-void
.end method

.method public go(Ljava/lang/Runnable;)V
    .locals 1

    .line 8360
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cs/SocialPage;->-$$Nest$mgo(Lru/stalker/cs/SocialPage;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$openClan$0$ru-stalker-cs-SocialPage$24(Ljava/lang/String;)V
    .locals 1

    .line 8364
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cs/SocialPage;->-$$Nest$mbuildClan(Lru/stalker/cs/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public loading(Ljava/lang/String;)V
    .locals 1

    .line 8358
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cs/SocialPage;->-$$Nest$msetLoading(Lru/stalker/cs/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public me()Ljava/lang/String;
    .locals 2

    .line 8361
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetme(Lru/stalker/cs/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetme(Lru/stalker/cs/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetctx(Lru/stalker/cs/SocialPage;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public myClan()Lorg/json/JSONObject;
    .locals 2

    .line 8363
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetme(Lru/stalker/cs/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetme(Lru/stalker/cs/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "clan"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public openClan(Ljava/lang/String;)V
    .locals 2

    .line 8364
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    new-instance v1, Lru/stalker/cs/SocialPage$24$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/SocialPage$24$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cs/SocialPage$24;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/cs/SocialPage;->-$$Nest$mgo(Lru/stalker/cs/SocialPage;Ljava/lang/Runnable;)V

    return-void
.end method

.method public post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cs/WarPage$Callback;)V
    .locals 2

    .line 8351
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lru/stalker/cs/SocialPage$24$$ExternalSyntheticLambda0;

    invoke-direct {v1, p3}, Lru/stalker/cs/SocialPage$24$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cs/WarPage$Callback;)V

    const/4 p3, 0x1

    invoke-static {v0, p3, p1, p2, v1}, Lru/stalker/cs/SocialPage;->-$$Nest$mcall(Lru/stalker/cs/SocialPage;ZLjava/lang/String;Lorg/json/JSONObject;Lru/stalker/cs/SocialPage$Reply;)V

    return-void
.end method

.method public show(Landroid/view/View;)V
    .locals 3

    .line 8354
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$mpanel(Lru/stalker/cs/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    .line 8355
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8356
    iget-object p1, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {p1, v0}, Lru/stalker/cs/SocialPage;->-$$Nest$msetScreen(Lru/stalker/cs/SocialPage;Landroid/view/View;)V

    return-void
.end method

.method public startRoom(Lorg/json/JSONObject;)V
    .locals 1

    .line 8352
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cs/SocialPage;->-$$Nest$mstartCoopGame(Lru/stalker/cs/SocialPage;Lorg/json/JSONObject;)V

    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 2

    .line 8362
    iget-object v0, p0, Lru/stalker/cs/SocialPage$24;->this$0:Lru/stalker/cs/SocialPage;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lru/stalker/cs/SocialPage;->-$$Nest$mtoast(Lru/stalker/cs/SocialPage;Ljava/lang/String;Z)V

    return-void
.end method
