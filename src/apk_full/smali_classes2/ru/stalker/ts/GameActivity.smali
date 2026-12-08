.class public Lru/stalker/ts/GameActivity;
.super Lorg/libsdl/app/SDLActivity;
.source "GameActivity.java"


# static fields
.field private static final COOP_AWAY_MS:J = 0x2bf20L

.field private static final COOP_HOST_CLOSED:Ljava/lang/String; = "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443 \u0438 \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f (\u0438\u043b\u0438 \u0435\u0451 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u0430) \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d. \u041a\u043e\u0433\u0434\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u043d\u043e\u0432\u0430 \u0431\u0443\u0434\u0435\u0442 \u0432 \u0417\u043e\u043d\u0435, \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb."

.field private static final GAME_TITLE:Ljava/lang/String; = "TRUE STALKER"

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

.field private arenaHud:Lru/stalker/ts/ArenaHud;

.field private audioResumeCount:I

.field private audioRouteSince:J

.field private controls:Lru/stalker/ts/TouchControls;

.field private coop:Lru/stalker/ts/CoopTunnel;

.field private coopChat:Lru/stalker/ts/CoopChat;

.field private volatile coopEnding:Z

.field private volatile coopHostAway:Z

.field private volatile coopNoRelaySince:J

.field private volatile coopNoRelayTold:Z

.field private volatile coopRelayOpen:Z

.field private volatile coopSocial:Ljava/lang/Thread;

.field private volatile coopSocialStop:Z

.field private volatile coopStoppedAt:J

.field private ctrlPanel:Lru/stalker/ts/ControlsPanel;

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

.field private fallen:Lru/stalker/ts/FallenPlaque;

.field private fetching:Z

.field private final hapticLoop:Ljava/lang/Runnable;

.field private haptics:Lru/stalker/ts/Haptics;

.field private helpCall:Lru/stalker/ts/HelpCall;

.field private inv:Lru/stalker/ts/InvOverlay;

.field private invShown:Z

.field private lastFetch:J

.field private lastFrame:Landroid/graphics/Bitmap;

.field private layoutChip:Landroid/widget/LinearLayout;

.field private final layoutLoop:Ljava/lang/Runnable;

.field private final layoutTick:Landroid/os/Handler;

.field private legendBanner:Lru/stalker/ts/LegendBanner;

.field private legendFile:Ljava/io/File;

.field private legendLine:Ljava/lang/String;

.field private final legendLoop:Ljava/lang/Runnable;

.field private legendN:I

.field private liveHud:Lru/stalker/ts/LiveHud;

.field private final liveIo:Ljava/util/concurrent/ExecutorService;

.field private final liveLoop:Ljava/lang/Runnable;

.field private liveN:I

.field private final medalIo:Ljava/util/concurrent/ExecutorService;

.field private final medalLoop:Ljava/lang/Runnable;

.field private medalToast:Lru/stalker/ts/MedalToast;

.field private paceHz:I

.field private final paceLoop:Ljava/lang/Runnable;

.field private final paceTick:Landroid/os/Handler;

.field private padLastMotion:Landroid/view/MotionEvent;

.field private final padWheelHold:Ljava/lang/Runnable;

.field private padWheelKey:I

.field private padWheelOpened:Z

.field private final panelHost:Lru/stalker/ts/ControlsPanel$Host;

.field private perfFile:Ljava/io/File;

.field private shop:Lru/stalker/ts/ShopPage;

.field private shopBalance:Landroid/widget/TextView;

.field private shopCache:Lru/stalker/ts/ShopPage;

.field private shopDir:Ljava/io/File;

.field private final shopIo:Ljava/util/concurrent/ExecutorService;

.field private final shopLoop:Ljava/lang/Runnable;

.field private shopPill:Landroid/view/View;

.field private shopPillAnim:Landroid/animation/ValueAnimator;

.field private shopPlate:Landroid/view/View;

.field private shopTeaser:Lru/stalker/ts/ShopMini$Teaser;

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

.field private squadHud:Lru/stalker/ts/SquadHud;

.field private final startShot:Ljava/lang/Runnable;

.field private talk:Lru/stalker/ts/TalkOverlay;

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

.field private vibro:Z

.field private vibroTick:I

.field private warHud:Lru/stalker/ts/WarHud;


