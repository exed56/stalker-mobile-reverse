.class final Lru/stalker/anomaly/TalkOverlay$Icons;
.super Ljava/lang/Object;
.source "TalkOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/TalkOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Icons"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/TalkOverlay$Icons$Done;
    }
.end annotation


# static fields
.field private static final atlases:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/ShopPage$Atlas;",
            ">;"
        }
    .end annotation
.end field

.field private static final crops:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final io:Ljava/util/concurrent/ExecutorService;

.field private static final ui:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$sfgetatlases()Landroid/util/LruCache;
    .locals 1

    sget-object v0, Lru/stalker/anomaly/TalkOverlay$Icons;->atlases:Landroid/util/LruCache;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 698
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/TalkOverlay$Icons;->io:Ljava/util/concurrent/ExecutorService;

    .line 699
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lru/stalker/anomaly/TalkOverlay$Icons;->ui:Landroid/os/Handler;

    .line 702
    new-instance v0, Landroid/util/LruCache;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lru/stalker/anomaly/TalkOverlay$Icons;->atlases:Landroid/util/LruCache;

    .line 703
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x60

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lru/stalker/anomaly/TalkOverlay$Icons;->crops:Landroid/util/LruCache;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 696
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$load$0(Lru/stalker/anomaly/TalkOverlay$Icons$Done;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 729
    invoke-interface {p0, p1}, Lru/stalker/anomaly/TalkOverlay$Icons$Done;->accept(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic lambda$load$1(Ljava/lang/String;Lru/stalker/anomaly/TalkOverlay$Icons$Done;)V
    .locals 8

    const/4 v0, 0x0

    .line 712
    :try_start_0
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 713
    invoke-static {v1, v2}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$smcrop([Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 715
    array-length v3, v1

    const/16 v4, 0xc

    if-lt v3, v4, :cond_0

    .line 716
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 717
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x5

    :goto_0
    add-int/lit8 v5, v4, 0x6

    .line 718
    array-length v6, v1

    if-ge v5, v6, :cond_0

    .line 719
    invoke-static {v1, v4}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$smcrop([Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v6

    add-int/lit8 v7, v4, 0x5

    .line 720
    aget-object v7, v1, v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    int-to-float v7, v7

    aget-object v5, v1, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v6, v7, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x7

    goto :goto_0

    .line 723
    :cond_0
    invoke-static {v2}, Lru/stalker/anomaly/TalkOverlay;->trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 724
    sget-object v1, Lru/stalker/anomaly/TalkOverlay$Icons;->crops:Landroid/util/LruCache;

    invoke-virtual {v1, p0, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 726
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0437\u043d\u0430\u0447\u043e\u043a \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "StalkerIcons"

    invoke-static {v2, p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    if-eqz v0, :cond_1

    .line 729
    sget-object p0, Lru/stalker/anomaly/TalkOverlay$Icons;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/TalkOverlay$Icons$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, v0}, Lru/stalker/anomaly/TalkOverlay$Icons$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/TalkOverlay$Icons$Done;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method static load(Ljava/lang/String;Lru/stalker/anomaly/TalkOverlay$Icons$Done;)V
    .locals 2

    if-eqz p0, :cond_2

    .line 706
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 707
    :cond_0
    sget-object v0, Lru/stalker/anomaly/TalkOverlay$Icons;->crops:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 708
    invoke-interface {p1, v0}, Lru/stalker/anomaly/TalkOverlay$Icons$Done;->accept(Landroid/graphics/Bitmap;)V

    return-void

    .line 709
    :cond_1
    sget-object v0, Lru/stalker/anomaly/TalkOverlay$Icons;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/TalkOverlay$Icons$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/TalkOverlay$Icons$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Lru/stalker/anomaly/TalkOverlay$Icons$Done;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method
