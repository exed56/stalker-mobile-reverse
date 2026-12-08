.class final Lru/stalker/anomaly/FallenPlaque;
.super Landroid/view/View;
.source "FallenPlaque.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/FallenPlaque$Gate;
    }
.end annotation


# static fields
.field private static final CREAM:I = -0x131c38

.field private static final DIM:I = -0x65697c

.field private static final GOLD:I = -0xd4dcd

.field private static final GOLD_HI:I = -0x2c96

.field private static final RED:I = -0x1acdd5

.field private static final RED_HI:I = -0xa5bc

.field private static final RED_LO:I = -0x71e4ea

.field private static final SHOW_M:F = 15.0f

.field private static final SOCK_B:F = 0.758f

.field private static final SOCK_L:F = 0.063f

.field private static final SOCK_R:F = 0.2215f

.field private static final SOCK_T:F = 0.233f

.field private static final STEEL:I = -0xc5c7d4

.field private static final TEXT:I = -0x171b28

.field private static final TXT_B:F = 0.85f

.field private static final TXT_L:F = 0.262f

.field private static final TXT_R:F = 0.945f

.field private static final TXT_T:F = 0.205f


# instance fields
.field private appear:F

.field private final avatars:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final btn:Landroid/graphics/RectF;

.field private busy:Z

.field private final byId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final card:Landroid/graphics/RectF;

.field private final close:Landroid/graphics/RectF;

.field private final d:F

.field private final dismissed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final faces:Lru/stalker/anomaly/Legends$Faces;

.field private final gate:Lru/stalker/anomaly/FallenPlaque$Gate;

.field private final h:Landroid/os/Handler;

.field private honoredAt:J

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private lastFetch:J

.field private nearDist:I

.field private nearId:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private plate:Landroid/graphics/Bitmap;

.field private plateBtn:Landroid/graphics/Bitmap;

.field private pressBtn:Z

.field private final r:Landroid/graphics/RectF;

.field private final shopDir:Ljava/io/File;

.field private shownAt:J

.field private started:Z

.field private final tBtn:Landroid/text/TextPaint;

.field private final tSmall:Landroid/text/TextPaint;

.field private final tStamp:Landroid/text/TextPaint;

