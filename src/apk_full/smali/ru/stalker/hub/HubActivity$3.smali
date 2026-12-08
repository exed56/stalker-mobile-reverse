.class Lru/stalker/hub/HubActivity$3;
.super Ljava/lang/Object;
.source "HubActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lru/stalker/hub/HubActivity$3;->this$0:Lru/stalker/hub/HubActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-hub-HubActivity$3(Lorg/json/JSONObject;)V
    .locals 4

    .line 188
    iget-object v0, p0, Lru/stalker/hub/HubActivity$3;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$fgethelpNow(Lru/stalker/hub/HubActivity;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 189
    :goto_0
    iget-object v1, p0, Lru/stalker/hub/HubActivity$3;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v1, p1}, Lru/stalker/hub/HubActivity;->-$$Nest$fputhelpNow(Lru/stalker/hub/HubActivity;Lorg/json/JSONObject;)V

    .line 190
    iget-object v1, p0, Lru/stalker/hub/HubActivity$3;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lru/stalker/hub/HubActivity;->-$$Nest$fputhelpAt(Lru/stalker/hub/HubActivity;J)V

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    return-void

    .line 191
    :cond_2
    :goto_1
    iget-object p1, p0, Lru/stalker/hub/HubActivity$3;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {p1}, Lru/stalker/hub/HubActivity;->-$$Nest$mapplyPromo(Lru/stalker/hub/HubActivity;)V

    return-void
.end method

.method synthetic lambda$run$1$ru-stalker-hub-HubActivity$3(Landroid/content/Context;)V
    .locals 5

    .line 180
    invoke-static {p1}, Lru/stalker/soc/HubLinks;->helpCalls(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 182
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-nez v0, :cond_1

    .line 183
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 184
    iget-object v3, p0, Lru/stalker/hub/HubActivity$3;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v3}, Lru/stalker/hub/HubActivity;->-$$Nest$fgethelpSkipped(Lru/stalker/hub/HubActivity;)Ljava/util/Set;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "game"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "soc|cop|cs"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 187
    :cond_1
    iget-object p1, p0, Lru/stalker/hub/HubActivity$3;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {p1}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetui(Lru/stalker/hub/HubActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance v1, Lru/stalker/hub/HubActivity$3$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lru/stalker/hub/HubActivity$3$$ExternalSyntheticLambda1;-><init>(Lru/stalker/hub/HubActivity$3;Lorg/json/JSONObject;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public run()V
    .locals 3

    .line 178
    iget-object v0, p0, Lru/stalker/hub/HubActivity$3;->this$0:Lru/stalker/hub/HubActivity;

    invoke-virtual {v0}, Lru/stalker/hub/HubActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 179
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/hub/HubActivity$3$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lru/stalker/hub/HubActivity$3$$ExternalSyntheticLambda0;-><init>(Lru/stalker/hub/HubActivity$3;Landroid/content/Context;)V

    const-string v0, "hub-help"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 193
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 194
    iget-object v0, p0, Lru/stalker/hub/HubActivity$3;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetui(Lru/stalker/hub/HubActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x4e20

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
