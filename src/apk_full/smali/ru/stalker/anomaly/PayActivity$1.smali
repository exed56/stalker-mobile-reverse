.class Lru/stalker/anomaly/PayActivity$1;
.super Landroid/webkit/WebViewClient;
.source "PayActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/PayActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/PayActivity;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/PayActivity;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 172
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    invoke-static {p1}, Lru/stalker/anomaly/PayActivity;->-$$Nest$mpageShown(Lru/stalker/anomaly/PayActivity;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 176
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    invoke-static {p1}, Lru/stalker/anomaly/PayActivity;->-$$Nest$fgetprogress(Lru/stalker/anomaly/PayActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 0

    if-eqz p2, :cond_0

    .line 180
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    const-string p2, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u043e\u043f\u043b\u0430\u0442\u044b \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u0430\u0441\u044c: \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u043f\u043b\u0430\u0442\u044b."

    invoke-static {p1, p2}, Lru/stalker/anomaly/PayActivity;->-$$Nest$mshowStuck(Lru/stalker/anomaly/PayActivity;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 184
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/webkit/WebResourceResponse;->getStatusCode()I

    move-result p1

    const/16 p2, 0x1f4

    if-lt p1, p2, :cond_0

    .line 185
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    invoke-virtual {p3}, Landroid/webkit/WebResourceResponse;->getStatusCode()I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u043f\u043b\u0430\u0442\u044b \u043d\u0435 \u043e\u0442\u0432\u0435\u0442\u0438\u043b (\u043e\u0448\u0438\u0431\u043a\u0430 "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ")."

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/PayActivity;->-$$Nest$mshowStuck(Lru/stalker/anomaly/PayActivity;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0

    .line 191
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    .line 193
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    invoke-static {p1}, Lru/stalker/anomaly/PayActivity;->-$$Nest$fgetshown(Lru/stalker/anomaly/PayActivity;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    const-string p2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u0437\u0430\u0449\u0438\u0449\u0451\u043d\u043d\u043e\u0435 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 \u0441\u043e \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0435\u0439 \u043e\u043f\u043b\u0430\u0442\u044b."

    invoke-static {p1, p2}, Lru/stalker/anomaly/PayActivity;->-$$Nest$mshowStuck(Lru/stalker/anomaly/PayActivity;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 0

    .line 198
    iget-object p2, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    invoke-static {p2}, Lru/stalker/anomaly/PayActivity;->-$$Nest$fgetweb(Lru/stalker/anomaly/PayActivity;)Landroid/webkit/WebView;

    move-result-object p2

    if-ne p2, p1, :cond_1

    .line 199
    invoke-virtual {p1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    if-eqz p2, :cond_0

    .line 200
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 201
    :cond_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    .line 202
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lru/stalker/anomaly/PayActivity;->-$$Nest$fputweb(Lru/stalker/anomaly/PayActivity;Landroid/webkit/WebView;)V

    .line 204
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    const-string p2, "\u041e\u043a\u043d\u043e \u043e\u043f\u043b\u0430\u0442\u044b \u0437\u0430\u043a\u0440\u044b\u043b\u043e\u0441\u044c \u0438\u0437-\u0437\u0430 \u0441\u0431\u043e\u044f \u0432\u0441\u0442\u0440\u043e\u0435\u043d\u043d\u043e\u0433\u043e \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0430."

    invoke-static {p1, p2}, Lru/stalker/anomaly/PayActivity;->-$$Nest$mshowStuck(Lru/stalker/anomaly/PayActivity;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 168
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity$1;->this$0:Lru/stalker/anomaly/PayActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/PayActivity;->-$$Nest$mroute(Lru/stalker/anomaly/PayActivity;Landroid/net/Uri;)Z

    move-result p1

    return p1
.end method
