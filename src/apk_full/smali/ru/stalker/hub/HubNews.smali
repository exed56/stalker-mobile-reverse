.class public final Lru/stalker/hub/HubNews;
.super Ljava/lang/Object;
.source "HubNews.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/hub/HubNews$Item;,
        Lru/stalker/hub/HubNews$Button;,
        Lru/stalker/hub/HubNews$Actions;
    }
.end annotation


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "news"

.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field static final EXTRA:Ljava/lang/String; = "hub_news"

.field private static final NOTIFICATION_BASE:I = 0x13ec

.field static final URL_API:Ljava/lang/String; = "https://stalker-mobile.ru/api/broadcast"

.field private static final shownThisLaunch:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smpx(FF)I
    .locals 0

    invoke-static {p0, p1}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    .line 73
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/HubNews;->COND:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    .line 74
    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/HubNews;->COND_REG:Landroid/graphics/Typeface;

    .line 165
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lru/stalker/hub/HubNews;->shownThisLaunch:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appIconBitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 4

    .line 551
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 552
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x42800000    # 64.0f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 553
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 554
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, 0x0

    .line 555
    invoke-virtual {v0, v3, v3, p0, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 556
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static enc(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 618
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    :cond_0
    :try_start_0
    const-string v1, "UTF-8"

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method static fetch(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lru/stalker/hub/HubNews$Item;",
            ">;"
        }
    .end annotation

    .line 100
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 101
    invoke-static {p0}, Lru/stalker/hub/HubNews;->version(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/hub/HubNews;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/hub/HubNews;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 102
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "gpu_renderer"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/hub/HubNews;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "?v="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&dev="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&gpu="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&sdk="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 103
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :catch_0
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 104
    invoke-static {v1}, Lru/stalker/hub/HubNews;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://stalker-mobile.ru/api/broadcast"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&g="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/hub/HubNews;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 107
    :cond_1
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "items"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_1
    if-eqz v1, :cond_0

    .line 108
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 109
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/hub/HubNews;->parse(Lorg/json/JSONObject;)Lru/stalker/hub/HubNews$Item;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 110
    iget v4, v3, Lru/stalker/hub/HubNews$Item;->id:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    iget v4, v3, Lru/stalker/hub/HubNews$Item;->id:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 114
    :cond_3
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 115
    new-instance p1, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda6;

    invoke-direct {p1}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p0
.end method

.method static fetchAsync(Landroid/content/Context;Ljava/util/List;Ljava/util/function/Consumer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Lru/stalker/hub/HubNews$Item;",
            ">;>;)V"
        }
    .end annotation

    .line 145
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 146
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 147
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1, v0, p2}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;Ljava/util/List;Landroid/os/Handler;Ljava/util/function/Consumer;)V

    const-string p0, "hub-news"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 151
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static firstLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 543
    const-string p0, ""

    return-object p0

    :cond_0
    const/16 v0, 0xa

    .line 544
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    return-object p0

    :cond_1
    const/4 v1, 0x0

    .line 545
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static get(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    .line 566
    :try_start_0
    invoke-static {p0}, Lru/stalker/hub/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v1, 0x2710

    .line 567
    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x3a98

    .line 568
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 569
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_1

    if-eqz p0, :cond_0

    .line 575
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-object v0

    .line 570
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-static {v1, v2}, Lru/stalker/hub/HubNews;->readBytes(Ljava/io/InputStream;I)[B

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 571
    :cond_2
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v0, v2

    :goto_0
    if-eqz p0, :cond_3

    .line 575
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object v4, v0

    move-object v0, p0

    move-object p0, v4

    :goto_1
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 576
    :cond_4
    throw v0

    :catch_0
    move-object p0, v0

    :catch_1
    if-eqz p0, :cond_5

    .line 575
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    return-object v0
.end method

.method private static hideBars(Landroid/view/Window;)V
    .locals 3

    const/16 v0, 0x400

    .line 480
    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    .line 481
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/16 v2, 0x1e

    if-lt v0, v1, :cond_1

    .line 482
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 483
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v2, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 484
    :goto_0
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 485
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 487
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_3

    const/4 v0, 0x0

    .line 488
    invoke-virtual {p0, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 489
    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 491
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    or-int/2addr v0, v1

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v0, 0x2

    .line 492
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_2
    return-void

    .line 495
    :cond_3
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method static isDue(Lru/stalker/hub/HubNews$Item;)Z
    .locals 6

    .line 173
    iget-object v0, p0, Lru/stalker/hub/HubNews$Item;->show:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const-string v1, "every_launch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_2

    const-string v1, "until_clicked"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 176
    invoke-static {}, Lru/stalker/hub/HubNews;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    iget p0, p0, Lru/stalker/hub/HubNews$Item;->id:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "bc_seen_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    .line 175
    :cond_0
    invoke-static {}, Lru/stalker/hub/HubNews;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    iget v3, p0, Lru/stalker/hub/HubNews$Item;->id:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "bc_clicked_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lru/stalker/hub/HubNews;->shownThisLaunch:Ljava/util/Set;

    iget p0, p0, Lru/stalker/hub/HubNews$Item;->id:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v2

    :cond_1
    return v1

    .line 174
    :cond_2
    sget-object v0, Lru/stalker/hub/HubNews;->shownThisLaunch:Ljava/util/Set;

    iget p0, p0, Lru/stalker/hub/HubNews$Item;->id:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0
.end method

.method static isWindow(Lru/stalker/hub/HubNews$Item;)Z
    .locals 2

    .line 160
    const-string v0, "dialog"

    iget-object v1, p0, Lru/stalker/hub/HubNews$Item;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "important"

    iget-object p0, p0, Lru/stalker/hub/HubNews$Item;->kind:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$fetch$0(Lru/stalker/hub/HubNews$Item;Lru/stalker/hub/HubNews$Item;)I
    .locals 0

    .line 115
    iget p1, p1, Lru/stalker/hub/HubNews$Item;->id:I

    iget p0, p0, Lru/stalker/hub/HubNews$Item;->id:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$fetchAsync$1(Ljava/util/function/Consumer;Ljava/util/List;)V
    .locals 0

    .line 150
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$fetchAsync$2(Landroid/content/Context;Ljava/util/List;Landroid/os/Handler;Ljava/util/function/Consumer;)V
    .locals 2

    .line 148
    invoke-static {p0, p1}, Lru/stalker/hub/HubNews;->fetch(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 149
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/hub/HubNews$Item;

    iget-object v1, v0, Lru/stalker/hub/HubNews$Item;->imageUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lru/stalker/hub/HubNews;->isWindow(Lru/stalker/hub/HubNews$Item;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lru/stalker/hub/HubNews;->isDue(Lru/stalker/hub/HubNews$Item;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lru/stalker/hub/HubNews$Item;->imageUrl:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/hub/HubNews;->loadImage(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/hub/HubNews$Item;->image:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 150
    :cond_1
    new-instance p1, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda9;

    invoke-direct {p1, p3, p0}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda9;-><init>(Ljava/util/function/Consumer;Ljava/util/List;)V

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$report$9(ILjava/lang/String;)V
    .locals 4

    const-string v0, "{\"id\":"

    const/4 v1, 0x0

    .line 508
    :try_start_0
    const-string v2, "https://stalker-mobile.ru/api/broadcast"

    invoke-static {v2}, Lru/stalker/hub/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const/16 v2, 0x1f40

    .line 509
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 510
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 511
    const-string v2, "POST"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 512
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 513
    const-string v2, "Content-Type"

    const-string v3, "application/json"

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"event\":\""

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\"}"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 515
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 516
    :cond_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v1, :cond_3

    .line 519
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    :catchall_0
    move-exception p0

    if-eqz p1, :cond_1

    .line 515
    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    if-eqz v1, :cond_2

    .line 519
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 520
    :cond_2
    throw p0

    :catch_0
    if-eqz v1, :cond_3

    .line 519
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    return-void
.end method

.method static synthetic lambda$show$3(Landroid/app/Dialog;Lru/stalker/hub/HubNews$Item;Lru/stalker/hub/HubNews$Actions;Ljava/lang/String;)V
    .locals 0

    .line 345
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    const/4 p0, 0x1

    .line 346
    invoke-static {p1, p0}, Lru/stalker/hub/HubNews;->markClicked(Lru/stalker/hub/HubNews$Item;Z)V

    .line 347
    const-string p0, "app:"

    invoke-virtual {p3, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    invoke-virtual {p3, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Lru/stalker/hub/HubNews$Actions;->app(Ljava/lang/String;)V

    return-void

    .line 348
    :cond_0
    invoke-interface {p2, p3}, Lru/stalker/hub/HubNews$Actions;->url(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$show$4(Landroid/app/Dialog;Lru/stalker/hub/HubNews$Button;Lru/stalker/hub/HubNews$Item;Lru/stalker/hub/HubNews$Actions;Landroid/view/View;)V
    .locals 0

    .line 407
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 408
    iget-object p0, p1, Lru/stalker/hub/HubNews$Button;->url:Ljava/lang/String;

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    iget-object p0, p1, Lru/stalker/hub/HubNews$Button;->url:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 409
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    xor-int/lit8 p4, p1, 0x1

    .line 410
    invoke-static {p2, p4}, Lru/stalker/hub/HubNews;->markClicked(Lru/stalker/hub/HubNews$Item;Z)V

    .line 411
    const-string p2, "app:"

    invoke-virtual {p0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p0}, Lru/stalker/hub/HubNews$Actions;->app(Ljava/lang/String;)V

    return-void

    :cond_1
    if-nez p1, :cond_2

    .line 412
    invoke-interface {p3, p0}, Lru/stalker/hub/HubNews$Actions;->url(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method static synthetic lambda$show$5(Lru/stalker/hub/HubNews$Item;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    const/4 p2, 0x0

    .line 441
    invoke-static {p0, p2}, Lru/stalker/hub/HubNews;->markClicked(Lru/stalker/hub/HubNews$Item;Z)V

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$show$6(ZLru/stalker/hub/HubNews$Item;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    .line 450
    invoke-static {p1, p0}, Lru/stalker/hub/HubNews;->markClicked(Lru/stalker/hub/HubNews$Item;Z)V

    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$show$7(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$show$8(Landroid/view/Window;Landroid/widget/FrameLayout;Landroid/content/DialogInterface;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 468
    invoke-static {p0}, Lru/stalker/hub/HubNews;->hideBars(Landroid/view/Window;)V

    const/16 p2, 0x8

    .line 469
    invoke-virtual {p0, p2}, Landroid/view/Window;->clearFlags(I)V

    .line 471
    :cond_0
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0xdc

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static loadImage(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 7

    .line 580
    const-string v0, "https://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "http://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object v1

    .line 583
    :cond_0
    :try_start_0
    invoke-static {p0}, Lru/stalker/hub/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v0, 0x1f40

    .line 584
    :try_start_1
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x2ee0

    .line 585
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 586
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v2, 0xc8

    if-eq v0, v2, :cond_2

    if-eqz p0, :cond_1

    .line 600
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    return-object v1

    .line 587
    :cond_2
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const/high16 v2, 0x600000

    invoke-static {v0, v2}, Lru/stalker/hub/HubNews;->readBytes(Ljava/io/InputStream;I)[B

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v0, :cond_4

    if-eqz p0, :cond_3

    .line 600
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    return-object v1

    .line 589
    :cond_4
    :try_start_3
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    .line 590
    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 591
    array-length v4, v0

    const/4 v5, 0x0

    invoke-static {v0, v5, v4, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 593
    :goto_0
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v4, v3

    const/16 v6, 0x640

    if-gt v4, v6, :cond_7

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v4, v3

    if-le v4, v6, :cond_5

    goto :goto_1

    .line 594
    :cond_5
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 595
    iput v3, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 596
    array-length v3, v0

    invoke-static {v0, v5, v3, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p0, :cond_6

    .line 600
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    return-object v0

    :cond_7
    :goto_1
    mul-int/lit8 v3, v3, 0x2

    goto :goto_0

    :catchall_0
    move-object p0, v1

    :catchall_1
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_8
    return-object v1
.end method

.method static loadImageInto(Lru/stalker/hub/HubNews$Item;)V
    .locals 1

    .line 156
    iget-object v0, p0, Lru/stalker/hub/HubNews$Item;->imageUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/hub/HubNews$Item;->image:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/hub/HubNews$Item;->imageUrl:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/hub/HubNews;->loadImage(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/hub/HubNews$Item;->image:Landroid/graphics/Bitmap;

    :cond_0
    return-void
.end method

.method static markClicked(Lru/stalker/hub/HubNews$Item;Z)V
    .locals 4

    .line 188
    invoke-static {}, Lru/stalker/hub/HubNews;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lru/stalker/hub/HubNews$Item;->id:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bc_clicked_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p1, :cond_0

    .line 189
    iget p0, p0, Lru/stalker/hub/HubNews$Item;->id:I

    const-string p1, "clicked"

    invoke-static {p0, p1}, Lru/stalker/hub/HubNews;->report(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method static markNotified(Lru/stalker/hub/HubNews$Item;)V
    .locals 3

    .line 253
    invoke-static {}, Lru/stalker/hub/HubNews;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget p0, p0, Lru/stalker/hub/HubNews$Item;->id:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bc_notified_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static markShown(Lru/stalker/hub/HubNews$Item;)V
    .locals 5

    .line 181
    sget-object v0, Lru/stalker/hub/HubNews;->shownThisLaunch:Ljava/util/Set;

    iget v1, p0, Lru/stalker/hub/HubNews$Item;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 182
    iget v2, p0, Lru/stalker/hub/HubNews$Item;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 183
    invoke-static {}, Lru/stalker/hub/HubNews;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v2, p0, Lru/stalker/hub/HubNews$Item;->id:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "bc_seen_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-nez v1, :cond_0

    .line 184
    iget p0, p0, Lru/stalker/hub/HubNews$Item;->id:I

    const-string v0, "shown"

    invoke-static {p0, v0}, Lru/stalker/hub/HubNews;->report(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method static notifyItems(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lru/stalker/hub/HubNews$Item;",
            ">;)",
            "Ljava/util/List<",
            "Lru/stalker/hub/HubNews$Item;",
            ">;"
        }
    .end annotation

    .line 205
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 206
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 207
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/hub/HubNews$Item;

    .line 208
    iget-object v4, v3, Lru/stalker/hub/HubNews$Item;->kind:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {}, Lru/stalker/hub/HubNews;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    iget v5, v3, Lru/stalker/hub/HubNews$Item;->id:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bc_notified_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_8

    .line 209
    invoke-virtual {v2}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v4

    if-nez v4, :cond_2

    goto/16 :goto_4

    .line 214
    :cond_2
    new-instance v4, Landroid/app/NotificationChannel;

    const-string v5, "\u041d\u043e\u0432\u043e\u0441\u0442\u0438"

    const/4 v8, 0x3

    const-string v9, "news"

    invoke-direct {v4, v9, v5, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 215
    const-string v5, "\u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u043e\u0442 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0430 Stalker Mobile"

    invoke-virtual {v4, v5}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 216
    invoke-virtual {v2, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 218
    iget-object v4, v3, Lru/stalker/hub/HubNews$Item;->buttons:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, 0x0

    goto :goto_1

    :cond_3
    iget-object v4, v3, Lru/stalker/hub/HubNews$Item;->buttons:Ljava/util/List;

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/hub/HubNews$Button;

    iget-object v4, v4, Lru/stalker/hub/HubNews$Button;->url:Ljava/lang/String;

    :goto_1
    if-eqz v4, :cond_5

    .line 220
    const-string v5, "https://"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "http://"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 221
    :cond_4
    new-instance v5, Landroid/content/Intent;

    const-string v6, "android.intent.action.VIEW"

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v5, v6, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_2

    .line 223
    :cond_5
    new-instance v4, Landroid/content/Intent;

    const-class v5, Lru/stalker/hub/HubActivity;

    invoke-direct {v4, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "hub_news"

    iget-object v6, v3, Lru/stalker/hub/HubNews$Item;->json:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    const/high16 v5, 0x24000000

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v5

    :goto_2
    const/high16 v4, 0x10000000

    .line 224
    invoke-virtual {v5, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 225
    iget v4, v3, Lru/stalker/hub/HubNews$Item;->id:I

    add-int/lit16 v4, v4, 0x13ec

    const/high16 v6, 0xc000000

    invoke-static {p0, v4, v5, v6}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 227
    new-instance v5, Landroid/app/Notification$Builder;

    invoke-direct {v5, p0, v9}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v6, 0x7f010b5f

    .line 230
    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v6

    const v8, -0x175cc6

    .line 231
    invoke-virtual {v6, v8}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 232
    invoke-static {p0}, Lru/stalker/hub/HubNews;->appIconBitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 233
    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    .line 235
    :cond_6
    iget-object v6, v3, Lru/stalker/hub/HubNews$Item;->body:Ljava/lang/String;

    invoke-static {v6}, Lru/stalker/hub/HubNews;->plain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 236
    iget-object v8, v3, Lru/stalker/hub/HubNews$Item;->title:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_7

    const-string v8, "S.T.A.L.K.E.R"

    goto :goto_3

    :cond_7
    iget-object v8, v3, Lru/stalker/hub/HubNews$Item;->title:Ljava/lang/String;

    invoke-static {v8}, Lru/stalker/hub/HubNews;->plain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_3
    invoke-virtual {v5, v8}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v8

    .line 237
    invoke-static {v6}, Lru/stalker/hub/HubNews;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v8

    new-instance v9, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v9}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 238
    invoke-virtual {v9, v6}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v6

    .line 239
    invoke-virtual {v6, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v4

    const/4 v6, 0x1

    .line 240
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 242
    :try_start_0
    iget v4, v3, Lru/stalker/hub/HubNews$Item;->id:I

    add-int/lit16 v4, v4, 0x13ec

    invoke-virtual {v5}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 243
    invoke-static {}, Lru/stalker/hub/HubNews;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    iget v5, v3, Lru/stalker/hub/HubNews$Item;->id:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 244
    iget v4, v3, Lru/stalker/hub/HubNews$Item;->id:I

    const-string v5, "shown"

    invoke-static {v4, v5}, Lru/stalker/hub/HubNews;->report(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 246
    :catch_0
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 210
    :cond_8
    :goto_4
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    return-object v0
.end method

.method public static notifyPending(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 196
    invoke-static {p0, v0}, Lru/stalker/hub/HubNews;->playerGames(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lru/stalker/hub/HubNews;->fetch(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lru/stalker/hub/HubNews;->notifyItems(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    return-void
.end method

.method static parse(Lorg/json/JSONObject;)Lru/stalker/hub/HubNews$Item;
    .locals 7

    .line 120
    new-instance v0, Lru/stalker/hub/HubNews$Item;

    invoke-direct {v0}, Lru/stalker/hub/HubNews$Item;-><init>()V

    .line 121
    const-string v1, "id"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lru/stalker/hub/HubNews$Item;->id:I

    .line 122
    iget v1, v0, Lru/stalker/hub/HubNews$Item;->id:I

    if-gez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 123
    :cond_0
    const-string v1, "kind"

    const-string v2, "dialog"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/hub/HubNews$Item;->kind:Ljava/lang/String;

    .line 124
    const-string v1, "show"

    const-string v2, "once"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/hub/HubNews$Item;->show:Ljava/lang/String;

    .line 125
    const-string v1, "title"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/hub/HubNews$Item;->title:Ljava/lang/String;

    .line 126
    const-string v1, "body"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/hub/HubNews$Item;->body:Ljava/lang/String;

    .line 127
    const-string v1, "rich"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/hub/HubNews$Item;->rich:Ljava/lang/String;

    .line 128
    const-string v1, "image_url"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/hub/HubNews$Item;->imageUrl:Ljava/lang/String;

    .line 129
    const-string v1, "null"

    iget-object v3, v0, Lru/stalker/hub/HubNews$Item;->imageUrl:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iput-object v2, v0, Lru/stalker/hub/HubNews$Item;->imageUrl:Ljava/lang/String;

    .line 130
    :cond_1
    const-string v1, "buttons"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v3, 0x0

    :goto_0
    if-eqz v1, :cond_4

    .line 131
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    iget-object v4, v0, Lru/stalker/hub/HubNews$Item;->buttons:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x3

    if-ge v4, v5, :cond_4

    .line 132
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 134
    :cond_2
    new-instance v5, Lru/stalker/hub/HubNews$Button;

    invoke-direct {v5}, Lru/stalker/hub/HubNews$Button;-><init>()V

    .line 135
    const-string v6, "text"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lru/stalker/hub/HubNews$Button;->text:Ljava/lang/String;

    .line 136
    const-string v6, "url"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lru/stalker/hub/HubNews$Button;->url:Ljava/lang/String;

    .line 137
    iget-object v4, v5, Lru/stalker/hub/HubNews$Button;->text:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, v0, Lru/stalker/hub/HubNews$Item;->buttons:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 139
    :cond_4
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lru/stalker/hub/HubNews$Item;->json:Ljava/lang/String;

    return-object v0
.end method

.method static plain(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 535
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 536
    :cond_0
    const-string v1, "**"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "__"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "`"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 537
    const-string v1, "(?m)^#{1,6}\\s*"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 538
    const-string v0, "\\[([^\\]]+)\\]\\([^)]*\\)"

    const-string v1, "$1"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 539
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static playerGames(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 258
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 259
    sget-object v1, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 260
    invoke-virtual {v4}, Lru/stalker/hub/HubActivity$Game;->localOnly()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 261
    :cond_0
    iget-object v5, v4, Lru/stalker/hub/HubActivity$Game;->prefs:Ljava/lang/String;

    const/4 v6, 0x4

    invoke-virtual {p0, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "game_dir"

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 262
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v4, v4, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_3

    .line 264
    invoke-static {p1}, Lru/stalker/hub/HubActivity;->gameOf(Ljava/lang/String;)Lru/stalker/hub/HubActivity$Game;

    move-result-object p0

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$Game;->localOnly()Z

    move-result p0

    if-nez p0, :cond_3

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 265
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "soc"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    return-object v0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 1

    .line 168
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static px(FF)I
    .locals 0

    mul-float/2addr p1, p0

    .line 622
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static readBytes(Ljava/io/InputStream;I)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 605
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v1, 0x4000

    .line 606
    :try_start_1
    new-array v1, v1, [B

    const/4 v2, 0x0

    move v3, v2

    .line 608
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v4, :cond_2

    add-int/2addr v3, v4

    if-le v3, p1, :cond_1

    .line 614
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 p1, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_0
    return-object p1

    .line 611
    :cond_1
    :try_start_3
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 613
    :cond_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 614
    :try_start_4
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_3
    return-object p1

    :catchall_0
    move-exception p1

    .line 605
    :try_start_5
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_4

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p1
.end method

.method static report(ILjava/lang/String;)V
    .locals 2

    .line 505
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda8;-><init>(ILjava/lang/String;)V

    const-string p0, "hub-news-report"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 521
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static show(Landroid/app/Activity;Lru/stalker/hub/HubNews$Item;IFLru/stalker/hub/HubNews$Actions;)Landroid/app/Dialog;
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    .line 276
    const-string v5, "important"

    iget-object v6, v1, Lru/stalker/hub/HubNews$Item;->kind:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 277
    new-instance v6, Landroid/app/Dialog;

    invoke-direct {v6, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 278
    invoke-virtual {v6, v7}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    xor-int/lit8 v8, v5, 0x1

    .line 279
    invoke-virtual {v6, v8}, Landroid/app/Dialog;->setCancelable(Z)V

    xor-int/lit8 v8, v5, 0x1

    .line 280
    invoke-virtual {v6, v8}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 281
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    .line 282
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v9

    iget v9, v9, Landroid/content/res/Configuration;->orientation:I

    const/4 v10, 0x2

    if-ne v9, v10, :cond_0

    move v9, v7

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    .line 283
    :goto_0
    iget v12, v8, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v8, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v13, 0x42200000    # 40.0f

    .line 284
    invoke-static {v3, v13}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v13

    sub-int/2addr v12, v13

    iget-object v13, v1, Lru/stalker/hub/HubNews$Item;->image:Landroid/graphics/Bitmap;

    if-eqz v13, :cond_1

    if-eqz v9, :cond_1

    const/high16 v13, 0x44340000    # 720.0f

    goto :goto_1

    :cond_1
    const/high16 v13, 0x44020000    # 520.0f

    :goto_1
    invoke-static {v3, v13}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    int-to-float v8, v8

    const v13, 0x3f666666    # 0.9f

    mul-float/2addr v13, v8

    float-to-int v13, v13

    .line 287
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v9, :cond_2

    .line 288
    iget-object v15, v1, Lru/stalker/hub/HubNews$Item;->image:Landroid/graphics/Bitmap;

    if-eqz v15, :cond_2

    const/4 v15, 0x0

    goto :goto_2

    :cond_2
    move v15, v7

    :goto_2
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 289
    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v11, -0xe1e3e9

    const v7, -0xf2f3f6

    filled-new-array {v11, v7}, [I

    move-result-object v7

    invoke-direct {v15, v10, v7}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v7, 0x41600000    # 14.0f

    .line 290
    invoke-static {v3, v7}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v15, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v10, 0x3f99999a    # 1.2f

    .line 291
    invoke-static {v3, v10}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v10

    const/4 v11, 0x1

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    const v16, 0xffffff

    and-int v16, v2, v16

    const/high16 v17, -0x56000000

    or-int v7, v16, v17

    invoke-virtual {v15, v10, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 292
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 293
    invoke-virtual {v14, v11}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 294
    new-instance v7, Lru/stalker/hub/HubNews$1;

    invoke-direct {v7, v3}, Lru/stalker/hub/HubNews$1;-><init>(F)V

    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 298
    iget-object v7, v1, Lru/stalker/hub/HubNews$Item;->image:Landroid/graphics/Bitmap;

    const/high16 v10, -0x1000000

    if-eqz v7, :cond_4

    .line 299
    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 300
    iget-object v15, v1, Lru/stalker/hub/HubNews$Item;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v7, v15}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 301
    sget-object v15, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v7, v15}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/4 v15, 0x1

    .line 302
    invoke-virtual {v7, v15}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 303
    invoke-virtual {v7, v10}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 304
    iget-object v10, v1, Lru/stalker/hub/HubNews$Item;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    iget-object v11, v1, Lru/stalker/hub/HubNews$Item;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    invoke-static {v15, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v10, v11

    if-eqz v9, :cond_3

    int-to-float v9, v12

    const v11, 0x3f0f5c29    # 0.56f

    mul-float/2addr v9, v11

    float-to-int v9, v9

    int-to-float v11, v9

    mul-float/2addr v11, v10

    float-to-int v10, v11

    .line 307
    invoke-static {v10, v13}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 308
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v9, 0x10

    .line 309
    iput v9, v11, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 310
    invoke-virtual {v14, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 312
    :cond_3
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v11, v12

    mul-float/2addr v11, v10

    float-to-int v10, v11

    int-to-float v11, v13

    const v13, 0x3ee66666    # 0.45f

    mul-float/2addr v11, v13

    float-to-int v11, v11

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    :cond_4
    :goto_3
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 317
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x41900000    # 18.0f

    .line 318
    invoke-static {v3, v9}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v10

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v13

    invoke-static {v3, v9}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v9

    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v15

    invoke-virtual {v7, v10, v13, v9, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 319
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v5, :cond_5

    .line 320
    const-string v10, "\u0412\u0410\u0416\u041d\u041e"

    goto :goto_4

    :cond_5
    const-string v10, "notification"

    iget-object v11, v1, Lru/stalker/hub/HubNews$Item;->kind:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    const-string v10, "\u0421\u041e\u041e\u0411\u0429\u0415\u041d\u0418\u0415"

    goto :goto_4

    :cond_6
    const-string v10, "\u041d\u041e\u0412\u041e\u0421\u0422\u042c"

    :goto_4
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    sget-object v10, Lru/stalker/hub/HubNews;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v11, 0x41280000    # 10.5f

    .line 322
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v11

    int-to-float v11, v11

    const/4 v13, 0x0

    invoke-virtual {v9, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    const v11, 0x3df5c28f    # 0.12f

    .line 323
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-eqz v5, :cond_7

    const/4 v11, -0x1

    goto :goto_5

    :cond_7
    const v11, -0xeaebf1

    .line 324
    :goto_5
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 325
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v13

    const/high16 v15, 0x40000000    # 2.0f

    move/from16 v18, v8

    invoke-static {v3, v15}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v8

    move/from16 v19, v5

    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v5

    invoke-static {v3, v15}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v15

    invoke-virtual {v9, v13, v8, v5, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 326
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v8, 0x40800000    # 4.0f

    .line 327
    invoke-static {v3, v8}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz v19, :cond_8

    const v8, -0x1aacc3

    goto :goto_6

    :cond_8
    const v8, -0xd3eb2

    .line 328
    :goto_6
    invoke-virtual {v5, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 329
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 330
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v5, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 331
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v13

    iput v13, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 332
    invoke-virtual {v7, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    iget-object v5, v1, Lru/stalker/hub/HubNews$Item;->title:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/4 v9, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    if-nez v5, :cond_9

    .line 334
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 335
    iget-object v15, v1, Lru/stalker/hub/HubNews$Item;->title:Ljava/lang/String;

    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v10, 0x41a80000    # 21.0f

    .line 337
    invoke-static {v3, v10}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v10

    int-to-float v10, v10

    const/4 v15, 0x0

    invoke-virtual {v5, v15, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    const v10, -0xc183a

    .line 338
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x40400000    # 3.0f

    .line 339
    invoke-static {v3, v10}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v10

    int-to-float v10, v10

    invoke-static {v3, v13}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v15

    int-to-float v15, v15

    const/high16 v11, -0x1000000

    invoke-virtual {v5, v10, v9, v15, v11}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 340
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    :cond_9
    iget-object v5, v1, Lru/stalker/hub/HubNews$Item;->body:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_b

    iget-object v5, v1, Lru/stalker/hub/HubNews$Item;->rich:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    goto :goto_7

    :cond_a
    const/4 v15, 0x0

    goto/16 :goto_b

    .line 343
    :cond_b
    :goto_7
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 344
    iget-object v10, v1, Lru/stalker/hub/HubNews$Item;->rich:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_c

    iget-object v10, v1, Lru/stalker/hub/HubNews$Item;->body:Ljava/lang/String;

    goto :goto_8

    :cond_c
    iget-object v10, v1, Lru/stalker/hub/HubNews$Item;->rich:Ljava/lang/String;

    new-instance v11, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda0;

    invoke-direct {v11, v6, v1, v4}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;Lru/stalker/hub/HubNews$Item;Lru/stalker/hub/HubNews$Actions;)V

    invoke-static {v10, v2, v3, v11}, Lru/stalker/hub/Markup;->render(Ljava/lang/String;IFLru/stalker/hub/Markup$Link;)Ljava/lang/CharSequence;

    move-result-object v10

    .line 350
    :goto_8
    sget-object v11, Lru/stalker/hub/HubNews;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v11, 0x41680000    # 14.5f

    .line 351
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v11

    int-to-float v11, v11

    const/4 v15, 0x0

    invoke-virtual {v5, v15, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    const v11, -0x272b38

    .line 352
    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const v11, 0x3f8f5c29    # 1.12f

    .line 353
    invoke-virtual {v5, v9, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 354
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setLinkTextColor(I)V

    .line 355
    new-instance v11, Landroid/text/SpannableString;

    invoke-direct {v11, v10}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/4 v15, 0x1

    .line 356
    invoke-static {v11, v15}, Landroid/text/util/Linkify;->addLinks(Landroid/text/Spannable;I)Z

    .line 357
    instance-of v15, v10, Landroid/text/Spanned;

    if-eqz v15, :cond_e

    .line 359
    move-object v15, v10

    check-cast v15, Landroid/text/Spanned;

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    const-class v9, Landroid/text/style/ClickableSpan;

    const/4 v8, 0x0

    invoke-interface {v15, v8, v10, v9}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v9

    .line 360
    array-length v8, v9

    const/4 v10, 0x0

    :goto_9
    if-ge v10, v8, :cond_e

    aget-object v13, v9, v10

    move/from16 v20, v8

    .line 361
    invoke-interface {v15, v13}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v8

    invoke-interface {v15, v13}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v13

    move-object/from16 v21, v9

    .line 362
    const-class v9, Landroid/text/style/URLSpan;

    invoke-virtual {v11, v8, v13, v9}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Landroid/text/style/URLSpan;

    array-length v9, v8

    const/4 v13, 0x0

    :goto_a
    if-ge v13, v9, :cond_d

    move-object/from16 v22, v8

    aget-object v8, v22, v13

    invoke-virtual {v11, v8}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v8, v22

    goto :goto_a

    :cond_d
    add-int/lit8 v10, v10, 0x1

    move/from16 v8, v20

    move-object/from16 v9, v21

    const/high16 v13, 0x3f800000    # 1.0f

    goto :goto_9

    .line 365
    :cond_e
    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 367
    new-instance v8, Landroid/widget/ScrollView;

    invoke-direct {v8, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    .line 368
    invoke-virtual {v8, v15}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 369
    invoke-virtual {v8, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 370
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, -0x1

    invoke-direct {v5, v11, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v9, 0x41000000    # 8.0f

    .line 371
    invoke-static {v3, v9}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 372
    invoke-virtual {v7, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 374
    :goto_b
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 375
    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v8, 0x800015

    .line 376
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 377
    new-instance v8, Ljava/util/ArrayList;

    iget-object v9, v1, Lru/stalker/hub/HubNews$Item;->buttons:Ljava/util/List;

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 378
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_10

    .line 379
    new-instance v9, Lru/stalker/hub/HubNews$Button;

    invoke-direct {v9}, Lru/stalker/hub/HubNews$Button;-><init>()V

    if-eqz v19, :cond_f

    .line 380
    const-string v10, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    goto :goto_c

    :cond_f
    const-string v10, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    :goto_c
    iput-object v10, v9, Lru/stalker/hub/HubNews$Button;->text:Ljava/lang/String;

    .line 381
    const-string v10, ""

    iput-object v10, v9, Lru/stalker/hub/HubNews$Button;->url:Ljava/lang/String;

    .line 382
    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 384
    :cond_10
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    const/16 v16, 0x1

    add-int/lit8 v9, v9, -0x1

    :goto_d
    if-ltz v9, :cond_12

    .line 385
    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lru/stalker/hub/HubNews$Button;

    .line 386
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 387
    iget-object v11, v15, Lru/stalker/hub/HubNews$Button;->text:Ljava/lang/String;

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v13}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    sget-object v11, Lru/stalker/hub/HubNews;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v11, 0x41580000    # 13.5f

    .line 389
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v11

    int-to-float v11, v11

    const/4 v13, 0x0

    invoke-virtual {v10, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    const v11, 0x3d75c28f    # 0.06f

    .line 390
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v11, 0x11

    .line 391
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v11, 0x41800000    # 16.0f

    move-object/from16 v23, v8

    .line 392
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v8

    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v11

    invoke-virtual {v10, v8, v13, v11, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v8, 0x42c00000    # 96.0f

    .line 393
    invoke-static {v3, v8}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v8

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 394
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v11, 0x41000000    # 8.0f

    .line 395
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v13

    int-to-float v11, v13

    invoke-virtual {v8, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-nez v9, :cond_11

    .line 398
    invoke-virtual {v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v11, -0xedeef3

    .line 399
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_e

    :cond_11
    const v11, 0x22ffffff

    .line 401
    invoke-virtual {v8, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v11, 0x3f800000    # 1.0f

    .line 402
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v13

    const/4 v11, 0x1

    invoke-static {v11, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    const v11, 0x66ffffff

    invoke-virtual {v8, v13, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const v11, -0xf1320

    .line 403
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 405
    :goto_e
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 406
    new-instance v8, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;

    invoke-direct {v8, v6, v15, v1, v4}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;Lru/stalker/hub/HubNews$Button;Lru/stalker/hub/HubNews$Item;Lru/stalker/hub/HubNews$Actions;)V

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 414
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42180000    # 38.0f

    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v11

    const/4 v13, -0x2

    invoke-direct {v8, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 415
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v15

    iput v15, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/4 v15, 0x0

    .line 416
    invoke-virtual {v5, v10, v15, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v9, v9, -0x1

    move-object/from16 v8, v23

    goto/16 :goto_d

    :cond_12
    const/4 v13, -0x2

    .line 418
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v2, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 419
    invoke-static {v3, v4}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 420
    invoke-virtual {v7, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v2

    if-nez v2, :cond_13

    const/4 v2, 0x1

    goto :goto_f

    :cond_13
    const/4 v2, 0x0

    :goto_f
    const/4 v15, 0x0

    if-eqz v2, :cond_14

    .line 423
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    :cond_14
    if-eqz v2, :cond_15

    .line 424
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    invoke-direct {v2, v15, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v11, -0x1

    goto :goto_10

    :cond_15
    const/4 v13, -0x2

    .line 425
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v2, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 424
    :goto_10
    invoke-virtual {v14, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 428
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 429
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v11, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v14, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v19, :cond_16

    .line 431
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 432
    const-string v5, "\u2715"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41600000    # 14.0f

    .line 433
    invoke-static {v3, v11}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v5

    int-to-float v5, v5

    const/4 v15, 0x0

    invoke-virtual {v4, v15, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const v11, -0xf1320

    .line 434
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v11, 0x11

    .line 435
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 436
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v11, 0x1

    .line 437
    invoke-virtual {v5, v11}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v7, -0x34000000    # -3.3554432E7f

    .line 438
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v9, 0x3f800000    # 1.0f

    .line 439
    invoke-static {v3, v9}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v7

    invoke-static {v11, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v11, 0x66ffffff

    invoke-virtual {v5, v7, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 440
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 441
    new-instance v5, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda2;

    invoke-direct {v5, v1, v6}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda2;-><init>(Lru/stalker/hub/HubNews$Item;Landroid/app/Dialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 442
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x41e00000    # 28.0f

    invoke-static {v3, v7}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v8

    invoke-static {v3, v7}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v7

    const v9, 0x800035

    invoke-direct {v5, v8, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v7, 0x40e00000    # 7.0f

    .line 443
    invoke-static {v3, v7}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v8

    iput v8, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 444
    invoke-static {v3, v7}, Lru/stalker/hub/HubNews;->px(FF)I

    move-result v3

    iput v3, v5, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 445
    invoke-virtual {v2, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    :cond_16
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v0, 0x3d4ccccd    # 0.05f

    mul-float v8, v18, v0

    float-to-int v0, v8

    const/4 v15, 0x0

    .line 448
    invoke-virtual {v3, v15, v0, v15, v0}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 449
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v11, 0x11

    const/4 v13, -0x2

    invoke-direct {v0, v12, v13, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    new-instance v0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda3;

    move/from16 v4, v19

    invoke-direct {v0, v4, v1, v6}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda3;-><init>(ZLru/stalker/hub/HubNews$Item;Landroid/app/Dialog;)V

    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 451
    new-instance v0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    invoke-virtual {v6, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 453
    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 455
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const/4 v15, 0x0

    invoke-direct {v3, v15}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v11, -0x1

    .line 456
    invoke-virtual {v0, v11, v11}, Landroid/view/Window;->setLayout(II)V

    const/4 v3, 0x2

    .line 457
    invoke-virtual {v0, v3}, Landroid/view/Window;->addFlags(I)V

    const v3, 0x3f3851ec    # 0.72f

    .line 458
    invoke-virtual {v0, v3}, Landroid/view/Window;->setDimAmount(F)V

    const/16 v3, 0x8

    .line 460
    invoke-virtual {v0, v3, v3}, Landroid/view/Window;->setFlags(II)V

    :cond_17
    const/4 v3, 0x0

    .line 462
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setAlpha(F)V

    const v3, 0x3f70a3d7    # 0.94f

    .line 463
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 464
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setScaleY(F)V

    if-eqz v0, :cond_18

    .line 465
    invoke-static {v0}, Lru/stalker/hub/HubNews;->hideBars(Landroid/view/Window;)V

    .line 466
    :cond_18
    new-instance v3, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0, v2}, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda5;-><init>(Landroid/view/Window;Landroid/widget/FrameLayout;)V

    invoke-virtual {v6, v3}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 473
    invoke-virtual {v6}, Landroid/app/Dialog;->show()V

    .line 474
    invoke-static {v1}, Lru/stalker/hub/HubNews;->markShown(Lru/stalker/hub/HubNews$Item;)V

    return-object v6
.end method

.method private static version(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 526
    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 527
    iget-object v1, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method
