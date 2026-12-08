.class public Lru/stalker/anomaly/PayActivity;
.super Landroid/app/Activity;
.source "PayActivity.java"


# static fields
.field private static final SLOW_MS:J = 0x3a98L

.field private static final STUCK_MS:J = 0x2328L

.field static final VPN_HINT:Ljava/lang/String; = "\u0412\u043a\u043b\u044e\u0447\u0451\u043d \u0412\u041f\u041d \u2014 \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0433\u043e \u0431\u0430\u043d\u043a\u0438 \u0438 \u0421\u0411\u041f \u0447\u0430\u0441\u0442\u043e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u044e\u0442\u0441\u044f. \u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0412\u041f\u041d \u043d\u0430 \u0432\u0440\u0435\u043c\u044f \u043e\u043f\u043b\u0430\u0442\u044b \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c\u00bb."


# instance fields
.field private progress:Landroid/widget/ProgressBar;

.field private shown:Z

.field private slowBar:Landroid/widget/LinearLayout;

.field private final slowCheck:Ljava/lang/Runnable;

.field private startUrl:Ljava/lang/String;

.field private final stuckCheck:Ljava/lang/Runnable;

.field private stuckHint:Landroid/widget/TextView;

.field private stuckPanel:Landroid/widget/LinearLayout;

.field private stuckText:Landroid/widget/TextView;

.field private touched:Z

.field private final ui:Landroid/os/Handler;

.field private vpn:Z

.field private web:Landroid/webkit/WebView;


