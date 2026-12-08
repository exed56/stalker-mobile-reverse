.class public Lru/stalker/anomaly/GameActivity;
.super Lorg/libsdl/app/SDLActivity;
.source "GameActivity.java"


# static fields
.field private static final GAME_TITLE:Ljava/lang/String; = "\u0410\u041d\u041e\u041c\u0410\u041b\u0418\u042f"

.field private static activityLog:Ljava/io/File;

.field static volatile coopGuests:I

.field static final coopPortraits:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static volatile coopState:Ljava/lang/String;

.field private static final t0:J


# instance fields
.field private acking:Z

.field private arenaHud:Lru/stalker/anomaly/ArenaHud;

.field private audioResumeCount:I

.field private audioRouteSince:J

.field private controls:Lru/stalker/anomaly/TouchControls;

.field private coop:Lru/stalker/anomaly/CoopTunnel;

.field private volatile coopEnding:Z

.field private volatile coopRelayOpen:Z

.field private volatile coopSocial:Ljava/lang/Thread;

.field private volatile coopSocialStop:Z

.field private ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

.field private final delivered:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dmSwitchWatched:Z

.field private fallen:Lru/stalker/anomaly/FallenPlaque;

.field private fetching:Z

.field private final gameStartWall:J

.field private inv:Lru/stalker/anomaly/InvOverlay;

.field private invShown:Z

.field private lastFetch:J

.field private lastFrame:Landroid/graphics/Bitmap;

.field private layoutChip:Landroid/widget/LinearLayout;

.field private final layoutLoop:Ljava/lang/Runnable;

.field private final layoutTick:Landroid/os/Handler;

.field private legendBanner:Lru/stalker/anomaly/LegendBanner;

.field private legendFile:Ljava/io/File;

.field private legendLine:Ljava/lang/String;

.field private final legendLoop:Ljava/lang/Runnable;

.field private legendN:I

.field private liveHud:Lru/stalker/anomaly/LiveHud;

.field private final liveIo:Ljava/util/concurrent/ExecutorService;

.field private final liveLoop:Ljava/lang/Runnable;

.field private liveN:I

.field private paceHz:I

.field private final paceLoop:Ljava/lang/Runnable;

.field private final paceTick:Landroid/os/Handler;

.field private packChecking:Z

.field private final packRestartAsked:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private padLastMotion:Landroid/view/MotionEvent;

.field private final padWheelHold:Ljava/lang/Runnable;

.field private padWheelKey:I

.field private padWheelOpened:Z

.field private final panelHost:Lru/stalker/anomaly/ControlsPanel$Host;

.field private perfFile:Ljava/io/File;

.field private restartEscAt:J

.field private restartOrder:Ljava/lang/String;

.field private shop:Lru/stalker/anomaly/ShopPage;

.field private shopBalance:Landroid/widget/TextView;

.field private shopCache:Lru/stalker/anomaly/ShopPage;

.field private shopDir:Ljava/io/File;

.field private final shopIo:Ljava/util/concurrent/ExecutorService;

.field private final shopLoop:Ljava/lang/Runnable;

.field private shopPill:Landroid/view/View;

.field private shopPillAnim:Landroid/animation/ValueAnimator;

.field private shopPlate:Landroid/view/View;

.field private shopTeaser:Lru/stalker/anomaly/ShopMini$Teaser;

.field private final shopTick:Landroid/os/Handler;

.field private shopView:Landroid/view/View;

.field private shotCatcher:Landroid/view/View;

.field private final shotHidden:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final shotKeep:Ljava/lang/Runnable;

.field private squadHud:Lru/stalker/anomaly/SquadHud;

.field private final startShot:Ljava/lang/Runnable;

.field private talk:Lru/stalker/anomaly/TalkOverlay;

.field private talkHiddenControls:I

.field private talkShown:Z

.field private thermalAt:J

.field private thermalHot:Z

.field private final toAck:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private warHud:Lru/stalker/anomaly/WarHud;


