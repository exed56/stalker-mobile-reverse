.class Lru/stalker/soc/SocialPage$24;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Lru/stalker/soc/WarPage$Bridge;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/SocialPage;->war()Lru/stalker/soc/WarPage;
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

    .line 8340
    iput-object p1, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 8350
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0, p1, p2}, Lru/stalker/soc/SocialPage;->-$$Nest$msetError(Lru/stalker/soc/SocialPage;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public get(Ljava/lang/String;Lru/stalker/soc/WarPage$Callback;)V
    .locals 3

    .line 8341
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lru/stalker/soc/SocialPage$24$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2}, Lru/stalker/soc/SocialPage$24$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/WarPage$Callback;)V

    const/4 p2, 0x0

    const/4 v2, 0x0

    invoke-static {v0, p2, p1, v2, v1}, Lru/stalker/soc/SocialPage;->-$$Nest$mcall(Lru/stalker/soc/SocialPage;ZLjava/lang/String;Lorg/json/JSONObject;Lru/stalker/soc/SocialPage$Reply;)V

    return-void
.end method

.method public go(Ljava/lang/Runnable;)V
    .locals 1

    .line 8351
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/soc/SocialPage;->-$$Nest$mgo(Lru/stalker/soc/SocialPage;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$openClan$0$ru-stalker-soc-SocialPage$24(Ljava/lang/String;)V
    .locals 1

    .line 8355
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/soc/SocialPage;->-$$Nest$mbuildClan(Lru/stalker/soc/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public loading(Ljava/lang/String;)V
    .locals 1

    .line 8349
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/soc/SocialPage;->-$$Nest$msetLoading(Lru/stalker/soc/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public me()Ljava/lang/String;
    .locals 2

    .line 8352
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetme(Lru/stalker/soc/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetme(Lru/stalker/soc/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetctx(Lru/stalker/soc/SocialPage;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public myClan()Lorg/json/JSONObject;
    .locals 2

    .line 8354
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetme(Lru/stalker/soc/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetme(Lru/stalker/soc/SocialPage;)Lorg/json/JSONObject;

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

    .line 8355
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    new-instance v1, Lru/stalker/soc/SocialPage$24$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/SocialPage$24$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/SocialPage$24;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/soc/SocialPage;->-$$Nest$mgo(Lru/stalker/soc/SocialPage;Ljava/lang/Runnable;)V

    return-void
.end method

.method public post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/soc/WarPage$Callback;)V
    .locals 2

    .line 8342
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lru/stalker/soc/SocialPage$24$$ExternalSyntheticLambda1;

    invoke-direct {v1, p3}, Lru/stalker/soc/SocialPage$24$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/WarPage$Callback;)V

    const/4 p3, 0x1

    invoke-static {v0, p3, p1, p2, v1}, Lru/stalker/soc/SocialPage;->-$$Nest$mcall(Lru/stalker/soc/SocialPage;ZLjava/lang/String;Lorg/json/JSONObject;Lru/stalker/soc/SocialPage$Reply;)V

    return-void
.end method

.method public show(Landroid/view/View;)V
    .locals 3

    .line 8345
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$mpanel(Lru/stalker/soc/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    .line 8346
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 8347
    iget-object p1, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {p1, v0}, Lru/stalker/soc/SocialPage;->-$$Nest$msetScreen(Lru/stalker/soc/SocialPage;Landroid/view/View;)V

    return-void
.end method

.method public startRoom(Lorg/json/JSONObject;)V
    .locals 1

    .line 8343
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/soc/SocialPage;->-$$Nest$mstartCoopGame(Lru/stalker/soc/SocialPage;Lorg/json/JSONObject;)V

    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 2

    .line 8353
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24;->this$0:Lru/stalker/soc/SocialPage;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lru/stalker/soc/SocialPage;->-$$Nest$mtoast(Lru/stalker/soc/SocialPage;Ljava/lang/String;Z)V

    return-void
.end method
