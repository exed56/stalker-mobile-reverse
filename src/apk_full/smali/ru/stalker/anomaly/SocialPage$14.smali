.class Lru/stalker/anomaly/SocialPage$14;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Lru/stalker/anomaly/FallenWall$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->buildFallenWall(Z)V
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

    .line 2985
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public honor(Lorg/json/JSONObject;Ljava/lang/Runnable;)V
    .locals 5

    .line 2987
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetme(Lru/stalker/anomaly/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2988
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    const-string p2, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0437\u0430\u0432\u0435\u0434\u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mtoast(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;Z)V

    return-void

    .line 2991
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "action"

    const-string v3, "honor"

    const-string v4, "fallen"

    filled-new-array {v2, v3, v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, p2}, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/SocialPage$14;Lorg/json/JSONObject;Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    invoke-static {v0, p1, v4, v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mcall(Lru/stalker/anomaly/SocialPage;ZLjava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/SocialPage$Reply;)V

    return-void
.end method

.method synthetic lambda$honor$0$ru-stalker-anomaly-SocialPage$14(Lorg/json/JSONObject;Ljava/lang/Runnable;Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 3

    .line 2992
    const-string v0, "honors"

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 2997
    :try_start_0
    const-string v2, "honored"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 2998
    iget-object p3, p3, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p3, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {p1, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3000
    :catch_0
    iget-object p3, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    const-string v0, "nick"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0422\u044b \u043f\u043e\u0447\u0442\u0438\u043b \u043f\u0430\u043c\u044f\u0442\u044c \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mtoast(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;Z)V

    .line 3001
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 2993
    :cond_1
    :goto_0
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    if-nez p3, :cond_2

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_1

    :cond_2
    invoke-static {p3}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mtoast(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$openBook$2$ru-stalker-anomaly-SocialPage$14()V
    .locals 2

    .line 3007
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mbuildFallenWall(Lru/stalker/anomaly/SocialPage;Z)V

    return-void
.end method

.method synthetic lambda$openProfile$1$ru-stalker-anomaly-SocialPage$14(Ljava/lang/String;)V
    .locals 1

    .line 3005
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mbuildDossier(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public openBook()V
    .locals 2

    .line 3007
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    new-instance v1, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SocialPage$14;)V

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mgo(Lru/stalker/anomaly/SocialPage;Ljava/lang/Runnable;)V

    return-void
.end method

.method public openProfile(Ljava/lang/String;)V
    .locals 2

    .line 3005
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$14;->this$0:Lru/stalker/anomaly/SocialPage;

    new-instance v1, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/SocialPage$14$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/SocialPage$14;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mgo(Lru/stalker/anomaly/SocialPage;Ljava/lang/Runnable;)V

    return-void
.end method