# direct methods
.method public static synthetic $r8$lambda$LFB_aiwB-COcFLs-ogh3k1Nj0T0(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->showUiAfterShot()V

    return-void
.end method

.method public static synthetic $r8$lambda$U9VgevPou90BWun1t4Br5HOcc-I(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeControls()V

    return-void
.end method

.method public static synthetic $r8$lambda$VahFSIXtdVhhYu3d7ZndD4HcSoE(Lru/stalker/ts/GameActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->coopAwayLong()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$fGg6-ZWQRjghQtxd2LG1Znlh8FM(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->openControlsPanel()V

    return-void
.end method

.method public static synthetic $r8$lambda$oAOAOWl3-2dqt3fy4ubRm-7g5n4(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->captureFrame()V

    return-void
.end method

.method public static synthetic $r8$lambda$sYq7VShSJhulis-qhd35HA5sMx4(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->hideUiForShot()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetacking(Lru/stalker/ts/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/ts/GameActivity;->acking:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetaudioRouteSince(Lru/stalker/ts/GameActivity;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/ts/GameActivity;->audioRouteSince:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetcontrols(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/TouchControls;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetctrlPanel(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/ControlsPanel;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdelivered(Lru/stalker/ts/GameActivity;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->delivered:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfetching(Lru/stalker/ts/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/ts/GameActivity;->fetching:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethaptics(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/Haptics;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->haptics:Lru/stalker/ts/Haptics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetinv(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/InvOverlay;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->inv:Lru/stalker/ts/InvOverlay;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetinvShown(Lru/stalker/ts/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/ts/GameActivity;->invShown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlastFetch(Lru/stalker/ts/GameActivity;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/ts/GameActivity;->lastFetch:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlastFrame(Lru/stalker/ts/GameActivity;)Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->lastFrame:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlayoutChip(Lru/stalker/ts/GameActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlayoutTick(Lru/stalker/ts/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->layoutTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendBanner(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/LegendBanner;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->legendBanner:Lru/stalker/ts/LegendBanner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendFile(Lru/stalker/ts/GameActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->legendFile:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendLine(Lru/stalker/ts/GameActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->legendLine:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendN(Lru/stalker/ts/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/ts/GameActivity;->legendN:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetliveHud(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/LiveHud;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->liveHud:Lru/stalker/ts/LiveHud;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetliveIo(Lru/stalker/ts/GameActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->liveIo:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetliveN(Lru/stalker/ts/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/ts/GameActivity;->liveN:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmedalIo(Lru/stalker/ts/GameActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->medalIo:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmedalToast(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/MedalToast;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->medalToast:Lru/stalker/ts/MedalToast;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpaceHz(Lru/stalker/ts/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/ts/GameActivity;->paceHz:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpaceTick(Lru/stalker/ts/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetperfFile(Lru/stalker/ts/GameActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->perfFile:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopDir(Lru/stalker/ts/GameActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->shopDir:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopTick(Lru/stalker/ts/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->shopTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopView(Lru/stalker/ts/GameActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshotCatcher(Lru/stalker/ts/GameActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->shotCatcher:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshotHidden(Lru/stalker/ts/GameActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->shotHidden:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstartShot(Lru/stalker/ts/GameActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->startShot:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettalk(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/TalkOverlay;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->talk:Lru/stalker/ts/TalkOverlay;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettalkShown(Lru/stalker/ts/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/ts/GameActivity;->talkShown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettoAck(Lru/stalker/ts/GameActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/ts/GameActivity;->toAck:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvibroTick(Lru/stalker/ts/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/ts/GameActivity;->vibroTick:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputlegendLine(Lru/stalker/ts/GameActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/ts/GameActivity;->legendLine:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlegendN(Lru/stalker/ts/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/ts/GameActivity;->legendN:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputliveN(Lru/stalker/ts/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/ts/GameActivity;->liveN:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpaceHz(Lru/stalker/ts/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/ts/GameActivity;->paceHz:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtalkHiddenControls(Lru/stalker/ts/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/ts/GameActivity;->talkHiddenControls:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputvibroTick(Lru/stalker/ts/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/ts/GameActivity;->vibroTick:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mack(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->ack()V

    return-void
.end method

.method static bridge synthetic -$$Nest$malignChip(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->alignChip()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseControlsPanel(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->closeControlsPanel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseShop(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->closeShop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfetchOrders(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->fetchOrders()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlegendReport(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->legendReport()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmakeControls(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeControls()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmodeFor(Lru/stalker/ts/GameActivity;I)Landroid/view/Display$Mode;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/ts/GameActivity;->modeFor(I)Landroid/view/Display$Mode;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mopenControlsPanel(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->openControlsPanel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenSquadLive(Lru/stalker/ts/GameActivity;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/ts/GameActivity;->openSquadLive(Lorg/json/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadVibro(Lru/stalker/ts/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->readVibro()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPill(Lru/stalker/ts/GameActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/ts/GameActivity;->setPill(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mthermalHot(Lru/stalker/ts/GameActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->thermalHot()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mvibroOn(Lru/stalker/ts/GameActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->vibroOn()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smlevelFromPerf(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/ts/GameActivity;->levelFromPerf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 122
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lru/stalker/ts/GameActivity;->coopPortraits:Ljava/util/Map;

    .line 737
    const-string v0, ""

    sput-object v0, Lru/stalker/ts/GameActivity;->coopState:Ljava/lang/String;

    .line 1505
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lru/stalker/ts/GameActivity;->t0:J

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Lorg/libsdl/app/SDLActivity;-><init>()V

    .line 184
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->layoutTick:Landroid/os/Handler;

    .line 271
    new-instance v0, Lru/stalker/ts/GameActivity$2;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$2;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->layoutLoop:Ljava/lang/Runnable;

    .line 337
    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->startShot:Ljava/lang/Runnable;

    .line 338
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->shotHidden:Ljava/util/List;

    .line 341
    new-instance v0, Lru/stalker/ts/GameActivity$3;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$3;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->shotKeep:Ljava/lang/Runnable;

    .line 408
    new-instance v0, Lru/stalker/ts/GameActivity$5;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$5;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->panelHost:Lru/stalker/ts/ControlsPanel$Host;

    const/4 v0, -0x1

    .line 446
    iput v0, p0, Lru/stalker/ts/GameActivity;->talkHiddenControls:I

    .line 1170
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->delivered:Ljava/util/Set;

    .line 1171
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->toAck:Ljava/util/List;

    .line 1172
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    .line 1173
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->shopTick:Landroid/os/Handler;

    const-wide/32 v0, -0x186a0

    .line 1174
    iput-wide v0, p0, Lru/stalker/ts/GameActivity;->lastFetch:J

    .line 1230
    new-instance v0, Lru/stalker/ts/GameActivity$10;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$10;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->shopLoop:Ljava/lang/Runnable;

    .line 1617
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    .line 1618
    new-instance v0, Lru/stalker/ts/GameActivity$13;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$13;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->paceLoop:Ljava/lang/Runnable;

    .line 1695
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->legendLine:Ljava/lang/String;

    .line 1795
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->liveIo:Ljava/util/concurrent/ExecutorService;

    .line 1832
    new-instance v0, Lru/stalker/ts/GameActivity$18;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$18;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->liveLoop:Ljava/lang/Runnable;

    .line 1858
    new-instance v0, Lru/stalker/ts/GameActivity$19;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$19;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->legendLoop:Ljava/lang/Runnable;

    .line 1980
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->medalIo:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x1

    .line 1984
    iput-boolean v0, p0, Lru/stalker/ts/GameActivity;->vibro:Z

    .line 1992
    new-instance v0, Lru/stalker/ts/GameActivity$20;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$20;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->hapticLoop:Ljava/lang/Runnable;

    .line 2003
    new-instance v0, Lru/stalker/ts/GameActivity$21;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$21;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->medalLoop:Ljava/lang/Runnable;

    .line 2132
    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->padWheelHold:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$100()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$200()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$300()Lorg/libsdl/app/SDLSurface;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    return-object v0
.end method

.method static synthetic access$400()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$500()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$600()Lorg/libsdl/app/SDLSurface;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    return-object v0
.end method

.method private ack()V
    .locals 4

    const/4 v0, 0x1

    .line 1430
    iput-boolean v0, p0, Lru/stalker/ts/GameActivity;->acking:Z

    .line 1431
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->toAck:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1432
    invoke-static {p0}, Lru/stalker/ts/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 1433
    iget-object v2, p0, Lru/stalker/ts/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0, v1, v0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda20;-><init>(Lru/stalker/ts/GameActivity;Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private alignChip()V
    .locals 10

    .line 293
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 295
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopPlate:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopPlate:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_3

    .line 297
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopPlate:Landroid/view/View;

    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 298
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopPlate:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopPlate:Landroid/view/View;

    :goto_0
    const/4 v1, 0x2

    .line 299
    new-array v3, v1, [I

    new-array v4, v1, [I

    new-array v1, v1, [I

    .line 300
    iget-object v5, p0, Lru/stalker/ts/GameActivity;->shopPlate:Landroid/view/View;

    invoke-virtual {v5, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 301
    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 302
    iget-object v5, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 303
    aget v5, v1, v2

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getTranslationX()F

    move-result v6

    sub-float/2addr v5, v6

    const/4 v6, 0x1

    aget v1, v1, v6

    int-to-float v1, v1

    iget-object v7, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getTranslationY()F

    move-result v7

    sub-float/2addr v1, v7

    .line 304
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x41400000    # 12.0f

    mul-float/2addr v7, v8

    .line 305
    aget v8, v3, v2

    int-to-float v8, v8

    sub-float/2addr v8, v7

    iget-object v9, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v8, v9

    sub-float/2addr v8, v5

    .line 307
    aget v3, v3, v2

    int-to-float v3, v3

    sub-float/2addr v3, v7

    iget-object v9, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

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

    .line 308
    :cond_2
    aget v2, v4, v6

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    add-float/2addr v2, v0

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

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

    .line 310
    :goto_1
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTranslationX()F

    move-result v0

    sub-float/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_4

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTranslationY()F

    move-result v0

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    .line 311
    :cond_4
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 312
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    :cond_5
    :goto_2
    return-void
.end method

.method private captureFrame()V
    .locals 4

    .line 188
    sget-object v0, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    if-eqz v0, :cond_1

    sget-object v0, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v0}, Lorg/libsdl/app/SDLSurface;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    sget-object v0, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v0}, Lorg/libsdl/app/SDLSurface;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 190
    :cond_0
    :try_start_0
    sget-object v0, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v0}, Lorg/libsdl/app/SDLSurface;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sget-object v2, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    .line 191
    invoke-virtual {v2}, Lorg/libsdl/app/SDLSurface;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 190
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 192
    sget-object v1, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0, v0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda42;-><init>(Lru/stalker/ts/GameActivity;Landroid/graphics/Bitmap;)V

    iget-object v3, p0, Lru/stalker/ts/GameActivity;->layoutTick:Landroid/os/Handler;

    invoke-static {v1, v0, v2, v3}, Landroid/view/PixelCopy;->request(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method private closeControlsPanel()V
    .locals 4

    .line 402
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 404
    iput-object v1, p0, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    .line 405
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x8c

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, v0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda13;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private closeShop()V
    .locals 4

    .line 1493
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 1495
    :cond_0
    iget-object v1, p0, Lru/stalker/ts/GameActivity;->shop:Lru/stalker/ts/ShopPage;

    invoke-virtual {v1}, Lru/stalker/ts/ShopPage;->onHide()V

    const/4 v1, 0x0

    .line 1496
    iput-object v1, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    .line 1497
    iput-object v1, p0, Lru/stalker/ts/GameActivity;->shop:Lru/stalker/ts/ShopPage;

    .line 1498
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const-wide/32 v0, -0x186a0

    .line 1499
    iput-wide v0, p0, Lru/stalker/ts/GameActivity;->lastFetch:J

    return-void
.end method

.method private coopAwayLong()Z
    .locals 4

    .line 754
    iget-wide v0, p0, Lru/stalker/ts/GameActivity;->coopStoppedAt:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 755
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x2bf20

    cmp-long v0, v2, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private coopEnded(Ljava/lang/String;)V
    .locals 1

    .line 1148
    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0, p1}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda27;-><init>(Lru/stalker/ts/GameActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/ts/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static coopFollowing()Z
    .locals 2

    const/4 v0, 0x0

    .line 1140
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeMenuState()I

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

.method private coopHostAwaySeen(Z)V
    .locals 1

    .line 781
    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->coopHostAway:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 782
    :cond_0
    iput-boolean p1, p0, Lru/stalker/ts/GameActivity;->coopHostAway:Z

    if-eqz p1, :cond_1

    .line 783
    const-string p1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443 \u2014 \u043c\u0438\u0440 \u043e\u0442\u0440\u044f\u0434\u0430 \u043d\u0430 \u043f\u0430\u0443\u0437\u0435. \u0416\u0434\u0451\u043c, \u043a\u043e\u0433\u0434\u0430 \u043e\u043d \u0432\u0435\u0440\u043d\u0451\u0442\u0441\u044f."

    goto :goto_0

    :cond_1
    const-string p1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f \u2014 \u0438\u0433\u0440\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f."

    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/ts/GameActivity;->coopNotice(Ljava/lang/String;)V

    return-void
.end method

.method private coopHostBack()V
    .locals 5

    .line 768
    iget-wide v0, p0, Lru/stalker/ts/GameActivity;->coopStoppedAt:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_0

    .line 770
    :cond_0
    iput-wide v2, p0, Lru/stalker/ts/GameActivity;->coopStoppedAt:J

    .line 771
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr v2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f \u0432 \u0438\u0433\u0440\u0443 \u0447\u0435\u0440\u0435\u0437 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/CoopLog;->ev(Ljava/lang/String;)V

    .line 772
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    .line 773
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_1
    :goto_0
    return-void
.end method

.method private static coopHostQuit()Z
    .locals 2

    const/4 v0, 0x0

    .line 1132
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeMenuState()I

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

.method private coopHostStopped()V
    .locals 2

    .line 760
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coop:Lru/stalker/ts/CoopTunnel;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "coop_role"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "host"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 761
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/ts/GameActivity;->coopStoppedAt:J

    .line 762
    const-string v0, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443"

    invoke-static {v0}, Lru/stalker/ts/CoopLog;->ev(Ljava/lang/String;)V

    .line 763
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_1
    :goto_0
    return-void
.end method

.method private coopNotice(Ljava/lang/String;)V
    .locals 2

    .line 788
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0432 \u0438\u0433\u0440\u0435: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/CoopLog;->ev(Ljava/lang/String;)V

    .line 789
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coopChat:Lru/stalker/ts/CoopChat;

    if-eqz v0, :cond_0

    .line 790
    invoke-virtual {v0, p1}, Lru/stalker/ts/CoopChat;->system(Ljava/lang/String;)V

    return-void

    .line 791
    :cond_0
    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0, p1}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda30;-><init>(Lru/stalker/ts/GameActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/ts/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static coopStatus()Ljava/lang/String;
    .locals 1

    .line 115
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeCoopStatus()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 117
    :catchall_0
    const-string v0, ""

    return-object v0
.end method

.method private ensureShop()Lru/stalker/ts/ShopPage;
    .locals 2

    .line 1453
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopCache:Lru/stalker/ts/ShopPage;

    if-nez v0, :cond_0

    new-instance v0, Lru/stalker/ts/ShopPage;

    new-instance v1, Lru/stalker/ts/GameActivity$12;

    invoke-direct {v1, p0}, Lru/stalker/ts/GameActivity$12;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/ts/ShopPage;-><init>(Landroid/content/Context;Lru/stalker/ts/ShopPage$Host;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->shopCache:Lru/stalker/ts/ShopPage;

    .line 1475
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopCache:Lru/stalker/ts/ShopPage;

    return-object v0
.end method

.method private fetchOrders()V
    .locals 3

    const/4 v0, 0x1

    .line 1395
    iput-boolean v0, p0, Lru/stalker/ts/GameActivity;->fetching:Z

    .line 1396
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/ts/GameActivity;->lastFetch:J

    .line 1397
    invoke-static {p0}, Lru/stalker/ts/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1398
    iget-object v1, p0, Lru/stalker/ts/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0, v0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda26;-><init>(Lru/stalker/ts/GameActivity;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private fpsCounterOn()Z
    .locals 4

    const/4 v0, 0x0

    .line 503
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "fsltx"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    .line 505
    :cond_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v3, "appdata/user.ltx"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lru/stalker/ts/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "rs_fps"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 506
    const-string v2, "on"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    :catch_0
    :cond_2
    return v0
.end method

.method private hideBars()V
    .locals 2

    .line 2020
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 2021
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 2022
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2024
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 2025
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void

    .line 2029
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 2030
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 2031
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 2032
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 2034
    :cond_2
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 2035
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 2036
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private hideUiForShot()V
    .locals 7

    .line 356
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shotCatcher:Landroid/view/View;

    if-nez v0, :cond_2

    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 357
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->releaseAll()V

    .line 358
    :cond_1
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v6, v0, Landroid/util/DisplayMetrics;->density:F

    .line 359
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 360
    new-instance v1, Lru/stalker/ts/GameActivity$4;

    move-object v3, p0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/ts/GameActivity$4;-><init>(Lru/stalker/ts/GameActivity;Landroid/content/Context;JF)V

    .line 378
    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 383
    iput-object v1, v2, Lru/stalker/ts/GameActivity;->shotCatcher:Landroid/view/View;

    .line 384
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 385
    invoke-static {v0}, Lru/stalker/ts/GameActivity;->nativeSetShotHudHidden(Z)V

    .line 386
    iget-object v0, v2, Lru/stalker/ts/GameActivity;->shotKeep:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_2
    :goto_0
    move-object v2, p0

    return-void
.end method

.method private static installJavaCrashHandler(Ljava/lang/String;)V
    .locals 2

    .line 1954
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 1955
    new-instance v1, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0, v0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda34;-><init>(Ljava/lang/String;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method private static intExtra(Landroid/content/Intent;Ljava/lang/String;)I
    .locals 1

    const/4 v0, -0x1

    .line 1727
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

    .line 540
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

    .line 541
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_2

    .line 542
    sget-object v0, Landroid/os/Build;->SOC_MANUFACTURER:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 543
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

    .line 545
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

    .line 2122
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x89

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const/16 v1, 0x8a

    if-eq v0, v1, :cond_0

    return v2

    .line 2124
    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 2125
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

    .line 405
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$closeShop$28(Landroid/view/View;)V
    .locals 1

    .line 1498
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$installJavaCrashHandler$34(Ljava/lang/String;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 4

    const-string v0, "*** Java exception in thread \""

    .line 1956
    :try_start_0
    new-instance v1, Ljava/io/PrintWriter;

    new-instance v2, Ljava/io/FileWriter;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    invoke-direct {v1, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1957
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

    .line 1958
    invoke-virtual {p3, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1959
    :try_start_2
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 1956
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

    .line 1960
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

    invoke-static {p0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 1961
    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$makeShopButton$23(Landroid/view/View;FLandroid/widget/FrameLayout;Landroid/animation/ValueAnimator;)V
    .locals 5

    .line 1372
    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    const/high16 v0, 0x3e800000    # 0.25f

    div-float v0, p3, v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1373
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

    .line 1375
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

    .line 1376
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    const p1, 0x3ca3d70a    # 0.02f

    mul-float/2addr p0, p1

    add-float/2addr p0, v1

    .line 1377
    invoke-virtual {p2, p0}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 1378
    invoke-virtual {p2, p0}, Landroid/widget/FrameLayout;->setScaleY(F)V

    return-void
.end method

.method static synthetic lambda$onResume$30(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 1682
    invoke-static {p0}, Lru/stalker/ts/GameActivity;->levelFromPerf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$startCoop$15()Z
    .locals 2

    const/4 v0, 0x0

    .line 986
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeMenuState()I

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

.method static synthetic lambda$startCoop$16(Ljava/lang/String;Lru/stalker/ts/CoopTunnel;)Ljava/lang/String;
    .locals 6

    .line 997
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeMenuState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, -0x1

    .line 1001
    :goto_0
    sget-object v1, Lru/stalker/ts/GameActivity;->coopState:Ljava/lang/String;

    sget v2, Lru/stalker/ts/GameActivity;->coopGuests:I

    .line 1002
    invoke-virtual {p1}, Lru/stalker/ts/CoopTunnel;->stats()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lru/stalker/ts/GameActivity;->coopStatus()Ljava/lang/String;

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
    .locals 2

    .line 1915
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->medalLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1916
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->medalLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static levelFromPerf(Ljava/io/File;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 1923
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 1924
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1925
    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x2bc

    .line 1926
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int p0, v4

    .line 1927
    new-array v4, p0, [B

    int-to-long v5, p0

    sub-long/2addr v2, v5

    .line 1928
    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1929
    invoke-virtual {v1, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 1930
    new-instance p0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {p0, v4, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1931
    array-length v2, p0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_0
    if-ltz v2, :cond_7

    .line 1932
    aget-object v4, p0, v2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1933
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

    .line 1935
    :cond_1
    aget-object v4, v4, v3

    .line 1936
    const-string v5, "fps"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1937
    aget-object p0, p0, v2

    const-string v2, "\\|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1938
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

    .line 1940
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

    .line 1942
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

    .line 1924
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

    .line 1732
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "coop_mode"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "args"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    .line 1734
    const-string v4, "(dm|tdm):[a-z_]+"

    invoke-virtual {v0, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x3a

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    add-int/2addr v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/ts/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1735
    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    .line 1737
    const-string v0, "server\\(([a-z_]+)/(dm|tdm)/"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1738
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/ts/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    return-void

    .line 1741
    :cond_2
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    .line 1742
    invoke-static {v2}, Lru/stalker/ts/WarHud;->modeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1743
    const-string v4, "arena_c2"

    const-string v5, "arena_e2"

    const-string v6, "arena_c1"

    const-string v7, "arena_e1"

    const-string v8, "arena_t2"

    const-string v9, "arena_t1"

    const/4 v10, -0x1

    if-eqz v2, :cond_3

    .line 1745
    new-instance v0, Lru/stalker/ts/WarHud;

    invoke-virtual {v3, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1746
    invoke-static {v3, v7}, Lru/stalker/ts/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v7

    invoke-static {v3, v6}, Lru/stalker/ts/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v6

    move v11, v7

    invoke-static {v3, v5}, Lru/stalker/ts/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v7

    move-object v5, v8

    invoke-static {v3, v4}, Lru/stalker/ts/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v8

    move-object v3, v9

    new-instance v9, Lru/stalker/ts/GameActivity$15;

    invoke-direct {v9, p0}, Lru/stalker/ts/GameActivity$15;-><init>(Lru/stalker/ts/GameActivity;)V

    move-object v1, p0

    move-object v4, v5

    move v5, v11

    invoke-direct/range {v0 .. v9}, Lru/stalker/ts/WarHud;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILru/stalker/ts/WarHud$Engine;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->warHud:Lru/stalker/ts/WarHud;

    .line 1766
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/ts/GameActivity;->warHud:Lru/stalker/ts/WarHud;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1767
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->warHud:Lru/stalker/ts/WarHud;

    invoke-virtual {v0}, Lru/stalker/ts/WarHud;->start()V

    return-void

    :cond_3
    move-object v2, v0

    .line 1770
    new-instance v0, Lru/stalker/ts/ArenaHud;

    invoke-virtual {v3, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1771
    invoke-static {v3, v7}, Lru/stalker/ts/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v7

    invoke-static {v3, v6}, Lru/stalker/ts/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v6

    invoke-static {v3, v5}, Lru/stalker/ts/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v5

    invoke-static {v3, v4}, Lru/stalker/ts/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v3

    move-object v4, v8

    move v8, v3

    move-object v3, v9

    new-instance v9, Lru/stalker/ts/GameActivity$16;

    invoke-direct {v9, p0}, Lru/stalker/ts/GameActivity$16;-><init>(Lru/stalker/ts/GameActivity;)V

    move v1, v7

    move v7, v5

    move v5, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v9}, Lru/stalker/ts/ArenaHud;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILru/stalker/ts/ArenaHud$Engine;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->arenaHud:Lru/stalker/ts/ArenaHud;

    .line 1788
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/ts/GameActivity;->arenaHud:Lru/stalker/ts/ArenaHud;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1789
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->arenaHud:Lru/stalker/ts/ArenaHud;

    invoke-virtual {v0}, Lru/stalker/ts/ArenaHud;->start()V

    return-void
.end method

.method private makeControls()V
    .locals 8

    .line 155
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->getVisibility()I

    move-result v0

    .line 157
    iget-object v1, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {v1}, Lru/stalker/ts/TouchControls;->releaseAll()V

    .line 158
    sget-object v1, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 160
    :goto_0
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 161
    new-instance v2, Lru/stalker/ts/TouchControls;

    const-string v3, "look_sens"

    const/high16 v4, 0x3f800000    # 1.0f

    .line 162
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

    invoke-direct/range {v2 .. v7}, Lru/stalker/ts/TouchControls;-><init>(Landroid/content/Context;FFFZ)V

    iput-object v2, v3, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    .line 163
    new-instance v1, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-virtual {v2, v1}, Lru/stalker/ts/TouchControls;->setOnSchemeChange(Ljava/lang/Runnable;)V

    .line 164
    iget-object v1, v3, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda11;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/ts/TouchControls;->setOnMenuTap(Ljava/lang/Runnable;)V

    .line 165
    iget-object v1, v3, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/ts/TouchControls;->setOnOpenPanel(Ljava/lang/Runnable;)V

    .line 166
    iget-object v1, v3, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {v1, v0}, Lru/stalker/ts/TouchControls;->setVisibility(I)V

    .line 167
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, v3, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->squadHud:Lru/stalker/ts/SquadHud;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/ts/SquadHud;->bringToFront()V

    .line 169
    :cond_1
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->fallen:Lru/stalker/ts/FallenPlaque;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/ts/FallenPlaque;->bringToFront()V

    .line 170
    :cond_2
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->helpCall:Lru/stalker/ts/HelpCall;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lru/stalker/ts/HelpCall;->bringToFront()V

    .line 171
    :cond_3
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->inv:Lru/stalker/ts/InvOverlay;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lru/stalker/ts/InvOverlay;->bringToFront()V

    .line 172
    :cond_4
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->talk:Lru/stalker/ts/TalkOverlay;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lru/stalker/ts/TalkOverlay;->bringToFront()V

    .line 173
    :cond_5
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 174
    :cond_6
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->shopTeaser:Lru/stalker/ts/ShopMini$Teaser;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lru/stalker/ts/ShopMini$Teaser;->bringToFront()V

    .line 175
    :cond_7
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 176
    :cond_8
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lru/stalker/ts/ControlsPanel;->bringToFront()V

    :cond_9
    return-void
.end method

.method private makeFallen()V
    .locals 4

    .line 1705
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1707
    :cond_0
    new-instance v1, Lru/stalker/ts/FallenPlaque;

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda16;-><init>(Lru/stalker/ts/GameActivity;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, p0, v2, v3}, Lru/stalker/ts/FallenPlaque;-><init>(Landroid/content/Context;Lru/stalker/ts/FallenPlaque$Gate;Ljava/io/File;)V

    iput-object v1, p0, Lru/stalker/ts/GameActivity;->fallen:Lru/stalker/ts/FallenPlaque;

    .line 1716
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->fallen:Lru/stalker/ts/FallenPlaque;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1717
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->fallen:Lru/stalker/ts/FallenPlaque;

    invoke-virtual {v0}, Lru/stalker/ts/FallenPlaque;->start()V

    return-void
.end method

.method private makeHelp()V
    .locals 4

    .line 801
    invoke-static {p0}, Lru/stalker/ts/HelpCall;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 802
    :cond_0
    new-instance v0, Lru/stalker/ts/HelpCall;

    new-instance v1, Lru/stalker/ts/GameActivity$9;

    invoke-direct {v1, p0}, Lru/stalker/ts/GameActivity$9;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/ts/HelpCall;-><init>(Landroid/content/Context;Lru/stalker/ts/HelpCall$Host;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->helpCall:Lru/stalker/ts/HelpCall;

    .line 851
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->helpCall:Lru/stalker/ts/HelpCall;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 852
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->helpCall:Lru/stalker/ts/HelpCall;

    invoke-virtual {v0}, Lru/stalker/ts/HelpCall;->start()V

    return-void
.end method

.method private makeLegend()V
    .locals 4

    .line 1850
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    .line 1851
    const-string v2, "(dm|tdm|ah|cta):.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1852
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "legend.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lru/stalker/ts/GameActivity;->legendFile:Ljava/io/File;

    .line 1853
    new-instance v0, Lru/stalker/ts/LegendBanner;

    invoke-direct {v0, p0}, Lru/stalker/ts/LegendBanner;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->legendBanner:Lru/stalker/ts/LegendBanner;

    .line 1854
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->legendBanner:Lru/stalker/ts/LegendBanner;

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

    .line 1801
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    .line 1803
    const-string v2, "(dm|tdm|ah|cta):.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1804
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1805
    new-instance v0, Lru/stalker/ts/LiveHud;

    new-instance v2, Lru/stalker/ts/GameActivity$17;

    invoke-direct {v2, p0}, Lru/stalker/ts/GameActivity$17;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-direct {v0, p0, v2}, Lru/stalker/ts/LiveHud;-><init>(Landroid/content/Context;Lru/stalker/ts/LiveHud$Engine;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->liveHud:Lru/stalker/ts/LiveHud;

    .line 1825
    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda31;

    invoke-direct {v2}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda31;-><init>()V

    invoke-virtual {v0, v2}, Lru/stalker/ts/LiveHud;->onEvent(Ljava/lang/Runnable;)V

    .line 1826
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->liveHud:Lru/stalker/ts/LiveHud;

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda32;

    invoke-direct {v2, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda32;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v2, v0, Lru/stalker/ts/LiveHud;->big:Ljava/util/function/Supplier;

    .line 1827
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/ts/GameActivity;->liveHud:Lru/stalker/ts/LiveHud;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1828
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->liveIo:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0, v1}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda33;-><init>(Lru/stalker/ts/GameActivity;Ljava/io/File;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private makeShopButton()Landroid/view/View;
    .locals 13

    .line 1300
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1301
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1302
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1303
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 1305
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1306
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1307
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->shopPillLeft()Z

    move-result v5

    if-eqz v5, :cond_0

    const v5, 0x800003

    goto :goto_0

    :cond_0
    const v5, 0x800005

    :goto_0
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1308
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1309
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 1311
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    .line 1312
    sget-object v6, Lru/stalker/ts/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1313
    iget-object v5, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1314
    iget-object v5, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    const v6, -0xd34a8

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1315
    iget-object v5, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    const v6, 0x3d23d70a    # 0.04f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1316
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v0

    .line 1317
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v7, -0xfedeef7

    .line 1318
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1319
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v8, -0x331f4fd0

    invoke-virtual {v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1320
    iget-object v7, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1321
    iget-object v5, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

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

    .line 1322
    iget-object v5, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v6, -0x3f800000    # -4.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setRotation(F)V

    .line 1323
    iget-object v5, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1324
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1326
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->shopPillLeft()Z

    move-result v7

    const/high16 v8, 0x41900000    # 18.0f

    if-eqz v7, :cond_1

    mul-float v7, v0, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_1

    :cond_1
    mul-float v7, v0, v8

    .line 1327
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :goto_1
    const/high16 v7, -0x3ef00000    # -9.0f

    mul-float/2addr v7, v0

    .line 1328
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1329
    iget-object v7, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v10, 0x40c00000    # 6.0f

    mul-float/2addr v10, v0

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setElevation(F)V

    .line 1330
    iget-object v7, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {v3, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1333
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1334
    iput-object v5, p0, Lru/stalker/ts/GameActivity;->shopPlate:Landroid/view/View;

    .line 1335
    const-string v7, ""

    const/high16 v10, 0x42580000    # 54.0f

    invoke-static {p0, v7, v4, v10}, Lru/stalker/ts/LauncherActivity;->makeSlat(Landroid/content/Context;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v7

    .line 1336
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 1337
    new-instance v10, Lru/stalker/ts/ShopPage$TokenDrawable;

    invoke-direct {v10}, Lru/stalker/ts/ShopPage$TokenDrawable;-><init>()V

    const/high16 v11, 0x41c00000    # 24.0f

    mul-float/2addr v11, v0

    .line 1338
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 1339
    invoke-virtual {v10, v2, v2, v11, v11}, Lru/stalker/ts/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 1340
    new-instance v11, Landroid/text/SpannableStringBuilder;

    const-string v12, "\u25cf  \u041c\u0410\u0413\u0410\u0417\u0418\u041d"

    invoke-direct {v11, v12}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1341
    new-instance v12, Lru/stalker/ts/ShopPage$CenteredImageSpan;

    invoke-direct {v12, v10}, Lru/stalker/ts/ShopPage$CenteredImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x21

    invoke-virtual {v11, v12, v2, v4, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1342
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 1344
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v2, 0x41d00000    # 26.0f

    mul-float/2addr v2, v0

    .line 1345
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

    invoke-virtual {v7, v10, v11, v2, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1346
    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1347
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1348
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1349
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v11, -0x77000001

    const v12, 0xffffff

    filled-new-array {v12, v11, v12}, [I

    move-result-object v11

    invoke-direct {v7, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1351
    invoke-virtual {v2, v8}, Landroid/view/View;->setRotation(F)V

    const/high16 v7, -0x3d4c0000    # -90.0f

    mul-float/2addr v7, v0

    .line 1352
    invoke-virtual {v2, v7}, Landroid/view/View;->setTranslationX(F)V

    .line 1353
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

    .line 1355
    new-instance v7, Lru/stalker/ts/GameActivity$11;

    invoke-direct {v7, p0, v9, v0}, Lru/stalker/ts/GameActivity$11;-><init>(Lru/stalker/ts/GameActivity;FF)V

    invoke-virtual {v5, v7}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 1360
    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v4, v0

    .line 1361
    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 1362
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1363
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x11

    invoke-direct {v4, v6, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x2

    .line 1367
    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lru/stalker/ts/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v6, 0xfa0

    .line 1368
    invoke-virtual {v3, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1369
    iget-object v3, p0, Lru/stalker/ts/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 1370
    iget-object v3, p0, Lru/stalker/ts/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1371
    iget-object v3, p0, Lru/stalker/ts/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda29;

    invoke-direct {v4, v2, v0, v5}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda29;-><init>(Landroid/view/View;FLandroid/widget/FrameLayout;)V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object v1

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private makeTalk()V
    .locals 5

    .line 475
    new-instance v0, Lru/stalker/ts/InvOverlay;

    new-instance v1, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda22;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/ts/InvOverlay;-><init>(Landroid/content/Context;Lru/stalker/ts/InvOverlay$Listener;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->inv:Lru/stalker/ts/InvOverlay;

    .line 476
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->inv:Lru/stalker/ts/InvOverlay;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->inv:Lru/stalker/ts/InvOverlay;

    invoke-virtual {v0}, Lru/stalker/ts/InvOverlay;->start()V

    .line 478
    new-instance v0, Lru/stalker/ts/TalkOverlay;

    new-instance v1, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda23;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/ts/TalkOverlay;-><init>(Landroid/content/Context;Lru/stalker/ts/TalkOverlay$Listener;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->talk:Lru/stalker/ts/TalkOverlay;

    .line 479
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->talk:Lru/stalker/ts/TalkOverlay;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->talk:Lru/stalker/ts/TalkOverlay;

    invoke-virtual {v0}, Lru/stalker/ts/TalkOverlay;->start()V

    .line 482
    new-instance v0, Lru/stalker/ts/Haptics;

    invoke-direct {v0, p0}, Lru/stalker/ts/Haptics;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->haptics:Lru/stalker/ts/Haptics;

    .line 483
    new-instance v0, Lru/stalker/ts/MedalToast;

    invoke-direct {v0, p0}, Lru/stalker/ts/MedalToast;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->medalToast:Lru/stalker/ts/MedalToast;

    .line 484
    new-instance v1, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda24;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-virtual {v0, v1}, Lru/stalker/ts/MedalToast;->setOnShow(Ljava/lang/Runnable;)V

    .line 485
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->medalToast:Lru/stalker/ts/MedalToast;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 486
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "talk_demo"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 487
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, v0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda25;-><init>(Lru/stalker/ts/GameActivity;Ljava/lang/String;)V

    const-wide/16 v3, 0x2328

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static mercCommand(I)V
    .locals 0

    .line 137
    :try_start_0
    invoke-static {p0}, Lru/stalker/ts/GameActivity;->nativeMercCommand(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static mercSquad()I
    .locals 1

    .line 144
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeMercSquad()I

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

    .line 126
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeMercStatus()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 128
    :catchall_0
    const-string v0, ""

    return-object v0
.end method

.method private modeFor(I)Landroid/view/Display$Mode;
    .locals 7

    .line 1584
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1585
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    .line 1586
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 1587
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

    .line 1588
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

.method private mpCredited(Lorg/json/JSONObject;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 1103
    :cond_0
    const-string v0, "points"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "xp"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "place"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "players"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    .line 1104
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0411\u043e\u0439 \u0437\u0430\u0441\u0447\u0438\u0442\u0430\u043d"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-lez v2, :cond_1

    const/4 v5, 0x1

    if-le v3, v5, :cond_1

    .line 1105
    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043c\u0435\u0441\u0442\u043e \u0438\u0437 "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1106
    :cond_1
    const-string v2, "won"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, " \u00b7 \u041f\u041e\u0411\u0415\u0414\u0410"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1107
    :cond_2
    const-string v2, " \u00b7 +"

    if-lez v0, :cond_3

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043e\u0447\u043a. \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0430"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    if-lez v1, :cond_4

    .line 1108
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043e\u043f\u044b\u0442\u0430"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1109
    :cond_4
    const-string v0, "first_win"

    const-string v1, "bonus"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "\n\u041f\u0435\u0440\u0432\u0430\u044f \u043f\u043e\u0431\u0435\u0434\u0430 \u0434\u043d\u044f: +100 \u043e\u043f\u044b\u0442\u0430!"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1110
    :cond_5
    const-string v0, "first_match"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "\n\u041f\u0435\u0440\u0432\u044b\u0439 \u0431\u043e\u0439 \u0434\u043d\u044f: +50 \u043e\u043f\u044b\u0442\u0430"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1111
    :cond_6
    :goto_0
    const-string v0, "rankUp"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "\n\u041d\u043e\u0432\u043e\u0435 \u0431\u043e\u0435\u0432\u043e\u0435 \u0437\u0432\u0430\u043d\u0438\u0435: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "rankTitle"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "!"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1112
    :cond_7
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1113
    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0, p1}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/ts/GameActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/ts/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static native nativeArenaPoll()Ljava/lang/String;
.end method

.method static native nativeAudioRouteChanged()V
.end method

.method private static native nativeBindTs([Ljava/lang/String;[Ljava/lang/String;)I
.end method

.method static native nativeCoopChat(I)[B
.end method

.method static native nativeCoopChatSend(Ljava/lang/String;)V
.end method

.method static native nativeCoopHostLive([B)V
.end method

.method static native nativeCoopStatus()Ljava/lang/String;
.end method

.method static native nativeCursorVisible()Z
.end method

.method static native nativeFly(I)I
.end method

.method static native nativeHaptics()[I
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

.method static declared-synchronized note(Ljava/lang/String;)V
    .locals 8

    const-class v0, Lru/stalker/ts/GameActivity;

    monitor-enter v0

    .line 1509
    :try_start_0
    sget-object v1, Lru/stalker/ts/GameActivity;->activityLog:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 1510
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/FileWriter;

    sget-object v2, Lru/stalker/ts/GameActivity;->activityLog:Ljava/io/File;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1511
    :try_start_2
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "%7.2f %s\n"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sget-wide v6, Lru/stalker/ts/GameActivity;->t0:J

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

    .line 1512
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 1510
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

    .line 1513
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

    .line 317
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    if-nez v0, :cond_3

    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_0

    .line 318
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v0, :cond_1

    .line 319
    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->releaseAll()V

    .line 320
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/ts/TouchControls;->setOnEditEnd(Ljava/lang/Runnable;)V

    .line 321
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {v0, v1}, Lru/stalker/ts/TouchControls;->setEditBackdrop(Landroid/graphics/Bitmap;)V

    .line 323
    :cond_1
    new-instance v2, Lru/stalker/ts/ControlsPanel;

    iget-object v4, p0, Lru/stalker/ts/GameActivity;->panelHost:Lru/stalker/ts/ControlsPanel$Host;

    iget-object v5, p0, Lru/stalker/ts/GameActivity;->lastFrame:Landroid/graphics/Bitmap;

    const-string v6, "TRUE STALKER"

    const/4 v7, 0x1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/ts/ControlsPanel;-><init>(Landroid/content/Context;Lru/stalker/ts/ControlsPanel$Host;Landroid/graphics/Bitmap;Ljava/lang/String;Z)V

    iput-object v2, v3, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    .line 324
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, v3, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 326
    :cond_2
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/ts/ControlsPanel;->setAlpha(F)V

    .line 327
    iget-object v0, v3, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    invoke-virtual {v0}, Lru/stalker/ts/ControlsPanel;->animate()Landroid/view/ViewPropertyAnimator;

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

    .line 1479
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopDir:Ljava/io/File;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1480
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->releaseAll()V

    .line 1481
    :cond_1
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->ensureShop()Lru/stalker/ts/ShopPage;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->shop:Lru/stalker/ts/ShopPage;

    .line 1482
    invoke-virtual {v0}, Lru/stalker/ts/ShopPage;->view()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    .line 1483
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1484
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1485
    :cond_2
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 1486
    invoke-direct {p0, v0}, Lru/stalker/ts/GameActivity;->setPill(Z)V

    .line 1487
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shop:Lru/stalker/ts/ShopPage;

    invoke-virtual {v0}, Lru/stalker/ts/ShopPage;->onShow()V

    .line 1488
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1489
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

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

.method private openSquadLive(Lorg/json/JSONObject;)V
    .locals 7

    .line 860
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coop:Lru/stalker/ts/CoopTunnel;

    if-nez v0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 861
    :cond_0
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 862
    const-string v1, "host"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 863
    const-string v3, ""

    if-eqz v2, :cond_1

    const-string v4, "nick"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v3

    .line 864
    :goto_0
    const-string v4, "coop_role"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 865
    const-string v1, "coop_room"

    const-string v4, "id"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 866
    const-string v1, "key"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "coop_key"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 867
    const-string v1, "relay"

    const-string v5, "stalker-mobile.ru:5450"

    invoke-virtual {p1, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 868
    const-string v5, "shop_dir"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 869
    invoke-static {}, Lru/stalker/ts/ShopApi;->devDevice()Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz v5, :cond_2

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lru/stalker/ts/ShopApi;->base(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "https://stalker-mobile.ru/api/shop/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v1, "10.0.2.2:5450"

    .line 870
    :cond_2
    const-string v5, "coop_relay"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 871
    const-string v1, "coop_nick"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 872
    const-string v1, "mode"

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "coop_mode"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x0

    .line 873
    new-array v1, v0, [B

    .line 875
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 876
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v5, 0x18

    if-le v3, v5, :cond_3

    invoke-virtual {v2, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 877
    :cond_3
    const-string v0, "windows-1251"

    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 880
    :catch_0
    :try_start_1
    invoke-static {v1}, Lru/stalker/ts/GameActivity;->nativeCoopHostLive([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 885
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "coop: \u043e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u044b\u0442 \u043d\u0430 \u0445\u043e\u0434\u0443 (\u043f\u043e\u0434\u043c\u043e\u0433\u0430) "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    .line 886
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->startCoop()V

    return-void

    :catchall_0
    move-exception p1

    .line 882
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "coop: \u0434\u0432\u0438\u0436\u043e\u043a \u0431\u0435\u0437 \u043e\u0442\u0440\u044f\u0434\u0430 \u043d\u0430 \u0445\u043e\u0434\u0443: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private overlayShown()V
    .locals 2

    .line 453
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-nez v0, :cond_0

    goto :goto_1

    .line 454
    :cond_0
    iget-boolean v1, p0, Lru/stalker/ts/GameActivity;->talkShown:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lru/stalker/ts/GameActivity;->invShown:Z

    if-eqz v1, :cond_1

    goto :goto_0

    .line 460
    :cond_1
    iget v1, p0, Lru/stalker/ts/GameActivity;->talkHiddenControls:I

    if-ltz v1, :cond_2

    invoke-virtual {v0, v1}, Lru/stalker/ts/TouchControls;->setVisibility(I)V

    :cond_2
    const/4 v0, -0x1

    .line 461
    iput v0, p0, Lru/stalker/ts/GameActivity;->talkHiddenControls:I

    .line 462
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->squadHud:Lru/stalker/ts/SquadHud;

    if-eqz v0, :cond_5

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/ts/SquadHud;->setVisibility(I)V

    return-void

    .line 456
    :cond_3
    :goto_0
    iget v1, p0, Lru/stalker/ts/GameActivity;->talkHiddenControls:I

    if-gez v1, :cond_4

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->getVisibility()I

    move-result v0

    iput v0, p0, Lru/stalker/ts/GameActivity;->talkHiddenControls:I

    .line 457
    :cond_4
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lru/stalker/ts/TouchControls;->setVisibility(I)V

    .line 458
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->squadHud:Lru/stalker/ts/SquadHud;

    if-eqz v0, :cond_5

    invoke-virtual {v0, v1}, Lru/stalker/ts/SquadHud;->setVisibility(I)V

    :cond_5
    :goto_1
    return-void
.end method

.method private padWheelAllowed(Ljava/lang/String;)Z
    .locals 9

    .line 2138
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/ts/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2139
    const-string v1, "pad_wheels"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 2140
    :cond_0
    sget-object v1, Lru/stalker/ts/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v4, v1

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_4

    aget-object v6, v1, v5

    .line 2141
    invoke-static {v0, v6}, Lru/stalker/ts/GamepadActivity;->binding(Landroid/content/SharedPreferences;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_1

    .line 2142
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

    .line 2152
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x67

    if-eq v0, v2, :cond_0

    const/16 v3, 0x66

    if-eq v0, v3, :cond_0

    return v1

    .line 2154
    :cond_0
    iget-object v3, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v3, :cond_b

    iget-object v3, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    if-eqz v3, :cond_1

    goto/16 :goto_3

    .line 2155
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_7

    .line 2156
    iget v3, p0, Lru/stalker/ts/GameActivity;->padWheelKey:I

    if-eqz v3, :cond_3

    if-ne v3, v0, :cond_2

    return v4

    :cond_2
    return v1

    .line 2157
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
    invoke-direct {p0, p1}, Lru/stalker/ts/GameActivity;->padWheelAllowed(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    .line 2158
    :cond_5
    iput v0, p0, Lru/stalker/ts/GameActivity;->padWheelKey:I

    .line 2159
    iput-boolean v1, p0, Lru/stalker/ts/GameActivity;->padWheelOpened:Z

    .line 2160
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->padWheelHold:Ljava/lang/Runnable;

    const-wide/16 v1, 0x104

    invoke-virtual {p1, v0, v1, v2}, Lru/stalker/ts/TouchControls;->postDelayed(Ljava/lang/Runnable;J)Z

    return v4

    :cond_6
    :goto_1
    return v1

    .line 2163
    :cond_7
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-ne v2, v4, :cond_b

    iget v2, p0, Lru/stalker/ts/GameActivity;->padWheelKey:I

    if-eq v0, v2, :cond_8

    goto :goto_3

    .line 2164
    :cond_8
    iget-object v2, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    iget-object v3, p0, Lru/stalker/ts/GameActivity;->padWheelHold:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Lru/stalker/ts/TouchControls;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2165
    iput v1, p0, Lru/stalker/ts/GameActivity;->padWheelKey:I

    .line 2166
    iget-boolean v2, p0, Lru/stalker/ts/GameActivity;->padWheelOpened:Z

    if-eqz v2, :cond_9

    .line 2167
    iput-boolean v1, p0, Lru/stalker/ts/GameActivity;->padWheelOpened:Z

    .line 2168
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {p1}, Lru/stalker/ts/TouchControls;->padWheelRelease()V

    .line 2169
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    if-eqz p1, :cond_a

    const/4 v0, 0x0

    .line 2171
    iput-object v0, p0, Lru/stalker/ts/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    .line 2172
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    .line 2173
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    goto :goto_2

    .line 2176
    :cond_9
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v1

    invoke-static {v1, v0}, Lorg/libsdl/app/SDLControllerManager;->onNativePadDown(II)I

    .line 2177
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

    .line 1523
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->fpsLimit(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x1f4

    if-ge v0, v1, :cond_0

    invoke-static {p0}, Lru/stalker/ts/GameFiles;->fpsVSync(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1525
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1526
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    .line 1527
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1528
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v3, v0

    const/4 v4, 0x0

    move-object v6, v1

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v7, v0, v5

    .line 1529
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v8

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v9

    if-ne v8, v9, :cond_2

    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v9

    if-eq v8, v9, :cond_1

    goto :goto_1

    .line 1530
    :cond_1
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1531
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v9

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    cmpl-float v8, v8, v9

    if-lez v8, :cond_2

    move-object v6, v7

    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1533
    :cond_3
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->fpsAuto(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1534
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v3, v0, [I

    move v5, v4

    :goto_2
    if-ge v5, v0, :cond_4

    .line 1535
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

    .line 1536
    :cond_4
    :try_start_1
    invoke-static {v3}, Lru/stalker/ts/GameActivity;->nativeSetRefreshModes([I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1537
    :catchall_0
    :try_start_2
    iget v0, p0, Lru/stalker/ts/GameActivity;->paceHz:I

    if-lez v0, :cond_5

    invoke-direct {p0, v0}, Lru/stalker/ts/GameActivity;->modeFor(I)Landroid/view/Display$Mode;

    move-result-object v0

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    if-eqz v0, :cond_6

    move-object v6, v0

    .line 1540
    :cond_6
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1543
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    if-nez v2, :cond_7

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getModeId()I

    move-result v3

    if-ne v2, v3, :cond_7

    goto/16 :goto_4

    .line 1544
    :cond_7
    const-string v2, "launcher_ts"

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3}, Lru/stalker/ts/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1545
    iget-boolean v3, p0, Lru/stalker/ts/GameActivity;->dmSwitchWatched:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v5, "dm_switch_hang"

    const-string v7, "dm_switch_pending"

    const/4 v8, 0x1

    if-nez v3, :cond_8

    :try_start_3
    invoke-interface {v2, v7, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1547
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v7, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v5, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1548
    const-string v3, "display mode: previous launch hung after mode switch, switching off"

    invoke-static {v3}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    .line 1550
    :cond_8
    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_9

    goto :goto_4

    .line 1551
    :cond_9
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v5

    if-eq v3, v5, :cond_b

    .line 1552
    iget-boolean v3, p0, Lru/stalker/ts/GameActivity;->dmSwitchWatched:Z

    if-nez v3, :cond_a

    .line 1553
    iput-boolean v8, p0, Lru/stalker/ts/GameActivity;->dmSwitchWatched:Z

    .line 1554
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v7, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1555
    invoke-direct {p0, v2, v4}, Lru/stalker/ts/GameActivity;->watchDisplaySwitch(Landroid/content/SharedPreferences;I)V

    .line 1557
    :cond_a
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 1558
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1559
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

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    .line 1562
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "display mode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    :cond_b
    :goto_4
    return-void
.end method

.method private readVibro()V
    .locals 3

    .line 1988
    :try_start_0
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/ts/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "vibro"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lru/stalker/ts/GameActivity;->vibro:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private setPill(Z)V
    .locals 3

    .line 1268
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 1269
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

    .line 1271
    :cond_2
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopTeaser:Lru/stalker/ts/ShopMini$Teaser;

    if-eqz v0, :cond_4

    if-eqz p1, :cond_3

    .line 1276
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->ensureShop()Lru/stalker/ts/ShopPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/ShopPage;->prefetch()V

    .line 1277
    :cond_3
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopTeaser:Lru/stalker/ts/ShopMini$Teaser;

    invoke-virtual {v0, p1}, Lru/stalker/ts/ShopMini$Teaser;->setRunning(Z)V

    .line 1279
    :cond_4
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    if-eqz p1, :cond_6

    .line 1281
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1282
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1283
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, -0x3d900000    # -60.0f

    mul-float/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 1284
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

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

    .line 1285
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1286
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_5
    const-wide/32 v0, -0x186a0

    .line 1287
    iput-wide v0, p0, Lru/stalker/ts/GameActivity;->lastFetch:J

    return-void

    .line 1289
    :cond_6
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1290
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_7
    :goto_1
    return-void
.end method

.method private setShopBalance(J)V
    .locals 4

    .line 1384
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    goto :goto_0

    .line 1385
    :cond_0
    new-instance v0, Lru/stalker/ts/ShopPage$TokenDrawable;

    invoke-direct {v0}, Lru/stalker/ts/ShopPage$TokenDrawable;-><init>()V

    .line 1386
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x0

    .line 1387
    invoke-virtual {v0, v2, v2, v1, v1}, Lru/stalker/ts/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 1388
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-static {p1, p2}, Lru/stalker/ts/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "\u25cf "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1389
    new-instance p1, Lru/stalker/ts/ShopPage$CenteredImageSpan;

    invoke-direct {p1, v0}, Lru/stalker/ts/ShopPage$CenteredImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x1

    const/16 v0, 0x21

    invoke-virtual {v1, p1, v2, p2, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1390
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1391
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private setupLayoutChip()V
    .locals 8

    .line 212
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x42500000    # 52.0f

    mul-float/2addr v1, v0

    .line 213
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 214
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x11

    .line 215
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 216
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v4, 0x1

    .line 217
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v5, -0x1ff3f4f8

    .line 218
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v5, 0x3fcccccd    # 1.6f

    mul-float/2addr v5, v0

    .line 219
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const v6, -0x1f4fd0

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 220
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v0

    .line 221
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 222
    const-string v3, "\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 223
    new-instance v3, Lru/stalker/ts/GameActivity$1;

    invoke-direct {v3, p0, p0, v0}, Lru/stalker/ts/GameActivity$1;-><init>(Lru/stalker/ts/GameActivity;Landroid/content/Context;F)V

    .line 257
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

    .line 258
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 259
    new-instance v3, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda37;

    invoke-direct {v3, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda37;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    .line 261
    invoke-virtual {v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0xb

    .line 262
    invoke-virtual {v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v0, v1

    .line 263
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v3, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 264
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v3, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    const/16 v0, 0x8

    .line 265
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 266
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    iput-object v2, p0, Lru/stalker/ts/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    .line 268
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->layoutLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private setupShop()V
    .locals 7

    .line 1183
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 1186
    :cond_0
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1187
    const-string v2, "(dm|tdm|ah|cta):.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 1188
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lru/stalker/ts/GameActivity;->shopDir:Ljava/io/File;

    .line 1189
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->shopDir:Ljava/io/File;

    const-string v2, "delivered.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1190
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1192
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
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 1193
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p0, Lru/stalker/ts/GameActivity;->delivered:Ljava/util/Set;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1196
    :catch_0
    :cond_3
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->shopLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1198
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/ts/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pause_shop"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    :goto_1
    return-void

    .line 1199
    :cond_4
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeShopButton()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    const/16 v1, 0x8

    .line 1200
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1201
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1202
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v2, 0x437a0000    # 250.0f

    mul-float/2addr v2, v0

    .line 1203
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x42fa0000    # 125.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    .line 1204
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 1207
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->shopPillLeft()Z

    move-result v3

    const/16 v4, 0x9

    const/high16 v5, -0x3f000000    # -8.0f

    const/16 v6, 0xb

    if-eqz v3, :cond_5

    .line 1208
    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    mul-float/2addr v5, v0

    .line 1209
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    goto :goto_2

    .line 1211
    :cond_5
    invoke-virtual {v1, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    mul-float/2addr v5, v0

    .line 1212
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    :goto_2
    const/high16 v3, -0x3f400000    # -6.0f

    mul-float/2addr v3, v0

    .line 1214
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 1215
    sget-object v3, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v5, p0, Lru/stalker/ts/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {v3, v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1217
    new-instance v1, Lru/stalker/ts/ShopMini$Teaser;

    new-instance v3, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda18;-><init>(Lru/stalker/ts/GameActivity;)V

    new-instance v5, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda19;

    invoke-direct {v5, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-direct {v1, p0, v3, v5}, Lru/stalker/ts/ShopMini$Teaser;-><init>(Landroid/content/Context;Lru/stalker/ts/ShopMini$Teaser$Source;Lru/stalker/ts/ShopMini$Teaser$OnPick;)V

    iput-object v1, p0, Lru/stalker/ts/GameActivity;->shopTeaser:Lru/stalker/ts/ShopMini$Teaser;

    .line 1221
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v3, 0x436c0000    # 236.0f

    mul-float/2addr v3, v0

    .line 1222
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v5, 0x42a80000    # 84.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 1223
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 1224
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->shopPillLeft()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_3

    :cond_6
    move v4, v6

    :goto_3
    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 1225
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->shopPillLeft()Z

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v0

    if-eqz v2, :cond_7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    goto :goto_4

    :cond_7
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    :goto_4
    const/high16 v2, 0x42f80000    # 124.0f

    mul-float/2addr v0, v2

    .line 1226
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 1227
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/ts/GameActivity;->shopTeaser:Lru/stalker/ts/ShopMini$Teaser;

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private shopPillLeft()Z
    .locals 2

    .line 1264
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopDir:Ljava/io/File;

    if-eqz v0, :cond_0

    const-string v1, "coc"

    invoke-static {v0}, Lru/stalker/ts/ShopApi;->game(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :cond_0
    sget-boolean v0, Lru/stalker/ts/CocFiles;->chosen:Z

    return v0
.end method

.method private showUiAfterShot()V
    .locals 5

    .line 390
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->startShot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 391
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shotCatcher:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 392
    invoke-static {v0}, Lru/stalker/ts/GameActivity;->nativeSetShotHudHidden(Z)V

    .line 393
    iget-object v1, p0, Lru/stalker/ts/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/ts/GameActivity;->shotKeep:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 394
    sget-object v1, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    sget-object v1, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/ts/GameActivity;->shotCatcher:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    const/4 v1, 0x0

    .line 395
    iput-object v1, p0, Lru/stalker/ts/GameActivity;->shotCatcher:Landroid/view/View;

    .line 396
    iget-object v1, p0, Lru/stalker/ts/GameActivity;->shotHidden:Ljava/util/List;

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

    .line 397
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    sget-object v4, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-ne v3, v4, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_2

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 398
    :cond_3
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shotHidden:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private startCoop()V
    .locals 23

    .line 890
    invoke-virtual/range {p0 .. p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v8

    .line 891
    const-string v0, "coop_role"

    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 892
    const-string v9, "coop_room"

    invoke-virtual {v8, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_c

    if-nez v4, :cond_0

    goto/16 :goto_7

    .line 894
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "coop: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " room "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    .line 895
    const-string v10, "coop_relay"

    invoke-virtual {v8, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 896
    const-string v0, "stalker-mobile.ru:5450"

    :cond_1
    move-object v6, v0

    const/16 v0, 0x3a

    .line 897
    invoke-virtual {v6, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v11, 0x0

    if-lez v0, :cond_2

    .line 898
    invoke-virtual {v6, v11, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    goto :goto_0

    :cond_2
    move-object v7, v6

    :goto_0
    const/4 v12, 0x1

    if-lez v0, :cond_3

    add-int/2addr v0, v12

    .line 899
    invoke-virtual {v6, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_3
    const/16 v0, 0x154a

    :goto_1
    move v13, v0

    .line 900
    const-string v14, "host"

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    xor-int/lit8 v0, v15, 0x1

    .line 902
    const-string v1, "coop_key"

    invoke-virtual {v8, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "shop_dir"

    const/16 v16, 0x0

    if-eqz v2, :cond_6

    .line 903
    invoke-virtual {v8, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_4

    move-object/from16 v11, v16

    goto :goto_2

    .line 904
    :cond_4
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_2
    sget-object v2, Lru/stalker/ts/GameActivity;->activityLog:Ljava/io/File;

    if-nez v2, :cond_5

    move-object/from16 v2, v16

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    :goto_3
    const-string v12, "crash_file"

    .line 905
    invoke-virtual {v8, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v17, v5

    move-object v5, v3

    move-object v3, v12

    move-object/from16 v12, v17

    move/from16 v17, v13

    move-object v13, v1

    move-object v1, v11

    move v11, v0

    move-object/from16 v0, p0

    .line 904
    invoke-static/range {v0 .. v6}, Lru/stalker/ts/CoopLog;->start(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v0

    move-object v0, v5

    .line 906
    invoke-static {v1, v15}, Lru/stalker/ts/CoopKeepAlive;->start(Landroid/content/Context;Z)V

    goto :goto_4

    :cond_6
    move v11, v0

    move-object v0, v3

    move-object v12, v5

    move/from16 v17, v13

    move-object v13, v1

    move-object/from16 v1, p0

    .line 908
    :goto_4
    new-instance v2, Lru/stalker/ts/CoopTunnel;

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v8, v13}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v5, v0

    move-object v0, v2

    move v2, v3

    move-object v3, v7

    new-instance v7, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda5;

    invoke-direct {v7, v1, v11}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/ts/GameActivity;Z)V

    move-object v11, v5

    move-object v5, v4

    move/from16 v4, v17

    invoke-direct/range {v0 .. v7}, Lru/stalker/ts/CoopTunnel;-><init>(Landroid/content/Context;ZLjava/lang/String;ILjava/lang/String;Ljava/lang/String;Lru/stalker/ts/CoopTunnel$Listener;)V

    move-object v4, v5

    iput-object v0, v1, Lru/stalker/ts/GameActivity;->coop:Lru/stalker/ts/CoopTunnel;

    .line 984
    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda6;-><init>()V

    iput-object v2, v0, Lru/stalker/ts/CoopTunnel;->ready:Ljava/util/function/BooleanSupplier;

    .line 991
    iget-object v0, v1, Lru/stalker/ts/GameActivity;->coop:Lru/stalker/ts/CoopTunnel;

    new-instance v2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, v1}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/ts/GameActivity;)V

    iput-object v2, v0, Lru/stalker/ts/CoopTunnel;->away:Ljava/util/function/BooleanSupplier;

    .line 992
    iget-object v0, v1, Lru/stalker/ts/GameActivity;->coop:Lru/stalker/ts/CoopTunnel;

    invoke-static {v1}, Lru/stalker/ts/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/ts/CoopTunnel;->player:Ljava/lang/String;

    .line 993
    iget-object v7, v1, Lru/stalker/ts/GameActivity;->coop:Lru/stalker/ts/CoopTunnel;

    .line 994
    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, v11, v7}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;Lru/stalker/ts/CoopTunnel;)V

    sput-object v0, Lru/stalker/ts/CoopLog;->status:Ljava/util/function/Supplier;

    .line 1004
    iget-object v0, v1, Lru/stalker/ts/GameActivity;->coop:Lru/stalker/ts/CoopTunnel;

    invoke-virtual {v0}, Lru/stalker/ts/CoopTunnel;->start()V

    .line 1005
    invoke-virtual {v8, v13}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_8

    .line 1007
    :cond_7
    invoke-virtual {v8, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1014
    const-string v0, "coop_mode"

    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/ts/CoopApi;->mpMode(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8

    const/4 v5, 0x1

    goto :goto_5

    :cond_8
    const/4 v5, 0x0

    :goto_5
    if-nez v2, :cond_9

    move-object/from16 v6, v16

    goto :goto_6

    .line 1015
    :cond_9
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v6, v3

    :goto_6
    if-eqz v5, :cond_a

    .line 1016
    invoke-static {v6}, Lru/stalker/ts/SocialApi;->resetMp(Ljava/io/File;)V

    :cond_a
    if-eqz v5, :cond_b

    .line 1018
    invoke-virtual {v8, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    invoke-virtual {v8, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    invoke-virtual {v8, v13}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v3, "coop_nick"

    .line 1019
    invoke-virtual {v8, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v21, v6

    .line 1018
    invoke-static/range {v17 .. v22}, Lru/stalker/ts/VoiceChat;->start(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    .line 1020
    :cond_b
    new-instance v8, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;

    move-object v3, v11

    invoke-direct/range {v0 .. v7}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;-><init>(Lru/stalker/ts/GameActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/io/File;Lru/stalker/ts/CoopTunnel;)V

    const-string v2, "coop-social"

    invoke-direct {v8, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v8, v1, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    .line 1076
    iget-object v0, v1, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1077
    iget-object v0, v1, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_c
    :goto_7
    move-object/from16 v1, p0

    :goto_8
    return-void
.end method

.method private thermalHot()Z
    .locals 7

    .line 1598
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1599
    iget-wide v2, p0, Lru/stalker/ts/GameActivity;->thermalAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->thermalHot:Z

    return v0

    .line 1600
    :cond_0
    iput-wide v0, p0, Lru/stalker/ts/GameActivity;->thermalAt:J

    .line 1602
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lru/stalker/ts/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 1603
    iget-boolean v1, p0, Lru/stalker/ts/GameActivity;->thermalHot:Z

    .line 1604
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-lt v2, v3, :cond_5

    const/16 v2, 0xa

    .line 1605
    invoke-virtual {v0, v2}, Landroid/os/PowerManager;->getThermalHeadroom(I)F

    move-result v2

    .line 1606
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_3

    const v0, 0x3f59999a    # 0.85f

    cmpl-float v0, v2, v0

    if-gez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->thermalHot:Z

    if-eqz v0, :cond_2

    const v0, 0x3f333333    # 0.7f

    cmpl-float v0, v2, v0

    if-ltz v0, :cond_2

    :cond_1
    move v5, v6

    :cond_2
    iput-boolean v5, p0, Lru/stalker/ts/GameActivity;->thermalHot:Z

    goto :goto_0

    .line 1607
    :cond_3
    invoke-virtual {v0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v0

    if-lt v0, v4, :cond_4

    move v5, v6

    :cond_4
    iput-boolean v5, p0, Lru/stalker/ts/GameActivity;->thermalHot:Z

    goto :goto_0

    .line 1608
    :cond_5
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_8

    .line 1609
    invoke-virtual {v0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v0

    if-ge v0, v4, :cond_6

    .line 1610
    iget-boolean v2, p0, Lru/stalker/ts/GameActivity;->thermalHot:Z

    if-eqz v2, :cond_7

    if-lt v0, v6, :cond_7

    :cond_6
    move v5, v6

    :cond_7
    iput-boolean v5, p0, Lru/stalker/ts/GameActivity;->thermalHot:Z

    .line 1613
    :cond_8
    :goto_0
    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->thermalHot:Z

    if-eq v1, v0, :cond_a

    if-eqz v0, :cond_9

    const-string v0, "thermal: hot, refresh capped at 60 Hz"

    goto :goto_1

    :cond_9
    const-string v0, "thermal: cool, refresh cap lifted"

    :goto_1
    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1615
    :catchall_0
    :cond_a
    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->thermalHot:Z

    return v0
.end method

.method private static tsSig(Ljava/lang/Class;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 23
    sget-object v0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_0

    const-string p0, "V"

    return-object p0

    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_1

    const-string p0, "Z"

    return-object p0

    :cond_1
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_2

    const-string p0, "I"

    return-object p0

    .line 24
    :cond_2
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_3

    const-string p0, "F"

    return-object p0

    :cond_3
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_4

    const-string p0, "J"

    return-object p0

    :cond_4
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_5

    const-string p0, "D"

    return-object p0

    .line 25
    :cond_5
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_6

    const-string p0, "B"

    return-object p0

    :cond_6
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_7

    const-string p0, "C"

    return-object p0

    :cond_7
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_8

    const-string p0, "S"

    return-object p0

    .line 26
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/ts/GameActivity;->tsSig(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 27
    :cond_9
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "L"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ";"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private vibroOn()Z
    .locals 1

    .line 1986
    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->vibro:Z

    return v0
.end method

.method private watchAudioRoute()V
    .locals 4

    .line 1645
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lru/stalker/ts/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1647
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/ts/GameActivity;->audioRouteSince:J

    .line 1648
    new-instance v1, Lru/stalker/ts/GameActivity$14;

    invoke-direct {v1, p0}, Lru/stalker/ts/GameActivity$14;-><init>(Lru/stalker/ts/GameActivity;)V

    new-instance v2, Landroid/os/Handler;

    .line 1655
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1648
    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private watchDisplaySwitch(Landroid/content/SharedPreferences;I)V
    .locals 2

    .line 1570
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda36;-><init>(Lru/stalker/ts/GameActivity;ILandroid/content/SharedPreferences;)V

    const-wide/16 p1, 0x3e8

    invoke-virtual {v0, v1, p1, p2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static writeMpRanks(Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 8

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 1086
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1087
    const-string v1, "host"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/16 v2, 0xa

    const/16 v3, 0x3d

    .line 1088
    const-string v4, "nick"

    const-string v5, "mp"

    if-eqz v1, :cond_1

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/ts/CoopApi;->latinName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1089
    :cond_1
    const-string v1, "members"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    if-eqz p0, :cond_3

    .line 1090
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v1, v6, :cond_3

    .line 1091
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 1092
    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/ts/CoopApi;->latinName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1094
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_4

    goto :goto_2

    .line 1095
    :cond_4
    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    const-string v2, "mp_ranks.txt"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1096
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1097
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception p1

    .line 1095
    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_2
    return-void
.end method


# virtual methods
.method classicWindows()V
    .locals 3

    .line 468
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/ts/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "touch_windows_on"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 469
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->inv:Lru/stalker/ts/InvOverlay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/ts/InvOverlay;->off()V

    .line 470
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->talk:Lru/stalker/ts/TalkOverlay;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/ts/TalkOverlay;->off()V

    .line 471
    :cond_1
    const-string v0, "\u041e\u043a\u043d\u0430 \u043a\u0430\u043a \u0432 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u0435. \u0412\u0435\u0440\u043d\u0443\u0442\u044c: \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u00ab\u041e\u043a\u043d\u0430 \u0438\u0433\u0440\u044b \u043f\u043e\u0434 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u00bb"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected createSDLSurface(Landroid/content/Context;)Lorg/libsdl/app/SDLSurface;
    .locals 4

    .line 525
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->createSDLSurface(Landroid/content/Context;)Lorg/libsdl/app/SDLSurface;

    move-result-object p1

    .line 526
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "width"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "height"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-lez v0, :cond_0

    if-lez v1, :cond_0

    .line 529
    invoke-virtual {p1}, Lorg/libsdl/app/SDLSurface;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    :cond_0
    return-object p1
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 2185
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->padWheelActive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2186
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    const v1, 0x1000010

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_3

    const/16 v0, 0xb

    .line 2187
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/16 v1, 0xe

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    const/16 v2, 0xc

    .line 2188
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    const/16 v3, 0xd

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/4 v4, 0x0

    .line 2189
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

    .line 2192
    :goto_0
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {v0, v4, v6}, Lru/stalker/ts/TouchControls;->padWheelStick(FF)V

    .line 2193
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 2194
    :cond_2
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/ts/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    return v5

    .line 2197
    :cond_3
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    .line 2060
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, Lru/stalker/ts/KeyBinds;->isConsole(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 2061
    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/ts/GameActivity;->padWheelButton(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 2062
    :cond_1
    invoke-static {p1}, Lru/stalker/ts/GameActivity;->isPhoneTrigger(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v0, :cond_6

    .line 2065
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/16 v2, 0x8a

    const/4 v3, 0x0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    if-ne p1, v2, :cond_2

    move v3, v1

    :cond_2
    invoke-virtual {v0, v3, v1}, Lru/stalker/ts/TouchControls;->shoulderTrigger(ZZ)V

    goto :goto_1

    .line 2066
    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    if-ne p1, v2, :cond_4

    move p1, v1

    goto :goto_0

    :cond_4
    move p1, v3

    :goto_0
    invoke-virtual {v0, p1, v3}, Lru/stalker/ts/TouchControls;->shoulderTrigger(ZZ)V

    :cond_5
    :goto_1
    return v1

    .line 2069
    :cond_6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_8

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->liveHud:Lru/stalker/ts/LiveHud;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lru/stalker/ts/LiveHud;->chatOpen()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2070
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_7

    iget-object p1, p0, Lru/stalker/ts/GameActivity;->liveHud:Lru/stalker/ts/LiveHud;

    invoke-virtual {p1}, Lru/stalker/ts/LiveHud;->closeChat()V

    :cond_7
    return v1

    .line 2073
    :cond_8
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-ne v0, v2, :cond_e

    .line 2074
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->ctrlPanel:Lru/stalker/ts/ControlsPanel;

    if-eqz v0, :cond_9

    .line 2075
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->closeControlsPanel()V

    goto :goto_2

    .line 2076
    :cond_9
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    if-eqz v0, :cond_a

    .line 2077
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shop:Lru/stalker/ts/ShopPage;

    invoke-virtual {p1}, Lru/stalker/ts/ShopPage;->back()Z

    move-result p1

    if-nez p1, :cond_d

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->closeShop()V

    goto :goto_2

    .line 2078
    :cond_a
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2079
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    iget-object p1, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {p1, v1}, Lru/stalker/ts/TouchControls;->endEdit(Z)V

    goto :goto_2

    .line 2080
    :cond_b
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/16 v2, 0x6f

    if-nez v0, :cond_c

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_c

    .line 2081
    invoke-static {v2}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V

    goto :goto_2

    .line 2082
    :cond_c
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    .line 2083
    invoke-static {v2}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V

    :cond_d
    :goto_2
    return v1

    .line 2087
    :cond_e
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected getArguments()[Ljava/lang/String;
    .locals 7

    .line 514
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 515
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 516
    const-string v2, "args"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 517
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

    .line 520
    :cond_1
    new-array v0, v2, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method protected getLibraries()[Ljava/lang/String;
    .locals 3

    .line 497
    const-string v0, "SDL2"

    const-string v1, "xrcop"

    const-string v2, "c++_shared"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$ack$26$ru-stalker-ts-GameActivity(ZLjava/util/List;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1443
    iput-boolean v0, p0, Lru/stalker/ts/GameActivity;->acking:Z

    if-eqz p1, :cond_0

    .line 1444
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->toAck:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$ack$27$ru-stalker-ts-GameActivity(Ljava/lang/String;Ljava/util/List;)V
    .locals 2

    .line 1436
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1437
    const-string v1, "w"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1438
    const-string p1, "ids"

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1439
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->shopDir:Ljava/io/File;

    const-string v1, "ack"

    invoke-static {p1, v1, v0}, Lru/stalker/ts/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/ts/ShopApi$Reply;

    move-result-object p1

    invoke-virtual {p1}, Lru/stalker/ts/ShopApi$Reply;->ok()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 1442
    :goto_0
    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/ts/GameActivity;ZLjava/util/List;)V

    invoke-virtual {p0, v0}, Lru/stalker/ts/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$captureFrame$0$ru-stalker-ts-GameActivity(Landroid/graphics/Bitmap;)V
    .locals 5

    .line 197
    invoke-static {p0}, Lru/stalker/ts/ControlsPanel;->frameFile(Landroid/content/Context;)Ljava/io/File;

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

    .line 198
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 199
    :try_start_1
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x56

    invoke-virtual {p1, v3, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 200
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 201
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return-void

    :catchall_0
    move-exception p1

    .line 198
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

.method synthetic lambda$captureFrame$1$ru-stalker-ts-GameActivity(Landroid/graphics/Bitmap;I)V
    .locals 1

    .line 0
    if-eqz p2, :cond_0

    return-void

    .line 194
    :cond_0
    iput-object p1, p0, Lru/stalker/ts/GameActivity;->lastFrame:Landroid/graphics/Bitmap;

    .line 196
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda41;

    invoke-direct {v0, p0, p1}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda41;-><init>(Lru/stalker/ts/GameActivity;Landroid/graphics/Bitmap;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 202
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$coopEnded$19$ru-stalker-ts-GameActivity(Ljava/lang/String;)V
    .locals 2

    .line 1150
    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->coopEnding:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1151
    iput-boolean v0, p0, Lru/stalker/ts/GameActivity;->coopEnding:Z

    .line 1152
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/CoopLog;->ev(Ljava/lang/String;)V

    .line 1153
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/ts/LauncherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x34000000

    .line 1154
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1155
    const-string v1, "coop_ended"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1156
    invoke-virtual {p0, v0}, Lru/stalker/ts/GameActivity;->startActivity(Landroid/content/Intent;)V

    .line 1157
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$coopNotice$11$ru-stalker-ts-GameActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 791
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$fetchOrders$24$ru-stalker-ts-GameActivity(JLorg/json/JSONArray;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 1411
    iput-boolean v0, p0, Lru/stalker/ts/GameActivity;->fetching:Z

    .line 1412
    invoke-direct {p0, p1, p2}, Lru/stalker/ts/GameActivity;->setShopBalance(J)V

    if-nez p3, :cond_0

    goto :goto_2

    .line 1414
    :cond_0
    :goto_0
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge v0, p1, :cond_5

    .line 1415
    invoke-virtual {p3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 1417
    :cond_1
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1418
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 1419
    :cond_2
    iget-object v1, p0, Lru/stalker/ts/GameActivity;->delivered:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1420
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->toAck:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lru/stalker/ts/GameActivity;->toAck:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1423
    :cond_3
    const-string v1, "s"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "n"

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p2, v1, p1}, Lru/stalker/ts/GameActivity;->nativeShopDeliver(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_4
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-void
.end method

.method synthetic lambda$fetchOrders$25$ru-stalker-ts-GameActivity(Ljava/lang/String;)V
    .locals 6

    .line 0
    const-string v0, "wallet?w="

    const/4 v1, 0x0

    const-wide/16 v2, -0x1

    .line 1402
    :try_start_0
    iget-object v4, p0, Lru/stalker/ts/GameActivity;->shopDir:Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lru/stalker/ts/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/ts/ShopApi$Reply;

    move-result-object p1

    .line 1403
    invoke-virtual {p1}, Lru/stalker/ts/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1404
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopDir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/ts/ShopApi;->game(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p1, Lru/stalker/ts/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v5, "game"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/ts/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "orders"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move-object v1, v0

    .line 1405
    :cond_0
    iget-object p1, p1, Lru/stalker/ts/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "balance"

    invoke-virtual {p1, v0, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1410
    :catch_0
    :cond_1
    new-instance p1, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0, v2, v3, v1}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/ts/GameActivity;JLorg/json/JSONArray;)V

    invoke-virtual {p0, p1}, Lru/stalker/ts/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$hideUiForShot$3$ru-stalker-ts-GameActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 379
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    const/4 v1, 0x3

    if-ne p2, v1, :cond_1

    .line 380
    :cond_0
    new-instance p2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return v0
.end method

.method synthetic lambda$makeFallen$31$ru-stalker-ts-GameActivity()Z
    .locals 3

    .line 1708
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1710
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeMenuState()I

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

.method synthetic lambda$makeLive$32$ru-stalker-ts-GameActivity()Lru/stalker/ts/LegendBanner;
    .locals 1

    .line 1826
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->legendBanner:Lru/stalker/ts/LegendBanner;

    return-object v0
.end method

.method synthetic lambda$makeLive$33$ru-stalker-ts-GameActivity(Ljava/io/File;)V
    .locals 0

    .line 1828
    invoke-static {p0, p1}, Lru/stalker/ts/LiveSync;->fetch(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$makeShopButton$22$ru-stalker-ts-GameActivity(Landroid/view/View;)V
    .locals 0

    .line 1346
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->openShop()V

    return-void
.end method

.method synthetic lambda$makeTalk$5$ru-stalker-ts-GameActivity(Z)V
    .locals 0

    .line 475
    iput-boolean p1, p0, Lru/stalker/ts/GameActivity;->invShown:Z

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->overlayShown()V

    return-void
.end method

.method synthetic lambda$makeTalk$6$ru-stalker-ts-GameActivity(Z)V
    .locals 0

    .line 478
    iput-boolean p1, p0, Lru/stalker/ts/GameActivity;->talkShown:Z

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->overlayShown()V

    return-void
.end method

.method synthetic lambda$makeTalk$7$ru-stalker-ts-GameActivity()V
    .locals 3

    .line 484
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->vibroOn()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->haptics:Lru/stalker/ts/Haptics;

    const/16 v1, 0x8

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lru/stalker/ts/Haptics;->play(IF)V

    :cond_0
    return-void
.end method

.method synthetic lambda$makeTalk$8$ru-stalker-ts-GameActivity(Ljava/lang/String;)V
    .locals 1

    .line 487
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->talk:Lru/stalker/ts/TalkOverlay;

    invoke-virtual {v0, p1}, Lru/stalker/ts/TalkOverlay;->demo(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$mpCredited$18$ru-stalker-ts-GameActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 1113
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$new$35$ru-stalker-ts-GameActivity()V
    .locals 3

    .line 2133
    iget v0, p0, Lru/stalker/ts/GameActivity;->padWheelKey:I

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v1, :cond_1

    const/16 v2, 0x67

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Lru/stalker/ts/TouchControls;->padWheelOpen(Z)Z

    move-result v0

    iput-boolean v0, p0, Lru/stalker/ts/GameActivity;->padWheelOpened:Z

    :cond_1
    return-void
.end method

.method synthetic lambda$onCreate$10$ru-stalker-ts-GameActivity()Z
    .locals 1

    .line 673
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    .line 674
    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$onCreate$9$ru-stalker-ts-GameActivity()Z
    .locals 1

    .line 668
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    .line 669
    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$setupLayoutChip$2$ru-stalker-ts-GameActivity(Landroid/view/View;)V
    .locals 0

    .line 259
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->openControlsPanel()V

    return-void
.end method

.method synthetic lambda$setupShop$20$ru-stalker-ts-GameActivity()Lru/stalker/ts/ShopMini$Host;
    .locals 1

    .line 1217
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shopCache:Lru/stalker/ts/ShopPage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lru/stalker/ts/ShopPage;->miniHost()Lru/stalker/ts/ShopMini$Host;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$setupShop$21$ru-stalker-ts-GameActivity(Lru/stalker/ts/ShopMini$Pick;)V
    .locals 1

    .line 1218
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->openShop()V

    .line 1219
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shop:Lru/stalker/ts/ShopPage;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lru/stalker/ts/ShopPage;->openPick(Lru/stalker/ts/ShopMini$Pick;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$startCoop$12$ru-stalker-ts-GameActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 934
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$startCoop$13$ru-stalker-ts-GameActivity()V
    .locals 8

    .line 955
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3a98

    add-long/2addr v0, v2

    .line 956
    :goto_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->coopFollowing()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Lru/stalker/ts/GameActivity;->coopHostQuit()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_0

    const-wide/16 v2, 0x1f4

    .line 958
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 963
    :cond_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->coopFollowing()Z

    move-result v0

    const-string v1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443 \u0438 \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f (\u0438\u043b\u0438 \u0435\u0451 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u0430) \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d. \u041a\u043e\u0433\u0434\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u043d\u043e\u0432\u0430 \u0431\u0443\u0434\u0435\u0442 \u0432 \u0417\u043e\u043d\u0435, \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb."

    if-nez v0, :cond_3

    .line 964
    invoke-static {}, Lru/stalker/ts/GameActivity;->coopHostQuit()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    goto :goto_1

    .line 965
    :cond_1
    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->coopHostAway:Z

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const-string v1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b \u0438\u043b\u0438 \u043f\u0440\u043e\u043f\u0430\u043b\u0430 \u0441\u0432\u044f\u0437\u044c \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    .line 964
    :goto_1
    invoke-direct {p0, v1}, Lru/stalker/ts/GameActivity;->coopEnded(Ljava/lang/String;)V

    return-void

    .line 968
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 969
    :cond_4
    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->coopEnding:Z

    if-nez v0, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/32 v6, 0x3a980

    cmp-long v0, v4, v6

    if-gez v0, :cond_5

    const-wide/16 v4, 0x7d0

    .line 971
    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 975
    invoke-static {}, Lru/stalker/ts/GameActivity;->coopFollowing()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_3

    .line 977
    :cond_5
    invoke-static {}, Lru/stalker/ts/GameActivity;->coopFollowing()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 978
    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->coopHostAway:Z

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u043a \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0443 \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    :goto_2
    invoke-direct {p0, v1}, Lru/stalker/ts/GameActivity;->coopEnded(Ljava/lang/String;)V

    :catch_0
    :cond_7
    :goto_3
    return-void
.end method

.method synthetic lambda$startCoop$14$ru-stalker-ts-GameActivity(ZLjava/lang/String;I)V
    .locals 8

    .line 909
    sget-object v0, Lru/stalker/ts/GameActivity;->coopState:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    sget v0, Lru/stalker/ts/GameActivity;->coopGuests:I

    if-eq p3, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 910
    :goto_1
    sput-object p2, Lru/stalker/ts/GameActivity;->coopState:Ljava/lang/String;

    .line 911
    sput p3, Lru/stalker/ts/GameActivity;->coopGuests:I

    .line 913
    const-string v3, "\u041e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u044b\u0442"

    if-nez p1, :cond_3

    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "\u0411\u043e\u0435\u0446"

    invoke-virtual {p2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    if-lez p3, :cond_3

    :cond_2
    move v1, v2

    :cond_3
    if-nez p1, :cond_4

    .line 914
    iget-boolean v4, p0, Lru/stalker/ts/GameActivity;->coopRelayOpen:Z

    if-eq v1, v4, :cond_4

    .line 915
    iput-boolean v1, p0, Lru/stalker/ts/GameActivity;->coopRelayOpen:Z

    .line 916
    iget-object v1, p0, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v1, :cond_4

    .line 917
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_4
    if-eqz v0, :cond_5

    .line 920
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

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    .line 921
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "\u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " (\u0431\u043e\u0439\u0446\u043e\u0432 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/CoopLog;->ev(Ljava/lang/String;)V

    .line 926
    :cond_5
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v4, 0x0

    if-eqz v0, :cond_9

    if-nez p1, :cond_6

    if-nez p3, :cond_9

    .line 927
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 928
    iget-wide v6, p0, Lru/stalker/ts/GameActivity;->coopNoRelaySince:J

    cmp-long p3, v6, v4

    if-nez p3, :cond_7

    iput-wide v0, p0, Lru/stalker/ts/GameActivity;->coopNoRelaySince:J

    goto :goto_3

    .line 929
    :cond_7
    iget-boolean p3, p0, Lru/stalker/ts/GameActivity;->coopNoRelayTold:Z

    if-nez p3, :cond_b

    iget-wide v3, p0, Lru/stalker/ts/GameActivity;->coopNoRelaySince:J

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x4e20

    cmp-long p3, v0, v3

    if-lez p3, :cond_b

    .line 930
    iput-boolean v2, p0, Lru/stalker/ts/GameActivity;->coopNoRelayTold:Z

    if-eqz p1, :cond_8

    .line 931
    const-string p3, "\u041e\u0442\u0440\u044f\u0434: \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u043a \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0443 \u043d\u0435 \u0432\u043e\u0439\u0442\u0438. "

    goto :goto_2

    .line 932
    :cond_8
    const-string p3, "\u041e\u0442\u0440\u044f\u0434: \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u0431\u043e\u0439\u0446\u044b \u043d\u0435 \u0441\u043c\u043e\u0433\u0443\u0442 \u0432\u043e\u0439\u0442\u0438. "

    :goto_2
    const-string v0, "\u041e\u0442\u0440\u044f\u0434 \u0438\u0434\u0451\u0442 \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e, \u00ab\u0427\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441\u00bb \u0435\u043c\u0443 \u043d\u0435 \u043f\u043e\u043c\u043e\u0433\u0430\u0435\u0442: \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0443\u044e \u0441\u0435\u0442\u044c \u0438\u043b\u0438 \u0412\u041f\u041d."

    invoke-virtual {p3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 934
    new-instance v0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0, p3}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda38;-><init>(Lru/stalker/ts/GameActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/ts/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_3

    .line 936
    :cond_9
    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "\u0412 \u043e\u0442\u0440\u044f\u0434\u0435"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    if-lez p3, :cond_b

    :cond_a
    iput-wide v4, p0, Lru/stalker/ts/GameActivity;->coopNoRelaySince:J

    :cond_b
    :goto_3
    const/4 p3, 0x0

    .line 940
    const-string v0, "\u0421\u0432\u044f\u0437\u044c \u0441 \u043e\u0442\u0440\u044f\u0434\u043e\u043c \u043f\u043e\u0442\u0435\u0440\u044f\u043d\u0430"

    if-nez p1, :cond_c

    goto :goto_5

    .line 941
    :cond_c
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443 \u0438 \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f (\u0438\u043b\u0438 \u0435\u0451 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u0430) \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d. \u041a\u043e\u0433\u0434\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u043d\u043e\u0432\u0430 \u0431\u0443\u0434\u0435\u0442 \u0432 \u0417\u043e\u043d\u0435, \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb."

    if-eqz v1, :cond_e

    iget-boolean p3, p0, Lru/stalker/ts/GameActivity;->coopHostAway:Z

    if-eqz p3, :cond_d

    :goto_4
    move-object p3, v2

    goto :goto_5

    :cond_d
    const-string p3, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b \u0438\u043b\u0438 \u043f\u0440\u043e\u043f\u0430\u043b\u0430 \u0441\u0432\u044f\u0437\u044c \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    goto :goto_5

    .line 942
    :cond_e
    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0437\u0430\u043a\u0440\u044b\u0442"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-boolean p3, p0, Lru/stalker/ts/GameActivity;->coopHostAway:Z

    if-eqz p3, :cond_f

    goto :goto_4

    .line 943
    :cond_f
    const-string p3, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430 \u043d\u0435\u0442 \u0432 \u0417\u043e\u043d\u0435 \u0443\u0436\u0435 \u0442\u0440\u0438 \u043c\u0438\u043d\u0443\u0442\u044b \u2014 \u043e\u0442\u0440\u044f\u0434 \u043d\u0435 \u0434\u043e\u0436\u0434\u0430\u043b\u0441\u044f \u0435\u0433\u043e. \u0412\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb, \u043a\u043e\u0433\u0434\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442 \u0438\u0433\u0440\u0443."

    goto :goto_5

    .line 944
    :cond_10
    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0443\u0436\u0435 \u043f\u043e\u043b\u043d\u044b\u0439"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const-string p3, "\u0412 \u043e\u0442\u0440\u044f\u0434\u0435 \u0443\u0436\u0435 \u0442\u0440\u0438 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u2014 \u043c\u0435\u0441\u0442 \u043d\u0435\u0442."

    goto :goto_5

    .line 945
    :cond_11
    const-string v1, "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043e\u0442\u0440\u044f\u0434\u0443"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    iget-boolean p3, p0, Lru/stalker/ts/GameActivity;->coopHostAway:Z

    if-eqz p3, :cond_12

    goto :goto_4

    .line 946
    :cond_12
    const-string p3, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u043a\u0440\u044b\u043b \u044d\u0442\u043e\u0442 \u043e\u0442\u0440\u044f\u0434: \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b, \u0440\u0430\u0441\u043f\u0443\u0441\u0442\u0438\u043b \u0435\u0433\u043e \u0438\u043b\u0438 \u0441\u043e\u0431\u0440\u0430\u043b \u043d\u043e\u0432\u044b\u0439. \u0412\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb (\u00ab\u041e\u0442\u0440\u044f\u0434\u00bb \u2014 \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u0435 \u043e\u0442\u0440\u044f\u0434\u044b) \u0438\u043b\u0438 \u043f\u043e \u043d\u043e\u0432\u043e\u043c\u0443 \u043f\u0440\u0438\u0433\u043b\u0430\u0448\u0435\u043d\u0438\u044e \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430."

    .line 949
    :cond_13
    :goto_5
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_14

    if-eqz p1, :cond_14

    .line 952
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda39;

    invoke-direct {p2, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda39;-><init>(Lru/stalker/ts/GameActivity;)V

    const-string p3, "coop-follow"

    invoke-direct {p1, p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 979
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_14
    if-eqz p3, :cond_15

    .line 982
    invoke-direct {p0, p3}, Lru/stalker/ts/GameActivity;->coopEnded(Ljava/lang/String;)V

    :cond_15
    return-void
.end method

.method synthetic lambda$startCoop$17$ru-stalker-ts-GameActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/io/File;Lru/stalker/ts/CoopTunnel;)V
    .locals 19

    .line 0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v9, p5

    if-nez v1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    .line 1021
    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-static {v0, v2}, Lru/stalker/ts/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 1022
    const-string v11, "host"

    move-object/from16 v1, p2

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 1023
    :catch_0
    :cond_1
    :goto_1
    iget-boolean v1, v0, Lru/stalker/ts/GameActivity;->coopSocialStop:Z

    const-string v13, "coop"

    const/4 v14, 0x1

    if-nez v1, :cond_14

    .line 1024
    invoke-direct {v0}, Lru/stalker/ts/GameActivity;->coopAwayLong()Z

    move-result v15

    .line 1025
    iget-boolean v1, v0, Lru/stalker/ts/GameActivity;->coopRelayOpen:Z

    const-wide/16 v16, 0x0

    const/4 v2, 0x0

    if-eqz v12, :cond_4

    move v3, v1

    .line 1028
    :try_start_0
    const-string v1, "action"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    move v4, v2

    :try_start_1
    const-string v2, "beat"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_5

    move v5, v3

    :try_start_2
    const-string v3, "room"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    move v6, v5

    :try_start_3
    const-string v5, "ready"

    iget-boolean v7, v0, Lru/stalker/ts/GameActivity;->coopRelayOpen:Z

    if-eqz v7, :cond_2

    if-nez v15, :cond_2

    move v7, v14

    goto :goto_2

    :cond_2
    move v7, v4

    :goto_2
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    move v8, v6

    move-object v6, v7

    :try_start_4
    const-string v7, "away"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move-object/from16 p2, v5

    :try_start_5
    iget-wide v4, v0, Lru/stalker/ts/GameActivity;->coopStoppedAt:J

    cmp-long v4, v4, v16

    if-eqz v4, :cond_3

    move v4, v14

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    .line 1029
    :goto_3
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    move-object/from16 v5, p2

    move/from16 v18, v8

    const/4 v10, 0x0

    move-object v8, v4

    move-object/from16 v4, p3

    :try_start_6
    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v1

    .line 1028
    invoke-static {v1}, Lru/stalker/ts/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v13, v1}, Lru/stalker/ts/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/ts/ShopApi$Reply;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_7

    goto :goto_5

    :catch_1
    move-object/from16 v4, p3

    move/from16 v18, v8

    const/4 v10, 0x0

    goto :goto_5

    :catch_2
    move v10, v4

    move/from16 v18, v8

    goto :goto_4

    :catch_3
    move v10, v4

    move/from16 v18, v6

    goto :goto_4

    :catch_4
    move v10, v4

    move/from16 v18, v5

    goto :goto_4

    :catch_5
    move/from16 v18, v3

    move v10, v4

    :goto_4
    move-object/from16 v4, p3

    goto :goto_5

    :catch_6
    move-object/from16 v4, p3

    move v10, v2

    move/from16 v18, v3

    goto :goto_5

    :cond_4
    move-object/from16 v4, p3

    move/from16 v18, v1

    move v10, v2

    .line 1033
    :catch_7
    :goto_5
    :try_start_7
    invoke-static {v0}, Lru/stalker/ts/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "coop?me="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&g=ts"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/ts/SocialApi;->get(Ljava/lang/String;)Lru/stalker/ts/ShopApi$Reply;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 1034
    invoke-virtual {v1}, Lru/stalker/ts/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, v1, Lru/stalker/ts/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "mine"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_6

    :cond_5
    const/4 v2, 0x0

    :goto_6
    if-eqz v2, :cond_6

    if-eqz p4, :cond_6

    .line 1035
    invoke-static {v2, v9}, Lru/stalker/ts/GameActivity;->writeMpRanks(Lorg/json/JSONObject;Ljava/io/File;)V

    :cond_6
    if-eqz v2, :cond_8

    .line 1037
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_8

    .line 1038
    const-string v5, "portrait"

    const-string v6, "nick"

    if-eqz v3, :cond_7

    :try_start_8
    sget-object v7, Lru/stalker/ts/GameActivity;->coopPortraits:Ljava/util/Map;

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v5, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v7, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1039
    :cond_7
    const-string v3, "members"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_8

    move v7, v10

    .line 1040
    :goto_7
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_8

    .line 1041
    sget-object v8, Lru/stalker/ts/GameActivity;->coopPortraits:Ljava/util/Map;

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10, v5, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v8, v13, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    const/4 v10, 0x0

    goto :goto_7

    :cond_8
    if-nez v12, :cond_d

    if-eqz v1, :cond_d

    .line 1043
    invoke-virtual {v1}, Lru/stalker/ts/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_d

    if-eqz v2, :cond_9

    .line 1045
    const-string v1, "id"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    move v1, v14

    goto :goto_8

    :cond_9
    const/4 v1, 0x0

    :goto_8
    if-eqz v1, :cond_a

    .line 1046
    const-string v3, "hostAway"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    move v2, v14

    goto :goto_9

    :cond_a
    const/4 v2, 0x0

    .line 1047
    :goto_9
    invoke-virtual/range {p6 .. p6}, Lru/stalker/ts/CoopTunnel;->quietMs()J

    move-result-wide v5

    if-eqz v2, :cond_c

    cmp-long v3, v5, v16

    if-lez v3, :cond_b

    const-wide/16 v7, 0xbb8

    cmp-long v3, v5, v7

    if-ltz v3, :cond_c

    .line 1049
    :cond_b
    invoke-direct {v0, v14}, Lru/stalker/ts/GameActivity;->coopHostAwaySeen(Z)V

    goto :goto_a

    :cond_c
    if-eqz v1, :cond_d

    if-nez v2, :cond_d

    const/4 v10, 0x0

    .line 1050
    invoke-direct {v0, v10}, Lru/stalker/ts/GameActivity;->coopHostAwaySeen(Z)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :cond_d
    :goto_a
    const/4 v2, 0x0

    :goto_b
    const/16 v1, 0x3c

    if-ge v2, v1, :cond_1

    .line 1053
    iget-boolean v1, v0, Lru/stalker/ts/GameActivity;->coopSocialStop:Z

    if-nez v1, :cond_1

    const-wide/16 v5, 0x3e8

    .line 1055
    :try_start_9
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_0

    if-eqz p4, :cond_e

    .line 1059
    rem-int/lit8 v1, v2, 0x5

    const/4 v3, 0x4

    if-ne v1, v3, :cond_e

    const/4 v10, 0x0

    invoke-static {v4, v9, v10}, Lru/stalker/ts/SocialApi;->sendMp(Ljava/lang/String;Ljava/io/File;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/ts/GameActivity;->mpCredited(Lorg/json/JSONObject;)V

    :cond_e
    if-eqz v12, :cond_11

    .line 1061
    invoke-direct {v0}, Lru/stalker/ts/GameActivity;->coopAwayLong()Z

    move-result v1

    if-eq v1, v15, :cond_f

    goto/16 :goto_1

    .line 1063
    :cond_f
    iget-boolean v1, v0, Lru/stalker/ts/GameActivity;->coopRelayOpen:Z

    move/from16 v3, v18

    if-eq v1, v3, :cond_10

    goto/16 :goto_1

    :cond_10
    const/4 v10, 0x0

    goto :goto_d

    :cond_11
    move/from16 v3, v18

    .line 1065
    invoke-virtual/range {p6 .. p6}, Lru/stalker/ts/CoopTunnel;->quietMs()J

    move-result-wide v5

    .line 1066
    iget-boolean v1, v0, Lru/stalker/ts/GameActivity;->coopHostAway:Z

    if-eqz v1, :cond_12

    cmp-long v1, v5, v16

    if-lez v1, :cond_12

    const-wide/16 v7, 0x7d0

    cmp-long v1, v5, v7

    if-gez v1, :cond_12

    const/4 v10, 0x0

    invoke-direct {v0, v10}, Lru/stalker/ts/GameActivity;->coopHostAwaySeen(Z)V

    goto :goto_c

    :cond_12
    const/4 v10, 0x0

    :goto_c
    const/16 v1, 0x9

    if-lt v2, v1, :cond_13

    .line 1067
    iget-boolean v1, v0, Lru/stalker/ts/GameActivity;->coopHostAway:Z

    if-nez v1, :cond_1

    const-wide/16 v7, 0x1770

    cmp-long v1, v5, v7

    if-lez v1, :cond_13

    goto/16 :goto_1

    :cond_13
    :goto_d
    add-int/lit8 v2, v2, 0x1

    move/from16 v18, v3

    goto :goto_b

    :cond_14
    move-object/from16 v4, p3

    if-eqz p4, :cond_15

    .line 1071
    invoke-static {v4, v9, v14}, Lru/stalker/ts/SocialApi;->sendMp(Ljava/lang/String;Ljava/io/File;Z)Lorg/json/JSONObject;

    .line 1073
    :cond_15
    :try_start_a
    const-string v1, "action"

    const-string v2, "leave"

    const-string v3, "room"

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/ts/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v13, v1}, Lru/stalker/ts/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/ts/ShopApi$Reply;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    :catch_9
    return-void
.end method

.method synthetic lambda$watchDisplaySwitch$29$ru-stalker-ts-GameActivity(ILandroid/content/SharedPreferences;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1572
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeMenuState()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move v1, v0

    :goto_0
    if-nez v1, :cond_4

    .line 1574
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/16 v1, 0x19

    if-ge p1, v1, :cond_1

    goto :goto_2

    .line 1578
    :cond_1
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/16 v0, 0x258

    if-ge p1, v0, :cond_3

    add-int/lit8 p1, p1, 0x1

    .line 1579
    invoke-direct {p0, p2, p1}, Lru/stalker/ts/GameActivity;->watchDisplaySwitch(Landroid/content/SharedPreferences;I)V

    :cond_3
    :goto_1
    return-void

    .line 1575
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

.method public loadLibraries()V
    .locals 12

    .line 31
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->loadLibraries()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 33
    const-class v2, Lru/stalker/ts/GameActivity;

    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v6, v2, v5

    .line 34
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isNative(I)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "nativeBindTs"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_2

    .line 35
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "("

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v9, v8

    move v10, v4

    :goto_1
    if-ge v10, v9, :cond_1

    aget-object v11, v8, v10

    invoke-static {v11}, Lru/stalker/ts/GameActivity;->tsSig(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 37
    :cond_1
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v8, 0x29

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/ts/GameActivity;->tsSig(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 39
    :cond_3
    new-array v2, v4, [Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-static {v0, v1}, Lru/stalker/ts/GameActivity;->nativeBindTs([Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12

    .line 550
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/ts/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "coc_mode"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lru/stalker/ts/CocFiles;->chosen:Z

    .line 554
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "ui_render"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 555
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v5, "gpu"

    invoke-virtual {v3, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    .line 556
    const-string v6, "Adreno"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    :cond_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->isAdreno()Z

    move-result v6

    if-eqz v6, :cond_2

    :cond_1
    move v6, v5

    goto :goto_0

    :cond_2
    move v6, v4

    .line 557
    :goto_0
    const-string v7, "sw"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "hw"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v6, :cond_3

    goto :goto_1

    :cond_3
    move v2, v4

    goto :goto_2

    :cond_4
    :goto_1
    move v2, v5

    :goto_2
    if-nez v2, :cond_5

    .line 559
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    const/high16 v7, 0x1000000

    invoke-virtual {v6, v7, v7}, Landroid/view/Window;->setFlags(II)V

    .line 562
    :cond_5
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    const-string v7, "crash_file"

    invoke-virtual {v6, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 564
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v7

    .line 565
    new-instance v8, Ljava/io/File;

    const-string v9, "activity.txt"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v8, Lru/stalker/ts/GameActivity;->activityLog:Ljava/io/File;

    .line 566
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 569
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 570
    invoke-static {v6}, Lru/stalker/ts/GameActivity;->installJavaCrashHandler(Ljava/lang/String;)V

    .line 572
    :try_start_0
    const-string v8, "XRAY_EARLY_LOG"

    new-instance v9, Ljava/io/File;

    const-string v10, "early.txt"

    invoke-direct {v9, v7, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 575
    const-string v8, "XRAY_TEX_CACHE"

    new-instance v9, Ljava/io/File;

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getCacheDir()Ljava/io/File;

    move-result-object v10

    const-string v11, "ts_textures"

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 576
    const-string v8, "XRAY_FRAME_TRACE"

    new-instance v9, Ljava/io/File;

    const-string v10, "frame_trace.txt"

    invoke-direct {v9, v7, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 577
    new-instance v8, Ljava/io/File;

    const-string v9, "status.txt"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 578
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 579
    const-string v9, "XRAY_STATUS_FILE"

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 580
    new-instance v8, Ljava/io/File;

    const-string v9, "hang.txt"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 581
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 582
    const-string v9, "XRAY_HANG_FILE"

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 583
    new-instance v8, Ljava/io/File;

    const-string v9, "signals.txt"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 584
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 585
    const-string v9, "XRAY_SIGNAL_LOG"

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 587
    new-instance v8, Ljava/io/File;

    const-string v9, "stages.txt"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 588
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 589
    const-string v9, "XRAY_STAGES_FILE"

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 590
    new-instance v8, Ljava/io/File;

    const-string v9, "perf.txt"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 591
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 592
    const-string v9, "XRAY_PERF_FILE"

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 593
    iput-object v8, p0, Lru/stalker/ts/GameActivity;->perfFile:Ljava/io/File;

    .line 594
    invoke-static {p0, v7}, Lru/stalker/ts/Telemetry;->start(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 596
    :catch_0
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "create, software ui="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", gpu="

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    .line 598
    :cond_6
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "width"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v7, "height"

    invoke-virtual {v3, v7, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    if-eqz v6, :cond_7

    .line 600
    :try_start_1
    const-string v8, "XRAY_CRASH_FILE"

    invoke-static {v8, v6, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_7
    if-eqz v6, :cond_8

    .line 602
    const-string v8, "ALSOFT_LOGFILE"

    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    const-string v10, "openal.txt"

    invoke-direct {v9, v6, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 605
    const-string v6, "ALSOFT_LOGLEVEL"

    const-string v8, "3"

    invoke-static {v6, v8, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 607
    :cond_8
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    const-string v8, "fsltx"

    invoke-virtual {v6, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_9

    .line 608
    const-string v8, "XRAY_FSLTX"

    invoke-static {v8, v6, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 609
    :cond_9
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    const-string v8, "ovlm"

    invoke-virtual {v6, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_a

    .line 610
    const-string v8, "XRAY_OVLM"

    invoke-static {v8, v6, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 616
    :cond_a
    const-string v6, "SDL_JOYSTICK_HIDAPI"

    const-string v8, "0"

    invoke-static {v6, v8, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 617
    const-string v6, "SDL_ANDROID_BUFFER_WIDTH"

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 618
    const-string v6, "SDL_ANDROID_BUFFER_HEIGHT"

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 621
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    const-string v8, "audio_drivers"

    invoke-virtual {v6, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_b

    .line 622
    const-string v8, "ALSOFT_DRIVERS"

    invoke-static {v8, v6, v5}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_b
    if-lez v2, :cond_c

    if-lez v3, :cond_c

    move v2, v5

    goto :goto_3

    :cond_c
    move v2, v4

    .line 624
    :goto_3
    sput-boolean v2, Lorg/libsdl/app/SDLSurface;->sReportSurfaceAsDevice:Z

    .line 625
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x480

    invoke-virtual {v2, v3}, Landroid/view/Window;->addFlags(I)V

    .line 626
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    const/4 v6, 0x3

    const/16 v8, 0x1e

    if-lt v2, v3, :cond_e

    .line 627
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 628
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v8, :cond_d

    move v3, v6

    goto :goto_4

    :cond_d
    move v3, v5

    .line 630
    :goto_4
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 631
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 633
    :cond_e
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onCreate(Landroid/os/Bundle;)V

    .line 634
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v8, :cond_f

    .line 635
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 636
    iput v6, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 637
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 639
    :cond_f
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->hideBars()V

    .line 640
    sget-boolean p1, Lru/stalker/ts/GameActivity;->mBrokenLibraries:Z

    if-nez p1, :cond_14

    sget-object p1, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-nez p1, :cond_10

    goto/16 :goto_6

    .line 643
    :cond_10
    sget-object p1, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2}, Lorg/libsdl/app/SDLSurface;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v7, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 646
    sget-object v2, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    new-instance v6, Lru/stalker/ts/GameActivity$6;

    invoke-direct {v6, p0, p1}, Lru/stalker/ts/GameActivity$6;-><init>(Lru/stalker/ts/GameActivity;I)V

    invoke-virtual {v2, v6}, Lorg/libsdl/app/SDLSurface;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 666
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeControls()V

    .line 667
    invoke-virtual {p0, v0, v1}, Lru/stalker/ts/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v2, "squad_hud"

    invoke-interface {p1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    const/4 v2, -0x2

    if-eqz p1, :cond_11

    .line 668
    new-instance p1, Lru/stalker/ts/SquadHud;

    new-instance v6, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda14;

    invoke-direct {v6, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-direct {p1, p0, v6}, Lru/stalker/ts/SquadHud;-><init>(Landroid/content/Context;Lru/stalker/ts/SquadHud$Gate;)V

    iput-object p1, p0, Lru/stalker/ts/GameActivity;->squadHud:Lru/stalker/ts/SquadHud;

    .line 670
    sget-object p1, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v6, p0, Lru/stalker/ts/GameActivity;->squadHud:Lru/stalker/ts/SquadHud;

    new-instance v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v7, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 671
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->squadHud:Lru/stalker/ts/SquadHud;

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->fpsCounterOn()Z

    move-result v6

    invoke-virtual {p1, v6}, Lru/stalker/ts/SquadHud;->setFpsCounter(Z)V

    .line 672
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->squadHud:Lru/stalker/ts/SquadHud;

    invoke-virtual {p1}, Lru/stalker/ts/SquadHud;->start()V

    .line 673
    new-instance p1, Lru/stalker/ts/CoopChat;

    iget-object v6, p0, Lru/stalker/ts/GameActivity;->squadHud:Lru/stalker/ts/SquadHud;

    new-instance v7, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda15;

    invoke-direct {v7, p0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-direct {p1, p0, v6, v7}, Lru/stalker/ts/CoopChat;-><init>(Landroid/content/Context;Lru/stalker/ts/SquadHud;Lru/stalker/ts/CoopChat$Gate;)V

    .line 675
    sget-object v6, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    new-instance v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v7, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v6, p1, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 676
    invoke-virtual {p1}, Lru/stalker/ts/CoopChat;->start()V

    .line 677
    iput-object p1, p0, Lru/stalker/ts/GameActivity;->coopChat:Lru/stalker/ts/CoopChat;

    .line 679
    :cond_11
    invoke-virtual {p0, v0, v1}, Lru/stalker/ts/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "touch_windows_on"

    invoke-interface {p1, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_12

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeTalk()V

    .line 680
    :cond_12
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeLegend()V

    .line 681
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeLive()V

    .line 682
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeFallen()V

    .line 683
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeArena()V

    .line 684
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->makeHelp()V

    .line 685
    sget-object p1, Lru/stalker/ts/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {p1}, Lorg/libsdl/app/SDLSurface;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    new-instance v0, Lru/stalker/ts/GameActivity$7;

    invoke-direct {v0, p0}, Lru/stalker/ts/GameActivity$7;-><init>(Lru/stalker/ts/GameActivity;)V

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 693
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lru/stalker/ts/TouchControls;->setVisibility(I)V

    .line 696
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 697
    const-string p1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026 \u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043d\u044f\u0442\u044c \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043c\u0438\u043d\u0443\u0442 \u2014 \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443"

    invoke-virtual {v10, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x33172340

    .line 698
    invoke-virtual {v10, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v0, 0x41500000    # 13.0f

    .line 699
    invoke-virtual {v10, p1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p1, 0x11

    .line 700
    invoke-virtual {v10, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x3f800000    # 1.0f

    const/high16 v0, -0x1000000

    const/high16 v1, 0x40800000    # 4.0f

    const/4 v6, 0x0

    .line 701
    invoke-virtual {v10, v1, v6, p1, v0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 703
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p1, v3, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xc

    .line 705
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 706
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 707
    :try_start_2
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v10, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 709
    :catchall_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 710
    new-instance v11, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v11, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 711
    new-instance v6, Lru/stalker/ts/GameActivity$8;

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lru/stalker/ts/GameActivity$8;-><init>(Lru/stalker/ts/GameActivity;JLandroid/widget/TextView;Landroid/os/Handler;)V

    const-wide/16 v0, 0x5dc

    invoke-virtual {v11, v6, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 725
    :try_start_3
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_5

    .line 726
    :catch_2
    const-string p1, ""

    .line 727
    :goto_5
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "reports"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v5, :cond_13

    move v4, v5

    .line 728
    :cond_13
    sget-object v0, Lru/stalker/ts/GameActivity;->mLayout:Landroid/view/ViewGroup;

    new-instance v1, Lru/stalker/ts/BetaCredits;

    invoke-direct {v1, p0, p1, v4}, Lru/stalker/ts/BetaCredits;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p1, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 729
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->setupShop()V

    .line 730
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->setupLayoutChip()V

    .line 731
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->startCoop()V

    return-void

    :cond_14
    :goto_6
    move-object v7, p0

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 2092
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->showUiAfterShot()V

    .line 2093
    const-string v0, "onDestroy"

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    .line 2094
    invoke-static {}, Lru/stalker/ts/VoiceChat;->stopAll()V

    .line 2095
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coop:Lru/stalker/ts/CoopTunnel;

    if-eqz v0, :cond_2

    .line 2096
    invoke-static {p0}, Lru/stalker/ts/CoopKeepAlive;->stop(Landroid/content/Context;)V

    .line 2097
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coop:Lru/stalker/ts/CoopTunnel;

    invoke-virtual {v0}, Lru/stalker/ts/CoopTunnel;->stop()V

    .line 2098
    iget-boolean v0, p0, Lru/stalker/ts/GameActivity;->coopEnding:Z

    if-eqz v0, :cond_0

    const-string v0, "\u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0438\u0433\u0440\u043e\u043a \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b"

    goto :goto_0

    :cond_1
    const-string v0, "\u043e\u043a\u043d\u043e \u0438\u0433\u0440\u044b \u0437\u0430\u043a\u0440\u044b\u0442\u043e \u0441\u0438\u0441\u0442\u0435\u043c\u043e\u0439"

    :goto_0
    invoke-static {v0}, Lru/stalker/ts/CoopLog;->finish(Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x1

    .line 2100
    iput-boolean v0, p0, Lru/stalker/ts/GameActivity;->coopSocialStop:Z

    .line 2101
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v0, :cond_3

    .line 2102
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 2104
    :try_start_0
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coopSocial:Ljava/lang/Thread;

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2108
    :catch_0
    :cond_3
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->coopChat:Lru/stalker/ts/CoopChat;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lru/stalker/ts/CoopChat;->stop()V

    .line 2109
    :cond_4
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->squadHud:Lru/stalker/ts/SquadHud;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lru/stalker/ts/SquadHud;->stop()V

    .line 2110
    :cond_5
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->fallen:Lru/stalker/ts/FallenPlaque;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lru/stalker/ts/FallenPlaque;->stop()V

    .line 2111
    :cond_6
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->helpCall:Lru/stalker/ts/HelpCall;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lru/stalker/ts/HelpCall;->stop()V

    .line 2112
    :cond_7
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->talk:Lru/stalker/ts/TalkOverlay;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lru/stalker/ts/TalkOverlay;->stop()V

    .line 2113
    :cond_8
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->inv:Lru/stalker/ts/InvOverlay;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lru/stalker/ts/InvOverlay;->stop()V

    .line 2114
    :cond_9
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onDestroy()V

    .line 2117
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public onLowMemory()V
    .locals 1

    .line 1950
    const-string v0, "onLowMemory"

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onLowMemory()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 1965
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->showUiAfterShot()V

    .line 1966
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->liveLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1967
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->liveHud:Lru/stalker/ts/LiveHud;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/ts/LiveHud;->stop()V

    .line 1968
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->arenaHud:Lru/stalker/ts/ArenaHud;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/ts/ArenaHud;->stop()V

    .line 1969
    :cond_1
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->warHud:Lru/stalker/ts/WarHud;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/ts/WarHud;->stop()V

    .line 1970
    :cond_2
    const-string v0, "onPause"

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->paceLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-string v0, "pause"

    invoke-static {v0}, Lru/stalker/ts/Telemetry;->sampleAsync(Ljava/lang/String;)V

    invoke-static {}, Lru/stalker/ts/Presence;->stop()V

    invoke-static {}, Lru/stalker/ts/SocialApi;->stopPresence()V

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->legendLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1971
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->hapticLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1972
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->medalLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1973
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 1660
    const-string v0, "onResume"

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    .line 1661
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onResume()V

    .line 1662
    iget v0, p0, Lru/stalker/ts/GameActivity;->audioResumeCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lru/stalker/ts/GameActivity;->audioResumeCount:I

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->watchAudioRoute()V

    goto :goto_0

    .line 1663
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeAudioRouteChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1664
    :catchall_0
    :goto_0
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->preferMaxRefresh()V

    .line 1665
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->paceLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1666
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->fpsAuto(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->paceLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1667
    :cond_1
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->readVibro()V

    .line 1668
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->hapticLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1669
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->hapticLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1670
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->medalLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1671
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->medalLoop:Ljava/lang/Runnable;

    const-wide/32 v2, 0x15f90

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1672
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->shop:Lru/stalker/ts/ShopPage;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/ts/ShopPage;->onResume()V

    .line 1675
    :cond_2
    :try_start_1
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getPackageName()Ljava/lang/String;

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

    .line 1676
    :goto_1
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "install_id"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v2

    :goto_2
    invoke-static {v1, v0}, Lru/stalker/ts/Presence;->start(Ljava/lang/String;Ljava/lang/String;)V

    .line 1678
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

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

    .line 1679
    :cond_5
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_4
    invoke-static {p0, v2}, Lru/stalker/ts/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    if-eqz v0, :cond_6

    .line 1680
    new-instance v1, Ljava/io/File;

    const-string v2, "stats.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lru/stalker/ts/SocialApi;->statsFile:Ljava/io/File;

    .line 1681
    :cond_6
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->perfFile:Ljava/io/File;

    .line 1682
    new-instance v1, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, v0}, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda35;-><init>(Ljava/io/File;)V

    const-string v0, "game"

    invoke-static {v0, v1}, Lru/stalker/ts/SocialApi;->startPresence(Ljava/lang/String;Lru/stalker/ts/SocialApi$LevelSource;)V

    .line 1683
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->legendLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1684
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->legendBanner:Lru/stalker/ts/LegendBanner;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->legendLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1685
    :cond_7
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->liveLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1686
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->liveHud:Lru/stalker/ts/LiveHud;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lru/stalker/ts/LiveHud;->start()V

    iget-object v0, p0, Lru/stalker/ts/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ts/GameActivity;->liveLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1687
    :cond_8
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->arenaHud:Lru/stalker/ts/ArenaHud;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lru/stalker/ts/ArenaHud;->start()V

    .line 1688
    :cond_9
    iget-object v0, p0, Lru/stalker/ts/GameActivity;->warHud:Lru/stalker/ts/WarHud;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lru/stalker/ts/WarHud;->start()V

    :cond_a
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 743
    invoke-virtual {p0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "coop_role"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lru/stalker/ts/GameActivity;->mHasFocus:Z

    .line 744
    :cond_0
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onStart()V

    .line 745
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->coopHostBack()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 2017
    const-string v0, "onStop"

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onStop()V

    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->coopHostStopped()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 2

    .line 1946
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onTrimMemory "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    .line 1947
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "trim "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/Telemetry;->sampleAsync(Ljava/lang/String;)V

    .line 1948
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onTrimMemory(I)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    .line 2045
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "focus "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->note(Ljava/lang/String;)V

    .line 2046
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 2047
    invoke-direct {p0}, Lru/stalker/ts/GameActivity;->hideBars()V

    :cond_0
    if-nez p1, :cond_1

    .line 2048
    iget-object p1, p0, Lru/stalker/ts/GameActivity;->controls:Lru/stalker/ts/TouchControls;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lru/stalker/ts/TouchControls;->releaseAll()V

    :cond_1
    return-void
.end method

.method public setOrientationBis(IIZLjava/lang/String;)V
    .locals 0

    return-void
.end method
