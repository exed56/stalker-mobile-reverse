.class final Lru/stalker/anomaly/ModelView;
.super Landroid/view/TextureView;
.source "ModelView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModelView$Listener;,
        Lru/stalker/anomaly/ModelView$Render;
    }
.end annotation


# static fields
.field private static final IO:Ljava/util/concurrent/ExecutorService;

.field private static volatile itemOk:Z

.field private static mounted:Ljava/lang/Boolean;


# instance fields
.field volatile accB:F

.field volatile accG:F

.field volatile accR:F

.field volatile autoSpin:Z

.field volatile baseYaw:F

.field private volatile dragging:Z

.field volatile fps:I

.field private final gameDir:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private generation:I

.field private volatile h:J

.field volatile interactive:Z

.field private volatile intro:F

.field volatile item:Z

.field private listener:Lru/stalker/anomaly/ModelView$Listener;

.field volatile pan:F

.field private volatile paused:Z

.field volatile pitch:F

.field private volatile spin:F

.field private thread:Lru/stalker/anomaly/ModelView$Render;

.field private volatile touchAt:J

.field volatile transparent:Z

.field private final ui:Landroid/os/Handler;

.field private volatile visible:Z

.field private visual:Ljava/lang/String;

.field private volatile waitShow:Z

.field volatile weapon:I

.field volatile yaw:F

.field volatile zoom:F

.field volatile zoomTarget:F


