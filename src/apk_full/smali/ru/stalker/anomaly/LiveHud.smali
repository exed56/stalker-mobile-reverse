.class final Lru/stalker/anomaly/LiveHud;
.super Landroid/widget/FrameLayout;
.source "LiveHud.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/LiveHud$Engine;
    }
.end annotation


# instance fields
.field private banner:Ljava/lang/String;

.field private banner2:Ljava/lang/String;

.field private bannerColor:I

.field private bannerDrawn:Z

.field private bannerUntil:J

.field big:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lru/stalker/anomaly/LegendBanner;",
            ">;"
        }
    .end annotation
.end field

.field private chat:Landroid/widget/LinearLayout;

.field private final coin:Landroid/graphics/Bitmap;

.field private final d:F

.field private final engine:Lru/stalker/anomaly/LiveHud$Engine;

.field private final h:Landroid/os/Handler;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private final lastState:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final loop:Ljava/lang/Runnable;

.field private onEvent:Ljava/lang/Runnable;

.field private final p:Landroid/graphics/Paint;

.field private final plate:Landroid/graphics/Bitmap;

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private running:Z

.field private said:I

.field private talkGen:I

.field private talkMeet:I

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/anomaly/LiveHud;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LiveHud;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lru/stalker/anomaly/LiveHud;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/LiveHud;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mtick(Lru/stalker/anomaly/LiveHud;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LiveHud;->tick()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/LiveHud$Engine;)V
    .locals 2

    .line 65
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/LiveHud;->h:Landroid/os/Handler;

    .line 49
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/LiveHud;->p:Landroid/graphics/Paint;

    .line 50
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    .line 53
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/LiveHud;->rows:Ljava/util/List;

    .line 54
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/LiveHud;->lastState:Ljava/util/Map;

    .line 90
    new-instance v1, Lru/stalker/anomaly/LiveHud$1;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LiveHud$1;-><init>(Lru/stalker/anomaly/LiveHud;)V

    iput-object v1, p0, Lru/stalker/anomaly/LiveHud;->loop:Ljava/lang/Runnable;

    .line 214
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/LiveHud;->io:Ljava/util/concurrent/ExecutorService;

    .line 66
    iput-object p2, p0, Lru/stalker/anomaly/LiveHud;->engine:Lru/stalker/anomaly/LiveHud$Engine;

    const/4 p2, 0x0

    .line 67
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/LiveHud;->setWillNotDraw(Z)V

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->plaqueScale(Landroid/content/Context;)F

    move-result v1

    mul-float/2addr p2, v1

    iput p2, p0, Lru/stalker/anomaly/LiveHud;->d:F

    .line 69
    const-string p2, "nameplate"

    invoke-static {p1, p2}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/LiveHud;->plate:Landroid/graphics/Bitmap;

    .line 70
    const-string p2, "coin"

    invoke-static {p1, p2}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/LiveHud;->coin:Landroid/graphics/Bitmap;

    .line 71
    sget-object p1, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method private ask(IILjava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 245
    const-string v0, ""

    if-eqz p3, :cond_0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-direct {p0, p1, p3, v0, v1}, Lru/stalker/anomaly/LiveHud;->push(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 246
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/LiveSync;->meet(I)Lorg/json/JSONObject;

    move-result-object p3

    if-nez p3, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    .line 247
    :cond_1
    const-string v1, "style"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v7, v1

    if-nez p3, :cond_2

    goto :goto_1

    .line 248
    :cond_2
    const-string v1, "phrase"

    invoke-virtual {p3, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v6, v0

    .line 249
    iget v8, p0, Lru/stalker/anomaly/LiveHud;->said:I

    add-int/lit8 p3, v8, 0x1

    iput p3, p0, Lru/stalker/anomaly/LiveHud;->said:I

    .line 250
    iget-object p3, p0, Lru/stalker/anomaly/LiveHud;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;

    move-object v3, p0

    move v4, p1

    move v9, p2

    move-object v5, p4

    invoke-direct/range {v2 .. v9}, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/LiveHud;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-interface {p3, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private changed([II)V
    .locals 9

    const/4 v0, 0x0

    .line 134
    aget v1, p1, v0

    invoke-static {v1}, Lru/stalker/anomaly/LiveSync;->meet(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_0

    .line 135
    const-string v1, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440"

    goto :goto_0

    :cond_0
    const-string v1, "nick"

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 136
    :goto_0
    const-string v2, ""

    if-nez v6, :cond_1

    move-object v3, v2

    goto :goto_1

    :cond_1
    const-string v3, "tag"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 137
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ["

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_2
    move-object v3, v1

    if-nez v6, :cond_3

    move-object v1, v2

    goto :goto_2

    .line 138
    :cond_3
    const-string v1, "kind"

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 139
    :goto_2
    const-string v4, "hunt"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    .line 140
    aget v7, p1, v5

    const/4 v8, 0x2

    if-ne v7, v5, :cond_c

    if-nez p2, :cond_c

    .line 141
    const-string p2, "hire"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    const/16 v5, -0x4cb9

    const/4 v7, 0x0

    const-string v4, "\u041d\u0430\u043f\u0430\u0440\u043d\u0438\u043a \u0440\u044f\u0434\u043e\u043c \u2014 \u043a\u043b\u043e\u043d \u0436\u0438\u0432\u043e\u0433\u043e \u0438\u0433\u0440\u043e\u043a\u0430 \u0438\u0434\u0451\u0442 \u0441 \u0442\u043e\u0431\u043e\u0439"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/LiveHud;->say(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Z)V

    return-void

    :cond_4
    if-eqz v4, :cond_5

    const v5, -0xa5b8

    const/4 v7, 0x1

    .line 142
    const-string v4, "\u041e\u0445\u043e\u0442\u043d\u0438\u043a \u0437\u0430 \u0442\u0432\u043e\u0435\u0439 \u0433\u043e\u043b\u043e\u0432\u043e\u0439. \u0423\u0431\u044c\u0451\u0442 \u2014 \u0437\u0430\u0431\u0435\u0440\u0451\u0442 \u043d\u0430\u0433\u0440\u0430\u0434\u0443"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/LiveHud;->say(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Z)V

    return-void

    :cond_5
    const/4 p2, 0x6

    .line 143
    aget p1, p1, p2

    const/16 p2, 0x68

    if-ne p1, p2, :cond_b

    if-nez v6, :cond_6

    const/4 p1, 0x0

    goto :goto_3

    .line 144
    :cond_6
    const-string p1, "feud"

    invoke-virtual {v6, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_3
    if-nez p1, :cond_7

    goto :goto_4

    .line 145
    :cond_7
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    :goto_4
    if-lez v0, :cond_a

    .line 146
    rem-int/lit8 p1, v0, 0xa

    if-lt p1, v8, :cond_9

    const/4 p2, 0x4

    if-gt p1, p2, :cond_9

    rem-int/lit8 p1, v0, 0x64

    const/16 p2, 0xc

    if-lt p1, p2, :cond_8

    const/16 p2, 0xe

    if-le p1, p2, :cond_9

    :cond_8
    const-string v2, "\u0430"

    :cond_9
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u041a\u0440\u043e\u0432\u043d\u0438\u043a \u0432 \u0442\u0432\u043e\u0435\u0439 \u0417\u043e\u043d\u0435 \u2014 \u0443\u0431\u0438\u0432\u0430\u043b \u0442\u0435\u0431\u044f "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u0440\u0430\u0437"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_5

    .line 147
    :cond_a
    const-string p1, "\u0412 \u0442\u0432\u043e\u0435\u0439 \u0417\u043e\u043d\u0435 \u2014 \u0436\u0438\u0432\u043e\u0439 \u0438\u0433\u0440\u043e\u043a. \u041e\u043d \u043e\u043f\u0430\u0441\u0435\u043d"

    :goto_5
    move-object v4, p1

    const v5, -0xa5b8

    const/4 v7, 0x1

    move-object v2, p0

    .line 146
    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/LiveHud;->say(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Z)V

    return-void

    :cond_b
    const/16 v5, -0x4cb9

    const/4 v7, 0x0

    .line 148
    const-string v4, "\u0416\u0438\u0432\u043e\u0439 \u0441\u0442\u0430\u043b\u043a\u0435\u0440 \u0440\u044f\u0434\u043e\u043c \u2014 \u0434\u0432\u043e\u0439\u043d\u0438\u043a \u043d\u0430\u0441\u0442\u043e\u044f\u0449\u0435\u0433\u043e \u0438\u0433\u0440\u043e\u043a\u0430"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/LiveHud;->say(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Z)V

    return-void

    :cond_c
    if-ne v7, v8, :cond_e

    .line 150
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u0443\u0431\u0438\u0442"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v4, :cond_d

    const-string p1, "\u041e\u0445\u043e\u0442\u043d\u0438\u043a \u043e\u0442\u0431\u0438\u0442. \u041f\u043e\u043a\u0430 \u043d\u0430\u0433\u0440\u0430\u0434\u0430 \u0437\u0430 \u0442\u0435\u0431\u044f \u043e\u0442\u043a\u0440\u044b\u0442\u0430 \u2014 \u043f\u0440\u0438\u0434\u0443\u0442 \u0435\u0449\u0451"

    goto :goto_6

    :cond_d
    const-string p1, "\u0415\u0433\u043e \u0445\u043e\u0437\u044f\u0438\u043d \u0443\u0437\u043d\u0430\u0435\u0442, \u043a\u0442\u043e \u044d\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u043b"

    :goto_6
    move-object v4, p1

    const v5, -0xd3eb2

    const/4 v7, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/LiveHud;->say(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Z)V

    .line 151
    iget-object p1, v2, Lru/stalker/anomaly/LiveHud;->onEvent:Ljava/lang/Runnable;

    if-eqz p1, :cond_10

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_e
    move-object v2, p0

    const/4 p1, 0x3

    if-ne v7, p1, :cond_10

    if-eqz v4, :cond_f

    .line 153
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u0437\u0430\u0431\u0440\u0430\u043b \u0442\u0432\u043e\u044e \u0433\u043e\u043b\u043e\u0432\u0443"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v5, -0xa5b8

    const/4 v7, 0x1

    const-string v4, "\u041d\u0430\u0433\u0440\u0430\u0434\u0430 \u0443\u0448\u043b\u0430 \u0435\u0433\u043e \u0445\u043e\u0437\u044f\u0438\u043d\u0443. \u041e\u0442\u043e\u043c\u0441\u0442\u0438 \u2014 \u00ab\u0421\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e\u00bb \u2192 \u00ab\u0416\u0438\u0432\u044b\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b\u00bb"

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/LiveHud;->say(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Z)V

    move-object v2, p0

    goto :goto_7

    .line 154
    :cond_f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u0422\u0435\u0431\u044f \u0443\u0431\u0438\u043b "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v5, -0xa5b8

    const/4 v7, 0x1

    const-string v4, "\u041e\u0442\u043e\u043c\u0441\u0442\u0438 \u2014 \u00ab\u0421\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e\u00bb \u2192 \u00ab\u0416\u0438\u0432\u044b\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b\u00bb"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/LiveHud;->say(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Z)V

    .line 155
    :goto_7
    iget-object p1, v2, Lru/stalker/anomaly/LiveHud;->onEvent:Ljava/lang/Runnable;

    if-eqz p1, :cond_10

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_10
    return-void
.end method

.method static synthetic lambda$openInput$3(Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 323
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$openInput$4(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 326
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private openInput(I)V
    .locals 10

    .line 295
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->closeChat()V

    .line 296
    iget v0, p0, Lru/stalker/anomaly/LiveHud;->talkGen:I

    .line 297
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    .line 298
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 299
    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 300
    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    new-instance v3, Lru/stalker/anomaly/LiveArt$PanelBg;

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lru/stalker/anomaly/LiveArt$PanelBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 301
    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v6

    invoke-direct {p0, v3}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v3

    invoke-direct {p0, v5}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v7

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 302
    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 303
    new-instance v1, Landroid/widget/EditText;

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 304
    const-string v4, "\u0421\u043a\u0430\u0436\u0438 \u0441\u0432\u043e\u0451\u2026"

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v4, -0x770e1931

    .line 305
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    const v4, -0xe1931

    .line 306
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v4, 0x41700000    # 15.0f

    .line 307
    invoke-virtual {v1, v3, v4}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 308
    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/16 v4, 0x4001

    .line 309
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setInputType(I)V

    const v4, 0x12000004

    .line 310
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 311
    new-array v3, v3, [Landroid/text/InputFilter;

    new-instance v4, Landroid/text/InputFilter$LengthFilter;

    const/16 v6, 0xc8

    invoke-direct {v4, v6}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v4, v3, v2

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 312
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, -0xf1f4f9

    .line 313
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 314
    invoke-direct {p0, v4}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v6

    const v7, -0x770065b9

    invoke-virtual {v3, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v6, 0x40c00000    # 6.0f

    .line 315
    invoke-direct {p0, v6}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 316
    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 317
    invoke-direct {p0, v3}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v7

    invoke-direct {p0, v3}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v8

    invoke-virtual {v1, v7, v2, v8, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 318
    new-instance v7, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0, v1, v0, p1}, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/LiveHud;Landroid/widget/EditText;II)V

    .line 323
    new-instance p1, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda3;

    invoke-direct {p1, v7}, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 324
    iget-object p1, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42300000    # 44.0f

    invoke-direct {p0, v8}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v9

    invoke-direct {v0, v2, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    new-instance p1, Lru/stalker/anomaly/LiveArt$Plate;

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "amber"

    const-string v4, "\u0421\u041a\u0410\u0417\u0410\u0422\u042c"

    invoke-direct {p1, v0, v2, v4}, Lru/stalker/anomaly/LiveArt$Plate;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/LiveArt$Plate;->size(F)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object p1

    .line 326
    new-instance v2, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda4;

    invoke-direct {v2, v7}, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v2}, Lru/stalker/anomaly/LiveArt$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 327
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42dc0000    # 110.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v4

    invoke-direct {p0, v8}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v7

    invoke-direct {v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 328
    invoke-direct {p0, v5}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 329
    iget-object v4, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    invoke-virtual {v4, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    new-instance p1, Lru/stalker/anomaly/LiveArt$Plate;

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v4, "steel"

    const-string v5, "\u2715"

    invoke-direct {p1, v2, v4, v5}, Lru/stalker/anomaly/LiveArt$Plate;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/LiveArt$Plate;->size(F)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object p1

    .line 331
    new-instance v0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/LiveHud;)V

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/LiveArt$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 332
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v2

    invoke-direct {p0, v8}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v4

    invoke-direct {v0, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 333
    invoke-direct {p0, v6}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 334
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 336
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x44200000    # 640.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result v2

    int-to-float p1, p1

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr p1, v4

    float-to-int p1, p1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v2, -0x2

    const/16 v4, 0x31

    invoke-direct {v0, p1, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 337
    invoke-direct {p0, v3}, Lru/stalker/anomaly/LiveHud;->px(F)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 338
    iget-object p1, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lru/stalker/anomaly/LiveHud;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->bringToFront()V

    .line 340
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 341
    new-instance p1, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0, v1}, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/LiveHud;Landroid/widget/EditText;)V

    const-wide/16 v2, 0x78

    invoke-virtual {v1, p1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private push(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 6

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 279
    array-length v1, p4

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p4, v2

    if-eqz v3, :cond_2

    .line 280
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 281
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/16 v5, 0xa

    if-lez v4, :cond_1

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    const/16 v4, 0x20

    .line 282
    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 285
    :cond_3
    :try_start_0
    iget-object p4, p0, Lru/stalker/anomaly/LiveHud;->engine:Lru/stalker/anomaly/LiveHud$Engine;

    invoke-static {p2}, Lru/stalker/anomaly/LiveHud;->utf8(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lru/stalker/anomaly/LiveHud;->utf8(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/LiveHud;->utf8(Ljava/lang/String;)[B

    move-result-object v0

    invoke-interface {p4, p1, p2, p3, v0}, Lru/stalker/anomaly/LiveHud$Engine;->talkPush(I[B[B[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private px(F)I
    .locals 1

    .line 364
    iget v0, p0, Lru/stalker/anomaly/LiveHud;->d:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private say(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Z)V
    .locals 4

    if-nez p5, :cond_0

    .line 163
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->quiet(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 164
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud;->big:Ljava/util/function/Supplier;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/LegendBanner;

    :goto_0
    if-eqz v0, :cond_3

    .line 167
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object p3

    const/4 v2, 0x1

    if-nez p4, :cond_2

    goto :goto_1

    :cond_2
    const-string v3, "portrait"

    invoke-virtual {p4, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    :goto_1
    invoke-static {p3, v2}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    :catchall_0
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2, v1, p5}, Lru/stalker/anomaly/LegendBanner;->live(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V

    return-void

    .line 171
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/LiveHud;->show(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private show(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 175
    iput-object p1, p0, Lru/stalker/anomaly/LiveHud;->banner:Ljava/lang/String;

    .line 176
    iput-object p2, p0, Lru/stalker/anomaly/LiveHud;->banner2:Ljava/lang/String;

    .line 177
    iput p3, p0, Lru/stalker/anomaly/LiveHud;->bannerColor:I

    .line 178
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x157c

    add-long/2addr p1, v0

    iput-wide p1, p0, Lru/stalker/anomaly/LiveHud;->bannerUntil:J

    return-void
.end method

.method private talkEvent(Ljava/lang/String;)V
    .locals 9

    .line 218
    const-string v0, "\t"

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 219
    array-length v0, p1

    const/4 v2, 0x2

    if-ge v0, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v0, 0x0

    .line 221
    :try_start_0
    aget-object v3, p1, v0

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x1

    .line 222
    aget-object v5, p1, v4

    array-length v6, p1

    const-string v7, ""

    if-le v6, v2, :cond_1

    aget-object p1, p1, v2

    goto :goto_0

    :cond_1
    move-object p1, v7

    .line 223
    :goto_0
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v8, -0x1

    sparse-switch v6, :sswitch_data_0

    :goto_1
    move v1, v8

    goto :goto_2

    :sswitch_0
    const-string v2, "input"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_1

    :sswitch_1
    const-string v1, "close"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    goto :goto_2

    :sswitch_2
    const-string v1, "open"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v4

    goto :goto_2

    :sswitch_3
    const-string v1, "say"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    move v1, v0

    :cond_5
    :goto_2
    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    goto :goto_3

    .line 235
    :pswitch_0
    iget p1, p0, Lru/stalker/anomaly/LiveHud;->talkMeet:I

    if-ne v3, p1, :cond_7

    invoke-direct {p0, v3}, Lru/stalker/anomaly/LiveHud;->openInput(I)V

    return-void

    .line 238
    :pswitch_1
    iget p1, p0, Lru/stalker/anomaly/LiveHud;->talkMeet:I

    if-ne v3, p1, :cond_7

    iput v0, p0, Lru/stalker/anomaly/LiveHud;->talkMeet:I

    iget p1, p0, Lru/stalker/anomaly/LiveHud;->talkGen:I

    add-int/2addr p1, v4

    iput p1, p0, Lru/stalker/anomaly/LiveHud;->talkGen:I

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->closeChat()V

    return-void

    .line 225
    :pswitch_2
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->closeChat()V

    .line 226
    iput v3, p0, Lru/stalker/anomaly/LiveHud;->talkMeet:I

    .line 227
    iput v0, p0, Lru/stalker/anomaly/LiveHud;->said:I

    .line 228
    iget p1, p0, Lru/stalker/anomaly/LiveHud;->talkGen:I

    add-int/2addr p1, v4

    iput p1, p0, Lru/stalker/anomaly/LiveHud;->talkGen:I

    invoke-direct {p0, v3, p1, v2, v7}, Lru/stalker/anomaly/LiveHud;->ask(IILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 231
    :pswitch_3
    iget v0, p0, Lru/stalker/anomaly/LiveHud;->talkMeet:I

    if-eq v3, v0, :cond_6

    goto :goto_3

    .line 232
    :cond_6
    iget v0, p0, Lru/stalker/anomaly/LiveHud;->talkGen:I

    invoke-direct {p0, v3, v0, v2, p1}, Lru/stalker/anomaly/LiveHud;->ask(IILjava/lang/String;Ljava/lang/String;)V

    :catch_0
    :cond_7
    :goto_3
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x1bbeb -> :sswitch_3
        0x34264a -> :sswitch_2
        0x5a5ddf8 -> :sswitch_1
        0x5fb57ca -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private tick()V
    .locals 14

    .line 99
    const-string v0, ""

    .line 100
    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->engine:Lru/stalker/anomaly/LiveHud$Engine;

    invoke-interface {v1}, Lru/stalker/anomaly/LiveHud$Engine;->status()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-object v1, v0

    .line 101
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    move-object v0, v1

    .line 102
    :goto_1
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_2
    const/4 v4, 0x1

    if-ge v3, v1, :cond_6

    aget-object v5, v0, v3

    .line 103
    const-string v6, "\\|"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 104
    array-length v6, v5

    const/4 v7, 0x7

    if-ge v6, v7, :cond_1

    goto :goto_6

    .line 106
    :cond_1
    :try_start_1
    aget-object v6, v5, v2

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    aget-object v6, v5, v4

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v6, 0x2

    aget-object v6, v5, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 v6, 0x3

    aget-object v6, v5, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    const/4 v6, 0x4

    aget-object v6, v5, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    const/4 v6, 0x5

    aget-object v6, v5, v6

    .line 107
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    const/4 v6, 0x6

    aget-object v13, v5, v6

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_2

    const/16 v5, 0x6e

    :goto_3
    move v13, v5

    goto :goto_4

    :cond_2
    aget-object v5, v5, v6

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    goto :goto_3

    :goto_4
    filled-new-array/range {v7 .. v13}, [I

    move-result-object v5

    .line 108
    iget-object v6, p0, Lru/stalker/anomaly/LiveHud;->rows:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    iget-object v6, p0, Lru/stalker/anomaly/LiveHud;->lastState:Ljava/util/Map;

    aget v7, v5, v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aget v8, v5, v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_3

    .line 110
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aget v4, v5, v4

    if-eq v7, v4, :cond_5

    :cond_3
    if-nez v6, :cond_4

    move v4, v2

    goto :goto_5

    :cond_4
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_5
    invoke-direct {p0, v5, v4}, Lru/stalker/anomaly/LiveHud;->changed([II)V
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_5
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    :cond_6
    move v0, v2

    :goto_7
    const/16 v1, 0x8

    if-ge v0, v1, :cond_8

    .line 115
    :try_start_2
    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->engine:Lru/stalker/anomaly/LiveHud$Engine;

    invoke-interface {v1}, Lru/stalker/anomaly/LiveHud$Engine;->talkPoll()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_8

    :catchall_1
    const/4 v1, 0x0

    :goto_8
    if-eqz v1, :cond_8

    .line 116
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_9

    .line 117
    :cond_7
    invoke-direct {p0, v1}, Lru/stalker/anomaly/LiveHud;->talkEvent(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 123
    :cond_8
    :goto_9
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud;->banner:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v5, p0, Lru/stalker/anomaly/LiveHud;->bannerUntil:J

    cmp-long v0, v0, v5

    if-gez v0, :cond_9

    move v2, v4

    :cond_9
    if-nez v2, :cond_a

    .line 124
    iget-boolean v0, p0, Lru/stalker/anomaly/LiveHud;->bannerDrawn:Z

    if-eqz v0, :cond_b

    :cond_a
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->invalidate()V

    .line 125
    :cond_b
    iput-boolean v2, p0, Lru/stalker/anomaly/LiveHud;->bannerDrawn:Z

    return-void
.end method

.method private tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 356
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 357
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 358
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 359
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 360
    sget-object p1, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private static utf8(Ljava/lang/String;)[B
    .locals 1

    if-nez p0, :cond_0

    .line 290
    const-string p0, ""

    :cond_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method chatOpen()Z
    .locals 1

    .line 88
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method closeChat()V
    .locals 3

    .line 348
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 349
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    .line 350
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 351
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LiveHud;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 352
    iput-object v0, p0, Lru/stalker/anomaly/LiveHud;->chat:Landroid/widget/LinearLayout;

    return-void
.end method

.method synthetic lambda$ask$0$ru-stalker-anomaly-LiveHud(IILjava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 273
    iget v0, p0, Lru/stalker/anomaly/LiveHud;->talkGen:I

    if-ne p1, v0, :cond_0

    iget p1, p0, Lru/stalker/anomaly/LiveHud;->talkMeet:I

    if-ne p2, p1, :cond_0

    const-string p1, ""

    invoke-direct {p0, p2, p1, p3, p4}, Lru/stalker/anomaly/LiveHud;->push(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$ask$1$ru-stalker-anomaly-LiveHud(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 12

    .line 251
    const-string v0, "error"

    .line 0
    const-string v1, "\u043a\u043e\u0434 "

    const-string v2, "talk "

    const/4 v3, 0x0

    .line 254
    :try_start_0
    const-string v4, "live"

    const-string v5, "action"

    const-string v6, "talk"

    const-string v7, "meet"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v9, "text"

    move-object v10, p2

    filled-new-array/range {v5 .. v10}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/LiveSync;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v4

    .line 255
    sget-object v5, Lru/stalker/anomaly/SocialApi;->shopDir:Ljava/io/File;

    if-nez v4, :cond_0

    const-string v1, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438"

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v1, "\u043e\u043a"

    goto :goto_0

    :cond_1
    iget v6, v4, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u2192 "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lru/stalker/anomaly/LiveSync;->log(Ljava/io/File;Ljava/lang/String;)V

    if-eqz v4, :cond_3

    .line 256
    invoke-virtual {v4}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 257
    iget-object v0, v4, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "reply"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 258
    :try_start_1
    iget-object v1, v4, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "options"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 260
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v4, 0x4

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_2

    .line 261
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catch_0
    :cond_2
    :goto_2
    move-object v11, v3

    move-object v3, v0

    move-object v0, v11

    goto :goto_3

    :cond_3
    if-eqz v4, :cond_4

    .line 263
    :try_start_2
    iget-object v1, v4, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz v1, :cond_4

    iget-object v1, v4, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v4, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    :cond_4
    move-object v0, v3

    :goto_3
    if-eqz v3, :cond_6

    .line 265
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move-object v6, v3

    goto :goto_7

    .line 266
    :cond_6
    :goto_4
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 267
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "null"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_5

    :cond_7
    move-object v1, p3

    goto :goto_6

    :cond_8
    :goto_5
    invoke-static/range {p4 .. p4}, Lru/stalker/anomaly/LiveTalkLines;->greet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    .line 268
    :cond_9
    invoke-static/range {p4 .. p5}, Lru/stalker/anomaly/LiveTalkLines;->offline(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :goto_6
    move-object v6, v1

    :goto_7
    if-eqz v0, :cond_a

    .line 270
    array-length v1, v0

    if-nez v1, :cond_b

    :cond_a
    invoke-static {}, Lru/stalker/anomaly/LiveTalkLines;->options()[Ljava/lang/String;

    move-result-object v0

    :cond_b
    move-object v7, v0

    .line 273
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud;->h:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;

    move-object v3, p0

    move v5, p1

    move/from16 v4, p6

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/LiveHud;IILjava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$openInput$2$ru-stalker-anomaly-LiveHud(Landroid/widget/EditText;II)V
    .locals 2

    .line 319
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 320
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->closeChat()V

    .line 321
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lru/stalker/anomaly/LiveHud;->talkGen:I

    if-ne p2, v0, :cond_0

    iget v0, p0, Lru/stalker/anomaly/LiveHud;->talkMeet:I

    if-ne p3, v0, :cond_0

    invoke-direct {p0, p3, p2, p1, p1}, Lru/stalker/anomaly/LiveHud;->ask(IILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$openInput$5$ru-stalker-anomaly-LiveHud(Landroid/view/View;)V
    .locals 0

    .line 331
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->closeChat()V

    return-void
.end method

.method synthetic lambda$openInput$6$ru-stalker-anomaly-LiveHud(Landroid/widget/EditText;)V
    .locals 2

    .line 342
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 343
    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 182
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud;->engine:Lru/stalker/anomaly/LiveHud$Engine;

    invoke-interface {v0}, Lru/stalker/anomaly/LiveHud$Engine;->inWorld()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 183
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveHud;->getHeight()I

    .line 184
    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->banner:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lru/stalker/anomaly/LiveHud;->bannerUntil:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_1

    .line 185
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v3, v1

    long-to-float v1, v3

    const/high16 v2, 0x44160000    # 600.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 186
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 187
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41b00000    # 22.0f

    iget v4, p0, Lru/stalker/anomaly/LiveHud;->d:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 188
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    iget-object v3, p0, Lru/stalker/anomaly/LiveHud;->banner:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v4, 0x42700000    # 60.0f

    iget v5, p0, Lru/stalker/anomaly/LiveHud;->d:F

    mul-float/2addr v5, v4

    add-float/2addr v2, v5

    .line 189
    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v0, v5

    div-float/2addr v2, v5

    sub-float v5, v0, v2

    iget v6, p0, Lru/stalker/anomaly/LiveHud;->d:F

    const/high16 v7, 0x41600000    # 14.0f

    mul-float/2addr v7, v6

    add-float/2addr v2, v0

    const/high16 v8, 0x42940000    # 74.0f

    mul-float/2addr v6, v8

    invoke-direct {v4, v5, v7, v2, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 190
    new-instance v2, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v2, v5}, Landroid/graphics/Paint;-><init>(I)V

    const v5, -0x1feff5fa

    .line 191
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v5, 0x43600000    # 224.0f

    mul-float/2addr v5, v1

    float-to-int v5, v5

    .line 192
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 193
    iget v5, p0, Lru/stalker/anomaly/LiveHud;->d:F

    const/high16 v6, 0x41000000    # 8.0f

    mul-float v7, v5, v6

    mul-float/2addr v5, v6

    invoke-virtual {p1, v4, v7, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 194
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v5, 0x3fc00000    # 1.5f

    .line 195
    iget v7, p0, Lru/stalker/anomaly/LiveHud;->d:F

    mul-float/2addr v7, v5

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 196
    iget v5, p0, Lru/stalker/anomaly/LiveHud;->bannerColor:I

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v5, 0x43480000    # 200.0f

    mul-float/2addr v5, v1

    float-to-int v5, v5

    .line 197
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 198
    iget v5, p0, Lru/stalker/anomaly/LiveHud;->d:F

    mul-float v7, v5, v6

    mul-float/2addr v5, v6

    invoke-virtual {p1, v4, v7, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 199
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    iget v5, p0, Lru/stalker/anomaly/LiveHud;->bannerColor:I

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 200
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v1, v5

    float-to-int v1, v1

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 201
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    iget v5, p0, Lru/stalker/anomaly/LiveHud;->d:F

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v6, v5

    const/high16 v7, -0x1000000

    invoke-virtual {v2, v6, v3, v5, v7}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 202
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->banner:Ljava/lang/String;

    iget v3, v4, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41f00000    # 30.0f

    iget v6, p0, Lru/stalker/anomaly/LiveHud;->d:F

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    iget-object v5, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v0, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 203
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->banner2:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 204
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41480000    # 12.5f

    iget v5, p0, Lru/stalker/anomaly/LiveHud;->d:F

    mul-float/2addr v5, v3

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 205
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    const v3, -0xe1931

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 206
    iget-object v2, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 207
    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->banner2:Ljava/lang/String;

    iget v2, v4, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x42480000    # 50.0f

    iget v4, p0, Lru/stalker/anomaly/LiveHud;->d:F

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    iget-object v3, p0, Lru/stalker/anomaly/LiveHud;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method onEvent(Ljava/lang/Runnable;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lru/stalker/anomaly/LiveHud;->onEvent:Ljava/lang/Runnable;

    return-void
.end method

.method start()V
    .locals 2

    .line 78
    iget-boolean v0, p0, Lru/stalker/anomaly/LiveHud;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 79
    iput-boolean v0, p0, Lru/stalker/anomaly/LiveHud;->running:Z

    .line 80
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method stop()V
    .locals 2

    const/4 v0, 0x0

    .line 84
    iput-boolean v0, p0, Lru/stalker/anomaly/LiveHud;->running:Z

    .line 85
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/LiveHud;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