# direct methods
.method static bridge synthetic -$$Nest$fgetprogress(Lru/stalker/anomaly/PayActivity;)Landroid/widget/ProgressBar;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/PayActivity;->progress:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lru/stalker/anomaly/PayActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/PayActivity;->shown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetweb(Lru/stalker/anomaly/PayActivity;)Landroid/webkit/WebView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputweb(Lru/stalker/anomaly/PayActivity;Landroid/webkit/WebView;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    return-void
.end method

.method static bridge synthetic -$$Nest$mpageShown(Lru/stalker/anomaly/PayActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/PayActivity;->pageShown()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mroute(Lru/stalker/anomaly/PayActivity;Landroid/net/Uri;)Z
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/PayActivity;->route(Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowStuck(Lru/stalker/anomaly/PayActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/PayActivity;->showStuck(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    .line 61
    new-instance v0, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/PayActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/PayActivity;->stuckCheck:Ljava/lang/Runnable;

    .line 68
    new-instance v0, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/PayActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/PayActivity;->slowCheck:Ljava/lang/Runnable;

    return-void
.end method

.method private dp(F)I
    .locals 2

    .line 435
    invoke-virtual {p0}, Lru/stalker/anomaly/PayActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private hideBars()V
    .locals 2

    .line 424
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 425
    invoke-virtual {p0}, Lru/stalker/anomaly/PayActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 426
    invoke-virtual {p0}, Lru/stalker/anomaly/PayActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 428
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 429
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$onCreate$4(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x8

    .line 144
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private openExternal(Landroid/net/Uri;)Z
    .locals 2

    .line 360
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 361
    const-string p1, "android.intent.category.BROWSABLE"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 362
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 363
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/PayActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method private openInBrowser()V
    .locals 2

    .line 348
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 349
    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->startUrl:Ljava/lang/String;

    .line 350
    :goto_1
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/PayActivity;->openExternal(Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 351
    const-string v0, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u043d\u0435 \u043d\u0430\u0448\u043b\u043e\u0441\u044c \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0430. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u00ab\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c\u00bb \u0438\u043b\u0438 \u0434\u0440\u0443\u0433\u0443\u044e \u0441\u0435\u0442\u044c."

    invoke-direct {p0, v0}, Lru/stalker/anomaly/PayActivity;->showStuck(Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 v0, -0x1

    .line 354
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/PayActivity;->setResult(I)V

    .line 355
    invoke-virtual {p0}, Lru/stalker/anomaly/PayActivity;->finish()V

    return-void
.end method

.method private pageShown()V
    .locals 2

    const/4 v0, 0x1

    .line 307
    iput-boolean v0, p0, Lru/stalker/anomaly/PayActivity;->shown:Z

    .line 308
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->stuckCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 309
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->progress:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 310
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private retry()V
    .locals 6

    .line 327
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    .line 328
    invoke-direct {p0}, Lru/stalker/anomaly/PayActivity;->openInBrowser()V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 331
    iput-boolean v0, p0, Lru/stalker/anomaly/PayActivity;->shown:Z

    .line 332
    invoke-static {p0}, Lru/stalker/anomaly/PayActivity;->vpnActive(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lru/stalker/anomaly/PayActivity;->vpn:Z

    .line 333
    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 334
    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 335
    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v3, p0, Lru/stalker/anomaly/PayActivity;->stuckCheck:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 336
    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 337
    const-string v3, "https://"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->reload()V

    goto :goto_0

    .line 338
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    iget-object v3, p0, Lru/stalker/anomaly/PayActivity;->startUrl:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 339
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v3, p0, Lru/stalker/anomaly/PayActivity;->stuckCheck:Ljava/lang/Runnable;

    const-wide/16 v4, 0x2328

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 340
    iput-boolean v0, p0, Lru/stalker/anomaly/PayActivity;->touched:Z

    .line 341
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 342
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->slowCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 343
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->slowCheck:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private route(Landroid/net/Uri;)Z
    .locals 4

    .line 372
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 373
    :goto_0
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    move-object v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    .line 374
    :goto_1
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 376
    :goto_2
    const-string v3, "stalker-mobile.ru"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    const-string v2, "/magazin/oplata"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "/donaty/spasibo"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    const/4 p1, -0x1

    .line 377
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/PayActivity;->setResult(I)V

    .line 378
    invoke-virtual {p0}, Lru/stalker/anomaly/PayActivity;->finish()V

    return v3

    .line 381
    :cond_4
    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 p1, 0x0

    return p1

    .line 382
    :cond_5
    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 385
    invoke-direct {p0, p1}, Lru/stalker/anomaly/PayActivity;->openExternal(Landroid/net/Uri;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "\u0411\u0430\u043d\u043a \u043e\u0442\u043a\u0440\u044b\u043b \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0443, \u043a\u043e\u0442\u043e\u0440\u0443\u044e \u043e\u043a\u043d\u043e \u043e\u043f\u043b\u0430\u0442\u044b \u043f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u043d\u0435 \u043c\u043e\u0436\u0435\u0442."

    invoke-direct {p0, p1}, Lru/stalker/anomaly/PayActivity;->showStuck(Ljava/lang/String;)V

    :cond_6
    return v3

    :cond_7
    const/4 v1, 0x0

    .line 389
    :try_start_0
    const-string v2, "intent"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    goto :goto_3

    :cond_8
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 390
    :goto_3
    const-string v2, "android.intent.category.BROWSABLE"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 391
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 392
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setSelector(Landroid/content/Intent;)V

    .line 393
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/PayActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 398
    :catch_0
    :try_start_1
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "browser_fallback_url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    if-eqz v1, :cond_9

    .line 400
    const-string p1, "https://"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    if-eqz p1, :cond_9

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_4

    .line 401
    :cond_9
    const-string p1, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0431\u0430\u043d\u043a\u0430 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435. \u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0439 \u0441\u043f\u043e\u0441\u043e\u0431 \u043e\u043f\u043b\u0430\u0442\u044b \u0438\u043b\u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043e\u043f\u043b\u0430\u0442\u0443 \u0432 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435."

    invoke-direct {p0, p1}, Lru/stalker/anomaly/PayActivity;->showStuck(Ljava/lang/String;)V

    :goto_4
    return v3
.end method

.method private showStuck(Ljava/lang/String;)V
    .locals 3

    .line 314
    invoke-virtual {p0}, Lru/stalker/anomaly/PayActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 315
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->stuckCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 316
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->stuckText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 317
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 319
    :cond_1
    iget-boolean p1, p0, Lru/stalker/anomaly/PayActivity;->vpn:Z

    const/4 v1, 0x0

    if-nez p1, :cond_3

    invoke-static {p0}, Lru/stalker/anomaly/PayActivity;->vpnActive(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move p1, v1

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, 0x1

    .line 320
    :goto_1
    iget-object v2, p0, Lru/stalker/anomaly/PayActivity;->stuckHint:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    const-string p1, "\u0412\u043a\u043b\u044e\u0447\u0451\u043d \u0412\u041f\u041d \u2014 \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0433\u043e \u0431\u0430\u043d\u043a\u0438 \u0438 \u0421\u0411\u041f \u0447\u0430\u0441\u0442\u043e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u044e\u0442\u0441\u044f. \u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0412\u041f\u041d \u043d\u0430 \u0432\u0440\u0435\u043c\u044f \u043e\u043f\u043b\u0430\u0442\u044b \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c\u00bb.\n\u0418\u043b\u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043e\u043f\u043b\u0430\u0442\u0443 \u0432 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u2014 \u0436\u0435\u0442\u043e\u043d\u044b \u043f\u0440\u0438\u0434\u0443\u0442 \u0441\u0430\u043c\u0438, \u043a\u0430\u043a \u0442\u043e\u043b\u044c\u043a\u043e \u043f\u043b\u0430\u0442\u0451\u0436 \u043f\u0440\u043e\u0439\u0434\u0451\u0442."

    goto :goto_2

    .line 321
    :cond_4
    const-string p1, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043e\u043f\u043b\u0430\u0442\u0443 \u0432 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u2014 \u0436\u0435\u0442\u043e\u043d\u044b \u043f\u0440\u0438\u0434\u0443\u0442 \u0441\u0430\u043c\u0438, \u043a\u0430\u043a \u0442\u043e\u043b\u044c\u043a\u043e \u043f\u043b\u0430\u0442\u0451\u0436 \u043f\u0440\u043e\u0439\u0434\u0451\u0442. \u0415\u0441\u043b\u0438 \u0432\u043a\u043b\u044e\u0447\u0451\u043d \u0412\u041f\u041d \u2014 \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0435\u0433\u043e."

    .line 320
    :goto_2
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 322
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 323
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private stuckButton(Ljava/lang/String;ZILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 282
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 283
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41700000    # 15.0f

    .line 284
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 285
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    .line 286
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41900000    # 18.0f

    .line 287
    invoke-direct {p0, p1}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 288
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 289
    invoke-direct {p0, v1}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    .line 291
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const p2, -0xf4f4f8

    .line 292
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 294
    :cond_0
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 295
    invoke-direct {p0, p2}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result p2

    invoke-virtual {p1, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 296
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 298
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 299
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 301
    invoke-direct {p0, v1}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result p2

    invoke-direct {p0, v1}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result p3

    invoke-virtual {p1, p2, v2, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 302
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static vpnActive(Landroid/content/Context;)Z
    .locals 7

    const/4 v0, 0x0

    .line 77
    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-nez p0, :cond_0

    return v0

    .line 79
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    .line 80
    :cond_1
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v1

    :goto_0
    const/4 v2, 0x4

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 81
    invoke-virtual {v1, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_2

    return v3

    .line 82
    :cond_2
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v1

    array-length v4, v1

    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_4

    aget-object v6, v1, v5

    .line 83
    invoke-virtual {p0, v6}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 84
    invoke-virtual {v6, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v6, :cond_3

    return v3

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catch_0
    :cond_4
    return v0
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-anomaly-PayActivity()V
    .locals 1

    .line 61
    iget-boolean v0, p0, Lru/stalker/anomaly/PayActivity;->shown:Z

    if-nez v0, :cond_0

    const-string v0, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u043e\u043f\u043b\u0430\u0442\u044b \u0434\u043e\u043b\u0433\u043e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f."

    invoke-direct {p0, v0}, Lru/stalker/anomaly/PayActivity;->showStuck(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-anomaly-PayActivity()V
    .locals 2

    .line 69
    iget-boolean v0, p0, Lru/stalker/anomaly/PayActivity;->touched:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/PayActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$10$ru-stalker-anomaly-PayActivity(Landroid/view/View;)V
    .locals 1

    .line 269
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$onCreate$2$ru-stalker-anomaly-PayActivity(Landroid/view/View;)V
    .locals 0

    .line 123
    invoke-direct {p0}, Lru/stalker/anomaly/PayActivity;->openInBrowser()V

    return-void
.end method

.method synthetic lambda$onCreate$3$ru-stalker-anomaly-PayActivity(Landroid/view/View;)V
    .locals 0

    .line 132
    invoke-virtual {p0}, Lru/stalker/anomaly/PayActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$5$ru-stalker-anomaly-PayActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 217
    iget-boolean p1, p0, Lru/stalker/anomaly/PayActivity;->touched:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 218
    iput-boolean p1, p0, Lru/stalker/anomaly/PayActivity;->touched:Z

    .line 219
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lru/stalker/anomaly/PayActivity;->slowCheck:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$onCreate$6$ru-stalker-anomaly-PayActivity(Landroid/view/View;)V
    .locals 0

    .line 235
    invoke-direct {p0}, Lru/stalker/anomaly/PayActivity;->openInBrowser()V

    return-void
.end method

.method synthetic lambda$onCreate$7$ru-stalker-anomaly-PayActivity(Landroid/view/View;)V
    .locals 1

    .line 242
    iget-object p1, p0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$onCreate$8$ru-stalker-anomaly-PayActivity(Landroid/view/View;)V
    .locals 0

    .line 267
    invoke-direct {p0}, Lru/stalker/anomaly/PayActivity;->openInBrowser()V

    return-void
.end method

.method synthetic lambda$onCreate$9$ru-stalker-anomaly-PayActivity(Landroid/view/View;)V
    .locals 0

    .line 268
    invoke-direct {p0}, Lru/stalker/anomaly/PayActivity;->retry()V

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 407
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 408
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    return-void

    .line 409
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v0, p0

    .line 93
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 94
    invoke-virtual {v0}, Lru/stalker/anomaly/PayActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "url"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 95
    const-string v2, "https://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 99
    :cond_0
    iput-object v1, v0, Lru/stalker/anomaly/PayActivity;->startUrl:Ljava/lang/String;

    .line 100
    invoke-static {v0}, Lru/stalker/anomaly/PayActivity;->vpnActive(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, v0, Lru/stalker/anomaly/PayActivity;->vpn:Z

    .line 101
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 102
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, -0xf4f4f8

    .line 103
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 104
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 105
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 106
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v8, 0x41800000    # 16.0f

    .line 107
    invoke-direct {v0, v8}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v9

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v11

    invoke-virtual {v5, v9, v6, v11, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    sget-object v11, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v12, -0xeaebf1

    const v13, -0xf2f3f7

    filled-new-array {v12, v13}, [I

    move-result-object v12

    invoke-direct {v9, v11, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 109
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {v0}, Lru/stalker/anomaly/PayActivity;->getIntent()Landroid/content/Intent;

    move-result-object v11

    const-string v12, "title"

    invoke-virtual {v11, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1

    goto :goto_0

    .line 111
    :cond_1
    const-string v11, "\u041e\u043f\u043b\u0430\u0442\u0430 \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    :goto_0
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, -0x203615

    .line 112
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 113
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 114
    sget-object v12, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 115
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 117
    const-string v12, "\u0412 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435"

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v12, -0x267fc9

    .line 118
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41700000    # 15.0f

    .line 119
    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 120
    sget-object v14, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v14, 0x11

    .line 121
    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v11, 0x41600000    # 14.0f

    .line 122
    invoke-direct {v0, v11}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v11}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v7

    invoke-virtual {v9, v8, v6, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 123
    new-instance v7, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda0;

    invoke-direct {v7, v0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/PayActivity;)V

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 126
    const-string v9, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 128
    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 129
    sget-object v9, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 130
    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 131
    invoke-direct {v0, v11}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v11}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v15

    invoke-virtual {v7, v9, v6, v15, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 132
    new-instance v9, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda1;

    invoke-direct {v9, v0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/PayActivity;)V

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42300000    # 44.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    iget-boolean v5, v0, Lru/stalker/anomaly/PayActivity;->vpn:Z

    const/high16 v7, 0x41500000    # 13.0f

    if-eqz v5, :cond_2

    .line 137
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 138
    const-string v9, "\u0412\u043a\u043b\u044e\u0447\u0451\u043d \u0412\u041f\u041d \u2014 \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0433\u043e \u0431\u0430\u043d\u043a\u0438 \u0438 \u0421\u0411\u041f \u0447\u0430\u0441\u0442\u043e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u044e\u0442\u0441\u044f. \u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0412\u041f\u041d \u043d\u0430 \u0432\u0440\u0435\u043c\u044f \u043e\u043f\u043b\u0430\u0442\u044b \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c\u00bb."

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 140
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 141
    sget-object v4, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 142
    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 143
    invoke-direct {v0, v11}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v10}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v11}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v10}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v7

    invoke-virtual {v5, v4, v9, v15, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 144
    new-instance v4, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    :cond_2
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 149
    new-instance v5, Landroid/webkit/WebView;

    invoke-direct {v5, v0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    .line 150
    invoke-virtual {v5}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v5

    .line 151
    invoke-virtual {v5, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 152
    invoke-virtual {v5, v3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 154
    invoke-virtual {v5, v6}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 155
    invoke-virtual {v5, v6}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 156
    invoke-virtual {v5, v6}, Landroid/webkit/WebSettings;->setGeolocationEnabled(Z)V

    .line 157
    invoke-virtual {v5, v3}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 161
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v5

    .line 162
    invoke-virtual {v5, v3}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 163
    iget-object v7, v0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v5, v7, v3}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 165
    :catch_0
    new-instance v5, Landroid/widget/ProgressBar;

    invoke-direct {v5, v0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/PayActivity;->progress:Landroid/widget/ProgressBar;

    .line 166
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    new-instance v7, Lru/stalker/anomaly/PayActivity$1;

    invoke-direct {v7, v0}, Lru/stalker/anomaly/PayActivity$1;-><init>(Lru/stalker/anomaly/PayActivity;)V

    invoke-virtual {v5, v7}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 208
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    new-instance v7, Lru/stalker/anomaly/PayActivity$2;

    invoke-direct {v7, v0}, Lru/stalker/anomaly/PayActivity$2;-><init>(Lru/stalker/anomaly/PayActivity;)V

    invoke-virtual {v5, v7}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 214
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->progress:Landroid/widget/ProgressBar;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v9, 0x42400000    # 48.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v9}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v9

    invoke-direct {v7, v15, v9, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    new-instance v7, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda3;

    invoke-direct {v7, v0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/PayActivity;)V

    invoke-virtual {v5, v7}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 223
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    .line 224
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 225
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 226
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    const v7, -0xfeaebf0

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 227
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    const/high16 v7, 0x41800000    # 16.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v9

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v7}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v7}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v8

    invoke-virtual {v5, v9, v15, v10, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 228
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 229
    iget-boolean v8, v0, Lru/stalker/anomaly/PayActivity;->vpn:Z

    if-eqz v8, :cond_3

    const-string v8, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u043e\u043f\u043b\u0430\u0442\u044b \u0433\u0440\u0443\u0437\u0438\u0442\u0441\u044f \u0434\u043e\u043b\u0433\u043e? \u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0412\u041f\u041d \u0438\u043b\u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0435\u0451 \u0432 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430."

    goto :goto_1

    .line 230
    :cond_3
    const-string v8, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u043e\u043f\u043b\u0430\u0442\u044b \u0433\u0440\u0443\u0437\u0438\u0442\u0441\u044f \u0434\u043e\u043b\u0433\u043e? \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0435\u0451 \u0432 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430."

    .line 229
    :goto_1
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v8, -0x203615

    .line 231
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 232
    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 233
    sget-object v8, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 234
    iget-object v8, v0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v6, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    new-instance v8, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda4;

    invoke-direct {v8, v0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/PayActivity;)V

    const-string v9, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0432 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435"

    invoke-direct {v0, v9, v3, v12, v8}, Lru/stalker/anomaly/PayActivity;->stuckButton(Ljava/lang/String;ZILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 237
    const-string v8, "\u2715"

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v8, -0x5c637a

    .line 238
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41900000    # 18.0f

    .line 239
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 240
    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v10, 0x41400000    # 12.0f

    .line 241
    invoke-direct {v0, v10}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v15

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v7}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v12}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v12

    invoke-virtual {v5, v15, v6, v7, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 242
    new-instance v6, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda5;

    invoke-direct {v6, v0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/PayActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    iget-object v6, v0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 245
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->slowBar:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v12, 0x50

    const/4 v15, -0x1

    invoke-direct {v7, v15, v13, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    .line 247
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 248
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 249
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    const v7, -0xdf4f4f8

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 250
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v10}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v12

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v10}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v10

    invoke-virtual {v5, v7, v12, v15, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 251
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 252
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckText:Landroid/widget/TextView;

    const v7, -0x203615

    .line 253
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 254
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckText:Landroid/widget/TextView;

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 255
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckText:Landroid/widget/TextView;

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 256
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckText:Landroid/widget/TextView;

    sget-object v7, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 257
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/PayActivity;->stuckText:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckHint:Landroid/widget/TextView;

    .line 259
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 260
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckHint:Landroid/widget/TextView;

    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 261
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckHint:Landroid/widget/TextView;

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 262
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckHint:Landroid/widget/TextView;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v11}, Lru/stalker/anomaly/PayActivity;->dp(F)I

    move-result v8

    const/4 v10, 0x0

    invoke-virtual {v5, v10, v7, v10, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 263
    iget-object v5, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/PayActivity;->stuckHint:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 265
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 266
    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 267
    new-instance v7, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda6;

    invoke-direct {v7, v0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/PayActivity;)V

    const v8, -0x267fc9

    invoke-direct {v0, v9, v3, v8, v7}, Lru/stalker/anomaly/PayActivity;->stuckButton(Ljava/lang/String;ZILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    new-instance v3, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/PayActivity;)V

    const-string v7, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"

    invoke-direct {v0, v7, v10, v8, v3}, Lru/stalker/anomaly/PayActivity;->stuckButton(Ljava/lang/String;ZILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 269
    new-instance v3, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/PayActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/PayActivity;)V

    const-string v7, "\u041f\u043e\u0434\u043e\u0436\u0434\u0430\u0442\u044c"

    invoke-direct {v0, v7, v10, v8, v3}, Lru/stalker/anomaly/PayActivity;->stuckButton(Ljava/lang/String;ZILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 270
    iget-object v3, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    iget-object v3, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 272
    iget-object v3, v0, Lru/stalker/anomaly/PayActivity;->stuckPanel:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v15, -0x1

    invoke-direct {v5, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v3, v15, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    invoke-virtual {v0, v2}, Lru/stalker/anomaly/PayActivity;->setContentView(Landroid/view/View;)V

    .line 275
    invoke-direct {v0}, Lru/stalker/anomaly/PayActivity;->hideBars()V

    .line 276
    iget-object v2, v0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v2, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 277
    iget-object v1, v0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v2, v0, Lru/stalker/anomaly/PayActivity;->stuckCheck:Ljava/lang/Runnable;

    const-wide/16 v3, 0x2328

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 278
    iget-object v1, v0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v2, v0, Lru/stalker/anomaly/PayActivity;->slowCheck:Ljava/lang/Runnable;

    const-wide/16 v3, 0x3a98

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 96
    :cond_4
    :goto_2
    invoke-virtual {v0}, Lru/stalker/anomaly/PayActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 413
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->stuckCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 414
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/PayActivity;->slowCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 415
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 416
    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 417
    iget-object v0, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    .line 418
    iput-object v0, p0, Lru/stalker/anomaly/PayActivity;->web:Landroid/webkit/WebView;

    .line 420
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