# direct methods
.method static bridge synthetic -$$Nest$fgetdragging(Lru/stalker/anomaly/ModelView;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/ModelView;->dragging:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/anomaly/ModelView;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/ModelView;->h:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetintro(Lru/stalker/anomaly/ModelView;)F
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/ModelView;->intro:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlistener(Lru/stalker/anomaly/ModelView;)Lru/stalker/anomaly/ModelView$Listener;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ModelView;->listener:Lru/stalker/anomaly/ModelView$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpaused(Lru/stalker/anomaly/ModelView;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/ModelView;->paused:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetspin(Lru/stalker/anomaly/ModelView;)F
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/ModelView;->spin:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettouchAt(Lru/stalker/anomaly/ModelView;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/ModelView;->touchAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/anomaly/ModelView;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ModelView;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvisible(Lru/stalker/anomaly/ModelView;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/ModelView;->visible:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwaitShow(Lru/stalker/anomaly/ModelView;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/ModelView;->waitShow:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputintro(Lru/stalker/anomaly/ModelView;F)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/ModelView;->intro:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputspin(Lru/stalker/anomaly/ModelView;F)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/ModelView;->spin:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtouchAt(Lru/stalker/anomaly/ModelView;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/anomaly/ModelView;->touchAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwaitShow(Lru/stalker/anomaly/ModelView;Z)V
    .locals 0

    iput-boolean p1, p0, Lru/stalker/anomaly/ModelView;->waitShow:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mrequest(Lru/stalker/anomaly/ModelView;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ModelView;->request()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetitemOk()Z
    .locals 1

    sget-boolean v0, Lru/stalker/anomaly/ModelView;->itemOk:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputitemOk(Z)V
    .locals 0

    sput-boolean p0, Lru/stalker/anomaly/ModelView;->itemOk:Z

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 32
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModelView;->IO:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x1

    .line 50
    sput-boolean v0, Lru/stalker/anomaly/ModelView;->itemOk:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/io/File;)V
    .locals 1

    .line 58
    new-instance v0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2}, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda3;-><init>(Ljava/io/File;)V

    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/ModelView;-><init>(Landroid/content/Context;Ljava/util/function/Supplier;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/util/function/Supplier;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Supplier<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 62
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 35
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lru/stalker/anomaly/ModelView;->ui:Landroid/os/Handler;

    const/high16 p1, 0x41a00000    # 20.0f

    .line 44
    iput p1, p0, Lru/stalker/anomaly/ModelView;->yaw:F

    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lru/stalker/anomaly/ModelView;->pitch:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lru/stalker/anomaly/ModelView;->zoom:F

    iput v0, p0, Lru/stalker/anomaly/ModelView;->zoomTarget:F

    iput p1, p0, Lru/stalker/anomaly/ModelView;->baseYaw:F

    const p1, 0x3f666666    # 0.9f

    .line 45
    iput p1, p0, Lru/stalker/anomaly/ModelView;->accR:F

    const p1, 0x3f0ccccd    # 0.55f

    iput p1, p0, Lru/stalker/anomaly/ModelView;->accG:F

    const p1, 0x3e19999a    # 0.15f

    iput p1, p0, Lru/stalker/anomaly/ModelView;->accB:F

    const/4 p1, 0x2

    .line 46
    iput p1, p0, Lru/stalker/anomaly/ModelView;->weapon:I

    const/4 p1, 0x1

    .line 47
    iput-boolean p1, p0, Lru/stalker/anomaly/ModelView;->autoSpin:Z

    iput-boolean p1, p0, Lru/stalker/anomaly/ModelView;->interactive:Z

    const/16 p1, 0x3c

    .line 51
    iput p1, p0, Lru/stalker/anomaly/ModelView;->fps:I

    .line 55
    iput v0, p0, Lru/stalker/anomaly/ModelView;->intro:F

    .line 63
    iput-object p2, p0, Lru/stalker/anomaly/ModelView;->gameDir:Ljava/util/function/Supplier;

    .line 64
    sget-boolean p1, Lru/stalker/anomaly/SkinViewNative;->OK:Z

    if-eqz p1, :cond_0

    invoke-static {}, Lru/stalker/anomaly/SkinViewNative;->create()J

    move-result-wide p1

    goto :goto_0

    :cond_0
    const-wide/16 p1, 0x0

    :goto_0
    iput-wide p1, p0, Lru/stalker/anomaly/ModelView;->h:J

    const/4 p1, 0x0

    .line 65
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ModelView;->setOpaque(Z)V

    .line 66
    invoke-virtual {p0, p0}, Lru/stalker/anomaly/ModelView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 67
    invoke-direct {p0}, Lru/stalker/anomaly/ModelView;->touch()V

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/io/File;)Ljava/io/File;
    .locals 0

    return-object p0
.end method

.method static synthetic lambda$release$1(J)V
    .locals 0

    .line 100
    invoke-static {p0, p1}, Lru/stalker/anomaly/SkinViewNative;->destroy(J)V

    return-void
.end method

.method private load(Ljava/lang/String;J)Ljava/lang/String;
    .locals 3

    .line 128
    const-class v0, Lru/stalker/anomaly/ModelView;

    monitor-enter v0

    .line 129
    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/ModelView;->gameDir:Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    if-eqz v1, :cond_0

    .line 131
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/SkinViewNative;->mount(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lru/stalker/anomaly/ModelView;->mounted:Ljava/lang/Boolean;

    .line 132
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    const-string p1, "3D-\u041c\u041e\u0414\u0415\u041b\u042c \u0411\u0415\u0420\u0401\u0422\u0421\u042f \u0418\u0417 \u0424\u0410\u0419\u041b\u041e\u0412 \u0418\u0413\u0420\u042b \u2014 \u0421\u041a\u041e\u041f\u0418\u0420\u0423\u0419\u0422\u0415 \u0418\u0413\u0420\u0423, \u0418 \u0411\u041e\u0415\u0426 \u041e\u0416\u0418\u0412\u0401\u0422"

    return-object p1

    .line 134
    :cond_1
    invoke-static {p2, p3, p1}, Lru/stalker/anomaly/SkinViewNative;->prepare(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    const/4 p1, 0x0

    return-object p1

    .line 135
    :cond_2
    sget-object p2, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u041d\u0415 \u0423\u0414\u0410\u041b\u041e\u0421\u042c \u041e\u0422\u041a\u0420\u042b\u0422\u042c \u041c\u041e\u0414\u0415\u041b\u042c: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    .line 132
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private request()V
    .locals 7

    .line 104
    iget-object v2, p0, Lru/stalker/anomaly/ModelView;->visual:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 105
    iget-wide v0, p0, Lru/stalker/anomaly/ModelView;->h:J

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ModelView;->thread:Lru/stalker/anomaly/ModelView$Render;

    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lru/stalker/anomaly/ModelView$Render;->ready:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 106
    :cond_0
    iget v0, p0, Lru/stalker/anomaly/ModelView;->generation:I

    add-int/lit8 v5, v0, 0x1

    iput v5, p0, Lru/stalker/anomaly/ModelView;->generation:I

    .line 107
    iget-wide v3, p0, Lru/stalker/anomaly/ModelView;->h:J

    .line 108
    sget-object v6, Lru/stalker/anomaly/ModelView;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda4;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/ModelView;Ljava/lang/String;JI)V

    invoke-interface {v6, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private stopThread()V
    .locals 3

    .line 179
    iget-object v0, p0, Lru/stalker/anomaly/ModelView;->thread:Lru/stalker/anomaly/ModelView$Render;

    const/4 v1, 0x0

    .line 180
    iput-object v1, p0, Lru/stalker/anomaly/ModelView;->thread:Lru/stalker/anomaly/ModelView$Render;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 182
    iput-boolean v1, v0, Lru/stalker/anomaly/ModelView$Render;->quit:Z

    .line 183
    invoke-virtual {v0}, Lru/stalker/anomaly/ModelView$Render;->wake()V

    const-wide/16 v1, 0x5dc

    .line 184
    :try_start_0
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ModelView$Render;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method private touch()V
    .locals 4

    .line 190
    invoke-virtual {p0}, Lru/stalker/anomaly/ModelView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v0, v0

    const/high16 v1, 0x43200000    # 160.0f

    div-float/2addr v1, v0

    .line 191
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lru/stalker/anomaly/ModelView;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lru/stalker/anomaly/ModelView$1;

    invoke-direct {v3, p0, v1}, Lru/stalker/anomaly/ModelView$1;-><init>(Lru/stalker/anomaly/ModelView;F)V

    invoke-direct {v0, v2, v3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 217
    new-instance v1, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Lru/stalker/anomaly/ModelView;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lru/stalker/anomaly/ModelView$2;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/ModelView$2;-><init>(Lru/stalker/anomaly/ModelView;)V

    invoke-direct {v1, v2, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    .line 224
    new-instance v2, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1, v0}, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ModelView;Landroid/view/ScaleGestureDetector;Landroid/view/GestureDetector;)V

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModelView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private updateVisible()V
    .locals 1

    .line 173
    invoke-virtual {p0}, Lru/stalker/anomaly/ModelView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/ModelView;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lru/stalker/anomaly/ModelView;->visible:Z

    .line 174
    iget-object v0, p0, Lru/stalker/anomaly/ModelView;->thread:Lru/stalker/anomaly/ModelView$Render;

    if-eqz v0, :cond_1

    .line 175
    invoke-virtual {v0}, Lru/stalker/anomaly/ModelView$Render;->wake()V

    :cond_1
    return-void
.end method


# virtual methods
.method synthetic lambda$request$2$ru-stalker-anomaly-ModelView(ILjava/lang/String;)V
    .locals 1

    .line 111
    iget v0, p0, Lru/stalker/anomaly/ModelView;->generation:I

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_2

    .line 113
    iget-object p1, p0, Lru/stalker/anomaly/ModelView;->listener:Lru/stalker/anomaly/ModelView$Listener;

    if-eqz p1, :cond_1

    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModelView$Listener;->shown(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    const/4 p1, 0x0

    .line 116
    iput p1, p0, Lru/stalker/anomaly/ModelView;->intro:F

    .line 117
    iget p2, p0, Lru/stalker/anomaly/ModelView;->baseYaw:F

    iput p2, p0, Lru/stalker/anomaly/ModelView;->yaw:F

    const/high16 p2, 0x3f800000    # 1.0f

    .line 118
    iput p2, p0, Lru/stalker/anomaly/ModelView;->zoom:F

    iput p2, p0, Lru/stalker/anomaly/ModelView;->zoomTarget:F

    .line 119
    iput p1, p0, Lru/stalker/anomaly/ModelView;->spin:F

    .line 120
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/anomaly/ModelView;->touchAt:J

    const/4 p1, 0x1

    .line 121
    iput-boolean p1, p0, Lru/stalker/anomaly/ModelView;->waitShow:Z

    return-void
.end method

.method synthetic lambda$request$3$ru-stalker-anomaly-ModelView(Ljava/lang/String;JI)V
    .locals 0

    .line 109
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/ModelView;->load(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    .line 110
    iget-object p2, p0, Lru/stalker/anomaly/ModelView;->ui:Landroid/os/Handler;

    new-instance p3, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, p4, p1}, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ModelView;ILjava/lang/String;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$touch$4$ru-stalker-anomaly-ModelView(Landroid/view/ScaleGestureDetector;Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 225
    iget-boolean p3, p0, Lru/stalker/anomaly/ModelView;->interactive:Z

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    .line 226
    :cond_0
    invoke-virtual {p1, p4}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 227
    invoke-virtual {p2, p4}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 228
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_2

    const/4 p3, 0x2

    if-ne p1, p3, :cond_1

    goto :goto_0

    :cond_1
    move p3, v0

    goto :goto_1

    :cond_2
    :goto_0
    move p3, p2

    .line 229
    :goto_1
    iput-boolean p3, p0, Lru/stalker/anomaly/ModelView;->dragging:Z

    if-eq p1, p2, :cond_3

    const/4 p3, 0x3

    if-ne p1, p3, :cond_4

    .line 230
    :cond_3
    iput-boolean v0, p0, Lru/stalker/anomaly/ModelView;->dragging:Z

    :cond_4
    if-nez p1, :cond_5

    .line 231
    invoke-virtual {p0}, Lru/stalker/anomaly/ModelView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lru/stalker/anomaly/ModelView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_5
    return p2
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 167
    invoke-super {p0}, Landroid/view/TextureView;->onAttachedToWindow()V

    .line 168
    invoke-direct {p0}, Lru/stalker/anomaly/ModelView;->updateVisible()V

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    .line 141
    iget-wide p2, p0, Lru/stalker/anomaly/ModelView;->h:J

    const-wide/16 v0, 0x0

    cmp-long p2, p2, v0

    if-nez p2, :cond_0

    return-void

    .line 142
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/ModelView;->updateVisible()V

    .line 143
    new-instance p2, Lru/stalker/anomaly/ModelView$Render;

    invoke-direct {p2, p0, p1}, Lru/stalker/anomaly/ModelView$Render;-><init>(Lru/stalker/anomaly/ModelView;Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lru/stalker/anomaly/ModelView;->thread:Lru/stalker/anomaly/ModelView$Render;

    .line 144
    invoke-virtual {p2}, Lru/stalker/anomaly/ModelView$Render;->start()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 150
    invoke-direct {p0}, Lru/stalker/anomaly/ModelView;->stopThread()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 157
    invoke-super {p0, p1, p2}, Landroid/view/TextureView;->onVisibilityChanged(Landroid/view/View;I)V

    .line 158
    invoke-direct {p0}, Lru/stalker/anomaly/ModelView;->updateVisible()V

    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 162
    invoke-super {p0, p1}, Landroid/view/TextureView;->onWindowVisibilityChanged(I)V

    .line 163
    invoke-direct {p0}, Lru/stalker/anomaly/ModelView;->updateVisible()V

    return-void
.end method

.method release()V
    .locals 4

    .line 95
    invoke-direct {p0}, Lru/stalker/anomaly/ModelView;->stopThread()V

    .line 98
    iget-wide v0, p0, Lru/stalker/anomaly/ModelView;->h:J

    const-wide/16 v2, 0x0

    .line 99
    iput-wide v2, p0, Lru/stalker/anomaly/ModelView;->h:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 100
    sget-object v2, Lru/stalker/anomaly/ModelView;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, v1}, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda2;-><init>(J)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method setAccent(I)V
    .locals 2

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    .line 82
    iput v0, p0, Lru/stalker/anomaly/ModelView;->accR:F

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    div-float/2addr v0, v1

    .line 83
    iput v0, p0, Lru/stalker/anomaly/ModelView;->accG:F

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    div-float/2addr p1, v1

    .line 84
    iput p1, p0, Lru/stalker/anomaly/ModelView;->accB:F

    return-void
.end method

.method setListener(Lru/stalker/anomaly/ModelView$Listener;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lru/stalker/anomaly/ModelView;->listener:Lru/stalker/anomaly/ModelView$Listener;

    return-void
.end method

.method setPaused(Z)V
    .locals 1

    .line 88
    iput-boolean p1, p0, Lru/stalker/anomaly/ModelView;->paused:Z

    .line 89
    iget-object v0, p0, Lru/stalker/anomaly/ModelView;->thread:Lru/stalker/anomaly/ModelView$Render;

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    .line 90
    invoke-virtual {v0}, Lru/stalker/anomaly/ModelView$Render;->wake()V

    :cond_0
    return-void
.end method

.method show(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lru/stalker/anomaly/ModelView;->visual:Ljava/lang/String;

    .line 78
    invoke-direct {p0}, Lru/stalker/anomaly/ModelView;->request()V

    return-void
.end method

.method supported()Z
    .locals 4

    .line 71
    iget-wide v0, p0, Lru/stalker/anomaly/ModelView;->h:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
