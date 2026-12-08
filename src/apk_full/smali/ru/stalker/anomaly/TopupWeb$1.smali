.class Lru/stalker/anomaly/TopupWeb$1;
.super Landroid/webkit/WebViewClient;
.source "TopupWeb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/TopupWeb;-><init>(Landroid/content/Context;Ljava/lang/String;Lru/stalker/anomaly/TopupWeb$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/TopupWeb;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/TopupWeb;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lru/stalker/anomaly/TopupWeb$1;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 1

    .line 119
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/TopupWeb$1;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getErrorCode()I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "error "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$mfail(Lru/stalker/anomaly/TopupWeb;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V
    .locals 1

    .line 123
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/TopupWeb$1;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-virtual {p3}, Landroid/webkit/WebResourceResponse;->getStatusCode()I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "http "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$mfail(Lru/stalker/anomaly/TopupWeb;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0

    .line 127
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    .line 128
    iget-object p1, p0, Lru/stalker/anomaly/TopupWeb$1;->this$0:Lru/stalker/anomaly/TopupWeb;

    const-string p2, "ssl"

    invoke-static {p1, p2}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$mfail(Lru/stalker/anomaly/TopupWeb;Ljava/lang/String;)V

    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 0

    .line 132
    iget-object p1, p0, Lru/stalker/anomaly/TopupWeb$1;->this$0:Lru/stalker/anomaly/TopupWeb;

    const-string p2, "render"

    invoke-static {p1, p2}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$mfail(Lru/stalker/anomaly/TopupWeb;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 115
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lru/stalker/anomaly/TopupWeb$1;->this$0:Lru/stalker/anomaly/TopupWeb;

    invoke-static {p2}, Lru/stalker/anomaly/TopupWeb;->-$$Nest$fgetorigin(Lru/stalker/anomaly/TopupWeb;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
