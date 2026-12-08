.class final Lru/stalker/anomaly/TopupWeb;
.super Landroid/widget/FrameLayout;
.source "TopupWeb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/TopupWeb$Host;,
        Lru/stalker/anomaly/TopupWeb$Bridge;,
        Lru/stalker/anomaly/TopupWeb$Reply;
    }
.end annotation


# static fields
.field private static final CALLBACK:Ljava/util/regex/Pattern;

.field private static final PATH:Ljava/util/regex/Pattern;

.field private static final READY_MS:J = 0x1b58L

.field private static webDirSet:Z


# instance fields
.field private volatile ctxJson:Ljava/lang/String;

.field private dead:Z

.field private final host:Lru/stalker/anomaly/TopupWeb$Host;

.field private final origin:Ljava/lang/String;

.field private ready:Z

.field private final timeout:Ljava/lang/Runnable;

.field private final ui:Landroid/os/Handler;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method static bridge synthetic -$$Nest$fgetctxJson(Lru/stalker/anomaly/TopupWeb;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/TopupWeb;->ctxJson:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdead(Lru/stalker/anomaly/TopupWeb;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/TopupWeb;->dead:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/anomaly/TopupWeb;)Lru/stalker/anomaly/TopupWeb$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/TopupWeb;->host:Lru/stalker/anomaly/TopupWeb$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetorigin(Lru/stalker/anomaly/TopupWeb;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/TopupWeb;->origin:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettimeout(Lru/stalker/anomaly/TopupWeb;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/TopupWeb;->timeout:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/anomaly/TopupWeb;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/TopupWeb;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetweb(Lru/stalker/anomaly/TopupWeb;)Landroid/webkit/WebView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/TopupWeb;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputready(Lru/stalker/anomaly/TopupWeb;Z)V
    .locals 0

    iput-boolean p1, p0, Lru/stalker/anomaly/TopupWeb;->ready:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mfail(Lru/stalker/anomaly/TopupWeb;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/TopupWeb;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetCALLBACK()Ljava/util/regex/Pattern;
    .locals 1

    sget-object v0, Lru/stalker/anomaly/TopupWeb;->CALLBACK:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPATH()Ljava/util/regex/Pattern;
    .locals 1

    sget-object v0, Lru/stalker/anomaly/TopupWeb;->PATH:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 58
    const-string v0, "^(topup-view|prices|dogon|wallet)(\\?[A-Za-z0-9_.=&%-]{0,300})?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/TopupWeb;->PATH:Ljava/util/regex/Pattern;

    .line 59
    const-string v0, "^[A-Za-z_$][A-Za-z0-9_$]{0,40}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/TopupWeb;->CALLBACK:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lru/stalker/anomaly/TopupWeb$Host;)V
    .locals 5

    .line 89
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/TopupWeb;->ui:Landroid/os/Handler;

    .line 69
    new-instance v1, Lru/stalker/anomaly/TopupWeb$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/TopupWeb$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/TopupWeb;)V

    iput-object v1, p0, Lru/stalker/anomaly/TopupWeb;->timeout:Ljava/lang/Runnable;

    .line 90
    iput-object p3, p0, Lru/stalker/anomaly/TopupWeb;->host:Lru/stalker/anomaly/TopupWeb$Host;

    .line 91
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 92
    const-string v3, "https"

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 93
    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/TopupWeb;->origin:Ljava/lang/String;

    .line 94
    invoke-interface {p3}, Lru/stalker/anomaly/TopupWeb$Host;->context()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lru/stalker/anomaly/TopupWeb;->ctxJson:Ljava/lang/String;

    .line 96
    invoke-static {}, Lru/stalker/anomaly/TopupWeb;->separateWebDir()V

    .line 97
    new-instance p3, Landroid/webkit/WebView;

    invoke-direct {p3, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lru/stalker/anomaly/TopupWeb;->web:Landroid/webkit/WebView;

    const/4 p1, 0x0

    .line 98
    invoke-virtual {p3, p1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    const/4 v2, 0x2

    .line 99
    invoke-virtual {p3, v2}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 100
    invoke-virtual {p3, p1}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 101
    invoke-virtual {p3, p1}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    const/4 v2, 0x1

    .line 102
    invoke-virtual {p3, v2}, Landroid/webkit/WebView;->setHapticFeedbackEnabled(Z)V

    .line 103
    invoke-virtual {p3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    .line 104
    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 105
    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 106
    invoke-virtual {v3, p1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 107
    invoke-virtual {v3, p1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    const/16 v4, 0x64

    .line 108
    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 109
    invoke-virtual {v3, p1}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    const/4 p1, -0x1

    .line 110
    invoke-virtual {v3, p1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 111
    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 112
    new-instance v2, Lru/stalker/anomaly/TopupWeb$Bridge;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lru/stalker/anomaly/TopupWeb$Bridge;-><init>(Lru/stalker/anomaly/TopupWeb;Lru/stalker/anomaly/TopupWeb-IA;)V

    const-string v3, "Shop"

    invoke-virtual {p3, v2, v3}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    new-instance v2, Lru/stalker/anomaly/TopupWeb$1;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/TopupWeb$1;-><init>(Lru/stalker/anomaly/TopupWeb;)V

    invoke-virtual {p3, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 136
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, v2}, Lru/stalker/anomaly/TopupWeb;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-wide/16 v2, 0x1b58

    .line 137
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 138
    invoke-virtual {p3, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    .line 92
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "topupUi"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private fail(Ljava/lang/String;)V
    .locals 2

    .line 162
    iget-boolean v0, p0, Lru/stalker/anomaly/TopupWeb;->dead:Z

    if-eqz v0, :cond_0

    return-void

    .line 163
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u044f \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u0430\u0441\u044c: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TopupWeb"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    invoke-virtual {p0}, Lru/stalker/anomaly/TopupWeb;->destroy()V

    .line 165
    iget-object p1, p0, Lru/stalker/anomaly/TopupWeb;->host:Lru/stalker/anomaly/TopupWeb$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/TopupWeb$Host;->failed()V

    return-void
.end method

.method static separateWebDir()V
    .locals 3

    .line 79
    sget-boolean v0, Lru/stalker/anomaly/TopupWeb;->webDirSet:Z

    if-nez v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    .line 80
    sput-boolean v0, Lru/stalker/anomaly/TopupWeb;->webDirSet:Z

    .line 82
    :try_start_0
    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const/4 v2, -0x1

    goto :goto_0

    :cond_1
    const/16 v2, 0x3a

    .line 83
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    :goto_0
    if-lez v2, :cond_2

    add-int/2addr v2, v0

    .line 84
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/webkit/WebView;->setDataDirectorySuffix(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method balance(J)V
    .locals 3

    .line 143
    iget-boolean v0, p0, Lru/stalker/anomaly/TopupWeb;->dead:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 144
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb;->host:Lru/stalker/anomaly/TopupWeb$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/TopupWeb$Host;->context()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/TopupWeb;->ctxJson:Ljava/lang/String;

    .line 145
    iget-boolean v0, p0, Lru/stalker/anomaly/TopupWeb;->ready:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.shopEvent&&window.shopEvent(\'balance\',"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_1
    :goto_0
    return-void
.end method

.method destroy()V
    .locals 2

    .line 150
    iget-boolean v0, p0, Lru/stalker/anomaly/TopupWeb;->dead:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 151
    iput-boolean v0, p0, Lru/stalker/anomaly/TopupWeb;->dead:Z

    .line 152
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 154
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 155
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb;->web:Landroid/webkit/WebView;

    const-string v1, "Shop"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 156
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/TopupWeb;->removeView(Landroid/view/View;)V

    .line 157
    iget-object v0, p0, Lru/stalker/anomaly/TopupWeb;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-TopupWeb()V
    .locals 1

    .line 69
    const-string v0, "timeout"

    invoke-direct {p0, v0}, Lru/stalker/anomaly/TopupWeb;->fail(Ljava/lang/String;)V

    return-void
.end method
