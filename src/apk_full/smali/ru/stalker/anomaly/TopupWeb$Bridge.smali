.class final Lru/stalker/anomaly/TopupWeb$Bridge;
.super Ljava/lang/Object;
.source "TopupWeb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/TopupWeb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Bridge"
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/TopupWeb;


# direct methods
.method private constructor <init>(Lru/stalker/anomaly/TopupWeb;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/TopupWeb;Lru/stalker/anomaly/TopupWeb-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/TopupWeb$Bridge;-><init>(Lru/stalker/anomaly/TopupWeb;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 211
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetui(Lru/stalker/anomaly/TopupWeb;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/TopupWeb$Bridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ctx()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 171
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetctxJson(Lru/stalker/anomaly/TopupWeb;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public custom()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 205
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetui(Lru/stalker/anomaly/TopupWeb;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/TopupWeb$Bridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public fallback()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 183
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetui(Lru/stalker/anomaly/TopupWeb;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/TopupWeb$Bridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public get(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 187
    invoke-static {}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$sfgetPATH()Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$sfgetCALLBACK()Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 188
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetui(Lru/stalker/anomaly/TopupWeb;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/TopupWeb$Bridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$close$6$ru-stalker-anomaly-TopupWeb$Bridge()V
    .locals 1

    .line 212
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetdead(Lru/stalker/anomaly/TopupWeb;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgethost(Lru/stalker/anomaly/TopupWeb;)Lru/stalker/anomaly/TopupWeb$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/TopupWeb$Host;->close()V

    :cond_0
    return-void
.end method

.method synthetic lambda$custom$5$ru-stalker-anomaly-TopupWeb$Bridge()V
    .locals 1

    .line 206
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetdead(Lru/stalker/anomaly/TopupWeb;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgethost(Lru/stalker/anomaly/TopupWeb;)Lru/stalker/anomaly/TopupWeb$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/TopupWeb$Host;->custom()V

    :cond_0
    return-void
.end method

.method synthetic lambda$fallback$1$ru-stalker-anomaly-TopupWeb$Bridge()V
    .locals 2

    .line 183
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    const-string v1, "page"

    invoke-static {v0, v1}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$mfail(Lru/stalker/anomaly/TopupWeb;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$get$2$ru-stalker-anomaly-TopupWeb$Bridge(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    .line 191
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetdead(Lru/stalker/anomaly/TopupWeb;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 192
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetweb(Lru/stalker/anomaly/TopupWeb;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez p3, :cond_1

    const-string p3, "null"

    :cond_1
    invoke-static {p3}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$get$3$ru-stalker-anomaly-TopupWeb$Bridge(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 189
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetdead(Lru/stalker/anomaly/TopupWeb;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 190
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgethost(Lru/stalker/anomaly/TopupWeb;)Lru/stalker/anomaly/TopupWeb$Host;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2}, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/TopupWeb$Bridge;Ljava/lang/String;)V

    invoke-interface {v0, p1, v1}, Lru/stalker/anomaly/TopupWeb$Host;->get(Ljava/lang/String;Lru/stalker/anomaly/TopupWeb$Reply;)V

    return-void
.end method

.method synthetic lambda$pay$4$ru-stalker-anomaly-TopupWeb$Bridge(Ljava/lang/String;I)V
    .locals 1

    .line 200
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetdead(Lru/stalker/anomaly/TopupWeb;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgethost(Lru/stalker/anomaly/TopupWeb;)Lru/stalker/anomaly/TopupWeb$Host;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lru/stalker/anomaly/TopupWeb$Host;->pay(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$ready$0$ru-stalker-anomaly-TopupWeb$Bridge()V
    .locals 2

    .line 176
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetdead(Lru/stalker/anomaly/TopupWeb;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 177
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fputready(Lru/stalker/anomaly/TopupWeb;Z)V

    .line 178
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetui(Lru/stalker/anomaly/TopupWeb;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v1}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgettimeout(Lru/stalker/anomaly/TopupWeb;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public pay(Ljava/lang/String;I)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 198
    const-string v0, "pack"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "rub"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 199
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetui(Lru/stalker/anomaly/TopupWeb;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/TopupWeb$Bridge;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ready()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 175
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb$Bridge;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {v0}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetui(Lru/stalker/anomaly/TopupWeb;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/TopupWeb$Bridge$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/TopupWeb$Bridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