# direct methods
.method public static synthetic $r8$lambda$7HVD6SVtJbBSriTZkV78y0ncsNE(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->openControlsPanel()V

    return-void
.end method

.method public static synthetic $r8$lambda$Q2hEXNXA-vWfsUZsWwGOs0MNkUA(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->captureFrame()V

    return-void
.end method

.method public static synthetic $r8$lambda$dzdH7EGgFb2w0WODUCoOVa062DY(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->hideUiForShot()V

    return-void
.end method

.method public static synthetic $r8$lambda$m3YX_i0p3XRc-xx_PguXieREzLY(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->showUiAfterShot()V

    return-void
.end method

.method public static synthetic $r8$lambda$vVyPd3JlBGsGYJSm9fdL0m43QuE(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->makeControls()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetacking(Lru/stalker/anomaly/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/GameActivity;->acking:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetaudioRouteSince(Lru/stalker/anomaly/GameActivity;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/GameActivity;->audioRouteSince:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetcontrols(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/TouchControls;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetctrlPanel(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/ControlsPanel;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdelivered(Lru/stalker/anomaly/GameActivity;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->delivered:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfetching(Lru/stalker/anomaly/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/GameActivity;->fetching:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetinv(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/InvOverlay;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->inv:Lru/stalker/anomaly/InvOverlay;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetinvShown(Lru/stalker/anomaly/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/GameActivity;->invShown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlastFetch(Lru/stalker/anomaly/GameActivity;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/GameActivity;->lastFetch:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlastFrame(Lru/stalker/anomaly/GameActivity;)Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->lastFrame:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlayoutChip(Lru/stalker/anomaly/GameActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlayoutTick(Lru/stalker/anomaly/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->layoutTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendBanner(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/LegendBanner;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->legendBanner:Lru/stalker/anomaly/LegendBanner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendFile(Lru/stalker/anomaly/GameActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->legendFile:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendLine(Lru/stalker/anomaly/GameActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->legendLine:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendN(Lru/stalker/anomaly/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/GameActivity;->legendN:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetliveHud(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/LiveHud;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->liveHud:Lru/stalker/anomaly/LiveHud;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetliveIo(Lru/stalker/anomaly/GameActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->liveIo:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetliveN(Lru/stalker/anomaly/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/GameActivity;->liveN:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpaceHz(Lru/stalker/anomaly/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/GameActivity;->paceHz:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpaceTick(Lru/stalker/anomaly/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrestartEscAt(Lru/stalker/anomaly/GameActivity;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/GameActivity;->restartEscAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetrestartOrder(Lru/stalker/anomaly/GameActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->restartOrder:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopDir(Lru/stalker/anomaly/GameActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->shopDir:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopTick(Lru/stalker/anomaly/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->shopTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopView(Lru/stalker/anomaly/GameActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshotCatcher(Lru/stalker/anomaly/GameActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->shotCatcher:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshotHidden(Lru/stalker/anomaly/GameActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->shotHidden:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstartShot(Lru/stalker/anomaly/GameActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->startShot:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettalk(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/TalkOverlay;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->talk:Lru/stalker/anomaly/TalkOverlay;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettalkShown(Lru/stalker/anomaly/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/GameActivity;->talkShown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettoAck(Lru/stalker/anomaly/GameActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameActivity;->toAck:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputlastFetch(Lru/stalker/anomaly/GameActivity;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/anomaly/GameActivity;->lastFetch:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlegendLine(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity;->legendLine:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlegendN(Lru/stalker/anomaly/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/GameActivity;->legendN:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputliveN(Lru/stalker/anomaly/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/GameActivity;->liveN:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpaceHz(Lru/stalker/anomaly/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/GameActivity;->paceHz:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrestartEscAt(Lru/stalker/anomaly/GameActivity;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/anomaly/GameActivity;->restartEscAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrestartOrder(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity;->restartOrder:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtalkHiddenControls(Lru/stalker/anomaly/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/GameActivity;->talkHiddenControls:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mack(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->ack()V

    return-void
.end method

.method static bridge synthetic -$$Nest$malignChip(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->alignChip()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseControlsPanel(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->closeControlsPanel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseShop(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->closeShop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfetchOrders(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->fetchOrders()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlegendReport(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->legendReport()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmakeControls(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->makeControls()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmodeFor(Lru/stalker/anomaly/GameActivity;I)Landroid/view/Display$Mode;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameActivity;->modeFor(I)Landroid/view/Display$Mode;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mopenControlsPanel(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->openControlsPanel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpackRestartNow(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->packRestartNow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPill(Lru/stalker/anomaly/GameActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameActivity;->setPill(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mthermalHot(Lru/stalker/anomaly/GameActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->thermalHot()Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 100
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/GameActivity;->coopPortraits:Ljava/util/Map;

    .line 691
    const-string v0, ""

    sput-object v0, Lru/stalker/anomaly/GameActivity;->coopState:Ljava/lang/String;

    .line 1330
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lru/stalker/anomaly/GameActivity;->t0:J

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Lorg/libsdl/app/SDLActivity;-><init>()V

    .line 161
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutTick:Landroid/os/Handler;

    .line 248
    new-instance v0, Lru/stalker/anomaly/GameActivity$2;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$2;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutLoop:Ljava/lang/Runnable;

    .line 314
    new-instance v0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda39;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->startShot:Ljava/lang/Runnable;

    .line 315
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->shotHidden:Ljava/util/List;

    .line 318
    new-instance v0, Lru/stalker/anomaly/GameActivity$3;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$3;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->shotKeep:Ljava/lang/Runnable;

    .line 385
    new-instance v0, Lru/stalker/anomaly/GameActivity$5;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$5;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->panelHost:Lru/stalker/anomaly/ControlsPanel$Host;

    const/4 v0, -0x1

    .line 423
    iput v0, p0, Lru/stalker/anomaly/GameActivity;->talkHiddenControls:I

    .line 882
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->delivered:Ljava/util/Set;

    .line 883
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->toAck:Ljava/util/List;

    .line 884
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    .line 885
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopTick:Landroid/os/Handler;

    const-wide/32 v0, -0x186a0

    .line 886
    iput-wide v0, p0, Lru/stalker/anomaly/GameActivity;->lastFetch:J

    .line 932
    new-instance v0, Lru/stalker/anomaly/GameActivity$9;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$9;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopLoop:Ljava/lang/Runnable;

    .line 1153
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/GameActivity;->gameStartWall:J

    .line 1154
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->packRestartAsked:Ljava/util/Set;

    .line 1445
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    .line 1446
    new-instance v0, Lru/stalker/anomaly/GameActivity$13;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$13;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceLoop:Ljava/lang/Runnable;

    .line 1591
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->legendLine:Ljava/lang/String;

    .line 1619
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->liveIo:Ljava/util/concurrent/ExecutorService;

    .line 1656
    new-instance v0, Lru/stalker/anomaly/GameActivity$18;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$18;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->liveLoop:Ljava/lang/Runnable;

    .line 1682
    new-instance v0, Lru/stalker/anomaly/GameActivity$19;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$19;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->legendLoop:Ljava/lang/Runnable;

    .line 1901
    new-instance v0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->padWheelHold:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$100()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$200()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$300()Lorg/libsdl/app/SDLSurface;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    return-object v0
.end method

.method static synthetic access$400()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$500()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$600()Lorg/libsdl/app/SDLSurface;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    return-object v0
.end method

.method private ack()V
    .locals 4

    const/4 v0, 0x1

    .line 1254
    iput-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->acking:Z

    .line 1255
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->toAck:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1256
    invoke-static {p0}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 1257
    iget-object v2, p0, Lru/stalker/anomaly/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda37;

    invoke-direct {v3, p0, v1, v0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda37;-><init>(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private alignChip()V
    .locals 10

    .line 270
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 272
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopPlate:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopPlate:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_3

    .line 274
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopPlate:Landroid/view/View;

    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 275
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopPlate:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopPlate:Landroid/view/View;

    :goto_0
    const/4 v1, 0x2

    .line 276
    new-array v3, v1, [I

    new-array v4, v1, [I

    new-array v1, v1, [I

    .line 277
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopPlate:Landroid/view/View;

    invoke-virtual {v5, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 278
    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 279
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 280
    aget v5, v1, v2

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getTranslationX()F

    move-result v6

    sub-float/2addr v5, v6

    const/4 v6, 0x1

    aget v1, v1, v6

    int-to-float v1, v1

    iget-object v7, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getTranslationY()F

    move-result v7

    sub-float/2addr v1, v7

    .line 281
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x41400000    # 12.0f

    mul-float/2addr v7, v8

    .line 282
    aget v8, v3, v2

    int-to-float v8, v8

    sub-float/2addr v8, v7

    iget-object v9, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v8, v9

    sub-float/2addr v8, v5

    .line 284
    aget v3, v3, v2

    int-to-float v3, v3

    sub-float/2addr v3, v7

    iget-object v9, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v3, v9

    cmpg-float v3, v3, v7

    if-gez v3, :cond_2

    aget v2, v4, v2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    add-float/2addr v2, v7

    sub-float v8, v2, v5

    .line 285
    :cond_2
    aget v2, v4, v6

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    add-float/2addr v2, v0

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    sub-float/2addr v2, v0

    sub-float/2addr v2, v1

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    move v2, v8

    .line 287
    :goto_1
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTranslationX()F

    move-result v0

    sub-float/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_4

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTranslationY()F

    move-result v0

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    .line 288
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 289
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    :cond_5
    :goto_2
    return-void
.end method

.method private askPackRestart(Ljava/lang/String;)V
    .locals 2

    .line 1212
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2014 \u043d\u0443\u0436\u0435\u043d \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1213
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041c\u043e\u0434\u0435\u043b\u044c \u0441\u043a\u0430\u0447\u0430\u043d\u0430, \u043d\u043e \u0438\u0433\u0440\u0430 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u043d\u043e\u0432\u044b\u0435 \u0432\u0435\u0449\u0438 \u0442\u043e\u043b\u044c\u043a\u043e \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435. \u0418\u0433\u0440\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f, \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f \u0438 \u0441\u0430\u043c\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442 \u044d\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u2014 \u043f\u043e\u043a\u0443\u043f\u043a\u0430 \u0431\u0443\u0434\u0435\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a\u0435. \u042d\u0442\u043e \u0437\u0430\u0439\u043c\u0451\u0442 \u043e\u043a\u043e\u043b\u043e \u043c\u0438\u043d\u0443\u0442\u044b."

    .line 1214
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda31;-><init>(Lru/stalker/anomaly/GameActivity;)V

    .line 1216
    const-string v1, "\u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda32;-><init>(Lru/stalker/anomaly/GameActivity;)V

    .line 1217
    const-string v1, "\u041f\u043e\u0437\u0436\u0435"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1219
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 1220
    new-instance v0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda33;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1221
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private captureFrame()V
    .locals 4

    .line 165
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    if-eqz v0, :cond_1

    sget-object v0, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v0}, Lorg/libsdl/app/SDLSurface;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    sget-object v0, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v0}, Lorg/libsdl/app/SDLSurface;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    :try_start_0
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v0}, Lorg/libsdl/app/SDLSurface;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sget-object v2, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    .line 168
    invoke-virtual {v2}, Lorg/libsdl/app/SDLSurface;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 167
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 169
    sget-object v1, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/GameActivity;Landroid/graphics/Bitmap;)V

    iget-object v3, p0, Lru/stalker/anomaly/GameActivity;->layoutTick:Landroid/os/Handler;

    invoke-static {v1, v0, v2, v3}, Landroid/view/PixelCopy;->request(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method private checkPackRestart(Lorg/json/JSONArray;)V
    .locals 3

    if-eqz p1, :cond_2

    .line 1175
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->packChecking:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->restartOrder:Ljava/lang/String;

    if-nez v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopDir:Ljava/io/File;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1176
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->gameDirOfShop()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    .line 1178
    iput-boolean v1, p0, Lru/stalker/anomaly/GameActivity;->packChecking:Z

    .line 1179
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda18;-><init>(Lru/stalker/anomaly/GameActivity;Lorg/json/JSONArray;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private closeControlsPanel()V
    .locals 4

    .line 379
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 381
    iput-object v1, p0, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    .line 382
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x8c

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda26;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private closeShop()V
    .locals 4

    .line 1318
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 1320
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->shop:Lru/stalker/anomaly/ShopPage;

    invoke-virtual {v1}, Lru/stalker/anomaly/ShopPage;->onHide()V

    const/4 v1, 0x0

    .line 1321
    iput-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    .line 1322
    iput-object v1, p0, Lru/stalker/anomaly/GameActivity;->shop:Lru/stalker/anomaly/ShopPage;

    .line 1323
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda2;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const-wide/32 v0, -0x186a0

    .line 1324
    iput-wide v0, p0, Lru/stalker/anomaly/GameActivity;->lastFetch:J

    return-void
.end method

.method private coopEnded(Ljava/lang/String;)V
    .locals 1

    .line 860
    new-instance v0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda27;-><init>(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static coopFollowing()Z
    .locals 2

    const/4 v0, 0x0

    .line 852
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method private static coopHostQuit()Z
    .locals 2

    const/4 v0, 0x0

    .line 844
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method static coopStatus()Ljava/lang/String;
    .locals 1

    .line 93
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeCoopStatus()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 95
    :catchall_0
    const-string v0, ""

    return-object v0
.end method

.method private ensureShop()Lru/stalker/anomaly/ShopPage;
    .locals 2

    .line 1277
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopCache:Lru/stalker/anomaly/ShopPage;

    if-nez v0, :cond_0

    new-instance v0, Lru/stalker/anomaly/ShopPage;

    new-instance v1, Lru/stalker/anomaly/GameActivity$12;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/GameActivity$12;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/ShopPage;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopPage$Host;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopCache:Lru/stalker/anomaly/ShopPage;

    .line 1300
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopCache:Lru/stalker/anomaly/ShopPage;

    return-object v0
.end method

.method private fetchOrders()V
    .locals 3

    const/4 v0, 0x1

    .line 1113
    iput-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->fetching:Z

    .line 1114
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/GameActivity;->lastFetch:J

    .line 1115
    invoke-static {p0}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1116
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda30;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda30;-><init>(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private gameDirOfShop()Ljava/io/File;
    .locals 3

    .line 1160
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopDir:Ljava/io/File;

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    if-eqz v0, :cond_0

    .line 1161
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private hideBars()V
    .locals 2

    .line 1791
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 1792
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 1793
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1795
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 1796
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void

    .line 1800
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 1801
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 1802
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 1803
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1805
    :cond_2
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 1806
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1807
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private hideSystemBarsAfterDialog()V
    .locals 2

    .line 1225
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private hideUiForShot()V
    .locals 7

    .line 333
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shotCatcher:Landroid/view/View;

    if-nez v0, :cond_2

    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 334
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->releaseAll()V

    .line 335
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v6, v0, Landroid/util/DisplayMetrics;->density:F

    .line 336
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 337
    new-instance v1, Lru/stalker/anomaly/GameActivity$4;

    move-object v3, p0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/GameActivity$4;-><init>(Lru/stalker/anomaly/GameActivity;Landroid/content/Context;JF)V

    .line 355
    new-instance v0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda36;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 360
    iput-object v1, v2, Lru/stalker/anomaly/GameActivity;->shotCatcher:Landroid/view/View;

    .line 361
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 362
    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->nativeSetShotHudHidden(Z)V

    .line 363
    iget-object v0, v2, Lru/stalker/anomaly/GameActivity;->shotKeep:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_2
    :goto_0
    move-object v2, p0

    return-void
.end method

.method private static installJavaCrashHandler(Ljava/lang/String;)V
    .locals 2

    .line 1777
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 1778
    new-instance v1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method private static intExtra(Landroid/content/Intent;Ljava/lang/String;)I
    .locals 1

    const/4 v0, -0x1

    .line 1522
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method static isAdreno()Z
    .locals 3

    .line 498
    new-instance v0, Ljava/io/File;

    const-string v1, "/dev/kgsl-3d0"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    new-instance v0, Ljava/io/File;

    const-string v2, "/sys/class/kgsl/kgsl-3d0"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 499
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_2

    .line 500
    sget-object v0, Landroid/os/Build;->SOC_MANUFACTURER:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 501
    const-string v2, "QTI"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, "qualcomm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return v1

    .line 503
    :cond_2
    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->BOARD:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "qcom"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0

    :cond_3
    :goto_0
    return v1
.end method

.method private static isPhoneTrigger(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 1891
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x89

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const/16 v1, 0x8a

    if-eq v0, v1, :cond_0

    return v2

    .line 1893
    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1894
    invoke-virtual {p0}, Landroid/view/InputDevice;->getKeyboardType()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v2
.end method

.method static synthetic lambda$closeControlsPanel$4(Landroid/view/View;)V
    .locals 1

    .line 382
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$closeShop$29(Landroid/view/View;)V
    .locals 1

    .line 1323
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$installJavaCrashHandler$35(Ljava/lang/String;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 4

    const-string v0, "*** Java exception in thread \""

    .line 1779
    :try_start_0
    new-instance v1, Ljava/io/PrintWriter;

    new-instance v2, Ljava/io/FileWriter;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    invoke-direct {v1, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1780
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\" ***"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1781
    invoke-virtual {p3, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1782
    :try_start_2
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 1779
    :try_start_3
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1783
    :catchall_2
    :goto_1
    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "java exception: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 1784
    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$makeShopButton$18(Landroid/view/View;FLandroid/widget/FrameLayout;Landroid/animation/ValueAnimator;)V
    .locals 5

    .line 1082
    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    const/high16 v0, 0x3e800000    # 0.25f

    div-float v0, p3, v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1083
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v2, v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v0, v3

    const/high16 v3, 0x40400000    # 3.0f

    sub-float/2addr v3, v0

    mul-float/2addr v2, v3

    const/high16 v0, -0x3d4c0000    # -90.0f

    mul-float/2addr v0, p1

    .line 1085
    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x43340000    # 180.0f

    mul-float/2addr p1, v4

    add-float/2addr v3, p1

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    float-to-double p0, p3

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr p0, v2

    .line 1086
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    const p1, 0x3ca3d70a    # 0.02f

    mul-float/2addr p0, p1

    add-float/2addr p0, v1

    .line 1087
    invoke-virtual {p2, p0}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 1088
    invoke-virtual {p2, p0}, Landroid/widget/FrameLayout;->setScaleY(F)V

    return-void
.end method

.method static synthetic lambda$onResume$31(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 1506
    invoke-static {p0}, Lru/stalker/anomaly/GameActivity;->levelFromPerf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$startCoop$11()Z
    .locals 2

    const/4 v0, 0x0

    .line 779
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method static synthetic lambda$startCoop$12(Ljava/lang/String;Lru/stalker/anomaly/CoopTunnel;)Ljava/lang/String;
    .locals 6

    .line 788
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, -0x1

    .line 792
    :goto_0
    sget-object v1, Lru/stalker/anomaly/GameActivity;->coopState:Ljava/lang/String;

    sget v2, Lru/stalker/anomaly/GameActivity;->coopGuests:I

    .line 793
    invoke-virtual {p1}, Lru/stalker/anomaly/CoopTunnel;->stats()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lru/stalker/anomaly/GameActivity;->coopStatus()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0440\u043e\u043b\u044c: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435: "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", \u0431\u043e\u0439\u0446\u043e\u0432: "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", \u043c\u0435\u043d\u044e \u0434\u0432\u0438\u0436\u043a\u0430: "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\n\u0442\u0443\u043d\u043d\u0435\u043b\u044c: "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n\u043e\u0442\u0440\u044f\u0434 \u0432 \u0438\u0433\u0440\u0435:\n"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private legendReport()V
    .locals 0

    .line 1739
    invoke-static {}, Lru/stalker/anomaly/SocialApi;->statsNow()V

    return-void
.end method

.method private static levelFromPerf(Ljava/io/File;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 1746
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 1747
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1748
    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x2bc

    .line 1749
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int p0, v4

    .line 1750
    new-array v4, p0, [B

    int-to-long v5, p0

    sub-long/2addr v2, v5

    .line 1751
    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1752
    invoke-virtual {v1, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 1753
    new-instance p0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {p0, v4, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1754
    array-length v2, p0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_0
    if-ltz v2, :cond_7

    .line 1755
    aget-object v4, p0, v2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1756
    array-length v5, v4

    const/4 v6, 0x3

    if-le v5, v6, :cond_6

    const/4 v5, 0x0

    aget-object v5, v4, v5

    const-string v6, "#"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 1758
    :cond_1
    aget-object v4, v4, v3

    .line 1759
    const-string v5, "fps"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1760
    aget-object p0, p0, v2

    const-string v2, "\\|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1761
    array-length v2, p0

    if-le v2, v3, :cond_2

    aget-object p0, p0, v3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    const-string p0, ""

    :goto_1
    move-object v4, p0

    .line 1763
    :cond_3
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "-"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "menu"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_5

    :cond_4
    move-object v4, v0

    .line 1765
    :cond_5
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    return-object v4

    :cond_6
    :goto_2
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_7
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :catchall_0
    move-exception p0

    .line 1747
    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_8
    :goto_4
    return-object v0
.end method

.method private makeArena()V
    .locals 12

    .line 1526
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "coop_mode"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "args"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1527
    const-string v3, "-arena_cinema"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x1

    if-eqz v0, :cond_1

    .line 1529
    const-string v4, "(dm|tdm):[a-z0-9_]+"

    invoke-virtual {v0, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/16 v4, 0x3a

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    add-int/2addr v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1530
    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_2

    .line 1532
    const-string v0, "server\\(([a-z0-9_]+)/(dm|tdm)/"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1533
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_3

    :goto_1
    return-void

    .line 1536
    :cond_3
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    .line 1537
    invoke-static {v2}, Lru/stalker/anomaly/WarHud;->modeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1538
    const-string v4, "arena_c2"

    const-string v5, "arena_e2"

    const-string v6, "arena_c1"

    const-string v7, "arena_e1"

    const-string v8, "arena_t2"

    const-string v9, "arena_t1"

    const/4 v10, -0x1

    if-eqz v2, :cond_4

    .line 1540
    new-instance v0, Lru/stalker/anomaly/WarHud;

    invoke-virtual {v3, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1541
    invoke-static {v3, v7}, Lru/stalker/anomaly/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v7

    invoke-static {v3, v6}, Lru/stalker/anomaly/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v6

    move v11, v7

    invoke-static {v3, v5}, Lru/stalker/anomaly/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v7

    move-object v5, v8

    invoke-static {v3, v4}, Lru/stalker/anomaly/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v8

    move-object v3, v9

    new-instance v9, Lru/stalker/anomaly/GameActivity$15;

    invoke-direct {v9, p0}, Lru/stalker/anomaly/GameActivity$15;-><init>(Lru/stalker/anomaly/GameActivity;)V

    move-object v1, p0

    move-object v4, v5

    move v5, v11

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/WarHud;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILru/stalker/anomaly/WarHud$Engine;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->warHud:Lru/stalker/anomaly/WarHud;

    .line 1561
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity;->warHud:Lru/stalker/anomaly/WarHud;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1562
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->warHud:Lru/stalker/anomaly/WarHud;

    invoke-virtual {v0}, Lru/stalker/anomaly/WarHud;->start()V

    return-void

    :cond_4
    move-object v2, v0

    .line 1565
    new-instance v0, Lru/stalker/anomaly/ArenaHud;

    invoke-virtual {v3, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1566
    invoke-static {v3, v7}, Lru/stalker/anomaly/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v7

    invoke-static {v3, v6}, Lru/stalker/anomaly/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v6

    invoke-static {v3, v5}, Lru/stalker/anomaly/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v5

    invoke-static {v3, v4}, Lru/stalker/anomaly/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v3

    move-object v4, v8

    move v8, v3

    move-object v3, v9

    new-instance v9, Lru/stalker/anomaly/GameActivity$16;

    invoke-direct {v9, p0}, Lru/stalker/anomaly/GameActivity$16;-><init>(Lru/stalker/anomaly/GameActivity;)V

    move v1, v7

    move v7, v5

    move v5, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ArenaHud;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILru/stalker/anomaly/ArenaHud$Engine;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->arenaHud:Lru/stalker/anomaly/ArenaHud;

    .line 1583
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity;->arenaHud:Lru/stalker/anomaly/ArenaHud;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1584
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->arenaHud:Lru/stalker/anomaly/ArenaHud;

    invoke-virtual {v0}, Lru/stalker/anomaly/ArenaHud;->start()V

    return-void
.end method

.method private makeControls()V
    .locals 8

    .line 133
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->getVisibility()I

    move-result v0

    .line 135
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v1}, Lru/stalker/anomaly/TouchControls;->releaseAll()V

    .line 136
    sget-object v1, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 138
    :goto_0
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 139
    new-instance v2, Lru/stalker/anomaly/TouchControls;

    const-string v3, "look_sens"

    const/high16 v4, 0x3f800000    # 1.0f

    .line 140
    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v3

    const-string v5, "btn_scale"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v5

    const-string v4, "btn_alpha"

    const v6, 0x3f0ccccd    # 0.55f

    invoke-virtual {v1, v4, v6}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v6

    const/4 v7, 0x1

    move v4, v3

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/TouchControls;-><init>(Landroid/content/Context;FFFZ)V

    iput-object v2, v3, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    .line 141
    new-instance v1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-virtual {v2, v1}, Lru/stalker/anomaly/TouchControls;->setOnSchemeChange(Ljava/lang/Runnable;)V

    .line 142
    iget-object v1, v3, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/TouchControls;->setOnMenuTap(Ljava/lang/Runnable;)V

    .line 143
    iget-object v1, v3, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda16;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/TouchControls;->setOnOpenPanel(Ljava/lang/Runnable;)V

    .line 144
    iget-object v1, v3, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v1, v0}, Lru/stalker/anomaly/TouchControls;->setVisibility(I)V

    .line 145
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, v3, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->squadHud:Lru/stalker/anomaly/SquadHud;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->bringToFront()V

    .line 147
    :cond_1
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->fallen:Lru/stalker/anomaly/FallenPlaque;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/anomaly/FallenPlaque;->bringToFront()V

    .line 148
    :cond_2
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->inv:Lru/stalker/anomaly/InvOverlay;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->bringToFront()V

    .line 149
    :cond_3
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->talk:Lru/stalker/anomaly/TalkOverlay;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lru/stalker/anomaly/TalkOverlay;->bringToFront()V

    .line 150
    :cond_4
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 151
    :cond_5
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->shopTeaser:Lru/stalker/anomaly/ShopMini$Teaser;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopMini$Teaser;->bringToFront()V

    .line 152
    :cond_6
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 153
    :cond_7
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lru/stalker/anomaly/ControlsPanel;->bringToFront()V

    :cond_8
    return-void
.end method

.method private makeFallen()V
    .locals 4

    .line 1601
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1603
    :cond_0
    new-instance v1, Lru/stalker/anomaly/FallenPlaque;

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/anomaly/GameActivity;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, p0, v2, v3}, Lru/stalker/anomaly/FallenPlaque;-><init>(Landroid/content/Context;Lru/stalker/anomaly/FallenPlaque$Gate;Ljava/io/File;)V

    iput-object v1, p0, Lru/stalker/anomaly/GameActivity;->fallen:Lru/stalker/anomaly/FallenPlaque;

    .line 1612
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->fallen:Lru/stalker/anomaly/FallenPlaque;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1613
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->fallen:Lru/stalker/anomaly/FallenPlaque;

    invoke-virtual {v0}, Lru/stalker/anomaly/FallenPlaque;->start()V

    return-void
.end method

.method private makeLegend()V
    .locals 4

    .line 1674
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    .line 1675
    const-string v2, "(dm|tdm|ah|cta):.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1676
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "legend.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lru/stalker/anomaly/GameActivity;->legendFile:Ljava/io/File;

    .line 1677
    new-instance v0, Lru/stalker/anomaly/LegendBanner;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LegendBanner;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->legendBanner:Lru/stalker/anomaly/LegendBanner;

    .line 1678
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->legendBanner:Lru/stalker/anomaly/LegendBanner;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private makeLive()V
    .locals 5

    .line 1625
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    .line 1627
    const-string v2, "(dm|tdm|ah|cta):.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1628
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1629
    new-instance v0, Lru/stalker/anomaly/LiveHud;

    new-instance v2, Lru/stalker/anomaly/GameActivity$17;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/GameActivity$17;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-direct {v0, p0, v2}, Lru/stalker/anomaly/LiveHud;-><init>(Landroid/content/Context;Lru/stalker/anomaly/LiveHud$Engine;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->liveHud:Lru/stalker/anomaly/LiveHud;

    .line 1649
    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda11;-><init>()V

    invoke-virtual {v0, v2}, Lru/stalker/anomaly/LiveHud;->onEvent(Ljava/lang/Runnable;)V

    .line 1650
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->liveHud:Lru/stalker/anomaly/LiveHud;

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/GameActivity;)V

    iput-object v2, v0, Lru/stalker/anomaly/LiveHud;->big:Ljava/util/function/Supplier;

    .line 1651
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity;->liveHud:Lru/stalker/anomaly/LiveHud;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1652
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->liveIo:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, v1}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/GameActivity;Ljava/io/File;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private makeShopButton()Landroid/view/View;
    .locals 13

    .line 1009
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1010
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1011
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1012
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 1014
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1015
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v5, 0x800005

    .line 1016
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1017
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1018
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 1020
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    .line 1021
    sget-object v6, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1022
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1023
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    const v6, -0x1d4701

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1024
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    const v6, 0x3d23d70a    # 0.04f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1025
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v0

    .line 1026
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v7, -0xfedf5e8

    .line 1027
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1028
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v8, -0x3349b012    # -9.5584112E7f

    invoke-virtual {v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1029
    iget-object v7, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1030
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v7, 0x41100000    # 9.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/high16 v9, 0x40400000    # 3.0f

    mul-float/2addr v9, v0

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v5, v7, v8, v6, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1031
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v6, -0x3f800000    # -4.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setRotation(F)V

    .line 1032
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1033
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41900000    # 18.0f

    mul-float v8, v0, v7

    .line 1035
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/high16 v8, -0x3ef00000    # -9.0f

    mul-float/2addr v8, v0

    .line 1036
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1037
    iget-object v8, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v10, 0x40c00000    # 6.0f

    mul-float/2addr v10, v0

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setElevation(F)V

    .line 1038
    iget-object v8, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {v3, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1041
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1042
    iput-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopPlate:Landroid/view/View;

    .line 1043
    const-string v8, ""

    const/high16 v10, 0x42580000    # 54.0f

    invoke-static {p0, v8, v4, v10}, Lru/stalker/anomaly/LauncherActivity;->makeSlat(Landroid/content/Context;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    .line 1044
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->violetPlate()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :cond_0

    .line 1045
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1046
    :cond_0
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 1047
    new-instance v10, Lru/stalker/anomaly/ShopPage$TokenDrawable;

    invoke-direct {v10}, Lru/stalker/anomaly/ShopPage$TokenDrawable;-><init>()V

    const/high16 v11, 0x41c00000    # 24.0f

    mul-float/2addr v11, v0

    .line 1048
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 1049
    invoke-virtual {v10, v2, v2, v11, v11}, Lru/stalker/anomaly/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 1050
    new-instance v11, Landroid/text/SpannableStringBuilder;

    const-string v12, "\u25cf  \u041c\u0410\u0413\u0410\u0417\u0418\u041d"

    invoke-direct {v11, v12}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1051
    new-instance v12, Lru/stalker/anomaly/ShopPage$CenteredImageSpan;

    invoke-direct {v12, v10}, Lru/stalker/anomaly/ShopPage$CenteredImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x21

    invoke-virtual {v11, v12, v2, v4, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1052
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 1054
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v2, 0x41d00000    # 26.0f

    mul-float/2addr v2, v0

    .line 1055
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v12, 0x40a00000    # 5.0f

    mul-float/2addr v12, v0

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v8, v10, v11, v2, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1056
    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1057
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1058
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1059
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v11, -0x77000001

    const v12, 0xffffff

    filled-new-array {v12, v11, v12}, [I

    move-result-object v11

    invoke-direct {v8, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1061
    invoke-virtual {v2, v7}, Landroid/view/View;->setRotation(F)V

    const/high16 v7, -0x3d4c0000    # -90.0f

    mul-float/2addr v7, v0

    .line 1062
    invoke-virtual {v2, v7}, Landroid/view/View;->setTranslationX(F)V

    .line 1063
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x42100000    # 36.0f

    mul-float/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v10, 0x42b40000    # 90.0f

    mul-float/2addr v10, v0

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/16 v11, 0x10

    invoke-direct {v7, v8, v10, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1065
    new-instance v7, Lru/stalker/anomaly/GameActivity$10;

    invoke-direct {v7, p0, v9, v0}, Lru/stalker/anomaly/GameActivity$10;-><init>(Lru/stalker/anomaly/GameActivity;FF)V

    invoke-virtual {v5, v7}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 1070
    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v4, v0

    .line 1071
    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 1072
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1073
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x11

    invoke-direct {v4, v6, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x2

    .line 1077
    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lru/stalker/anomaly/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v6, 0xfa0

    .line 1078
    invoke-virtual {v3, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1079
    iget-object v3, p0, Lru/stalker/anomaly/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 1080
    iget-object v3, p0, Lru/stalker/anomaly/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1081
    iget-object v3, p0, Lru/stalker/anomaly/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda7;

    invoke-direct {v4, v2, v0, v5}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda7;-><init>(Landroid/view/View;FLandroid/widget/FrameLayout;)V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object v1

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private makeTalk()V
    .locals 4

    .line 452
    new-instance v0, Lru/stalker/anomaly/InvOverlay;

    new-instance v1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/InvOverlay;-><init>(Landroid/content/Context;Lru/stalker/anomaly/InvOverlay$Listener;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->inv:Lru/stalker/anomaly/InvOverlay;

    .line 453
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->inv:Lru/stalker/anomaly/InvOverlay;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 454
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->inv:Lru/stalker/anomaly/InvOverlay;

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->start()V

    .line 455
    new-instance v0, Lru/stalker/anomaly/TalkOverlay;

    new-instance v1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/TalkOverlay;-><init>(Landroid/content/Context;Lru/stalker/anomaly/TalkOverlay$Listener;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->talk:Lru/stalker/anomaly/TalkOverlay;

    .line 456
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->talk:Lru/stalker/anomaly/TalkOverlay;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->talk:Lru/stalker/anomaly/TalkOverlay;

    invoke-virtual {v0}, Lru/stalker/anomaly/TalkOverlay;->start()V

    return-void
.end method

.method static mercCommand(I)V
    .locals 0

    .line 115
    :try_start_0
    invoke-static {p0}, Lru/stalker/anomaly/GameActivity;->nativeMercCommand(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static mercSquad()I
    .locals 1

    .line 122
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMercSquad()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const/4 v0, -0x1

    return v0
.end method

.method static mercStatus()Ljava/lang/String;
    .locals 1

    .line 104
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMercStatus()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 106
    :catchall_0
    const-string v0, ""

    return-object v0
.end method

.method private modeFor(I)Landroid/view/Display$Mode;
    .locals 7

    .line 1412
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1413
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    .line 1414
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 1415
    invoke-virtual {v4}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v6

    if-ne v5, v6, :cond_0

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v6

    if-ne v5, v6, :cond_0

    .line 1416
    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    int-to-float v6, p1

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public static native nativeArenaPoll()Ljava/lang/String;
.end method

.method static native nativeAudioRouteChanged()V
.end method

.method static native nativeCoopChat(I)[B
.end method

.method static native nativeCoopChatSend(Ljava/lang/String;)V
.end method

.method static native nativeCoopStatus()Ljava/lang/String;
.end method

.method static native nativeCursorRelative()Z
.end method

.method static native nativeCursorVisible()Z
.end method

.method static native nativeFly(I)I
.end method

.method static native nativeHudState()Ljava/lang/String;
.end method

.method static native nativeInspectWeapon()V
.end method

.method static native nativeInvAction(III)V
.end method

.method static native nativeInvOverlay(Z)V
.end method

.method static native nativeInvState(I)[B
.end method

.method static native nativeItemCounts()[I
.end method

.method static native nativeLiveSnap()Ljava/lang/String;
.end method

.method static native nativeLiveStatus()Ljava/lang/String;
.end method

.method public static native nativeLiveTalkPoll()Ljava/lang/String;
.end method

.method public static native nativeLiveTalkPush(I[B[B[B)V
.end method

.method static native nativeMenuState()I
.end method

.method static native nativeMercCommand(I)V
.end method

.method static native nativeMercSquad()I
.end method

.method static native nativeMercStatus()Ljava/lang/String;
.end method

.method static native nativeSetAimAssist(F)V
.end method

.method static native nativeSetItemLists(Ljava/lang/String;)V
.end method

.method static native nativeSetLookSmooth(F)V
.end method

.method static native nativeSetRefreshModes([I)V
.end method

.method static native nativeSetShotHudHidden(Z)V
.end method

.method static native nativeSetSprint(Z)V
.end method

.method static native nativeSetView(I)V
.end method

.method static native nativeShopDeliver(Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method static native nativeShopDone()Ljava/lang/String;
.end method

.method static native nativeSlotInfo()Ljava/lang/String;
.end method

.method static native nativeSprintState()I
.end method

.method static native nativeStartupStage()I
.end method

.method static native nativeTalkAction(ILjava/lang/String;)V
.end method

.method static native nativeTalkOverlay(Z)V
.end method

.method static native nativeTalkState(I)[B
.end method

.method static native nativeTouchCursor(FF)V
.end method

.method static native nativeUseItem(Ljava/lang/String;)V
.end method

.method static native nativeWantRefresh()I
.end method

.method public static native nativeWarKit(I)V
.end method

.method static native nativeWeaponGL()I
.end method

.method static native nativeWeaponZoom()I
.end method

.method private static newestFile(Ljava/io/File;)J
    .locals 7

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 1168
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    :goto_0
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_2

    .line 1169
    array-length v2, p0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-wide v0
.end method

.method static declared-synchronized note(Ljava/lang/String;)V
    .locals 8

    const-class v0, Lru/stalker/anomaly/GameActivity;

    monitor-enter v0

    .line 1334
    :try_start_0
    sget-object v1, Lru/stalker/anomaly/GameActivity;->activityLog:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 1335
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/FileWriter;

    sget-object v2, Lru/stalker/anomaly/GameActivity;->activityLog:Ljava/io/File;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1336
    :try_start_2
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "%7.2f %s\n"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sget-wide v6, Lru/stalker/anomaly/GameActivity;->t0:J

    sub-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, v3, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1337
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 1335
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1338
    :catch_0
    :goto_1
    monitor-exit v0

    return-void

    :catchall_2
    move-exception p0

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p0
.end method

.method private openControlsPanel()V
    .locals 8

    .line 294
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    if-nez v0, :cond_3

    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_0

    .line 295
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_1

    .line 296
    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->releaseAll()V

    .line 297
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->setOnEditEnd(Ljava/lang/Runnable;)V

    .line 298
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->setEditBackdrop(Landroid/graphics/Bitmap;)V

    .line 300
    :cond_1
    new-instance v2, Lru/stalker/anomaly/ControlsPanel;

    iget-object v4, p0, Lru/stalker/anomaly/GameActivity;->panelHost:Lru/stalker/anomaly/ControlsPanel$Host;

    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->lastFrame:Landroid/graphics/Bitmap;

    const-string v6, "\u0410\u041d\u041e\u041c\u0410\u041b\u0418\u042f"

    const/4 v7, 0x1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/ControlsPanel;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ControlsPanel$Host;Landroid/graphics/Bitmap;Ljava/lang/String;Z)V

    iput-object v2, v3, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    .line 301
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, v3, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 303
    :cond_2
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ControlsPanel;->setAlpha(F)V

    .line 304
    iget-object v0, v3, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    invoke-virtual {v0}, Lru/stalker/anomaly/ControlsPanel;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_3
    :goto_0
    move-object v3, p0

    return-void
.end method

.method private openShop()V
    .locals 4

    .line 1304
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopDir:Ljava/io/File;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1305
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->releaseAll()V

    .line 1306
    :cond_1
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->ensureShop()Lru/stalker/anomaly/ShopPage;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->shop:Lru/stalker/anomaly/ShopPage;

    .line 1307
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage;->view()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    .line 1308
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1309
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1310
    :cond_2
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 1311
    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameActivity;->setPill(Z)V

    .line 1312
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shop:Lru/stalker/anomaly/ShopPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage;->onShow()V

    .line 1313
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1314
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_3
    :goto_0
    return-void
.end method

.method private overlayShown()V
    .locals 2

    .line 430
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-nez v0, :cond_0

    goto :goto_1

    .line 431
    :cond_0
    iget-boolean v1, p0, Lru/stalker/anomaly/GameActivity;->talkShown:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lru/stalker/anomaly/GameActivity;->invShown:Z

    if-eqz v1, :cond_1

    goto :goto_0

    .line 437
    :cond_1
    iget v1, p0, Lru/stalker/anomaly/GameActivity;->talkHiddenControls:I

    if-ltz v1, :cond_2

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->setVisibility(I)V

    :cond_2
    const/4 v0, -0x1

    .line 438
    iput v0, p0, Lru/stalker/anomaly/GameActivity;->talkHiddenControls:I

    .line 439
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->squadHud:Lru/stalker/anomaly/SquadHud;

    if-eqz v0, :cond_5

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/SquadHud;->setVisibility(I)V

    return-void

    .line 433
    :cond_3
    :goto_0
    iget v1, p0, Lru/stalker/anomaly/GameActivity;->talkHiddenControls:I

    if-gez v1, :cond_4

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->getVisibility()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/GameActivity;->talkHiddenControls:I

    .line 434
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->setVisibility(I)V

    .line 435
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->squadHud:Lru/stalker/anomaly/SquadHud;

    if-eqz v0, :cond_5

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/SquadHud;->setVisibility(I)V

    :cond_5
    :goto_1
    return-void
.end method

.method private packRestartBegin()V
    .locals 4

    .line 1232
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->closeShop()V

    .line 1233
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "restart-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->restartOrder:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 1234
    iput-wide v1, p0, Lru/stalker/anomaly/GameActivity;->restartEscAt:J

    .line 1235
    const-string v1, "restart:save"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/GameActivity;->nativeShopDeliver(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1236
    const-string v0, "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u0435\u043c\u0441\u044f \u0438 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u043c \u0438\u0433\u0440\u0443\u2026"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private packRestartNow()V
    .locals 4

    const/4 v0, 0x0

    .line 1241
    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->restartOrder:Ljava/lang/String;

    .line 1242
    const-string v0, "restart for shop pack"

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 1243
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopTick:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda34;-><init>(Lru/stalker/anomaly/GameActivity;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private padWheelAllowed(Ljava/lang/String;)Z
    .locals 9

    .line 1907
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1908
    const-string v1, "pad_wheels"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 1909
    :cond_0
    sget-object v1, Lru/stalker/anomaly/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v4, v1

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_4

    aget-object v6, v1, v5

    .line 1910
    invoke-static {v0, v6}, Lru/stalker/anomaly/GamepadActivity;->binding(Landroid/content/SharedPreferences;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_1

    .line 1911
    :cond_1
    aget-object v7, v6, v3

    const-string v8, "wpn_fire"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    aget-object v7, v6, v3

    const-string v8, "wpn_zoom"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    aget-object v7, v6, v3

    const-string v8, "llookout"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    aget-object v6, v6, v3

    const-string v7, "rlookout"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return v3

    :cond_4
    return v2
.end method

.method private padWheelButton(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 1921
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x67

    if-eq v0, v2, :cond_0

    const/16 v3, 0x66

    if-eq v0, v3, :cond_0

    return v1

    .line 1923
    :cond_0
    iget-object v3, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v3, :cond_b

    iget-object v3, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    if-eqz v3, :cond_1

    goto/16 :goto_3

    .line 1924
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_7

    .line 1925
    iget v3, p0, Lru/stalker/anomaly/GameActivity;->padWheelKey:I

    if-eqz v3, :cond_3

    if-ne v3, v0, :cond_2

    return v4

    :cond_2
    return v1

    .line 1926
    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_6

    if-ne v0, v2, :cond_4

    const-string p1, "gpRIGHT_SHOULDER"

    goto :goto_0

    :cond_4
    const-string p1, "gpLEFT_SHOULDER"

    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameActivity;->padWheelAllowed(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    .line 1927
    :cond_5
    iput v0, p0, Lru/stalker/anomaly/GameActivity;->padWheelKey:I

    .line 1928
    iput-boolean v1, p0, Lru/stalker/anomaly/GameActivity;->padWheelOpened:Z

    .line 1929
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->padWheelHold:Ljava/lang/Runnable;

    const-wide/16 v1, 0x104

    invoke-virtual {p1, v0, v1, v2}, Lru/stalker/anomaly/TouchControls;->postDelayed(Ljava/lang/Runnable;J)Z

    return v4

    :cond_6
    :goto_1
    return v1

    .line 1932
    :cond_7
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-ne v2, v4, :cond_b

    iget v2, p0, Lru/stalker/anomaly/GameActivity;->padWheelKey:I

    if-eq v0, v2, :cond_8

    goto :goto_3

    .line 1933
    :cond_8
    iget-object v2, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    iget-object v3, p0, Lru/stalker/anomaly/GameActivity;->padWheelHold:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/TouchControls;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1934
    iput v1, p0, Lru/stalker/anomaly/GameActivity;->padWheelKey:I

    .line 1935
    iget-boolean v2, p0, Lru/stalker/anomaly/GameActivity;->padWheelOpened:Z

    if-eqz v2, :cond_9

    .line 1936
    iput-boolean v1, p0, Lru/stalker/anomaly/GameActivity;->padWheelOpened:Z

    .line 1937
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {p1}, Lru/stalker/anomaly/TouchControls;->padWheelRelease()V

    .line 1938
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    if-eqz p1, :cond_a

    const/4 v0, 0x0

    .line 1940
    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    .line 1941
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    .line 1942
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    goto :goto_2

    .line 1945
    :cond_9
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v1

    invoke-static {v1, v0}, Lorg/libsdl/app/SDLControllerManager;->onNativePadDown(II)I

    .line 1946
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result p1

    invoke-static {p1, v0}, Lorg/libsdl/app/SDLControllerManager;->onNativePadUp(II)I

    :cond_a
    :goto_2
    return v4

    :cond_b
    :goto_3
    return v1
.end method

.method private preferMaxRefresh()V
    .locals 11

    .line 1348
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->fpsLimit(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x1f4

    if-ge v0, v1, :cond_0

    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->fpsVSync(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1351
    :cond_0
    const-string v0, "ayn"

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "display mode: kept (ayn)"

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    return-void

    .line 1353
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1354
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    .line 1355
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1356
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v3, v0

    const/4 v4, 0x0

    move-object v6, v1

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_4

    aget-object v7, v0, v5

    .line 1357
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v8

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v9

    if-ne v8, v9, :cond_3

    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v9

    if-eq v8, v9, :cond_2

    goto :goto_1

    .line 1358
    :cond_2
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1359
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v9

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    cmpl-float v8, v8, v9

    if-lez v8, :cond_3

    move-object v6, v7

    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1361
    :cond_4
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->fpsAuto(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1362
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v3, v0, [I

    move v5, v4

    :goto_2
    if-ge v5, v0, :cond_5

    .line 1363
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v3, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 1364
    :cond_5
    :try_start_1
    invoke-static {v3}, Lru/stalker/anomaly/GameActivity;->nativeSetRefreshModes([I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1365
    :catchall_0
    :try_start_2
    iget v0, p0, Lru/stalker/anomaly/GameActivity;->paceHz:I

    if-lez v0, :cond_6

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameActivity;->modeFor(I)Landroid/view/Display$Mode;

    move-result-object v0

    goto :goto_3

    :cond_6
    const/4 v0, 0x0

    :goto_3
    if-eqz v0, :cond_7

    move-object v6, v0

    .line 1368
    :cond_7
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1371
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    if-nez v2, :cond_8

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getModeId()I

    move-result v3

    if-ne v2, v3, :cond_8

    goto/16 :goto_4

    .line 1372
    :cond_8
    const-string v2, "launcher_anomaly"

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3}, Lru/stalker/anomaly/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1373
    iget-boolean v3, p0, Lru/stalker/anomaly/GameActivity;->dmSwitchWatched:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v5, "dm_switch_hang"

    const-string v7, "dm_switch_pending"

    const/4 v8, 0x1

    if-nez v3, :cond_9

    :try_start_3
    invoke-interface {v2, v7, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 1375
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v7, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v5, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1376
    const-string v3, "display mode: previous launch hung after mode switch, switching off"

    invoke-static {v3}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 1378
    :cond_9
    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_4

    .line 1379
    :cond_a
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v5

    if-eq v3, v5, :cond_c

    .line 1380
    iget-boolean v3, p0, Lru/stalker/anomaly/GameActivity;->dmSwitchWatched:Z

    if-nez v3, :cond_b

    .line 1381
    iput-boolean v8, p0, Lru/stalker/anomaly/GameActivity;->dmSwitchWatched:Z

    .line 1382
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v7, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1383
    invoke-direct {p0, v2, v4}, Lru/stalker/anomaly/GameActivity;->watchDisplaySwitch(Landroid/content/SharedPreferences;I)V

    .line 1385
    :cond_b
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 1386
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1387
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "display mode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " Hz (was "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    .line 1390
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "display mode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    :cond_c
    :goto_4
    return-void
.end method

.method private setPill(Z)V
    .locals 3

    .line 977
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 978
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    if-ne p1, v0, :cond_2

    goto/16 :goto_1

    .line 980
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopTeaser:Lru/stalker/anomaly/ShopMini$Teaser;

    if-eqz v0, :cond_4

    if-eqz p1, :cond_3

    .line 985
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->ensureShop()Lru/stalker/anomaly/ShopPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage;->prefetch()V

    .line 986
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopTeaser:Lru/stalker/anomaly/ShopMini$Teaser;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/ShopMini$Teaser;->setRunning(Z)V

    .line 988
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    if-eqz p1, :cond_6

    .line 990
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 991
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 992
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, -0x3d900000    # -60.0f

    mul-float/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 993
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x140

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 994
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 995
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_5
    const-wide/32 v0, -0x186a0

    .line 996
    iput-wide v0, p0, Lru/stalker/anomaly/GameActivity;->lastFetch:J

    return-void

    .line 998
    :cond_6
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 999
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_7
    :goto_1
    return-void
.end method

.method private setShopBalance(J)V
    .locals 4

    .line 1102
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    goto :goto_0

    .line 1103
    :cond_0
    new-instance v0, Lru/stalker/anomaly/ShopPage$TokenDrawable;

    invoke-direct {v0}, Lru/stalker/anomaly/ShopPage$TokenDrawable;-><init>()V

    .line 1104
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x0

    .line 1105
    invoke-virtual {v0, v2, v2, v1, v1}, Lru/stalker/anomaly/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 1106
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "\u25cf "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1107
    new-instance p1, Lru/stalker/anomaly/ShopPage$CenteredImageSpan;

    invoke-direct {p1, v0}, Lru/stalker/anomaly/ShopPage$CenteredImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x1

    const/16 v0, 0x21

    invoke-virtual {v1, p1, v2, p2, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1108
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1109
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private setupLayoutChip()V
    .locals 8

    .line 189
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x42500000    # 52.0f

    mul-float/2addr v1, v0

    .line 190
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 191
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x11

    .line 192
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 193
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v4, 0x1

    .line 194
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v5, -0x1ff3f4f8

    .line 195
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v5, 0x3fcccccd    # 1.6f

    mul-float/2addr v5, v0

    .line 196
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const v6, -0x5dc827

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 197
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v0

    .line 198
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 199
    const-string v3, "\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 200
    new-instance v3, Lru/stalker/anomaly/GameActivity$1;

    invoke-direct {v3, p0, p0, v0}, Lru/stalker/anomaly/GameActivity$1;-><init>(Lru/stalker/anomaly/GameActivity;Landroid/content/Context;F)V

    .line 234
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41f00000    # 30.0f

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/high16 v7, 0x41c00000    # 24.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 236
    new-instance v3, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    .line 238
    invoke-virtual {v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0xb

    .line 239
    invoke-virtual {v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v0, v1

    .line 240
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v3, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 241
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v3, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    const/16 v0, 0x8

    .line 242
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 243
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    iput-object v2, p0, Lru/stalker/anomaly/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    .line 245
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->layoutLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private setupShop()V
    .locals 6

    .line 895
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 897
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopDir:Ljava/io/File;

    .line 898
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopDir:Ljava/io/File;

    const-string v2, "delivered.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 899
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 901
    :try_start_0
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 902
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lru/stalker/anomaly/GameActivity;->delivered:Ljava/util/Set;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 905
    :catch_0
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 907
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pause_shop"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    :goto_1
    return-void

    .line 908
    :cond_3
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->makeShopButton()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    const/16 v1, 0x8

    .line 909
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 910
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 911
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v2, 0x437a0000    # 250.0f

    mul-float/2addr v2, v0

    .line 912
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x42fa0000    # 125.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    .line 913
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v3, 0xb

    .line 914
    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v4, -0x3f000000    # -8.0f

    mul-float/2addr v4, v0

    .line 915
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    const/high16 v4, -0x3f400000    # -6.0f

    mul-float/2addr v4, v0

    .line 916
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 917
    sget-object v4, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {v4, v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 919
    new-instance v1, Lru/stalker/anomaly/ShopMini$Teaser;

    new-instance v4, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/GameActivity;)V

    new-instance v5, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-direct {v1, p0, v4, v5}, Lru/stalker/anomaly/ShopMini$Teaser;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopMini$Teaser$Source;Lru/stalker/anomaly/ShopMini$Teaser$OnPick;)V

    iput-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopTeaser:Lru/stalker/anomaly/ShopMini$Teaser;

    .line 923
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v4, 0x436c0000    # 236.0f

    mul-float/2addr v4, v0

    .line 924
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x42a80000    # 84.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v1, v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 925
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 926
    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v0

    .line 927
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    const/high16 v2, 0x42f80000    # 124.0f

    mul-float/2addr v0, v2

    .line 928
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 929
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity;->shopTeaser:Lru/stalker/anomaly/ShopMini$Teaser;

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private showUiAfterShot()V
    .locals 5

    .line 367
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->startShot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 368
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shotCatcher:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 369
    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->nativeSetShotHudHidden(Z)V

    .line 370
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity;->shotKeep:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 371
    sget-object v1, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    sget-object v1, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity;->shotCatcher:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    const/4 v1, 0x0

    .line 372
    iput-object v1, p0, Lru/stalker/anomaly/GameActivity;->shotCatcher:Landroid/view/View;

    .line 373
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->shotHidden:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 374
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    sget-object v4, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-ne v3, v4, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_2

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 375
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shotHidden:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private startCoop()V
    .locals 17

    .line 703
    invoke-virtual/range {p0 .. p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v8

    .line 704
    const-string v0, "coop_role"

    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 705
    const-string v0, "coop_room"

    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v5, :cond_8

    if-nez v4, :cond_0

    goto/16 :goto_5

    .line 707
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "coop: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " room "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 708
    const-string v0, "coop_relay"

    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 709
    const-string v0, "stalker-mobile.ru:5450"

    :cond_1
    move-object v6, v0

    const/16 v0, 0x3a

    .line 710
    invoke-virtual {v6, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_2

    const/4 v1, 0x0

    .line 711
    invoke-virtual {v6, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    goto :goto_0

    :cond_2
    move-object v7, v6

    :goto_0
    const/4 v9, 0x1

    if-lez v0, :cond_3

    add-int/2addr v0, v9

    .line 712
    invoke-virtual {v6, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_3
    const/16 v0, 0x154a

    :goto_1
    move v10, v0

    .line 713
    const-string v11, "host"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    xor-int/lit8 v13, v12, 0x1

    .line 715
    const-string v14, "coop_key"

    invoke-virtual {v8, v14}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v15, "shop_dir"

    if-eqz v0, :cond_6

    .line 716
    invoke-virtual {v8, v15}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    move-object v2, v1

    goto :goto_2

    .line 717
    :cond_4
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_2
    sget-object v0, Lru/stalker/anomaly/GameActivity;->activityLog:Ljava/io/File;

    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    :goto_3
    const-string v0, "crash_file"

    .line 718
    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v0, v2

    move-object v2, v1

    move-object v1, v0

    move-object/from16 v0, p0

    .line 717
    invoke-static/range {v0 .. v6}, Lru/stalker/anomaly/CoopLog;->start(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v5

    .line 719
    invoke-static {v0, v12}, Lru/stalker/anomaly/CoopKeepAlive;->start(Landroid/content/Context;Z)V

    goto :goto_4

    :cond_6
    move-object/from16 v0, p0

    move-object v1, v5

    .line 721
    :goto_4
    new-instance v2, Lru/stalker/anomaly/CoopTunnel;

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v8, v14}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v5, v2

    move v2, v3

    move-object v3, v7

    new-instance v7, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda21;

    invoke-direct {v7, v0, v13}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/anomaly/GameActivity;Z)V

    move-object/from16 v16, v1

    move-object v1, v0

    move-object v0, v5

    move-object v5, v4

    move v4, v10

    move-object/from16 v10, v16

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/CoopTunnel;-><init>(Landroid/content/Context;ZLjava/lang/String;ILjava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/CoopTunnel$Listener;)V

    move-object v5, v0

    move-object v0, v1

    iput-object v5, v0, Lru/stalker/anomaly/GameActivity;->coop:Lru/stalker/anomaly/CoopTunnel;

    .line 777
    new-instance v1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda22;-><init>()V

    iput-object v1, v5, Lru/stalker/anomaly/CoopTunnel;->ready:Ljava/util/function/BooleanSupplier;

    .line 784
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity;->coop:Lru/stalker/anomaly/CoopTunnel;

    .line 785
    new-instance v2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda23;

    invoke-direct {v2, v10, v1}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda23;-><init>(Ljava/lang/String;Lru/stalker/anomaly/CoopTunnel;)V

    sput-object v2, Lru/stalker/anomaly/CoopLog;->status:Ljava/util/function/Supplier;

    .line 795
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity;->coop:Lru/stalker/anomaly/CoopTunnel;

    invoke-virtual {v1}, Lru/stalker/anomaly/CoopTunnel;->start()V

    .line 796
    invoke-virtual {v8, v14}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7

    goto :goto_6

    .line 798
    :cond_7
    invoke-virtual {v8, v15}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 799
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda24;

    invoke-direct {v3, v0, v1, v10}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda24;-><init>(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "coop-social"

    invoke-direct {v2, v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v2, v0, Lru/stalker/anomaly/GameActivity;->coopSocial:Ljava/lang/Thread;

    .line 831
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity;->coopSocial:Ljava/lang/Thread;

    invoke-virtual {v1, v9}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 832
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity;->coopSocial:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_8
    :goto_5
    move-object/from16 v0, p0

    :goto_6
    return-void
.end method

.method private thermalHot()Z
    .locals 7

    .line 1426
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1427
    iget-wide v2, p0, Lru/stalker/anomaly/GameActivity;->thermalAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    iget-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->thermalHot:Z

    return v0

    .line 1428
    :cond_0
    iput-wide v0, p0, Lru/stalker/anomaly/GameActivity;->thermalAt:J

    .line 1430
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 1431
    iget-boolean v1, p0, Lru/stalker/anomaly/GameActivity;->thermalHot:Z

    .line 1432
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-lt v2, v3, :cond_5

    const/16 v2, 0xa

    .line 1433
    invoke-virtual {v0, v2}, Landroid/os/PowerManager;->getThermalHeadroom(I)F

    move-result v2

    .line 1434
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_3

    const v0, 0x3f59999a    # 0.85f

    cmpl-float v0, v2, v0

    if-gez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->thermalHot:Z

    if-eqz v0, :cond_2

    const v0, 0x3f333333    # 0.7f

    cmpl-float v0, v2, v0

    if-ltz v0, :cond_2

    :cond_1
    move v5, v6

    :cond_2
    iput-boolean v5, p0, Lru/stalker/anomaly/GameActivity;->thermalHot:Z

    goto :goto_0

    .line 1435
    :cond_3
    invoke-virtual {v0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v0

    if-lt v0, v4, :cond_4

    move v5, v6

    :cond_4
    iput-boolean v5, p0, Lru/stalker/anomaly/GameActivity;->thermalHot:Z

    goto :goto_0

    .line 1436
    :cond_5
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_8

    .line 1437
    invoke-virtual {v0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v0

    if-ge v0, v4, :cond_6

    .line 1438
    iget-boolean v2, p0, Lru/stalker/anomaly/GameActivity;->thermalHot:Z

    if-eqz v2, :cond_7

    if-lt v0, v6, :cond_7

    :cond_6
    move v5, v6

    :cond_7
    iput-boolean v5, p0, Lru/stalker/anomaly/GameActivity;->thermalHot:Z

    .line 1441
    :cond_8
    :goto_0
    iget-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->thermalHot:Z

    if-eq v1, v0, :cond_a

    if-eqz v0, :cond_9

    const-string v0, "thermal: hot, refresh capped at 60 Hz"

    goto :goto_1

    :cond_9
    const-string v0, "thermal: cool, refresh cap lifted"

    :goto_1
    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1443
    :catchall_0
    :cond_a
    iget-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->thermalHot:Z

    return v0
.end method

.method private violetPlate()Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 1095
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    .line 1096
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1097
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0100c8

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1098
    :cond_0
    new-instance v1, Lru/stalker/anomaly/PlateDrawable;

    const v2, 0x3e0a3d71    # 0.135f

    invoke-direct {v1, v0, v2}, Lru/stalker/anomaly/PlateDrawable;-><init>(Landroid/graphics/Bitmap;F)V

    return-object v1
.end method

.method private watchAudioRoute()V
    .locals 4

    .line 1474
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1476
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/anomaly/GameActivity;->audioRouteSince:J

    .line 1477
    new-instance v1, Lru/stalker/anomaly/GameActivity$14;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/GameActivity$14;-><init>(Lru/stalker/anomaly/GameActivity;)V

    new-instance v2, Landroid/os/Handler;

    .line 1484
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1477
    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private watchDisplaySwitch(Landroid/content/SharedPreferences;I)V
    .locals 2

    .line 1398
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/GameActivity;ILandroid/content/SharedPreferences;)V

    const-wide/16 p1, 0x3e8

    invoke-virtual {v0, v1, p1, p2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method classicWindows()V
    .locals 3

    .line 445
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "touch_windows_on"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 446
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->inv:Lru/stalker/anomaly/InvOverlay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->off()V

    .line 447
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->talk:Lru/stalker/anomaly/TalkOverlay;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/anomaly/TalkOverlay;->off()V

    .line 448
    :cond_1
    const-string v0, "\u041e\u043a\u043d\u0430 \u043a\u0430\u043a \u0432 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u0435. \u0412\u0435\u0440\u043d\u0443\u0442\u044c: \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u00ab\u041e\u043a\u043d\u0430 \u0438\u0433\u0440\u044b \u043f\u043e\u0434 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u00bb"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected createSDLSurface(Landroid/content/Context;)Lorg/libsdl/app/SDLSurface;
    .locals 4

    .line 483
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->createSDLSurface(Landroid/content/Context;)Lorg/libsdl/app/SDLSurface;

    move-result-object p1

    .line 484
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "width"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "height"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-lez v0, :cond_0

    if-lez v1, :cond_0

    .line 487
    invoke-virtual {p1}, Lorg/libsdl/app/SDLSurface;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    :cond_0
    return-object p1
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 1954
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->padWheelActive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1955
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    const v1, 0x1000010

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_3

    const/16 v0, 0xb

    .line 1956
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/16 v1, 0xe

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    const/16 v2, 0xc

    .line 1957
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    const/16 v3, 0xd

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/4 v4, 0x0

    .line 1958
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v4

    const/4 v5, 0x1

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v6

    mul-float v7, v2, v2

    mul-float v8, v3, v3

    add-float/2addr v7, v8

    mul-float v8, v0, v0

    mul-float v9, v1, v1

    add-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-lez v7, :cond_0

    move v0, v2

    move v1, v3

    :cond_0
    mul-float v2, v4, v4

    mul-float v3, v6, v6

    add-float/2addr v2, v3

    mul-float v3, v0, v0

    mul-float v7, v1, v1

    add-float/2addr v3, v7

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    move v4, v0

    move v6, v1

    .line 1961
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0, v4, v6}, Lru/stalker/anomaly/TouchControls;->padWheelStick(FF)V

    .line 1962
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 1963
    :cond_2
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    return v5

    .line 1966
    :cond_3
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 1831
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, Lru/stalker/anomaly/KeyBinds;->isConsole(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 1832
    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameActivity;->padWheelButton(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 1833
    :cond_1
    invoke-static {p1}, Lru/stalker/anomaly/GameActivity;->isPhoneTrigger(Landroid/view/KeyEvent;)Z

    move-result v0

    const/4 v2, 0x4

    if-eqz v0, :cond_6

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_6

    .line 1837
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v3, 0x8a

    const/4 v4, 0x0

    if-ne v0, v3, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    move v0, v4

    :goto_0
    const-string v3, "launcher_anomaly"

    invoke-virtual {p0, v3, v2}, Lru/stalker/anomaly/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "triggers_swap"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eq v0, v2, :cond_3

    move v0, v1

    goto :goto_1

    :cond_3
    move v0, v4

    .line 1838
    :goto_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_4

    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {p1, v0, v1}, Lru/stalker/anomaly/TouchControls;->shoulderTrigger(ZZ)V

    goto :goto_2

    .line 1839
    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_5

    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {p1, v0, v4}, Lru/stalker/anomaly/TouchControls;->shoulderTrigger(ZZ)V

    :cond_5
    :goto_2
    return v1

    .line 1842
    :cond_6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-ne v0, v2, :cond_8

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->liveHud:Lru/stalker/anomaly/LiveHud;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveHud;->chatOpen()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1843
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_7

    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->liveHud:Lru/stalker/anomaly/LiveHud;

    invoke-virtual {p1}, Lru/stalker/anomaly/LiveHud;->closeChat()V

    :cond_7
    return v1

    .line 1846
    :cond_8
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-ne v0, v2, :cond_e

    .line 1847
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->ctrlPanel:Lru/stalker/anomaly/ControlsPanel;

    if-eqz v0, :cond_9

    .line 1848
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->closeControlsPanel()V

    goto :goto_3

    .line 1849
    :cond_9
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    if-eqz v0, :cond_a

    .line 1850
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shop:Lru/stalker/anomaly/ShopPage;

    invoke-virtual {p1}, Lru/stalker/anomaly/ShopPage;->back()Z

    move-result p1

    if-nez p1, :cond_d

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->closeShop()V

    goto :goto_3

    .line 1851
    :cond_a
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1852
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {p1, v1}, Lru/stalker/anomaly/TouchControls;->endEdit(Z)V

    goto :goto_3

    .line 1853
    :cond_b
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/16 v2, 0x6f

    if-nez v0, :cond_c

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_c

    .line 1854
    invoke-static {v2}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V

    goto :goto_3

    .line 1855
    :cond_c
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    .line 1856
    invoke-static {v2}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V

    :cond_d
    :goto_3
    return v1

    .line 1860
    :cond_e
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected getArguments()[Ljava/lang/String;
    .locals 7

    .line 472
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 473
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 474
    const-string v2, "args"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 475
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v3, "\\s+"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 478
    :cond_1
    new-array v0, v2, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method protected getLibraries()[Ljava/lang/String;
    .locals 3

    .line 467
    const-string v0, "SDL2"

    const-string v1, "xrcop"

    const-string v2, "c++_shared"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$ack$27$ru-stalker-anomaly-GameActivity(ZLjava/util/List;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1267
    iput-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->acking:Z

    if-eqz p1, :cond_0

    .line 1268
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->toAck:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$ack$28$ru-stalker-anomaly-GameActivity(Ljava/lang/String;Ljava/util/List;)V
    .locals 2

    .line 1260
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1261
    const-string v1, "w"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1262
    const-string p1, "ids"

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1263
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->shopDir:Ljava/io/File;

    const-string v1, "ack"

    invoke-static {p1, v1, v0}, Lru/stalker/anomaly/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1

    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 1266
    :goto_0
    new-instance v0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda35;-><init>(Lru/stalker/anomaly/GameActivity;ZLjava/util/List;)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$askPackRestart$23$ru-stalker-anomaly-GameActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1216
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->packRestartBegin()V

    return-void
.end method

.method synthetic lambda$askPackRestart$24$ru-stalker-anomaly-GameActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1217
    const-string p1, "\u041f\u043e\u043a\u0443\u043f\u043a\u0430 \u043f\u0440\u0438\u0434\u0451\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435 \u0438\u0433\u0440\u044b"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1218
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$askPackRestart$25$ru-stalker-anomaly-GameActivity(Landroid/content/DialogInterface;)V
    .locals 0

    .line 1220
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->hideSystemBarsAfterDialog()V

    return-void
.end method

.method synthetic lambda$captureFrame$0$ru-stalker-anomaly-GameActivity(Landroid/graphics/Bitmap;)V
    .locals 5

    .line 174
    invoke-static {p0}, Lru/stalker/anomaly/ControlsPanel;->frameFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".tmp"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 175
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 176
    :try_start_1
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x56

    invoke-virtual {p1, v3, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 177
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 178
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return-void

    :catchall_0
    move-exception p1

    .line 175
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-void
.end method

.method synthetic lambda$captureFrame$1$ru-stalker-anomaly-GameActivity(Landroid/graphics/Bitmap;I)V
    .locals 1

    .line 0
    if-eqz p2, :cond_0

    return-void

    .line 171
    :cond_0
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity;->lastFrame:Landroid/graphics/Bitmap;

    .line 173
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda25;-><init>(Lru/stalker/anomaly/GameActivity;Landroid/graphics/Bitmap;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 179
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$checkPackRestart$21$ru-stalker-anomaly-GameActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1204
    iput-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->packChecking:Z

    if-eqz p1, :cond_1

    .line 1205
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->restartOrder:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->packRestartAsked:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 1206
    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameActivity;->askPackRestart(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$checkPackRestart$22$ru-stalker-anomaly-GameActivity(Lorg/json/JSONArray;Ljava/io/File;)V
    .locals 11

    .line 0
    const/4 v0, 0x0

    .line 1182
    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->shopDir:Ljava/io/File;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPacks;->known(Ljava/io/File;)Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v2, 0x0

    move v3, v2

    move-object v2, v0

    .line 1183
    :goto_0
    :try_start_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    if-nez v0, :cond_5

    .line 1184
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 1185
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->delivered:Ljava/util/Set;

    const-string v6, "id"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 1186
    :cond_0
    const-string v5, "s"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lru/stalker/anomaly/ShopPacks;->of(Ljava/util/List;Ljava/lang/String;)Lru/stalker/anomaly/ShopPacks$Pack;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 1187
    iget-object v5, p0, Lru/stalker/anomaly/GameActivity;->packRestartAsked:Ljava/util/Set;

    iget-object v6, v4, Lru/stalker/anomaly/ShopPacks$Pack;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    if-eqz v5, :cond_1

    goto :goto_1

    .line 1189
    :cond_1
    :try_start_2
    new-instance v5, Lru/stalker/anomaly/GameActivity$11;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/GameActivity$11;-><init>(Lru/stalker/anomaly/GameActivity;)V

    new-instance v6, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, p2, v4, v5, v6}, Lru/stalker/anomaly/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;Lru/stalker/anomaly/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 1196
    :try_start_3
    invoke-static {p2, v4}, Lru/stalker/anomaly/ShopPacks;->installed(Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 1197
    :cond_2
    iget-object v5, v4, Lru/stalker/anomaly/ShopPacks$Pack;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    invoke-static {p2, v5}, Lru/stalker/anomaly/ModDownload;->modDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/GameActivity;->newestFile(Ljava/io/File;)J

    move-result-wide v5

    iget-wide v7, p0, Lru/stalker/anomaly/GameActivity;->gameStartWall:J

    const-wide/16 v9, 0xbb8

    sub-long/2addr v7, v9

    cmp-long v5, v5, v7

    if-gtz v5, :cond_3

    goto :goto_1

    .line 1198
    :cond_3
    iget-object v0, v4, Lru/stalker/anomaly/ShopPacks$Pack;->title:Ljava/lang/String;

    .line 1199
    iget-object v2, v4, Lru/stalker/anomaly/ShopPacks$Pack;->id:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :catch_0
    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_1
    move-object v2, v0

    .line 1203
    :catch_2
    :cond_5
    new-instance p1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0, v0, v2}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$coopEnded$14$ru-stalker-anomaly-GameActivity(Ljava/lang/String;)V
    .locals 2

    .line 862
    iget-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->coopEnding:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 863
    iput-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->coopEnding:Z

    .line 864
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 865
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/anomaly/LauncherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x34000000

    .line 866
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 867
    const-string v1, "coop_ended"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 868
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/GameActivity;->startActivity(Landroid/content/Intent;)V

    .line 869
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$fetchOrders$19$ru-stalker-anomaly-GameActivity(JLorg/json/JSONArray;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 1129
    iput-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->fetching:Z

    .line 1130
    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/GameActivity;->setShopBalance(J)V

    if-nez p3, :cond_0

    return-void

    .line 1132
    :cond_0
    :goto_0
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge v0, p1, :cond_5

    .line 1133
    invoke-virtual {p3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 1135
    :cond_1
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1136
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 1137
    :cond_2
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->delivered:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1138
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->toAck:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->toAck:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1141
    :cond_3
    const-string v1, "s"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "n"

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p2, v1, p1}, Lru/stalker/anomaly/GameActivity;->nativeShopDeliver(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_4
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1143
    :cond_5
    invoke-direct {p0, p3}, Lru/stalker/anomaly/GameActivity;->checkPackRestart(Lorg/json/JSONArray;)V

    return-void
.end method

.method synthetic lambda$fetchOrders$20$ru-stalker-anomaly-GameActivity(Ljava/lang/String;)V
    .locals 6

    .line 0
    const-string v0, "wallet?w="

    const/4 v1, 0x0

    const-wide/16 v2, -0x1

    .line 1120
    :try_start_0
    iget-object v4, p0, Lru/stalker/anomaly/GameActivity;->shopDir:Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lru/stalker/anomaly/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1

    .line 1121
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1122
    const-string v0, "anomaly"

    iget-object v4, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v5, "game"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "orders"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move-object v1, v0

    .line 1123
    :cond_0
    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "balance"

    invoke-virtual {p1, v0, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1128
    :catch_0
    :cond_1
    new-instance p1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0, v2, v3, v1}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda20;-><init>(Lru/stalker/anomaly/GameActivity;JLorg/json/JSONArray;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$hideUiForShot$3$ru-stalker-anomaly-GameActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 356
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    const/4 v1, 0x3

    if-ne p2, v1, :cond_1

    .line 357
    :cond_0
    new-instance p2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda38;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda38;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return v0
.end method

.method synthetic lambda$makeFallen$32$ru-stalker-anomaly-GameActivity()Z
    .locals 3

    .line 1604
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->isCutscene()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->isUiMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1606
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1

    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_1

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :catchall_0
    :cond_1
    :goto_0
    return v1
.end method

.method synthetic lambda$makeLive$33$ru-stalker-anomaly-GameActivity()Lru/stalker/anomaly/LegendBanner;
    .locals 1

    .line 1650
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->legendBanner:Lru/stalker/anomaly/LegendBanner;

    return-object v0
.end method

.method synthetic lambda$makeLive$34$ru-stalker-anomaly-GameActivity(Ljava/io/File;)V
    .locals 0

    .line 1652
    invoke-static {p0, p1}, Lru/stalker/anomaly/LiveSync;->fetch(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$makeShopButton$17$ru-stalker-anomaly-GameActivity(Landroid/view/View;)V
    .locals 0

    .line 1056
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->openShop()V

    return-void
.end method

.method synthetic lambda$makeTalk$5$ru-stalker-anomaly-GameActivity(Z)V
    .locals 0

    .line 452
    iput-boolean p1, p0, Lru/stalker/anomaly/GameActivity;->invShown:Z

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->overlayShown()V

    return-void
.end method

.method synthetic lambda$makeTalk$6$ru-stalker-anomaly-GameActivity(Z)V
    .locals 0

    .line 455
    iput-boolean p1, p0, Lru/stalker/anomaly/GameActivity;->talkShown:Z

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->overlayShown()V

    return-void
.end method

.method synthetic lambda$new$36$ru-stalker-anomaly-GameActivity()V
    .locals 3

    .line 1902
    iget v0, p0, Lru/stalker/anomaly/GameActivity;->padWheelKey:I

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v1, :cond_1

    const/16 v2, 0x67

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Lru/stalker/anomaly/TouchControls;->padWheelOpen(Z)Z

    move-result v0

    iput-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->padWheelOpened:Z

    :cond_1
    return-void
.end method

.method synthetic lambda$onCreate$7$ru-stalker-anomaly-GameActivity()Z
    .locals 1

    .line 622
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    .line 623
    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$onCreate$8$ru-stalker-anomaly-GameActivity()Z
    .locals 1

    .line 626
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    .line 627
    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$packRestartNow$26$ru-stalker-anomaly-GameActivity()V
    .locals 4

    .line 1244
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/anomaly/LauncherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    .line 1245
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 1246
    const-string v1, "autoplay"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_resume"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 1247
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ru.stalker.anomaly"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "hub"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1248
    :cond_0
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/GameActivity;->startActivity(Landroid/content/Intent;)V

    .line 1249
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->finish()V

    return-void
.end method

.method synthetic lambda$setupLayoutChip$2$ru-stalker-anomaly-GameActivity(Landroid/view/View;)V
    .locals 0

    .line 236
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->openControlsPanel()V

    return-void
.end method

.method synthetic lambda$setupShop$15$ru-stalker-anomaly-GameActivity()Lru/stalker/anomaly/ShopMini$Host;
    .locals 1

    .line 919
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shopCache:Lru/stalker/anomaly/ShopPage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage;->miniHost()Lru/stalker/anomaly/ShopMini$Host;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$setupShop$16$ru-stalker-anomaly-GameActivity(Lru/stalker/anomaly/ShopMini$Pick;)V
    .locals 1

    .line 920
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->openShop()V

    .line 921
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shop:Lru/stalker/anomaly/ShopPage;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/ShopPage;->openPick(Lru/stalker/anomaly/ShopMini$Pick;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$startCoop$10$ru-stalker-anomaly-GameActivity(ZLjava/lang/String;I)V
    .locals 4

    .line 722
    sget-object v0, Lru/stalker/anomaly/GameActivity;->coopState:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    sget v0, Lru/stalker/anomaly/GameActivity;->coopGuests:I

    if-eq p3, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 723
    :goto_1
    sput-object p2, Lru/stalker/anomaly/GameActivity;->coopState:Ljava/lang/String;

    .line 724
    sput p3, Lru/stalker/anomaly/GameActivity;->coopGuests:I

    if-nez p1, :cond_3

    .line 726
    const-string v3, "\u041e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u044b\u0442"

    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "\u0411\u043e\u0435\u0446"

    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    if-lez p3, :cond_3

    :cond_2
    move v1, v2

    :cond_3
    if-nez p1, :cond_4

    .line 727
    iget-boolean v2, p0, Lru/stalker/anomaly/GameActivity;->coopRelayOpen:Z

    if-eq v1, v2, :cond_4

    .line 728
    iput-boolean v1, p0, Lru/stalker/anomaly/GameActivity;->coopRelayOpen:Z

    .line 729
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v1, :cond_4

    .line 730
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_4
    if-eqz v0, :cond_5

    .line 733
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "coop: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (\u0431\u043e\u0439\u0446\u043e\u0432 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    :cond_5
    const/4 p3, 0x0

    .line 736
    const-string v0, "\u0421\u0432\u044f\u0437\u044c \u0441 \u043e\u0442\u0440\u044f\u0434\u043e\u043c \u043f\u043e\u0442\u0435\u0440\u044f\u043d\u0430"

    if-nez p1, :cond_6

    goto :goto_2

    .line 737
    :cond_6
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string p3, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b \u0438\u043b\u0438 \u043f\u0440\u043e\u043f\u0430\u043b\u0430 \u0441\u0432\u044f\u0437\u044c \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    goto :goto_2

    .line 738
    :cond_7
    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0437\u0430\u043a\u0440\u044b\u0442"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string p3, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0440\u0430\u0441\u043f\u0443\u0441\u0442\u0438\u043b \u043e\u0442\u0440\u044f\u0434, \u043f\u043e\u043a\u0430 \u0432\u044b \u0432\u0445\u043e\u0434\u0438\u043b\u0438 \u0432 \u0417\u043e\u043d\u0443."

    goto :goto_2

    .line 739
    :cond_8
    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0443\u0436\u0435 \u043f\u043e\u043b\u043d\u044b\u0439"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string p3, "\u0412 \u043e\u0442\u0440\u044f\u0434\u0435 \u0443\u0436\u0435 \u0442\u0440\u0438 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u2014 \u043c\u0435\u0441\u0442 \u043d\u0435\u0442."

    goto :goto_2

    .line 740
    :cond_9
    const-string v1, "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043e\u0442\u0440\u044f\u0434\u0443"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string p3, "\u041e\u0442\u0440\u044f\u0434 \u043d\u0435 \u043f\u0443\u0441\u0442\u0438\u043b: \u043f\u0440\u0438\u0433\u043b\u0430\u0448\u0435\u043d\u0438\u0435 \u0443\u0441\u0442\u0430\u0440\u0435\u043b\u043e. \u0412\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb."

    .line 742
    :cond_a
    :goto_2
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b

    if-eqz p1, :cond_b

    .line 746
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda41;

    invoke-direct {p2, p0, p3}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda41;-><init>(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;)V

    const-string p3, "coop-follow"

    invoke-direct {p1, p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 772
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_b
    if-eqz p3, :cond_c

    .line 775
    invoke-direct {p0, p3}, Lru/stalker/anomaly/GameActivity;->coopEnded(Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method synthetic lambda$startCoop$13$ru-stalker-anomaly-GameActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 0
    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    .line 800
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-static {p0, v1}, Lru/stalker/anomaly/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 801
    const-string p1, "host"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 802
    :catch_0
    :cond_1
    iget-boolean v1, p0, Lru/stalker/anomaly/GameActivity;->coopSocialStop:Z

    const-string v2, "action"

    const-string v3, "coop"

    if-nez v1, :cond_6

    if-eqz p2, :cond_2

    .line 805
    :try_start_0
    const-string v1, "beat"

    const-string v4, "ready"

    iget-boolean v5, p0, Lru/stalker/anomaly/GameActivity;->coopRelayOpen:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v2, v1, v4, v5}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v3, v1}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :catch_1
    :cond_2
    const/4 v1, 0x0

    .line 809
    :try_start_1
    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "coop?me="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&g=anomaly"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 810
    invoke-virtual {v2}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v2, v2, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "mine"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v0

    :goto_1
    if-eqz v2, :cond_5

    .line 812
    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 813
    const-string v4, "portrait"

    const-string v5, "nick"

    const/4 v6, 0x1

    if-eqz v3, :cond_4

    :try_start_2
    sget-object v7, Lru/stalker/anomaly/GameActivity;->coopPortraits:Ljava/util/Map;

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v7, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 814
    :cond_4
    const-string v3, "members"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_5

    move v3, v1

    .line 815
    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v3, v7, :cond_5

    .line 816
    sget-object v7, Lru/stalker/anomaly/GameActivity;->coopPortraits:Ljava/util/Map;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v9, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :catch_2
    :cond_5
    :goto_3
    const/16 v2, 0x3c

    if-ge v1, v2, :cond_1

    .line 819
    iget-boolean v2, p0, Lru/stalker/anomaly/GameActivity;->coopSocialStop:Z

    if-nez v2, :cond_1

    const-wide/16 v2, 0x3e8

    .line 821
    :try_start_3
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 828
    :cond_6
    :try_start_4
    const-string p1, "leave"

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v3, p1}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    :catch_3
    return-void
.end method

.method synthetic lambda$startCoop$9$ru-stalker-anomaly-GameActivity(Ljava/lang/String;)V
    .locals 6

    .line 749
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3a98

    add-long/2addr v0, v2

    .line 750
    :goto_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->coopFollowing()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Lru/stalker/anomaly/GameActivity;->coopHostQuit()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_0

    const-wide/16 v2, 0x1f4

    .line 752
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 757
    :cond_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->coopFollowing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 758
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->coopHostQuit()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    :cond_1
    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameActivity;->coopEnded(Ljava/lang/String;)V

    return-void

    .line 761
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 762
    :cond_3
    iget-boolean p1, p0, Lru/stalker/anomaly/GameActivity;->coopEnding:Z

    if-nez p1, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v4, 0x3a980

    cmp-long p1, v2, v4

    if-gez p1, :cond_4

    const-wide/16 v2, 0x7d0

    .line 764
    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 768
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->coopFollowing()Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_1

    .line 770
    :cond_4
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->coopFollowing()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 771
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u043a \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0443 \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameActivity;->coopEnded(Ljava/lang/String;)V

    :catch_0
    :cond_5
    :goto_1
    return-void
.end method

.method synthetic lambda$watchDisplaySwitch$30$ru-stalker-anomaly-GameActivity(ILandroid/content/SharedPreferences;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1400
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move v1, v0

    :goto_0
    if-nez v1, :cond_4

    .line 1402
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/16 v1, 0x19

    if-ge p1, v1, :cond_1

    goto :goto_2

    .line 1406
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/16 v0, 0x258

    if-ge p1, v0, :cond_3

    add-int/lit8 p1, p1, 0x1

    .line 1407
    invoke-direct {p0, p2, p1}, Lru/stalker/anomaly/GameActivity;->watchDisplaySwitch(Landroid/content/SharedPreferences;I)V

    :cond_3
    :goto_1
    return-void

    .line 1403
    :cond_4
    :goto_2
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "dm_switch_pending"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12

    .line 511
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ui_render"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 512
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "gpu"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 513
    const-string v4, "Adreno"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    :cond_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->isAdreno()Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    move v4, v3

    goto :goto_0

    :cond_2
    move v4, v2

    .line 514
    :goto_0
    const-string v5, "sw"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "hw"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    move v0, v2

    goto :goto_2

    :cond_4
    :goto_1
    move v0, v3

    :goto_2
    if-nez v0, :cond_5

    .line 516
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/high16 v5, 0x1000000

    invoke-virtual {v4, v5, v5}, Landroid/view/Window;->setFlags(II)V

    .line 519
    :cond_5
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "crash_file"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 521
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    .line 522
    new-instance v6, Ljava/io/File;

    const-string v7, "activity.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v6, Lru/stalker/anomaly/GameActivity;->activityLog:Ljava/io/File;

    .line 523
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 526
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 527
    invoke-static {v4}, Lru/stalker/anomaly/GameActivity;->installJavaCrashHandler(Ljava/lang/String;)V

    .line 529
    :try_start_0
    const-string v6, "XRAY_EARLY_LOG"

    new-instance v7, Ljava/io/File;

    const-string v8, "early.txt"

    invoke-direct {v7, v5, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 532
    const-string v6, "XRAY_TEX_CACHE"

    new-instance v7, Ljava/io/File;

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getCacheDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "anomaly_textures"

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 533
    const-string v6, "XRAY_FRAME_TRACE"

    new-instance v7, Ljava/io/File;

    const-string v8, "frame_trace.txt"

    invoke-direct {v7, v5, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 534
    new-instance v6, Ljava/io/File;

    const-string v7, "status.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 535
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 536
    const-string v7, "XRAY_STATUS_FILE"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 537
    new-instance v6, Ljava/io/File;

    const-string v7, "hang.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 538
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 539
    const-string v7, "XRAY_HANG_FILE"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 540
    new-instance v6, Ljava/io/File;

    const-string v7, "signals.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 541
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 542
    const-string v7, "XRAY_SIGNAL_LOG"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 544
    new-instance v6, Ljava/io/File;

    const-string v7, "stages.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 545
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 546
    const-string v7, "XRAY_STAGES_FILE"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 547
    new-instance v6, Ljava/io/File;

    const-string v7, "perf.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 548
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 549
    const-string v7, "XRAY_PERF_FILE"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 550
    iput-object v6, p0, Lru/stalker/anomaly/GameActivity;->perfFile:Ljava/io/File;

    .line 551
    invoke-static {p0, v5}, Lru/stalker/anomaly/Telemetry;->start(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 553
    :catch_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "create, software ui="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", gpu="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 555
    :cond_6
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "width"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v5, "height"

    invoke-virtual {v1, v5, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-eqz v4, :cond_7

    .line 557
    :try_start_1
    const-string v6, "XRAY_CRASH_FILE"

    invoke-static {v6, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_7
    if-eqz v4, :cond_8

    .line 559
    const-string v6, "ALSOFT_LOGFILE"

    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    const-string v8, "openal.txt"

    invoke-direct {v7, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 562
    const-string v4, "ALSOFT_LOGLEVEL"

    const-string v6, "3"

    invoke-static {v4, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 564
    :cond_8
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v6, "fsltx"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_9

    .line 565
    const-string v6, "XRAY_FSLTX"

    invoke-static {v6, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 566
    :cond_9
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v6, "ovlm"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 567
    const-string v6, "XRAY_OVLM"

    invoke-static {v6, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 573
    :cond_a
    const-string v4, "SDL_JOYSTICK_HIDAPI"

    const-string v6, "0"

    invoke-static {v4, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 574
    const-string v4, "SDL_ANDROID_BUFFER_WIDTH"

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 575
    const-string v4, "SDL_ANDROID_BUFFER_HEIGHT"

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 578
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v6, "audio_drivers"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 579
    const-string v6, "ALSOFT_DRIVERS"

    invoke-static {v6, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_b
    if-lez v0, :cond_c

    if-lez v1, :cond_c

    move v0, v3

    goto :goto_3

    :cond_c
    move v0, v2

    .line 581
    :goto_3
    sput-boolean v0, Lorg/libsdl/app/SDLSurface;->sReportSurfaceAsDevice:Z

    .line 582
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x480

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 583
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_e

    .line 584
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 585
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v1, v4, :cond_d

    const/4 v1, 0x3

    goto :goto_4

    :cond_d
    move v1, v3

    .line 587
    :goto_4
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 588
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 590
    :cond_e
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onCreate(Landroid/os/Bundle;)V

    .line 591
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->init(Landroid/content/Context;)V

    .line 592
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/Lang;->watch(Landroid/view/View;)V

    .line 593
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->hideBars()V

    .line 594
    sget-boolean p1, Lru/stalker/anomaly/GameActivity;->mBrokenLibraries:Z

    if-nez p1, :cond_14

    sget-object p1, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-nez p1, :cond_f

    goto/16 :goto_6

    .line 597
    :cond_f
    sget-object p1, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Lorg/libsdl/app/SDLSurface;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 599
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v5, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 600
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    new-instance v4, Lru/stalker/anomaly/GameActivity$6;

    invoke-direct {v4, p0, p1}, Lru/stalker/anomaly/GameActivity$6;-><init>(Lru/stalker/anomaly/GameActivity;I)V

    invoke-virtual {v0, v4}, Lorg/libsdl/app/SDLSurface;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 620
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->makeControls()V

    .line 621
    const-string p1, "launcher_anomaly"

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lru/stalker/anomaly/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "squad_hud"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const/4 v5, -0x2

    if-eqz v4, :cond_10

    .line 622
    new-instance v4, Lru/stalker/anomaly/SquadHud;

    new-instance v6, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda28;

    invoke-direct {v6, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-direct {v4, p0, v6}, Lru/stalker/anomaly/SquadHud;-><init>(Landroid/content/Context;Lru/stalker/anomaly/SquadHud$Gate;)V

    iput-object v4, p0, Lru/stalker/anomaly/GameActivity;->squadHud:Lru/stalker/anomaly/SquadHud;

    .line 624
    sget-object v4, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v6, p0, Lru/stalker/anomaly/GameActivity;->squadHud:Lru/stalker/anomaly/SquadHud;

    new-instance v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 625
    iget-object v4, p0, Lru/stalker/anomaly/GameActivity;->squadHud:Lru/stalker/anomaly/SquadHud;

    invoke-virtual {v4}, Lru/stalker/anomaly/SquadHud;->start()V

    .line 626
    new-instance v4, Lru/stalker/anomaly/CoopChat;

    iget-object v6, p0, Lru/stalker/anomaly/GameActivity;->squadHud:Lru/stalker/anomaly/SquadHud;

    new-instance v7, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda29;

    invoke-direct {v7, p0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda29;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-direct {v4, p0, v6, v7}, Lru/stalker/anomaly/CoopChat;-><init>(Landroid/content/Context;Lru/stalker/anomaly/SquadHud;Lru/stalker/anomaly/CoopChat$Gate;)V

    .line 628
    sget-object v6, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    new-instance v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v7, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 629
    invoke-virtual {v4}, Lru/stalker/anomaly/CoopChat;->start()V

    .line 631
    :cond_10
    invoke-virtual {p0, p1, v0}, Lru/stalker/anomaly/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "touch_windows_on"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_11

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->makeTalk()V

    .line 632
    :cond_11
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->makeLegend()V

    .line 633
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->makeFallen()V

    .line 634
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->makeLive()V

    .line 635
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->makeArena()V

    .line 637
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "args"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_12

    .line 638
    const-string v0, "-arena_cinema"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->startShot:Ljava/lang/Runnable;

    const-wide/16 v6, 0xbb8

    invoke-virtual {p1, v0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 639
    :cond_12
    sget-object p1, Lru/stalker/anomaly/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {p1}, Lorg/libsdl/app/SDLSurface;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/GameActivity$7;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/GameActivity$7;-><init>(Lru/stalker/anomaly/GameActivity;)V

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 647
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/TouchControls;->setVisibility(I)V

    .line 650
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 651
    const-string p1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026 \u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043d\u044f\u0442\u044c \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043c\u0438\u043d\u0443\u0442 \u2014 \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443"

    invoke-virtual {v10, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x33172340

    .line 652
    invoke-virtual {v10, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v0, 0x41500000    # 13.0f

    .line 653
    invoke-virtual {v10, p1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p1, 0x11

    .line 654
    invoke-virtual {v10, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x3f800000    # 1.0f

    const/high16 v0, -0x1000000

    const/high16 v4, 0x40800000    # 4.0f

    const/4 v6, 0x0

    .line 655
    invoke-virtual {v10, v4, v6, p1, v0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 657
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p1, v1, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xc

    .line 659
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 660
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x41900000    # 18.0f

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 661
    :try_start_2
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v10, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 663
    :catchall_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 664
    new-instance v11, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v11, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 665
    new-instance v6, Lru/stalker/anomaly/GameActivity$8;

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lru/stalker/anomaly/GameActivity$8;-><init>(Lru/stalker/anomaly/GameActivity;JLandroid/widget/TextView;Landroid/os/Handler;)V

    const-wide/16 v4, 0x5dc

    invoke-virtual {v11, v6, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 679
    :try_start_3
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_5

    .line 680
    :catch_2
    const-string p1, ""

    .line 681
    :goto_5
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v4, "reports"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_13

    move v2, v3

    .line 682
    :cond_13
    sget-object v0, Lru/stalker/anomaly/GameActivity;->mLayout:Landroid/view/ViewGroup;

    new-instance v3, Lru/stalker/anomaly/BetaCredits;

    invoke-direct {v3, p0, p1, v2}, Lru/stalker/anomaly/BetaCredits;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p1, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 683
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->setupShop()V

    .line 684
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->setupLayoutChip()V

    .line 685
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->startCoop()V

    return-void

    :cond_14
    :goto_6
    move-object v7, p0

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 1865
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->showUiAfterShot()V

    .line 1866
    const-string v0, "onDestroy"

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 1867
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->coop:Lru/stalker/anomaly/CoopTunnel;

    if-eqz v0, :cond_2

    .line 1868
    invoke-static {p0}, Lru/stalker/anomaly/CoopKeepAlive;->stop(Landroid/content/Context;)V

    .line 1869
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->coop:Lru/stalker/anomaly/CoopTunnel;

    invoke-virtual {v0}, Lru/stalker/anomaly/CoopTunnel;->stop()V

    .line 1870
    iget-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->coopEnding:Z

    if-eqz v0, :cond_0

    const-string v0, "\u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0438\u0433\u0440\u043e\u043a \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b"

    goto :goto_0

    :cond_1
    const-string v0, "\u043e\u043a\u043d\u043e \u0438\u0433\u0440\u044b \u0437\u0430\u043a\u0440\u044b\u0442\u043e \u0441\u0438\u0441\u0442\u0435\u043c\u043e\u0439"

    :goto_0
    invoke-static {v0}, Lru/stalker/anomaly/CoopLog;->finish(Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x1

    .line 1872
    iput-boolean v0, p0, Lru/stalker/anomaly/GameActivity;->coopSocialStop:Z

    .line 1873
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v0, :cond_3

    .line 1874
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->coopSocial:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 1876
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->coopSocial:Ljava/lang/Thread;

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1879
    :catch_0
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->squadHud:Lru/stalker/anomaly/SquadHud;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->stop()V

    .line 1880
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->fallen:Lru/stalker/anomaly/FallenPlaque;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lru/stalker/anomaly/FallenPlaque;->stop()V

    .line 1881
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->talk:Lru/stalker/anomaly/TalkOverlay;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lru/stalker/anomaly/TalkOverlay;->stop()V

    .line 1882
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->inv:Lru/stalker/anomaly/InvOverlay;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->stop()V

    .line 1883
    :cond_7
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onDestroy()V

    .line 1886
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public onLowMemory()V
    .locals 1

    .line 1773
    const-string v0, "onLowMemory"

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onLowMemory()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 1787
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->showUiAfterShot()V

    const-string v0, "onPause"

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->paceLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-string v0, "pause"

    invoke-static {v0}, Lru/stalker/anomaly/Telemetry;->sampleAsync(Ljava/lang/String;)V

    invoke-static {}, Lru/stalker/anomaly/Presence;->stop()V

    invoke-static {}, Lru/stalker/anomaly/SocialApi;->stopPresence()V

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->legendLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->liveLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->liveHud:Lru/stalker/anomaly/LiveHud;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveHud;->stop()V

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->arenaHud:Lru/stalker/anomaly/ArenaHud;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/anomaly/ArenaHud;->stop()V

    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->warHud:Lru/stalker/anomaly/WarHud;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/anomaly/WarHud;->stop()V

    :cond_2
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 1489
    const-string v0, "onResume"

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 1490
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onResume()V

    .line 1491
    iget v0, p0, Lru/stalker/anomaly/GameActivity;->audioResumeCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lru/stalker/anomaly/GameActivity;->audioResumeCount:I

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->watchAudioRoute()V

    goto :goto_0

    .line 1492
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeAudioRouteChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1493
    :catchall_0
    :goto_0
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->preferMaxRefresh()V

    .line 1494
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->paceLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1495
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->fpsAuto(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->paceLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1496
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->shop:Lru/stalker/anomaly/ShopPage;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage;->onResume()V

    .line 1499
    :cond_2
    :try_start_1
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    const-string v0, ""

    .line 1500
    :goto_1
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "install_id"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v2

    :goto_2
    invoke-static {v1, v0}, Lru/stalker/anomaly/Presence;->start(Ljava/lang/String;Ljava/lang/String;)V

    .line 1502
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    move-object v0, v2

    :goto_3
    if-nez v0, :cond_5

    goto :goto_4

    .line 1503
    :cond_5
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_4
    invoke-static {p0, v2}, Lru/stalker/anomaly/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    if-eqz v0, :cond_6

    .line 1504
    new-instance v1, Ljava/io/File;

    const-string v2, "stats.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lru/stalker/anomaly/SocialApi;->statsFile:Ljava/io/File;

    .line 1505
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->perfFile:Ljava/io/File;

    .line 1506
    new-instance v1, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda42;

    invoke-direct {v1, v0}, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda42;-><init>(Ljava/io/File;)V

    const-string v0, "game"

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialApi;->startPresence(Ljava/lang/String;Lru/stalker/anomaly/SocialApi$LevelSource;)V

    .line 1507
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->legendLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1508
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->legendBanner:Lru/stalker/anomaly/LegendBanner;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->legendLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1509
    :cond_7
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->liveLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1510
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->liveHud:Lru/stalker/anomaly/LiveHud;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveHud;->start()V

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity;->liveLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1511
    :cond_8
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->arenaHud:Lru/stalker/anomaly/ArenaHud;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lru/stalker/anomaly/ArenaHud;->start()V

    :cond_9
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity;->warHud:Lru/stalker/anomaly/WarHud;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lru/stalker/anomaly/WarHud;->start()V

    :cond_a
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 697
    invoke-virtual {p0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "coop_role"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lru/stalker/anomaly/GameActivity;->mHasFocus:Z

    .line 698
    :cond_0
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 1788
    const-string v0, "onStop"

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onStop()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 2

    .line 1769
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onTrimMemory "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 1770
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "trim "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/Telemetry;->sampleAsync(Ljava/lang/String;)V

    .line 1771
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onTrimMemory(I)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    .line 1816
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "focus "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 1817
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 1818
    invoke-direct {p0}, Lru/stalker/anomaly/GameActivity;->hideBars()V

    :cond_0
    if-nez p1, :cond_1

    .line 1819
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lru/stalker/anomaly/TouchControls;->releaseAll()V

    :cond_1
    return-void
.end method

.method public setOrientationBis(IIZLjava/lang/String;)V
    .locals 0

    return-void
.end method