.field private final tTitle:Landroid/text/TextPaint;

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method static bridge synthetic -$$Nest$fgetappear(Lru/stalker/anomaly/FallenPlaque;)F
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/FallenPlaque;->appear:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetbyId(Lru/stalker/anomaly/FallenPlaque;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/FallenPlaque;->byId:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdismissed(Lru/stalker/anomaly/FallenPlaque;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/FallenPlaque;->dismissed:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetgate(Lru/stalker/anomaly/FallenPlaque;)Lru/stalker/anomaly/FallenPlaque$Gate;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/FallenPlaque;->gate:Lru/stalker/anomaly/FallenPlaque$Gate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/anomaly/FallenPlaque;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/FallenPlaque;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethonoredAt(Lru/stalker/anomaly/FallenPlaque;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/FallenPlaque;->honoredAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlastFetch(Lru/stalker/anomaly/FallenPlaque;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/FallenPlaque;->lastFetch:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetnearDist(Lru/stalker/anomaly/FallenPlaque;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/FallenPlaque;->nearDist:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetnearId(Lru/stalker/anomaly/FallenPlaque;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/FallenPlaque;->nearId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshownAt(Lru/stalker/anomaly/FallenPlaque;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/FallenPlaque;->shownAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetstarted(Lru/stalker/anomaly/FallenPlaque;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/FallenPlaque;->started:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputappear(Lru/stalker/anomaly/FallenPlaque;F)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/FallenPlaque;->appear:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhonoredAt(Lru/stalker/anomaly/FallenPlaque;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/anomaly/FallenPlaque;->honoredAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastFetch(Lru/stalker/anomaly/FallenPlaque;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/anomaly/FallenPlaque;->lastFetch:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputshownAt(Lru/stalker/anomaly/FallenPlaque;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/anomaly/FallenPlaque;->shownAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mfetch(Lru/stalker/anomaly/FallenPlaque;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/FallenPlaque;->fetch()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadNear(Lru/stalker/anomaly/FallenPlaque;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/FallenPlaque;->readNear()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/FallenPlaque$Gate;Ljava/io/File;)V
    .locals 7

    .line 77
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->h:Landroid/os/Handler;

    .line 54
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->io:Ljava/util/concurrent/ExecutorService;

    .line 56
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    .line 57
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->tTitle:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/FallenPlaque;->tBtn:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/FallenPlaque;->tStamp:Landroid/text/TextPaint;

    .line 59
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    .line 61
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->byId:Ljava/util/Map;

    .line 62
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->avatars:Ljava/util/Map;

    .line 65
    const-string v1, ""

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->nearId:Ljava/lang/String;

    const/16 v1, 0x63

    .line 66
    iput v1, p0, Lru/stalker/anomaly/FallenPlaque;->nearDist:I

    const-wide/32 v5, -0xf4240

    .line 69
    iput-wide v5, p0, Lru/stalker/anomaly/FallenPlaque;->lastFetch:J

    .line 73
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->dismissed:Ljava/util/Set;

    .line 74
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->close:Landroid/graphics/RectF;

    .line 109
    new-instance v1, Lru/stalker/anomaly/FallenPlaque$1;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/FallenPlaque$1;-><init>(Lru/stalker/anomaly/FallenPlaque;)V

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->tick:Ljava/lang/Runnable;

    .line 78
    iput-object p2, p0, Lru/stalker/anomaly/FallenPlaque;->gate:Lru/stalker/anomaly/FallenPlaque$Gate;

    .line 79
    iput-object p3, p0, Lru/stalker/anomaly/FallenPlaque;->shopDir:Ljava/io/File;

    .line 80
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->plaqueScale(Landroid/content/Context;)F

    move-result p3

    mul-float/2addr p2, p3

    iput p2, p0, Lru/stalker/anomaly/FallenPlaque;->d:F

    .line 81
    new-instance p2, Lru/stalker/anomaly/Legends$Faces;

    invoke-direct {p2, p1}, Lru/stalker/anomaly/Legends$Faces;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/anomaly/FallenPlaque;->faces:Lru/stalker/anomaly/Legends$Faces;

    .line 82
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, -0x131c38

    .line 83
    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 84
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, -0x65697c

    .line 85
    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setColor(I)V

    const p1, 0x3d23d70a    # 0.04f

    .line 86
    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 87
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, 0x3da3d70a    # 0.08f

    .line 88
    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 89
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 90
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, 0x3df5c28f    # 0.12f

    .line 91
    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 92
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private avatar(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 249
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 250
    iget-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->avatars:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 253
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenPlaque;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 p1, 0x0

    .line 255
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->avatars:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/FallenPlaque;->avatars:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method private dp(F)F
    .locals 1

    .line 95
    iget v0, p0, Lru/stalker/anomaly/FallenPlaque;->d:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private fetch()V
    .locals 2

    .line 137
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/FallenPlaque$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/FallenPlaque$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/FallenPlaque;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private honor()V
    .locals 4

    .line 191
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->byId:Ljava/util/Map;

    iget-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->nearId:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    .line 192
    iget-boolean v1, p0, Lru/stalker/anomaly/FallenPlaque;->busy:Z

    if-nez v1, :cond_1

    const-string v1, "honored"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 193
    iput-boolean v1, p0, Lru/stalker/anomaly/FallenPlaque;->busy:Z

    .line 194
    iget-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->nearId:Ljava/lang/String;

    .line 195
    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/anomaly/FallenPlaque$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, v1, v0}, Lru/stalker/anomaly/FallenPlaque$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/FallenPlaque;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private readNear()V
    .locals 6

    .line 171
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->shopDir:Ljava/io/File;

    const-string v2, "fallen_near.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 172
    const-string v1, ""

    .line 175
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x100

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7530

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 177
    :catch_0
    :cond_0
    const-string v0, "\\|"

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 178
    array-length v1, v0

    const/4 v2, 0x2

    const/16 v3, 0x63

    if-lt v1, v2, :cond_1

    const/4 v1, 0x0

    aget-object v2, v0, v1

    const-string v4, "\\d{1,12}"

    invoke-virtual {v2, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 179
    aget-object v1, v0, v1

    iput-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->nearId:Ljava/lang/String;

    const/4 v1, 0x1

    .line 181
    :try_start_1
    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/FallenPlaque;->nearDist:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 183
    :catch_1
    iput v3, p0, Lru/stalker/anomaly/FallenPlaque;->nearDist:I

    goto :goto_0

    .line 186
    :cond_1
    iput v3, p0, Lru/stalker/anomaly/FallenPlaque;->nearDist:I

    :goto_0
    return-void
.end method

.method private res(I)Landroid/graphics/Bitmap;
    .locals 1

    .line 272
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenPlaque;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private static when(J)Ljava/lang/String;
    .locals 3

    .line 261
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 262
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 263
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/16 p1, 0xb

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    const-string v2, "%d:%02d"

    invoke-static {p0, v2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    .line 264
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-ne v2, p1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-ne v0, p1, :cond_0

    .line 265
    const-string p1, "\u0441\u0435\u0433\u043e\u0434\u043d\u044f, "

    goto :goto_0

    :cond_0
    const-string p1, "\u0432\u0447\u0435\u0440\u0430, "

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$fetch$0$ru-stalker-anomaly-FallenPlaque(Ljava/util/Map;)V
    .locals 1

    .line 163
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->byId:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 164
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->byId:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method synthetic lambda$fetch$1$ru-stalker-anomaly-FallenPlaque()V
    .locals 12

    .line 0
    const-string v0, "fallen?g=anomaly&me="

    .line 139
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenPlaque;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "list"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_1

    goto/16 :goto_6

    .line 142
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 143
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    .line 144
    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_7

    .line 145
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_2

    move-object v7, v1

    goto :goto_2

    .line 146
    :cond_2
    const-string v7, "pos"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    :goto_2
    const-string v8, ""

    if-nez v6, :cond_3

    goto :goto_3

    :cond_3
    :try_start_1
    const-string v9, "level"

    invoke-virtual {v6, v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_3
    if-eqz v7, :cond_6

    .line 148
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/4 v10, 0x3

    if-ne v9, v10, :cond_6

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_6

    const-string v9, "[a-z0-9_]+"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4

    goto :goto_4

    .line 149
    :cond_4
    const-string v9, "id"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 150
    const-string v10, "\\d{1,12}"

    invoke-virtual {v9, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    goto :goto_4

    .line 151
    :cond_5
    invoke-interface {v3, v9, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v9, 0x7c

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v10

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v10

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v8, 0x2

    .line 153
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v7, "kind"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0xa

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 155
    :cond_7
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->shopDir:Ljava/io/File;

    const-string v4, "fallen.txt"

    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 156
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 157
    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lru/stalker/anomaly/FallenPlaque;->shopDir:Ljava/io/File;

    const-string v5, "fallen.txt.tmp"

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 158
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 159
    :try_start_2
    invoke-virtual {v4, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 160
    :try_start_3
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 161
    invoke-virtual {v2, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 162
    :cond_8
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->h:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/FallenPlaque$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v3}, Lru/stalker/anomaly/FallenPlaque$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/FallenPlaque;Ljava/util/Map;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catchall_0
    move-exception v0

    .line 158
    :try_start_4
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    :goto_6
    return-void
.end method

.method synthetic lambda$honor$2$ru-stalker-anomaly-FallenPlaque(ILorg/json/JSONObject;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 203
    iput-boolean v0, p0, Lru/stalker/anomaly/FallenPlaque;->busy:Z

    if-gez p1, :cond_0

    return-void

    .line 206
    :cond_0
    :try_start_0
    const-string v0, "honored"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 207
    const-string v0, "honors"

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 209
    :catch_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/anomaly/FallenPlaque;->honoredAt:J

    .line 210
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenPlaque;->invalidate()V

    return-void
.end method

.method synthetic lambda$honor$3$ru-stalker-anomaly-FallenPlaque(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 4

    .line 196
    const-string v0, "fallen"

    const/4 v1, -0x1

    .line 198
    :try_start_0
    const-string v2, "action"

    const-string v3, "honor"

    filled-new-array {v2, v3, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 199
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "honors"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v1, p1

    .line 202
    :catch_0
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/FallenPlaque;->h:Landroid/os/Handler;

    new-instance v0, Lru/stalker/anomaly/FallenPlaque$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v1, p2}, Lru/stalker/anomaly/FallenPlaque$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/FallenPlaque;ILorg/json/JSONObject;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 283
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->setEmpty()V

    .line 284
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->setEmpty()V

    .line 285
    iget v2, v0, Lru/stalker/anomaly/FallenPlaque;->appear:F

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    goto/16 :goto_a

    .line 286
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->byId:Ljava/util/Map;

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->nearId:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lorg/json/JSONObject;

    if-nez v10, :cond_1

    goto/16 :goto_a

    .line 288
    :cond_1
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->plate:Landroid/graphics/Bitmap;

    if-nez v2, :cond_2

    const v2, 0x7f010079

    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenPlaque;->res(I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->plate:Landroid/graphics/Bitmap;

    .line 289
    :cond_2
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->plateBtn:Landroid/graphics/Bitmap;

    if-nez v2, :cond_3

    const v2, 0x7f010078

    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenPlaque;->res(I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->plateBtn:Landroid/graphics/Bitmap;

    .line 290
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 291
    iget v13, v0, Lru/stalker/anomaly/FallenPlaque;->appear:F

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v2, v13

    .line 292
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v2, 0x43eb0000    # 470.0f

    .line 293
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v2

    invoke-virtual {v0}, Lru/stalker/anomaly/FallenPlaque;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42000000    # 32.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v14

    .line 294
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->plate:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v14

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->plate:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    goto :goto_0

    :cond_4
    const v2, 0x403e147b    # 2.97f

    div-float v2, v14, v2

    :goto_0
    move v15, v2

    .line 295
    invoke-virtual {v0}, Lru/stalker/anomaly/FallenPlaque;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v14

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v3

    sub-float/2addr v2, v3

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v3, v7, v13

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v0}, Lru/stalker/anomaly/FallenPlaque;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const v16, 0x3e4ccccd    # 0.2f

    mul-float v3, v3, v16

    .line 296
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    add-float v5, v2, v14

    add-float v6, v3, v15

    invoke-virtual {v4, v2, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 297
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 298
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 299
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->plate:Landroid/graphics/Bitmap;

    const/16 v3, 0xff

    if-eqz v2, :cond_5

    .line 300
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 301
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->plate:Landroid/graphics/Bitmap;

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 302
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_1

    .line 304
    :cond_5
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const v4, -0xe5e6eb

    invoke-static {v4, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 305
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :goto_1
    long-to-double v4, v11

    const-wide v17, 0x4056800000000000L    # 90.0

    div-double v17, v4, v17

    move-wide/from16 v19, v4

    .line 308
    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v17, 0x3df5c28f    # 0.12f

    mul-float v3, v3, v17

    const v4, 0x3f4ccccd    # 0.8f

    add-float/2addr v3, v4

    const-wide v4, 0x4042800000000000L    # 37.0

    div-double v4, v19, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 309
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    new-instance v18, Landroid/graphics/RadialGradient;

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const v6, 0x3e0f5c29    # 0.14f

    mul-float/2addr v6, v14

    add-float v19, v5, v6

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    const/high16 v25, 0x3f000000    # 0.5f

    mul-float v6, v15, v25

    add-float v20, v5, v6

    mul-float v21, v14, v25

    const v5, 0x3e23d70a    # 0.16f

    mul-float/2addr v5, v13

    mul-float/2addr v5, v3

    const v3, -0x1acdd5

    invoke-static {v3, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v22

    const/16 v23, 0x0

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v18 .. v24}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v18

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 311
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    const v5, 0x3cf5c28f    # 0.03f

    mul-float/2addr v5, v14

    add-float/2addr v4, v5

    iget-object v6, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    mul-float v18, v15, v17

    add-float v6, v6, v18

    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v5

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    sub-float v5, v5, v18

    move/from16 v18, v3

    move v3, v6

    iget-object v6, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    move/from16 v33, v4

    move v4, v2

    move/from16 v2, v33

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 312
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 315
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const v4, 0x3d810625    # 0.063f

    mul-float/2addr v4, v14

    add-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const v5, 0x3e6e978d    # 0.233f

    mul-float/2addr v5, v15

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const v6, 0x3e62d0e5    # 0.2215f

    mul-float/2addr v6, v14

    add-float/2addr v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    const v18, 0x3f420c4a    # 0.758f

    mul-float v18, v18, v15

    add-float v6, v6, v18

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 316
    const-string v2, "portrait"

    const/4 v3, 0x1

    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenPlaque;->avatar(I)Landroid/graphics/Bitmap;

    move-result-object v2

    const v18, 0x3f59999a    # 0.85f

    if-eqz v2, :cond_6

    .line 318
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v21, 0x40000000    # 2.0f

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v2, v7, v6}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 319
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 320
    iget-object v7, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v7, v5

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v5, v4

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 321
    invoke-virtual {v6, v4, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 322
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v4

    div-float v7, v7, v21

    sub-float/2addr v5, v7

    iget-object v7, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v4

    div-float v2, v2, v21

    sub-float/2addr v7, v2

    invoke-virtual {v6, v5, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 323
    invoke-virtual {v3, v6}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 324
    new-instance v2, Landroid/graphics/ColorMatrix;

    invoke-direct {v2}, Landroid/graphics/ColorMatrix;-><init>()V

    const v4, 0x3eb33333    # 0.35f

    .line 325
    invoke-virtual {v2, v4}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 326
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v5, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 327
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 328
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x436b0000    # 235.0f

    mul-float/2addr v3, v13

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 329
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 330
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 331
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 332
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 334
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    new-instance v26, Landroid/graphics/RadialGradient;

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v27

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v28

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float v29, v4, v18

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float/2addr v4, v13

    const/high16 v5, -0x1000000

    invoke-static {v5, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    const/4 v6, 0x0

    filled-new-array {v6, v6, v4}, [I

    move-result-object v30

    const/4 v4, 0x3

    new-array v4, v4, [F

    fill-array-data v4, :array_0

    sget-object v32, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v31, v4

    invoke-direct/range {v26 .. v32}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v26

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 336
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 337
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2

    :cond_6
    const/16 v3, 0xff

    const/high16 v5, -0x1000000

    const/4 v6, 0x0

    const/high16 v21, 0x40000000    # 2.0f

    .line 339
    :goto_2
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float v7, v2, v16

    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v7

    sub-float/2addr v2, v4

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v4

    .line 340
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const v5, -0xeaecf1

    invoke-static {v5, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    move/from16 v4, v21

    .line 341
    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v5

    add-float/2addr v5, v7

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 342
    iget-object v1, v0, Lru/stalker/anomaly/FallenPlaque;->faces:Lru/stalker/anomaly/Legends$Faces;

    move/from16 v22, v6

    move v6, v3

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const-string v4, "kind"

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v5, v9

    const/4 v9, 0x0

    move v5, v2

    move-wide/from16 v27, v11

    move/from16 v12, v22

    const/high16 v11, 0x3f800000    # 1.0f

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v9}, Lru/stalker/anomaly/Legends$Faces;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/ColorFilter;)V

    move-object v1, v2

    move v9, v8

    .line 343
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 344
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const v3, 0x3fb33333    # 1.4f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 345
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const v3, -0x1acdd5

    invoke-static {v3, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 346
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v7, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 347
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 350
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const v3, 0x3e8624dd    # 0.262f

    mul-float/2addr v3, v14

    add-float/2addr v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const v4, 0x3f71eb85    # 0.945f

    mul-float/2addr v14, v4

    add-float/2addr v14, v3

    sub-float v3, v14, v2

    .line 351
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const v5, 0x3e51eb85    # 0.205f

    mul-float/2addr v5, v15

    add-float v20, v4, v5

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    mul-float v15, v15, v18

    add-float/2addr v4, v15

    sub-float v15, v4, v20

    .line 352
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    const v6, 0x3deb851f    # 0.115f

    mul-float/2addr v6, v15

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 353
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    const v7, -0xa5bc

    invoke-static {v7, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 354
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    invoke-direct {v0, v11}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v7

    invoke-direct {v0, v11}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v8

    const/high16 v12, -0x40000000    # -2.0f

    const/4 v11, 0x0

    invoke-virtual {v5, v7, v11, v8, v12}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    const v5, 0x3e428f5c    # 0.19f

    mul-float/2addr v5, v15

    add-float v5, v20, v5

    .line 355
    iget-object v7, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    const-string v8, "\u041f\u0410\u041b \u041e\u0422 \u041b\u0415\u0413\u0415\u041d\u0414\u042b"

    invoke-virtual {v1, v8, v2, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 356
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tTitle:Landroid/text/TextPaint;

    const v7, 0x3e6147ae    # 0.22f

    mul-float/2addr v7, v15

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 357
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tTitle:Landroid/text/TextPaint;

    const v12, -0x131c38

    invoke-static {v12, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 358
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tTitle:Landroid/text/TextPaint;

    const/high16 v7, 0x3fc00000    # 1.5f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v8

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v7

    const/high16 v12, -0x20000000

    invoke-virtual {v5, v8, v11, v7, v12}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 359
    const-string v5, "nick"

    const-string v7, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-virtual {v10, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0417\u0434\u0435\u0441\u044c \u043f\u0430\u043b "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 360
    iget-object v7, v0, Lru/stalker/anomaly/FallenPlaque;->tTitle:Landroid/text/TextPaint;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v5, v7, v3, v8}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    const v7, 0x3edc28f6    # 0.43f

    mul-float/2addr v7, v15

    add-float v7, v20, v7

    iget-object v8, v0, Lru/stalker/anomaly/FallenPlaque;->tTitle:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v2, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 361
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tTitle:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 362
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    mul-float v7, v15, v17

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 363
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    const v7, -0x171b28

    invoke-static {v7, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 364
    const-string v5, "legend"

    const-string v7, "\u043b\u0435\u0433\u0435\u043d\u0434\u0430"

    invoke-virtual {v10, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 365
    const-string v7, "levelName"

    const-string v8, ""

    invoke-virtual {v10, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 366
    const-string v12, "null"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_7

    move-object v7, v8

    :cond_7
    const/4 v11, 0x0

    .line 367
    invoke-virtual {v5, v11}, Ljava/lang/String;->charAt(I)C

    move-result v22

    invoke-static/range {v22 .. v22}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v11

    move/from16 v22, v3

    const/4 v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v3, "at"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v29

    invoke-static/range {v29 .. v30}, Lru/stalker/anomaly/FallenPlaque;->when(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v29

    move/from16 v30, v15

    const-string v15, "  \u00b7  "

    if-eqz v29, :cond_8

    move-object v7, v8

    move/from16 v29, v9

    goto :goto_3

    :cond_8
    move/from16 v29, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 368
    const-string v5, "avenger"

    invoke-virtual {v10, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 369
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_9

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    const/16 v19, 0x1

    goto :goto_4

    :cond_9
    const/16 v19, 0x0

    .line 370
    :goto_4
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    if-eqz v19, :cond_a

    mul-float v7, v22, v25

    goto :goto_5

    :cond_a
    move/from16 v7, v22

    :goto_5
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v5, v7, v8}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    const v5, 0x3f1c28f6    # 0.61f

    mul-float v15, v30, v5

    add-float v15, v20, v15

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v15, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 373
    const-string v3, "honored"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    const v3, 0x3e8a3d71    # 0.27f

    mul-float v12, v30, v3

    const v3, 0x3f0f5c29    # 0.56f

    mul-float v3, v3, v22

    const/high16 v5, 0x433e0000    # 190.0f

    .line 374
    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 375
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    sub-float v3, v14, v3

    sub-float v7, v4, v12

    invoke-virtual {v5, v3, v7, v14, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 376
    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 377
    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    const v4, -0x65697c

    invoke-static {v4, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 378
    const-string v3, "honors"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041f\u043e\u0447\u0442\u0438\u043b\u0438: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->descent()F

    move-result v6

    add-float/2addr v5, v6

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v5, v10

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 379
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 380
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 381
    iget-boolean v2, v0, Lru/stalker/anomaly/FallenPlaque;->pressBtn:Z

    if-eqz v2, :cond_b

    if-nez v11, :cond_b

    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const v4, 0x3f75c28f    # 0.96f

    const v5, 0x3f75c28f    # 0.96f

    invoke-virtual {v1, v4, v5, v2, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    :cond_b
    const/high16 v2, 0x40400000    # 3.0f

    .line 382
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v6

    .line 383
    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v13

    const/high16 v5, -0x1000000

    invoke-static {v5, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 384
    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v5

    sub-float/2addr v3, v5

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v7

    sub-float/2addr v5, v7

    iget-object v7, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v8

    add-float/2addr v7, v8

    iget-object v8, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v4

    add-float/2addr v8, v4

    move v4, v2

    move v2, v3

    move v3, v5

    move v5, v8

    iget-object v8, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    move/from16 v23, v4

    move v4, v7

    move v7, v6

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 385
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->plateBtn:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_d

    .line 386
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 387
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    if-eqz v11, :cond_c

    .line 389
    new-instance v2, Landroid/graphics/ColorMatrix;

    invoke-direct {v2}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v3, 0x0

    .line 390
    invoke-virtual {v2, v3}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 391
    new-instance v3, Landroid/graphics/ColorMatrix;

    const/16 v4, 0x14

    new-array v4, v4, [F

    fill-array-data v4, :array_1

    invoke-direct {v3, v4}, Landroid/graphics/ColorMatrix;-><init>([F)V

    invoke-virtual {v2, v3}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    .line 392
    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v4, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 394
    :cond_c
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    move/from16 v8, v29

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 395
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->plateBtn:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 396
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 397
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 398
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 400
    :cond_d
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-eqz v11, :cond_e

    .line 401
    iget-wide v2, v0, Lru/stalker/anomaly/FallenPlaque;->honoredAt:J

    sub-long v2, v27, v2

    long-to-float v2, v2

    const v3, 0x44bb8000    # 1500.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v7, v3, v2

    const/4 v2, 0x0

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    goto :goto_6

    :cond_e
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 402
    :goto_6
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v5

    invoke-direct {v0, v10}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v3

    mul-float/2addr v3, v4

    add-float/2addr v5, v3

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 403
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const v7, -0xd4dcd

    if-eqz v11, :cond_f

    move v3, v7

    goto :goto_7

    :cond_f
    const v3, -0xa5e5ec

    :goto_7
    invoke-static {v3, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 404
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v6, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 405
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 406
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->tBtn:Landroid/text/TextPaint;

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v12, v3

    invoke-virtual {v2, v12}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 407
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->tBtn:Landroid/text/TextPaint;

    if-eqz v11, :cond_10

    const/16 v3, -0x2c96

    goto :goto_8

    :cond_10
    const/16 v3, -0xb20

    :goto_8
    invoke-static {v3, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 408
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->tBtn:Landroid/text/TextPaint;

    invoke-direct {v0, v10}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v3

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v4

    const/high16 v5, -0x10000000

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6, v4, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    if-eqz v11, :cond_11

    .line 409
    const-string v2, "\u0412\u042b \u041f\u041e\u0427\u0422\u0418\u041b\u0418"

    goto :goto_9

    :cond_11
    iget-boolean v2, v0, Lru/stalker/anomaly/FallenPlaque;->busy:Z

    if-eqz v2, :cond_12

    const-string v2, "\u2026"

    goto :goto_9

    :cond_12
    const-string v2, "\u041f\u041e\u0427\u0422\u0418\u0422\u042c \u041f\u0410\u041c\u042f\u0422\u042c"

    .line 410
    :goto_9
    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/FallenPlaque;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->descent()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v10

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 411
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 412
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    const/high16 v2, 0x41100000    # 9.0f

    .line 414
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    .line 415
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->close:Landroid/graphics/RectF;

    sub-float v6, v3, v2

    sub-float v8, v4, v2

    add-float v11, v3, v2

    add-float v12, v4, v2

    invoke-virtual {v5, v6, v8, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 416
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 417
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v10}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 418
    iget-object v5, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    mul-float v6, v13, v18

    const v8, -0x131c38

    invoke-static {v8, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v5

    move v5, v2

    sub-float v2, v3, v5

    move v6, v3

    sub-float v3, v4, v5

    add-float/2addr v6, v5

    add-float/2addr v5, v4

    move v4, v6

    .line 419
    iget-object v6, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 420
    iget-object v6, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    move v1, v4

    move v4, v2

    move v2, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 421
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-eqz v19, :cond_13

    .line 425
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const/high16 v2, 0x42500000    # 52.0f

    .line 426
    invoke-direct {v0, v2}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v2

    sub-float v2, v14, v2

    mul-float v3, v30, v16

    add-float v3, v20, v3

    const/high16 v4, -0x3ee00000    # -10.0f

    .line 427
    invoke-virtual {v1, v4, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 428
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->tStamp:Landroid/text/TextPaint;

    const v5, 0x3e051eb8    # 0.13f

    mul-float v5, v5, v30

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 429
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->tStamp:Landroid/text/TextPaint;

    const-string v6, "\u041e\u0422\u041e\u041c\u0429\u0401\u041d"

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    .line 430
    iget-object v6, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    div-float/2addr v4, v10

    sub-float v8, v2, v4

    sub-float v5, v3, v5

    add-float/2addr v4, v2

    const v11, 0x3d75c28f    # 0.06f

    mul-float v11, v11, v30

    add-float/2addr v11, v3

    invoke-virtual {v6, v8, v5, v4, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 431
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 432
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v10}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 433
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    const v5, 0x3f733333    # 0.95f

    mul-float/2addr v5, v13

    invoke-static {v7, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 434
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->r:Landroid/graphics/RectF;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v6

    invoke-direct {v0, v5}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v5

    iget-object v8, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v5, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 435
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 436
    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->tStamp:Landroid/text/TextPaint;

    const/16 v5, -0x2c96

    invoke-static {v5, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v12, 0x3f800000    # 1.0f

    .line 437
    invoke-direct {v0, v12}, Lru/stalker/anomaly/FallenPlaque;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/FallenPlaque;->tStamp:Landroid/text/TextPaint;

    const-string v5, "\u041e\u0422\u041e\u041c\u0429\u0401\u041d"

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 438
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 439
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    const v3, 0x3dcccccd    # 0.1f

    mul-float v3, v3, v30

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 440
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    invoke-static {v7, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 441
    iget-object v2, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 442
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u043e\u0442\u043e\u043c\u0441\u0442\u0438\u043b "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    mul-float v4, v22, v25

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v3, v4, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v14, v15, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 443
    iget-object v1, v0, Lru/stalker/anomaly/FallenPlaque;->tSmall:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_13
    :goto_a
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f000000    # 0.5f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3eb33333    # 0.35f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 218
    iget v0, p0, Lru/stalker/anomaly/FallenPlaque;->appear:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return v1

    .line 219
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 220
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v3, 0x1

    if-eqz p1, :cond_4

    if-eq p1, v3, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    .line 242
    iget-boolean p1, p0, Lru/stalker/anomaly/FallenPlaque;->pressBtn:Z

    return p1

    .line 238
    :cond_1
    iput-boolean v1, p0, Lru/stalker/anomaly/FallenPlaque;->pressBtn:Z

    .line 239
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenPlaque;->invalidate()V

    return v3

    .line 230
    :cond_2
    iget-boolean p1, p0, Lru/stalker/anomaly/FallenPlaque;->pressBtn:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 231
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/FallenPlaque;->performHapticFeedback(I)Z

    .line 232
    invoke-direct {p0}, Lru/stalker/anomaly/FallenPlaque;->honor()V

    .line 234
    :cond_3
    iput-boolean v1, p0, Lru/stalker/anomaly/FallenPlaque;->pressBtn:Z

    .line 235
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenPlaque;->invalidate()V

    return v3

    .line 222
    :cond_4
    iget-object p1, p0, Lru/stalker/anomaly/FallenPlaque;->btn:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 223
    iput-boolean v3, p0, Lru/stalker/anomaly/FallenPlaque;->pressBtn:Z

    .line 224
    invoke-virtual {p0}, Lru/stalker/anomaly/FallenPlaque;->invalidate()V

    return v3

    .line 227
    :cond_5
    iget-object p1, p0, Lru/stalker/anomaly/FallenPlaque;->card:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lru/stalker/anomaly/FallenPlaque;->dismissed:Ljava/util/Set;

    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->nearId:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lru/stalker/anomaly/FallenPlaque;->invalidate()V

    return v3

    :cond_6
    return v1
.end method

.method start()V
    .locals 2

    .line 98
    iget-boolean v0, p0, Lru/stalker/anomaly/FallenPlaque;->started:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->shopDir:Ljava/io/File;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 99
    iput-boolean v0, p0, Lru/stalker/anomaly/FallenPlaque;->started:Z

    .line 100
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/FallenPlaque;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method stop()V
    .locals 2

    const/4 v0, 0x0

    .line 104
    iput-boolean v0, p0, Lru/stalker/anomaly/FallenPlaque;->started:Z

    .line 105
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->h:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 106
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method
