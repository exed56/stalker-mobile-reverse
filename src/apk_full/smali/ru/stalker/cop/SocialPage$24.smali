.class Lru/stalker/cop/SocialPage$24;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Lru/stalker/cop/WarPage$Bridge;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/SocialPage;->war()Lru/stalker/cop/WarPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/cop/SocialPage;)V
    .locals 0

    .line 8363
    iput-object p1, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 8373
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0, p1, p2}, Lru/stalker/cop/SocialPage;->-$$Nest$msetError(Lru/stalker/cop/SocialPage;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V
    .locals 3

    .line 8364
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lru/stalker/cop/SocialPage$24$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2}, Lru/stalker/cop/SocialPage$24$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/WarPage$Callback;)V

    const/4 p2, 0x0

    const/4 v2, 0x0

    invoke-static {v0, p2, p1, v2, v1}, Lru/stalker/cop/SocialPage;->-$$Nest$mcall(Lru/stalker/cop/SocialPage;ZLjava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/SocialPage$Reply;)V

    return-void
.end method

.method public go(Ljava/lang/Runnable;)V
    .locals 1

    .line 8374
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cop/SocialPage;->-$$Nest$mgo(Lru/stalker/cop/SocialPage;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$openClan$0$ru-stalker-cop-SocialPage$24(Ljava/lang/String;)V
    .locals 1

    .line 8378
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cop/SocialPage;->-$$Nest$mbuildClan(Lru/stalker/cop/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public loading(Ljava/lang/String;)V
    .locals 1

    .line 8372
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cop/SocialPage;->-$$Nest$msetLoading(Lru/stalker/cop/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public me()Ljava/lang/String;
    .locals 2

    .line 8375
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0}, Lru/stalker/cop/SocialPage;->-$$Nest$fgetme(Lru/stalker/cop/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0}, Lru/stalker/cop/SocialPage;->-$$Nest$fgetme(Lru/stalker/cop/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0}, Lru/stalker/cop/SocialPage;->-$$Nest$fgetctx(Lru/stalker/cop/SocialPage;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public myClan()Lorg/json/JSONObject;
    .locals 2

    .line 8377
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0}, Lru/stalker/cop/SocialPage;->-$$Nest$fgetme(Lru/stalker/cop/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0}, Lru/stalker/cop/SocialPage;->-$$Nest$fgetme(Lru/stalker/cop/SocialPage;)Lorg/json/JSONObject;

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

    .line 8378
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    new-instance v1, Lru/stalker/cop/SocialPage$24$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/SocialPage$24$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/SocialPage$24;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/cop/SocialPage;->-$$Nest$mgo(Lru/stalker/cop/SocialPage;Ljava/lang/Runnable;)V

    return-void
.end method

.method public post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V
    .locals 2

    .line 8365
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lru/stalker/cop/SocialPage$24$$ExternalSyntheticLambda0;

    invoke-direct {v1, p3}, Lru/stalker/cop/SocialPage$24$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/WarPage$Callback;)V

    const/4 p3, 0x1

    invoke-static {v0, p3, p1, p2, v1}, Lru/stalker/cop/SocialPage;->-$$Nest$mcall(Lru/stalker/cop/SocialPage;ZLjava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/SocialPage$Reply;)V

    return-void
.end method

.method public show(Landroid/view/View;)V
    .locals 3

    .line 8368
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0}, Lru/stalker/cop/SocialPage;->-$$Nest$mpanel(Lru/stalker/cop/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    .line 8369
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8370
    iget-object p1, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {p1, v0}, Lru/stalker/cop/SocialPage;->-$$Nest$msetScreen(Lru/stalker/cop/SocialPage;Landroid/view/View;)V

    return-void
.end method

.method public startRoom(Lorg/json/JSONObject;)V
    .locals 1

    .line 8366
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cop/SocialPage;->-$$Nest$mstartCoopGame(Lru/stalker/cop/SocialPage;Lorg/json/JSONObject;)V

    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 2

    .line 8376
    iget-object v0, p0, Lru/stalker/cop/SocialPage$24;->this$0:Lru/stalker/cop/SocialPage;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lru/stalker/cop/SocialPage;->-$$Nest$mtoast(Lru/stalker/cop/SocialPage;Ljava/lang/String;Z)V

    return-void
.end method
