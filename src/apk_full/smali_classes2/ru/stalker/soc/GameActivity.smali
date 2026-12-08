.class public Lru/stalker/soc/GameActivity;
.super Lorg/libsdl/app/SDLActivity;
.source "GameActivity.java"


# static fields
.field private static final COOP_AWAY_MS:J = 0x2bf20L

.field private static final COOP_HOST_CLOSED:Ljava/lang/String; = "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443 \u0438 \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f (\u0438\u043b\u0438 \u0435\u0451 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u0430) \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d. \u041a\u043e\u0433\u0434\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u043d\u043e\u0432\u0430 \u0431\u0443\u0434\u0435\u0442 \u0432 \u0417\u043e\u043d\u0435, \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb."

.field private static final GAME_TITLE:Ljava/lang/String; = "\u0422\u0415\u041d\u042c \u0427\u0415\u0420\u041d\u041e\u0411\u042b\u041b\u042f"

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

.field private arenaHud:Lru/stalker/soc/ArenaHud;

.field private audioRouteSince:J

.field private controls:Lru/stalker/soc/TouchControls;

.field private coop:Lru/stalker/soc/CoopTunnel;

.field private coopChat:Lru/stalker/soc/CoopChat;

.field private volatile coopEnding:Z

.field private volatile coopHostAway:Z

.field private volatile coopNoRelaySince:J

.field private volatile coopNoRelayTold:Z

.field private volatile coopRelayOpen:Z

.field private volatile coopSocial:Ljava/lang/Thread;

.field private volatile coopSocialStop:Z

.field private volatile coopStoppedAt:J

.field private ctrlPanel:Lru/stalker/soc/ControlsPanel;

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

.field private fallen:Lru/stalker/soc/FallenPlaque;

.field private fetching:Z

.field private final hapticLoop:Ljava/lang/Runnable;

.field private haptics:Lru/stalker/soc/Haptics;

.field private helpCall:Lru/stalker/soc/HelpCall;

.field private inv:Lru/stalker/soc/InvOverlay;

.field private invShown:Z

.field private lastFetch:J

.field private lastFrame:Landroid/graphics/Bitmap;

.field private layoutChip:Landroid/widget/LinearLayout;

.field private final layoutLoop:Ljava/lang/Runnable;

.field private final layoutTick:Landroid/os/Handler;

.field private legendBanner:Lru/stalker/soc/LegendBanner;

.field private legendFile:Ljava/io/File;

.field private legendLine:Ljava/lang/String;

.field private final legendLoop:Ljava/lang/Runnable;

.field private legendN:I

.field private liveHud:Lru/stalker/soc/LiveHud;

.field private final liveIo:Ljava/util/concurrent/ExecutorService;

.field private final liveLoop:Ljava/lang/Runnable;

.field private liveN:I

.field private loadHidControls:Z

.field private final medalIo:Ljava/util/concurrent/ExecutorService;

.field private final medalLoop:Ljava/lang/Runnable;

.field private medalToast:Lru/stalker/soc/MedalToast;

.field private paceHz:I

.field private final paceLoop:Ljava/lang/Runnable;

.field private final paceTick:Landroid/os/Handler;

.field private padLastMotion:Landroid/view/MotionEvent;

.field private final padWheelHold:Ljava/lang/Runnable;

.field private padWheelKey:I

.field private padWheelOpened:Z

.field private final panelHost:Lru/stalker/soc/ControlsPanel$Host;

.field private perfFile:Ljava/io/File;

.field private resumeCount:I

.field private shop:Lru/stalker/soc/ShopPage;

.field private shopBalance:Landroid/widget/TextView;

.field private shopCache:Lru/stalker/soc/ShopPage;

.field private shopDir:Ljava/io/File;

.field private final shopIo:Ljava/util/concurrent/ExecutorService;

.field private final shopLoop:Ljava/lang/Runnable;

.field private shopPill:Landroid/view/View;

.field private shopPillAnim:Landroid/animation/ValueAnimator;

.field private shopPlate:Landroid/view/View;

.field private shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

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

.field private skipBtn:Landroid/widget/TextView;

.field private final skipLoop:Ljava/lang/Runnable;

.field private final skipTick:Landroid/os/Handler;

.field private squadHud:Lru/stalker/soc/SquadHud;

.field private final startShot:Ljava/lang/Runnable;

.field private talk:Lru/stalker/soc/TalkOverlay;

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

.field private warHud:Lru/stalker/soc/WarHud;


# direct methods
.method public static synthetic $r8$lambda$8t5z7Oanef7KHNjH7PRktmlmwvk(Lru/stalker/soc/GameActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->coopAwayLong()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$DnTDY1fgEmq7KWK0tr9Pefn97Z4(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->openControlsPanel()V

    return-void
.end method

.method public static synthetic $r8$lambda$M7ekIWK99vRlxldO9bfFyY6hljs(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeControls()V

    return-void
.end method

.method public static synthetic $r8$lambda$ZWKyYulb4kwqe21zf43jSmVH6Bk(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->captureFrame()V

    return-void
.end method

.method public static synthetic $r8$lambda$b4fAwq4AoPbVdl7jnDxgdSQdDmQ(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->showUiAfterShot()V

    return-void
.end method

.method public static synthetic $r8$lambda$uOd8aZ5hrOF6HhK9QXRzyDUyQRE(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->hideUiForShot()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetacking(Lru/stalker/soc/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/GameActivity;->acking:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetaudioRouteSince(Lru/stalker/soc/GameActivity;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/soc/GameActivity;->audioRouteSince:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetctrlPanel(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/ControlsPanel;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdelivered(Lru/stalker/soc/GameActivity;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->delivered:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfetching(Lru/stalker/soc/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/GameActivity;->fetching:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethaptics(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/Haptics;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->haptics:Lru/stalker/soc/Haptics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetinv(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/InvOverlay;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->inv:Lru/stalker/soc/InvOverlay;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetinvShown(Lru/stalker/soc/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/GameActivity;->invShown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlastFetch(Lru/stalker/soc/GameActivity;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/soc/GameActivity;->lastFetch:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlastFrame(Lru/stalker/soc/GameActivity;)Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->lastFrame:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlayoutChip(Lru/stalker/soc/GameActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlayoutTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->layoutTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendBanner(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/LegendBanner;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->legendBanner:Lru/stalker/soc/LegendBanner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendFile(Lru/stalker/soc/GameActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->legendFile:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendLine(Lru/stalker/soc/GameActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->legendLine:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlegendN(Lru/stalker/soc/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/soc/GameActivity;->legendN:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetliveHud(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/LiveHud;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->liveHud:Lru/stalker/soc/LiveHud;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetliveIo(Lru/stalker/soc/GameActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->liveIo:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetliveN(Lru/stalker/soc/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/soc/GameActivity;->liveN:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetloadHidControls(Lru/stalker/soc/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/GameActivity;->loadHidControls:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmedalIo(Lru/stalker/soc/GameActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->medalIo:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmedalToast(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/MedalToast;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->medalToast:Lru/stalker/soc/MedalToast;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpaceHz(Lru/stalker/soc/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/soc/GameActivity;->paceHz:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpaceTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetperfFile(Lru/stalker/soc/GameActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->perfFile:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopDir(Lru/stalker/soc/GameActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->shopDir:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->shopTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopView(Lru/stalker/soc/GameActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshotCatcher(Lru/stalker/soc/GameActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->shotCatcher:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshotHidden(Lru/stalker/soc/GameActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->shotHidden:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetskipBtn(Lru/stalker/soc/GameActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->skipBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetskipTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->skipTick:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstartShot(Lru/stalker/soc/GameActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->startShot:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettalk(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TalkOverlay;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->talk:Lru/stalker/soc/TalkOverlay;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettalkShown(Lru/stalker/soc/GameActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/GameActivity;->talkShown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettoAck(Lru/stalker/soc/GameActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/GameActivity;->toAck:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvibroTick(Lru/stalker/soc/GameActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/soc/GameActivity;->vibroTick:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputlegendLine(Lru/stalker/soc/GameActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/soc/GameActivity;->legendLine:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlegendN(Lru/stalker/soc/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/soc/GameActivity;->legendN:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputliveN(Lru/stalker/soc/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/soc/GameActivity;->liveN:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputloadHidControls(Lru/stalker/soc/GameActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lru/stalker/soc/GameActivity;->loadHidControls:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpaceHz(Lru/stalker/soc/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/soc/GameActivity;->paceHz:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtalkHiddenControls(Lru/stalker/soc/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/soc/GameActivity;->talkHiddenControls:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputvibroTick(Lru/stalker/soc/GameActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/soc/GameActivity;->vibroTick:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mack(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->ack()V

    return-void
.end method

.method static bridge synthetic -$$Nest$malignChip(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->alignChip()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseControlsPanel(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->closeControlsPanel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseShop(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->closeShop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfetchOrders(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->fetchOrders()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlegendReport(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->legendReport()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmakeControls(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeControls()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmodeFor(Lru/stalker/soc/GameActivity;I)Landroid/view/Display$Mode;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/GameActivity;->modeFor(I)Landroid/view/Display$Mode;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mopenControlsPanel(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->openControlsPanel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenSquadLive(Lru/stalker/soc/GameActivity;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/GameActivity;->openSquadLive(Lorg/json/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadVibro(Lru/stalker/soc/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->readVibro()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPill(Lru/stalker/soc/GameActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/GameActivity;->setPill(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mthermalHot(Lru/stalker/soc/GameActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->thermalHot()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mvibroOn(Lru/stalker/soc/GameActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->vibroOn()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smlevelFromPerf(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/soc/GameActivity;->levelFromPerf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 109
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lru/stalker/soc/GameActivity;->coopPortraits:Ljava/util/Map;

    .line 811
    const-string v0, ""

    sput-object v0, Lru/stalker/soc/GameActivity;->coopState:Ljava/lang/String;

    .line 1578
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lru/stalker/soc/GameActivity;->t0:J

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Lorg/libsdl/app/SDLActivity;-><init>()V

    .line 171
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->layoutTick:Landroid/os/Handler;

    .line 264
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->skipTick:Landroid/os/Handler;

    .line 300
    new-instance v0, Lru/stalker/soc/GameActivity$2;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$2;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->skipLoop:Ljava/lang/Runnable;

    .line 318
    new-instance v0, Lru/stalker/soc/GameActivity$3;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$3;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->layoutLoop:Ljava/lang/Runnable;

    .line 409
    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->startShot:Ljava/lang/Runnable;

    .line 410
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->shotHidden:Ljava/util/List;

    .line 413
    new-instance v0, Lru/stalker/soc/GameActivity$4;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$4;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->shotKeep:Ljava/lang/Runnable;

    .line 480
    new-instance v0, Lru/stalker/soc/GameActivity$6;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$6;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->panelHost:Lru/stalker/soc/ControlsPanel$Host;

    const/4 v0, -0x1

    .line 518
    iput v0, p0, Lru/stalker/soc/GameActivity;->talkHiddenControls:I

    .line 1244
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->delivered:Ljava/util/Set;

    .line 1245
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->toAck:Ljava/util/List;

    .line 1246
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    .line 1247
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->shopTick:Landroid/os/Handler;

    const-wide/32 v0, -0x186a0

    .line 1248
    iput-wide v0, p0, Lru/stalker/soc/GameActivity;->lastFetch:J

    .line 1303
    new-instance v0, Lru/stalker/soc/GameActivity$11;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$11;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->shopLoop:Ljava/lang/Runnable;

    .line 1690
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    .line 1691
    new-instance v0, Lru/stalker/soc/GameActivity$14;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$14;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->paceLoop:Ljava/lang/Runnable;

    .line 1752
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->legendLine:Ljava/lang/String;

    .line 1852
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->liveIo:Ljava/util/concurrent/ExecutorService;

    .line 1889
    new-instance v0, Lru/stalker/soc/GameActivity$18;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$18;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->liveLoop:Ljava/lang/Runnable;

    .line 1915
    new-instance v0, Lru/stalker/soc/GameActivity$19;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$19;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->legendLoop:Ljava/lang/Runnable;

    .line 2036
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->medalIo:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x1

    .line 2040
    iput-boolean v0, p0, Lru/stalker/soc/GameActivity;->vibro:Z

    .line 2048
    new-instance v0, Lru/stalker/soc/GameActivity$20;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$20;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->hapticLoop:Ljava/lang/Runnable;

    .line 2059
    new-instance v0, Lru/stalker/soc/GameActivity$21;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$21;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->medalLoop:Ljava/lang/Runnable;

    .line 2189
    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->padWheelHold:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$100()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$200()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$300()Lorg/libsdl/app/SDLSurface;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/soc/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    return-object v0
.end method

.method static synthetic access$400()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$500()Landroid/view/ViewGroup;
    .locals 1

    .line 20
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method private ack()V
    .locals 4

    const/4 v0, 0x1

    .line 1503
    iput-boolean v0, p0, Lru/stalker/soc/GameActivity;->acking:Z

    .line 1504
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->toAck:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1505
    invoke-static {p0}, Lru/stalker/soc/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 1506
    iget-object v2, p0, Lru/stalker/soc/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v1, v0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/GameActivity;Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private alignChip()V
    .locals 11

    .line 353
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 355
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopPlate:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopPlate:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_4

    .line 357
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopPlate:Landroid/view/View;

    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 358
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopPlate:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopPlate:Landroid/view/View;

    :goto_0
    const/4 v1, 0x2

    .line 359
    new-array v3, v1, [I

    new-array v4, v1, [I

    new-array v5, v1, [I

    .line 360
    iget-object v6, p0, Lru/stalker/soc/GameActivity;->shopPlate:Landroid/view/View;

    invoke-virtual {v6, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 361
    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 362
    iget-object v6, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 363
    aget v6, v5, v2

    int-to-float v6, v6

    iget-object v7, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getTranslationX()F

    move-result v7

    sub-float/2addr v6, v7

    const/4 v7, 0x1

    aget v5, v5, v7

    int-to-float v5, v5

    iget-object v8, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v8}, Landroid/widget/LinearLayout;->getTranslationY()F

    move-result v8

    sub-float/2addr v5, v8

    .line 364
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x41400000    # 12.0f

    mul-float/2addr v8, v9

    .line 365
    aget v9, v3, v2

    int-to-float v9, v9

    sub-float/2addr v9, v8

    iget-object v10, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v9, v10

    sub-float/2addr v9, v6

    .line 367
    aget v3, v3, v2

    int-to-float v3, v3

    sub-float/2addr v3, v8

    iget-object v10, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v3, v10

    cmpg-float v3, v3, v8

    if-gez v3, :cond_2

    aget v3, v4, v2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v9

    add-int/2addr v3, v9

    int-to-float v3, v3

    add-float/2addr v3, v8

    sub-float v9, v3, v6

    .line 368
    :cond_2
    aget v3, v4, v7

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v0, v10

    add-float/2addr v3, v0

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v10

    sub-float/2addr v3, v0

    sub-float/2addr v3, v5

    .line 370
    invoke-static {}, Lru/stalker/soc/GameActivity;->shopRight()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 371
    aget v0, v4, v2

    int-to-float v0, v0

    sub-float v9, v0, v6

    .line 372
    aget v0, v4, v7

    int-to-float v0, v0

    sub-float/2addr v0, v8

    iget-object v3, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v0, v3

    sub-float v3, v0, v5

    .line 375
    :cond_3
    invoke-static {}, Lru/stalker/soc/GameActivity;->shopRight()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lru/stalker/soc/ShopMini$Teaser;->getVisibility()I

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    invoke-virtual {v0}, Lru/stalker/soc/ShopMini$Teaser;->getHeight()I

    move-result v0

    if-lez v0, :cond_5

    .line 376
    new-array v0, v1, [I

    .line 377
    iget-object v1, p0, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    invoke-virtual {v1, v0}, Lru/stalker/soc/ShopMini$Teaser;->getLocationOnScreen([I)V

    .line 378
    aget v1, v0, v2

    int-to-float v1, v1

    iget-object v2, p0, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    invoke-virtual {v2}, Lru/stalker/soc/ShopMini$Teaser;->getTranslationX()F

    move-result v2

    sub-float/2addr v1, v2

    sub-float v9, v1, v6

    .line 379
    aget v0, v0, v7

    int-to-float v0, v0

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    invoke-virtual {v1}, Lru/stalker/soc/ShopMini$Teaser;->getTranslationY()F

    move-result v1

    sub-float/2addr v0, v1

    sub-float/2addr v0, v8

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    sub-float v3, v0, v5

    goto :goto_1

    :cond_4
    const/4 v3, 0x0

    move v9, v3

    .line 382
    :cond_5
    :goto_1
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTranslationX()F

    move-result v0

    sub-float/2addr v0, v9

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_6

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTranslationY()F

    move-result v0

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_7

    .line 383
    :cond_6
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 384
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    :cond_7
    :goto_2
    return-void
.end method

.method private captureFrame()V
    .locals 4

    .line 176
    sget-object v0, Lru/stalker/soc/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    if-eqz v0, :cond_1

    sget-object v0, Lru/stalker/soc/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v0}, Lorg/libsdl/app/SDLSurface;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    sget-object v0, Lru/stalker/soc/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v0}, Lorg/libsdl/app/SDLSurface;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 178
    :cond_0
    :try_start_0
    sget-object v0, Lru/stalker/soc/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v0}, Lorg/libsdl/app/SDLSurface;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sget-object v2, Lru/stalker/soc/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    .line 179
    invoke-virtual {v2}, Lorg/libsdl/app/SDLSurface;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 178
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 180
    sget-object v1, Lru/stalker/soc/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda30;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda30;-><init>(Lru/stalker/soc/GameActivity;Landroid/graphics/Bitmap;)V

    iget-object v3, p0, Lru/stalker/soc/GameActivity;->layoutTick:Landroid/os/Handler;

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

    .line 474
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 476
    iput-object v1, p0, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    .line 477
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x8c

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda6;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private closeShop()V
    .locals 4

    .line 1566
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 1568
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/GameActivity;->shop:Lru/stalker/soc/ShopPage;

    invoke-virtual {v1}, Lru/stalker/soc/ShopPage;->onHide()V

    const/4 v1, 0x0

    .line 1569
    iput-object v1, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    .line 1570
    iput-object v1, p0, Lru/stalker/soc/GameActivity;->shop:Lru/stalker/soc/ShopPage;

    .line 1571
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2, v0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda26;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const-wide/32 v0, -0x186a0

    .line 1572
    iput-wide v0, p0, Lru/stalker/soc/GameActivity;->lastFetch:J

    return-void
.end method

.method private coopAwayLong()Z
    .locals 4

    .line 828
    iget-wide v0, p0, Lru/stalker/soc/GameActivity;->coopStoppedAt:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 829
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

    .line 1222
    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0, p1}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda27;-><init>(Lru/stalker/soc/GameActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static coopFollowing()Z
    .locals 2

    const/4 v0, 0x0

    .line 1214
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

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

    .line 855
    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->coopHostAway:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 856
    :cond_0
    iput-boolean p1, p0, Lru/stalker/soc/GameActivity;->coopHostAway:Z

    if-eqz p1, :cond_1

    .line 857
    const-string p1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443 \u2014 \u043c\u0438\u0440 \u043e\u0442\u0440\u044f\u0434\u0430 \u043d\u0430 \u043f\u0430\u0443\u0437\u0435. \u0416\u0434\u0451\u043c, \u043a\u043e\u0433\u0434\u0430 \u043e\u043d \u0432\u0435\u0440\u043d\u0451\u0442\u0441\u044f."

    goto :goto_0

    :cond_1
    const-string p1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f \u2014 \u0438\u0433\u0440\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f."

    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/soc/GameActivity;->coopNotice(Ljava/lang/String;)V

    return-void
.end method

.method private coopHostBack()V
    .locals 5

    .line 842
    iget-wide v0, p0, Lru/stalker/soc/GameActivity;->coopStoppedAt:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_0

    .line 844
    :cond_0
    iput-wide v2, p0, Lru/stalker/soc/GameActivity;->coopStoppedAt:J

    .line 845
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

    invoke-static {v0}, Lru/stalker/soc/CoopLog;->ev(Ljava/lang/String;)V

    .line 846
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    .line 847
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_1
    :goto_0
    return-void
.end method

.method private static coopHostQuit()Z
    .locals 2

    const/4 v0, 0x0

    .line 1206
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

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

    .line 834
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coop:Lru/stalker/soc/CoopTunnel;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "coop_role"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "host"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 835
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/soc/GameActivity;->coopStoppedAt:J

    .line 836
    const-string v0, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443"

    invoke-static {v0}, Lru/stalker/soc/CoopLog;->ev(Ljava/lang/String;)V

    .line 837
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_1
    :goto_0
    return-void
.end method

.method private coopNotice(Ljava/lang/String;)V
    .locals 2

    .line 862
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0432 \u0438\u0433\u0440\u0435: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/CoopLog;->ev(Ljava/lang/String;)V

    .line 863
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coopChat:Lru/stalker/soc/CoopChat;

    if-eqz v0, :cond_0

    .line 864
    invoke-virtual {v0, p1}, Lru/stalker/soc/CoopChat;->system(Ljava/lang/String;)V

    return-void

    .line 865
    :cond_0
    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda11;-><init>(Lru/stalker/soc/GameActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static coopStatus()Ljava/lang/String;
    .locals 1

    .line 102
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeCoopStatus()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 104
    :catchall_0
    const-string v0, ""

    return-object v0
.end method

.method private ensureShop()Lru/stalker/soc/ShopPage;
    .locals 2

    .line 1526
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopCache:Lru/stalker/soc/ShopPage;

    if-nez v0, :cond_0

    new-instance v0, Lru/stalker/soc/ShopPage;

    new-instance v1, Lru/stalker/soc/GameActivity$13;

    invoke-direct {v1, p0}, Lru/stalker/soc/GameActivity$13;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/soc/ShopPage;-><init>(Landroid/content/Context;Lru/stalker/soc/ShopPage$Host;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->shopCache:Lru/stalker/soc/ShopPage;

    .line 1548
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopCache:Lru/stalker/soc/ShopPage;

    return-object v0
.end method

.method private fetchOrders()V
    .locals 3

    const/4 v0, 0x1

    .line 1466
    iput-boolean v0, p0, Lru/stalker/soc/GameActivity;->fetching:Z

    .line 1467
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/soc/GameActivity;->lastFetch:J

    .line 1468
    invoke-static {p0}, Lru/stalker/soc/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1469
    iget-object v1, p0, Lru/stalker/soc/GameActivity;->shopIo:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/soc/GameActivity;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private fpsCounterOn()Z
    .locals 4

    const/4 v0, 0x0

    .line 573
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "fsltx"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    .line 575
    :cond_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v3, "appdata/user.ltx"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lru/stalker/soc/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "rs_fps"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 576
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

    .line 2077
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 2078
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 2079
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2081
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 2082
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void

    .line 2086
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 2087
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 2088
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 2089
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 2091
    :cond_2
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 2092
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 2093
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private hideUiForShot()V
    .locals 7

    .line 428
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shotCatcher:Landroid/view/View;

    if-nez v0, :cond_2

    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 429
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->releaseAll()V

    .line 430
    :cond_1
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v6, v0, Landroid/util/DisplayMetrics;->density:F

    .line 431
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 432
    new-instance v1, Lru/stalker/soc/GameActivity$5;

    move-object v3, p0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/GameActivity$5;-><init>(Lru/stalker/soc/GameActivity;Landroid/content/Context;JF)V

    .line 450
    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 455
    iput-object v1, v2, Lru/stalker/soc/GameActivity;->shotCatcher:Landroid/view/View;

    .line 456
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 457
    invoke-static {v0}, Lru/stalker/soc/GameActivity;->nativeSetShotHudHidden(Z)V

    .line 458
    iget-object v0, v2, Lru/stalker/soc/GameActivity;->shotKeep:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_2
    :goto_0
    move-object v2, p0

    return-void
.end method

.method private static installJavaCrashHandler(Ljava/lang/String;)V
    .locals 2

    .line 2011
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 2012
    new-instance v1, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, v0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda9;-><init>(Ljava/lang/String;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method private static intExtra(Landroid/content/Intent;Ljava/lang/String;)I
    .locals 1

    const/4 v0, -0x1

    .line 1785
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

    .line 610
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

    .line 611
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_2

    .line 612
    sget-object v0, Landroid/os/Build;->SOC_MANUFACTURER:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 613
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

    .line 615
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

    .line 2179
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x89

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const/16 v1, 0x8a

    if-eq v0, v1, :cond_0

    return v2

    .line 2181
    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 2182
    invoke-virtual {p0}, Landroid/view/InputDevice;->getKeyboardType()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v2
.end method

.method static synthetic lambda$closeControlsPanel$5(Landroid/view/View;)V
    .locals 1

    .line 477
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$closeShop$28(Landroid/view/View;)V
    .locals 1

    .line 1571
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$installJavaCrashHandler$34(Ljava/lang/String;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 4

    const-string v0, "*** Java exception in thread \""

    .line 2013
    :try_start_0
    new-instance v1, Ljava/io/PrintWriter;

    new-instance v2, Ljava/io/FileWriter;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    invoke-direct {v1, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2014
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

    .line 2015
    invoke-virtual {p3, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2016
    :try_start_2
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 2013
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

    .line 2017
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

    invoke-static {p0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 2018
    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$makeShopButton$23(Landroid/view/View;FLandroid/widget/FrameLayout;Landroid/animation/ValueAnimator;)V
    .locals 5

    .line 1443
    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    const/high16 v0, 0x3e800000    # 0.25f

    div-float v0, p3, v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1444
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

    .line 1446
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

    .line 1447
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    const p1, 0x3ca3d70a    # 0.02f

    mul-float/2addr p0, p1

    add-float/2addr p0, v1

    .line 1448
    invoke-virtual {p2, p0}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 1449
    invoke-virtual {p2, p0}, Landroid/widget/FrameLayout;->setScaleY(F)V

    return-void
.end method

.method static synthetic lambda$onResume$30(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 1740
    invoke-static {p0}, Lru/stalker/soc/GameActivity;->levelFromPerf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$setupSkipButton$3(Landroid/view/View;)V
    .locals 1

    .line 284
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeSkipVideo()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/16 v0, 0x8

    .line 285
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$startCoop$15()Z
    .locals 2

    const/4 v0, 0x0

    .line 1060
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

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

.method static synthetic lambda$startCoop$16(Ljava/lang/String;Lru/stalker/soc/CoopTunnel;)Ljava/lang/String;
    .locals 6

    .line 1071
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, -0x1

    .line 1075
    :goto_0
    sget-object v1, Lru/stalker/soc/GameActivity;->coopState:Ljava/lang/String;

    sget v2, Lru/stalker/soc/GameActivity;->coopGuests:I

    .line 1076
    invoke-virtual {p1}, Lru/stalker/soc/CoopTunnel;->stats()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lru/stalker/soc/GameActivity;->coopStatus()Ljava/lang/String;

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

    .line 1972
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->medalLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1973
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->medalLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static levelFromPerf(Ljava/io/File;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 1980
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 1981
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1982
    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x2bc

    .line 1983
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int p0, v4

    .line 1984
    new-array v4, p0, [B

    int-to-long v5, p0

    sub-long/2addr v2, v5

    .line 1985
    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1986
    invoke-virtual {v1, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 1987
    new-instance p0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {p0, v4, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1988
    array-length v2, p0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_0
    if-ltz v2, :cond_7

    .line 1989
    aget-object v4, p0, v2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1990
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

    .line 1992
    :cond_1
    aget-object v4, v4, v3

    .line 1993
    const-string v5, "fps"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1994
    aget-object p0, p0, v2

    const-string v2, "\\|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1995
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

    .line 1997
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

    .line 1999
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

    .line 1981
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

    .line 1789
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "coop_mode"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "args"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    .line 1791
    const-string v4, "(dm|tdm):[a-z0-9_]+"

    invoke-virtual {v0, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x3a

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    add-int/2addr v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/soc/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1792
    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    .line 1794
    const-string v0, "server\\(([a-z0-9_]+)/(dm|tdm)/"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1795
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/soc/GameFiles;->isSpArena(Ljava/lang/String;)Z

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

    .line 1798
    :cond_2
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    .line 1799
    invoke-static {v2}, Lru/stalker/soc/WarHud;->modeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1800
    const-string v4, "arena_c2"

    const-string v5, "arena_e2"

    const-string v6, "arena_c1"

    const-string v7, "arena_e1"

    const-string v8, "arena_t2"

    const-string v9, "arena_t1"

    const/4 v10, -0x1

    if-eqz v2, :cond_3

    .line 1802
    new-instance v0, Lru/stalker/soc/WarHud;

    invoke-virtual {v3, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1803
    invoke-static {v3, v7}, Lru/stalker/soc/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v7

    invoke-static {v3, v6}, Lru/stalker/soc/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v6

    move v11, v7

    invoke-static {v3, v5}, Lru/stalker/soc/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v7

    move-object v5, v8

    invoke-static {v3, v4}, Lru/stalker/soc/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v8

    move-object v3, v9

    new-instance v9, Lru/stalker/soc/GameActivity$15;

    invoke-direct {v9, p0}, Lru/stalker/soc/GameActivity$15;-><init>(Lru/stalker/soc/GameActivity;)V

    move-object v1, p0

    move-object v4, v5

    move v5, v11

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/WarHud;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILru/stalker/soc/WarHud$Engine;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->warHud:Lru/stalker/soc/WarHud;

    .line 1823
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/soc/GameActivity;->warHud:Lru/stalker/soc/WarHud;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1824
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->warHud:Lru/stalker/soc/WarHud;

    invoke-virtual {v0}, Lru/stalker/soc/WarHud;->start()V

    return-void

    :cond_3
    move-object v2, v0

    .line 1827
    new-instance v0, Lru/stalker/soc/ArenaHud;

    invoke-virtual {v3, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1828
    invoke-static {v3, v7}, Lru/stalker/soc/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v7

    invoke-static {v3, v6}, Lru/stalker/soc/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v6

    invoke-static {v3, v5}, Lru/stalker/soc/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v5

    invoke-static {v3, v4}, Lru/stalker/soc/GameActivity;->intExtra(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v3

    move-object v4, v8

    move v8, v3

    move-object v3, v9

    new-instance v9, Lru/stalker/soc/GameActivity$16;

    invoke-direct {v9, p0}, Lru/stalker/soc/GameActivity$16;-><init>(Lru/stalker/soc/GameActivity;)V

    move v1, v7

    move v7, v5

    move v5, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILru/stalker/soc/ArenaHud$Engine;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->arenaHud:Lru/stalker/soc/ArenaHud;

    .line 1845
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/soc/GameActivity;->arenaHud:Lru/stalker/soc/ArenaHud;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1846
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->arenaHud:Lru/stalker/soc/ArenaHud;

    invoke-virtual {v0}, Lru/stalker/soc/ArenaHud;->start()V

    return-void
.end method

.method private makeControls()V
    .locals 8

    .line 142
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->getVisibility()I

    move-result v0

    .line 144
    iget-object v1, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {v1}, Lru/stalker/soc/TouchControls;->releaseAll()V

    .line 145
    sget-object v1, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 147
    :goto_0
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 148
    new-instance v2, Lru/stalker/soc/TouchControls;

    const-string v3, "look_sens"

    const/high16 v4, 0x3f800000    # 1.0f

    .line 149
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

    invoke-direct/range {v2 .. v7}, Lru/stalker/soc/TouchControls;-><init>(Landroid/content/Context;FFFZ)V

    iput-object v2, v3, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    .line 150
    new-instance v1, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-virtual {v2, v1}, Lru/stalker/soc/TouchControls;->setOnSchemeChange(Ljava/lang/Runnable;)V

    .line 151
    iget-object v1, v3, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda13;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/soc/TouchControls;->setOnMenuTap(Ljava/lang/Runnable;)V

    .line 152
    iget-object v1, v3, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/soc/TouchControls;->setOnOpenPanel(Ljava/lang/Runnable;)V

    .line 153
    iget-object v1, v3, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {v1, v0}, Lru/stalker/soc/TouchControls;->setVisibility(I)V

    .line 154
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, v3, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->squadHud:Lru/stalker/soc/SquadHud;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/soc/SquadHud;->bringToFront()V

    .line 156
    :cond_1
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->fallen:Lru/stalker/soc/FallenPlaque;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/soc/FallenPlaque;->bringToFront()V

    .line 157
    :cond_2
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->helpCall:Lru/stalker/soc/HelpCall;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lru/stalker/soc/HelpCall;->bringToFront()V

    .line 158
    :cond_3
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->inv:Lru/stalker/soc/InvOverlay;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lru/stalker/soc/InvOverlay;->bringToFront()V

    .line 159
    :cond_4
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->talk:Lru/stalker/soc/TalkOverlay;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lru/stalker/soc/TalkOverlay;->bringToFront()V

    .line 160
    :cond_5
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 161
    :cond_6
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lru/stalker/soc/ShopMini$Teaser;->bringToFront()V

    .line 162
    :cond_7
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 163
    :cond_8
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lru/stalker/soc/ControlsPanel;->bringToFront()V

    :cond_9
    return-void
.end method

.method private makeFallen()V
    .locals 4

    .line 1762
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1764
    :cond_0
    new-instance v1, Lru/stalker/soc/FallenPlaque;

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda25;-><init>(Lru/stalker/soc/GameActivity;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, p0, v2, v3}, Lru/stalker/soc/FallenPlaque;-><init>(Landroid/content/Context;Lru/stalker/soc/FallenPlaque$Gate;Ljava/io/File;)V

    iput-object v1, p0, Lru/stalker/soc/GameActivity;->fallen:Lru/stalker/soc/FallenPlaque;

    .line 1773
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->fallen:Lru/stalker/soc/FallenPlaque;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1774
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->fallen:Lru/stalker/soc/FallenPlaque;

    invoke-virtual {v0}, Lru/stalker/soc/FallenPlaque;->start()V

    return-void
.end method

.method private makeHelp()V
    .locals 4

    .line 875
    invoke-static {p0}, Lru/stalker/soc/HelpCall;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 876
    :cond_0
    new-instance v0, Lru/stalker/soc/HelpCall;

    new-instance v1, Lru/stalker/soc/GameActivity$10;

    invoke-direct {v1, p0}, Lru/stalker/soc/GameActivity$10;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/soc/HelpCall;-><init>(Landroid/content/Context;Lru/stalker/soc/HelpCall$Host;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->helpCall:Lru/stalker/soc/HelpCall;

    .line 925
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->helpCall:Lru/stalker/soc/HelpCall;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 926
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->helpCall:Lru/stalker/soc/HelpCall;

    invoke-virtual {v0}, Lru/stalker/soc/HelpCall;->start()V

    return-void
.end method

.method private makeLegend()V
    .locals 4

    .line 1907
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    .line 1908
    const-string v2, "(dm|tdm|ah|cta):.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1909
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "legend.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lru/stalker/soc/GameActivity;->legendFile:Ljava/io/File;

    .line 1910
    new-instance v0, Lru/stalker/soc/LegendBanner;

    invoke-direct {v0, p0}, Lru/stalker/soc/LegendBanner;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->legendBanner:Lru/stalker/soc/LegendBanner;

    .line 1911
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->legendBanner:Lru/stalker/soc/LegendBanner;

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

    .line 1858
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    .line 1860
    const-string v2, "(dm|tdm|ah|cta):.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1861
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1862
    new-instance v0, Lru/stalker/soc/LiveHud;

    new-instance v2, Lru/stalker/soc/GameActivity$17;

    invoke-direct {v2, p0}, Lru/stalker/soc/GameActivity$17;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-direct {v0, p0, v2}, Lru/stalker/soc/LiveHud;-><init>(Landroid/content/Context;Lru/stalker/soc/LiveHud$Engine;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->liveHud:Lru/stalker/soc/LiveHud;

    .line 1882
    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda31;

    invoke-direct {v2}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda31;-><init>()V

    invoke-virtual {v0, v2}, Lru/stalker/soc/LiveHud;->onEvent(Ljava/lang/Runnable;)V

    .line 1883
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->liveHud:Lru/stalker/soc/LiveHud;

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda32;

    invoke-direct {v2, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda32;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v2, v0, Lru/stalker/soc/LiveHud;->big:Ljava/util/function/Supplier;

    .line 1884
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/soc/GameActivity;->liveHud:Lru/stalker/soc/LiveHud;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1885
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->liveIo:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0, v1}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda33;-><init>(Lru/stalker/soc/GameActivity;Ljava/io/File;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private makeShopButton()Landroid/view/View;
    .locals 13

    .line 1372
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1373
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1374
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1375
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 1377
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1378
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v5, 0x800005

    .line 1379
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1380
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1381
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 1383
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    .line 1384
    sget-object v6, Lru/stalker/soc/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1385
    iget-object v5, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1386
    iget-object v5, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    const v6, -0xd34a8

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1387
    iget-object v5, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    const v6, 0x3d23d70a    # 0.04f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1388
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v0

    .line 1389
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v7, -0xfedeef7

    .line 1390
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1391
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v8, -0x331f4fd0

    invoke-virtual {v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1392
    iget-object v7, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1393
    iget-object v5, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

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

    .line 1394
    iget-object v5, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v6, -0x3f800000    # -4.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setRotation(F)V

    .line 1395
    iget-object v5, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1396
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41900000    # 18.0f

    mul-float v8, v0, v7

    .line 1398
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/high16 v8, -0x3ef00000    # -9.0f

    mul-float/2addr v8, v0

    .line 1399
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1400
    iget-object v8, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    const/high16 v10, 0x40c00000    # 6.0f

    mul-float/2addr v10, v0

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setElevation(F)V

    .line 1401
    iget-object v8, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {v3, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1404
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1405
    iput-object v5, p0, Lru/stalker/soc/GameActivity;->shopPlate:Landroid/view/View;

    .line 1406
    const-string v8, ""

    const/high16 v10, 0x42580000    # 54.0f

    invoke-static {p0, v8, v4, v10}, Lru/stalker/soc/LauncherActivity;->makeSlat(Landroid/content/Context;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    .line 1407
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 1408
    new-instance v10, Lru/stalker/soc/ShopPage$TokenDrawable;

    invoke-direct {v10}, Lru/stalker/soc/ShopPage$TokenDrawable;-><init>()V

    const/high16 v11, 0x41c00000    # 24.0f

    mul-float/2addr v11, v0

    .line 1409
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 1410
    invoke-virtual {v10, v2, v2, v11, v11}, Lru/stalker/soc/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 1411
    new-instance v11, Landroid/text/SpannableStringBuilder;

    const-string v12, "\u25cf  \u041c\u0410\u0413\u0410\u0417\u0418\u041d"

    invoke-direct {v11, v12}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1412
    new-instance v12, Lru/stalker/soc/ShopPage$CenteredImageSpan;

    invoke-direct {v12, v10}, Lru/stalker/soc/ShopPage$CenteredImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x21

    invoke-virtual {v11, v12, v2, v4, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1413
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 1415
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v2, 0x41d00000    # 26.0f

    mul-float/2addr v2, v0

    .line 1416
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

    .line 1417
    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1418
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1419
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1420
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v11, 0xffffff

    const v12, -0x77000001

    filled-new-array {v11, v12, v11}, [I

    move-result-object v11

    invoke-direct {v8, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1422
    invoke-virtual {v2, v7}, Landroid/view/View;->setRotation(F)V

    const/high16 v7, -0x3d4c0000    # -90.0f

    mul-float/2addr v7, v0

    .line 1423
    invoke-virtual {v2, v7}, Landroid/view/View;->setTranslationX(F)V

    .line 1424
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

    .line 1426
    new-instance v7, Lru/stalker/soc/GameActivity$12;

    invoke-direct {v7, p0, v9, v0}, Lru/stalker/soc/GameActivity$12;-><init>(Lru/stalker/soc/GameActivity;FF)V

    invoke-virtual {v5, v7}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 1431
    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v4, v0

    .line 1432
    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 1433
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1434
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x11

    invoke-direct {v4, v6, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x2

    .line 1438
    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lru/stalker/soc/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v6, 0xfa0

    .line 1439
    invoke-virtual {v3, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1440
    iget-object v3, p0, Lru/stalker/soc/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 1441
    iget-object v3, p0, Lru/stalker/soc/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1442
    iget-object v3, p0, Lru/stalker/soc/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda41;

    invoke-direct {v4, v2, v0, v5}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda41;-><init>(Landroid/view/View;FLandroid/widget/FrameLayout;)V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object v1

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private makeTalk()V
    .locals 4

    .line 547
    new-instance v0, Lru/stalker/soc/InvOverlay;

    new-instance v1, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda37;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/soc/InvOverlay;-><init>(Landroid/content/Context;Lru/stalker/soc/InvOverlay$Listener;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->inv:Lru/stalker/soc/InvOverlay;

    .line 548
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->inv:Lru/stalker/soc/InvOverlay;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 549
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->inv:Lru/stalker/soc/InvOverlay;

    invoke-virtual {v0}, Lru/stalker/soc/InvOverlay;->start()V

    .line 550
    new-instance v0, Lru/stalker/soc/TalkOverlay;

    new-instance v1, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda38;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-direct {v0, p0, v1}, Lru/stalker/soc/TalkOverlay;-><init>(Landroid/content/Context;Lru/stalker/soc/TalkOverlay$Listener;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->talk:Lru/stalker/soc/TalkOverlay;

    .line 551
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->talk:Lru/stalker/soc/TalkOverlay;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 552
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->talk:Lru/stalker/soc/TalkOverlay;

    invoke-virtual {v0}, Lru/stalker/soc/TalkOverlay;->start()V

    .line 554
    new-instance v0, Lru/stalker/soc/Haptics;

    invoke-direct {v0, p0}, Lru/stalker/soc/Haptics;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->haptics:Lru/stalker/soc/Haptics;

    .line 555
    new-instance v0, Lru/stalker/soc/MedalToast;

    invoke-direct {v0, p0}, Lru/stalker/soc/MedalToast;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->medalToast:Lru/stalker/soc/MedalToast;

    .line 556
    new-instance v1, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda39;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-virtual {v0, v1}, Lru/stalker/soc/MedalToast;->setOnShow(Ljava/lang/Runnable;)V

    .line 557
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->medalToast:Lru/stalker/soc/MedalToast;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static mercCommand(I)V
    .locals 0

    .line 124
    :try_start_0
    invoke-static {p0}, Lru/stalker/soc/GameActivity;->nativeMercCommand(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static mercSquad()I
    .locals 1

    .line 131
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMercSquad()I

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

    .line 113
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMercStatus()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 115
    :catchall_0
    const-string v0, ""

    return-object v0
.end method

.method private modeFor(I)Landroid/view/Display$Mode;
    .locals 7

    .line 1657
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1658
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    .line 1659
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 1660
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

    .line 1661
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

    .line 1177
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

    .line 1178
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0411\u043e\u0439 \u0437\u0430\u0441\u0447\u0438\u0442\u0430\u043d"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-lez v2, :cond_1

    const/4 v5, 0x1

    if-le v3, v5, :cond_1

    .line 1179
    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043c\u0435\u0441\u0442\u043e \u0438\u0437 "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1180
    :cond_1
    const-string v2, "won"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, " \u00b7 \u041f\u041e\u0411\u0415\u0414\u0410"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1181
    :cond_2
    const-string v2, " \u00b7 +"

    if-lez v0, :cond_3

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043e\u0447\u043a. \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0430"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    if-lez v1, :cond_4

    .line 1182
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043e\u043f\u044b\u0442\u0430"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1183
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

    .line 1184
    :cond_5
    const-string v0, "first_match"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "\n\u041f\u0435\u0440\u0432\u044b\u0439 \u0431\u043e\u0439 \u0434\u043d\u044f: +50 \u043e\u043f\u044b\u0442\u0430"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1185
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

    .line 1186
    :cond_7
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1187
    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/soc/GameActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static native nativeArenaPoll()Ljava/lang/String;
.end method

.method static native nativeAudioRouteChanged()V
.end method

.method static native nativeCarCommand(I)V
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

.method static native nativeSkipVideo()V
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

.method static native nativeTouchMods(I)V
.end method

.method static native nativeUseItem(Ljava/lang/String;)V
.end method

.method static native nativeVideoSkippable()Z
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

    const-class v0, Lru/stalker/soc/GameActivity;

    monitor-enter v0

    .line 1582
    :try_start_0
    sget-object v1, Lru/stalker/soc/GameActivity;->activityLog:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 1583
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/FileWriter;

    sget-object v2, Lru/stalker/soc/GameActivity;->activityLog:Ljava/io/File;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1584
    :try_start_2
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "%7.2f %s\n"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sget-wide v6, Lru/stalker/soc/GameActivity;->t0:J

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

    .line 1585
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 1583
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

    .line 1586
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

    .line 389
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    if-nez v0, :cond_3

    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_0

    .line 390
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v0, :cond_1

    .line 391
    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->releaseAll()V

    .line 392
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/soc/TouchControls;->setOnEditEnd(Ljava/lang/Runnable;)V

    .line 393
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {v0, v1}, Lru/stalker/soc/TouchControls;->setEditBackdrop(Landroid/graphics/Bitmap;)V

    .line 395
    :cond_1
    new-instance v2, Lru/stalker/soc/ControlsPanel;

    iget-object v4, p0, Lru/stalker/soc/GameActivity;->panelHost:Lru/stalker/soc/ControlsPanel$Host;

    iget-object v5, p0, Lru/stalker/soc/GameActivity;->lastFrame:Landroid/graphics/Bitmap;

    const-string v6, "\u0422\u0415\u041d\u042c \u0427\u0415\u0420\u041d\u041e\u0411\u042b\u041b\u042f"

    const/4 v7, 0x1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/soc/ControlsPanel;-><init>(Landroid/content/Context;Lru/stalker/soc/ControlsPanel$Host;Landroid/graphics/Bitmap;Ljava/lang/String;Z)V

    iput-object v2, v3, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    .line 396
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, v3, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 398
    :cond_2
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/soc/ControlsPanel;->setAlpha(F)V

    .line 399
    iget-object v0, v3, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    invoke-virtual {v0}, Lru/stalker/soc/ControlsPanel;->animate()Landroid/view/ViewPropertyAnimator;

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

    .line 1552
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopDir:Ljava/io/File;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1553
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->releaseAll()V

    .line 1554
    :cond_1
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->ensureShop()Lru/stalker/soc/ShopPage;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->shop:Lru/stalker/soc/ShopPage;

    .line 1555
    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->view()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    .line 1556
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1557
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1558
    :cond_2
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 1559
    invoke-direct {p0, v0}, Lru/stalker/soc/GameActivity;->setPill(Z)V

    .line 1560
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shop:Lru/stalker/soc/ShopPage;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->onShow()V

    .line 1561
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1562
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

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

    .line 934
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coop:Lru/stalker/soc/CoopTunnel;

    if-nez v0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 935
    :cond_0
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 936
    const-string v1, "host"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 937
    const-string v3, ""

    if-eqz v2, :cond_1

    const-string v4, "nick"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v3

    .line 938
    :goto_0
    const-string v4, "coop_role"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 939
    const-string v1, "coop_room"

    const-string v4, "id"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 940
    const-string v1, "key"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "coop_key"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 941
    const-string v1, "relay"

    const-string v5, "stalker-mobile.ru:5450"

    invoke-virtual {p1, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 942
    const-string v5, "shop_dir"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 943
    invoke-static {}, Lru/stalker/soc/ShopApi;->devDevice()Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz v5, :cond_2

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lru/stalker/soc/ShopApi;->base(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "https://stalker-mobile.ru/api/shop/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v1, "10.0.2.2:5450"

    .line 944
    :cond_2
    const-string v5, "coop_relay"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 945
    const-string v1, "coop_nick"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 946
    const-string v1, "mode"

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "coop_mode"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x0

    .line 947
    new-array v1, v0, [B

    .line 949
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 950
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v5, 0x18

    if-le v3, v5, :cond_3

    invoke-virtual {v2, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 951
    :cond_3
    const-string v0, "windows-1251"

    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 954
    :catch_0
    :try_start_1
    invoke-static {v1}, Lru/stalker/soc/GameActivity;->nativeCoopHostLive([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 959
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "coop: \u043e\u0442\u0440\u044f\u0434 \u043e\u0442\u043a\u0440\u044b\u0442 \u043d\u0430 \u0445\u043e\u0434\u0443 (\u043f\u043e\u0434\u043c\u043e\u0433\u0430) "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    .line 960
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->startCoop()V

    return-void

    :catchall_0
    move-exception p1

    .line 956
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "coop: \u0434\u0432\u0438\u0436\u043e\u043a \u0431\u0435\u0437 \u043e\u0442\u0440\u044f\u0434\u0430 \u043d\u0430 \u0445\u043e\u0434\u0443: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private overlayShown()V
    .locals 2

    .line 525
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-nez v0, :cond_0

    goto :goto_1

    .line 526
    :cond_0
    iget-boolean v1, p0, Lru/stalker/soc/GameActivity;->talkShown:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lru/stalker/soc/GameActivity;->invShown:Z

    if-eqz v1, :cond_1

    goto :goto_0

    .line 532
    :cond_1
    iget v1, p0, Lru/stalker/soc/GameActivity;->talkHiddenControls:I

    if-ltz v1, :cond_2

    invoke-virtual {v0, v1}, Lru/stalker/soc/TouchControls;->setVisibility(I)V

    :cond_2
    const/4 v0, -0x1

    .line 533
    iput v0, p0, Lru/stalker/soc/GameActivity;->talkHiddenControls:I

    .line 534
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->squadHud:Lru/stalker/soc/SquadHud;

    if-eqz v0, :cond_5

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/soc/SquadHud;->setVisibility(I)V

    return-void

    .line 528
    :cond_3
    :goto_0
    iget v1, p0, Lru/stalker/soc/GameActivity;->talkHiddenControls:I

    if-gez v1, :cond_4

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->getVisibility()I

    move-result v0

    iput v0, p0, Lru/stalker/soc/GameActivity;->talkHiddenControls:I

    .line 529
    :cond_4
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lru/stalker/soc/TouchControls;->setVisibility(I)V

    .line 530
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->squadHud:Lru/stalker/soc/SquadHud;

    if-eqz v0, :cond_5

    invoke-virtual {v0, v1}, Lru/stalker/soc/SquadHud;->setVisibility(I)V

    :cond_5
    :goto_1
    return-void
.end method

.method private padWheelAllowed(Ljava/lang/String;)Z
    .locals 9

    .line 2195
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/soc/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2196
    const-string v1, "pad_wheels"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 2197
    :cond_0
    sget-object v1, Lru/stalker/soc/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v4, v1

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_4

    aget-object v6, v1, v5

    .line 2198
    invoke-static {v0, v6}, Lru/stalker/soc/GamepadActivity;->binding(Landroid/content/SharedPreferences;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_1

    .line 2199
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

    .line 2209
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x67

    if-eq v0, v2, :cond_0

    const/16 v3, 0x66

    if-eq v0, v3, :cond_0

    return v1

    .line 2211
    :cond_0
    iget-object v3, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v3, :cond_b

    iget-object v3, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    if-eqz v3, :cond_1

    goto/16 :goto_3

    .line 2212
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_7

    .line 2213
    iget v3, p0, Lru/stalker/soc/GameActivity;->padWheelKey:I

    if-eqz v3, :cond_3

    if-ne v3, v0, :cond_2

    return v4

    :cond_2
    return v1

    .line 2214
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
    invoke-direct {p0, p1}, Lru/stalker/soc/GameActivity;->padWheelAllowed(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    .line 2215
    :cond_5
    iput v0, p0, Lru/stalker/soc/GameActivity;->padWheelKey:I

    .line 2216
    iput-boolean v1, p0, Lru/stalker/soc/GameActivity;->padWheelOpened:Z

    .line 2217
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->padWheelHold:Ljava/lang/Runnable;

    const-wide/16 v1, 0x104

    invoke-virtual {p1, v0, v1, v2}, Lru/stalker/soc/TouchControls;->postDelayed(Ljava/lang/Runnable;J)Z

    return v4

    :cond_6
    :goto_1
    return v1

    .line 2220
    :cond_7
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-ne v2, v4, :cond_b

    iget v2, p0, Lru/stalker/soc/GameActivity;->padWheelKey:I

    if-eq v0, v2, :cond_8

    goto :goto_3

    .line 2221
    :cond_8
    iget-object v2, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    iget-object v3, p0, Lru/stalker/soc/GameActivity;->padWheelHold:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Lru/stalker/soc/TouchControls;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2222
    iput v1, p0, Lru/stalker/soc/GameActivity;->padWheelKey:I

    .line 2223
    iget-boolean v2, p0, Lru/stalker/soc/GameActivity;->padWheelOpened:Z

    if-eqz v2, :cond_9

    .line 2224
    iput-boolean v1, p0, Lru/stalker/soc/GameActivity;->padWheelOpened:Z

    .line 2225
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {p1}, Lru/stalker/soc/TouchControls;->padWheelRelease()V

    .line 2226
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    if-eqz p1, :cond_a

    const/4 v0, 0x0

    .line 2228
    iput-object v0, p0, Lru/stalker/soc/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    .line 2229
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    .line 2230
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    goto :goto_2

    .line 2233
    :cond_9
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v1

    invoke-static {v1, v0}, Lorg/libsdl/app/SDLControllerManager;->onNativePadDown(II)I

    .line 2234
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

    .line 1596
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fpsLimit(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x1f4

    if-ge v0, v1, :cond_0

    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fpsVSync(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1598
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1599
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    .line 1600
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1601
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v3, v0

    const/4 v4, 0x0

    move-object v6, v1

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v7, v0, v5

    .line 1602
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

    .line 1603
    :cond_1
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1604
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

    .line 1606
    :cond_3
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fpsAuto(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1607
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v3, v0, [I

    move v5, v4

    :goto_2
    if-ge v5, v0, :cond_4

    .line 1608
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

    .line 1609
    :cond_4
    :try_start_1
    invoke-static {v3}, Lru/stalker/soc/GameActivity;->nativeSetRefreshModes([I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1610
    :catchall_0
    :try_start_2
    iget v0, p0, Lru/stalker/soc/GameActivity;->paceHz:I

    if-lez v0, :cond_5

    invoke-direct {p0, v0}, Lru/stalker/soc/GameActivity;->modeFor(I)Landroid/view/Display$Mode;

    move-result-object v0

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    if-eqz v0, :cond_6

    move-object v6, v0

    .line 1613
    :cond_6
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1616
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    if-nez v2, :cond_7

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getModeId()I

    move-result v3

    if-ne v2, v3, :cond_7

    goto/16 :goto_4

    .line 1617
    :cond_7
    const-string v2, "launcher"

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3}, Lru/stalker/soc/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1618
    iget-boolean v3, p0, Lru/stalker/soc/GameActivity;->dmSwitchWatched:Z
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

    .line 1620
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v7, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v5, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1621
    const-string v3, "display mode: previous launch hung after mode switch, switching off"

    invoke-static {v3}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    .line 1623
    :cond_8
    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_9

    goto :goto_4

    .line 1624
    :cond_9
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v5

    if-eq v3, v5, :cond_b

    .line 1625
    iget-boolean v3, p0, Lru/stalker/soc/GameActivity;->dmSwitchWatched:Z

    if-nez v3, :cond_a

    .line 1626
    iput-boolean v8, p0, Lru/stalker/soc/GameActivity;->dmSwitchWatched:Z

    .line 1627
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v7, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1628
    invoke-direct {p0, v2, v4}, Lru/stalker/soc/GameActivity;->watchDisplaySwitch(Landroid/content/SharedPreferences;I)V

    .line 1630
    :cond_a
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 1631
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1632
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

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    .line 1635
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "display mode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    :cond_b
    :goto_4
    return-void
.end method

.method private readVibro()V
    .locals 3

    .line 2044
    :try_start_0
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/soc/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "vibro"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lru/stalker/soc/GameActivity;->vibro:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private setPill(Z)V
    .locals 3

    .line 1340
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1341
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

    goto/16 :goto_2

    .line 1343
    :cond_2
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    if-eqz v0, :cond_4

    if-eqz p1, :cond_3

    .line 1348
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->ensureShop()Lru/stalker/soc/ShopPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->prefetch()V

    .line 1349
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    invoke-virtual {v0, p1}, Lru/stalker/soc/ShopMini$Teaser;->setRunning(Z)V

    .line 1351
    :cond_4
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    if-eqz p1, :cond_7

    .line 1353
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1354
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1355
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    invoke-static {}, Lru/stalker/soc/GameActivity;->shopRight()Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0x3c

    goto :goto_1

    :cond_5
    const/16 v1, -0x3c

    :goto_1
    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 1356
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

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

    .line 1357
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1358
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_6
    const-wide/32 v0, -0x186a0

    .line 1359
    iput-wide v0, p0, Lru/stalker/soc/GameActivity;->lastFetch:J

    return-void

    .line 1361
    :cond_7
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1362
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopPillAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_8
    :goto_2
    return-void
.end method

.method private setShopBalance(J)V
    .locals 4

    .line 1455
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    goto :goto_0

    .line 1456
    :cond_0
    new-instance v0, Lru/stalker/soc/ShopPage$TokenDrawable;

    invoke-direct {v0}, Lru/stalker/soc/ShopPage$TokenDrawable;-><init>()V

    .line 1457
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x0

    .line 1458
    invoke-virtual {v0, v2, v2, v1, v1}, Lru/stalker/soc/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 1459
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-static {p1, p2}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "\u25cf "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1460
    new-instance p1, Lru/stalker/soc/ShopPage$CenteredImageSpan;

    invoke-direct {p1, v0}, Lru/stalker/soc/ShopPage$CenteredImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x1

    const/16 v0, 0x21

    invoke-virtual {v1, p1, v2, p2, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1461
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1462
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopBalance:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private setupLayoutChip()V
    .locals 8

    .line 200
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x42500000    # 52.0f

    mul-float/2addr v1, v0

    .line 201
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 202
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x11

    .line 203
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 204
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v4, 0x1

    .line 205
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v5, -0x1ff3f4f8

    .line 206
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v5, 0x3fcccccd    # 1.6f

    mul-float/2addr v5, v0

    .line 207
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const v6, -0x491fc6

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 208
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v0

    .line 209
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 210
    const-string v3, "\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 211
    new-instance v3, Lru/stalker/soc/GameActivity$1;

    invoke-direct {v3, p0, p0, v0}, Lru/stalker/soc/GameActivity$1;-><init>(Lru/stalker/soc/GameActivity;Landroid/content/Context;F)V

    .line 245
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

    .line 246
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 247
    new-instance v3, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 248
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    .line 249
    invoke-virtual {v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0xb

    .line 250
    invoke-virtual {v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v0, v1

    .line 251
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v3, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 252
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v3, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    const/16 v0, 0x8

    .line 253
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 254
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    iput-object v2, p0, Lru/stalker/soc/GameActivity;->layoutChip:Landroid/widget/LinearLayout;

    .line 256
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->layoutLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private setupShop()V
    .locals 7

    .line 1257
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 1260
    :cond_0
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1261
    const-string v2, "(dm|tdm|ah|cta):.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 1262
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lru/stalker/soc/GameActivity;->shopDir:Ljava/io/File;

    .line 1263
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->shopDir:Ljava/io/File;

    const-string v2, "delivered.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1264
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1266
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

    .line 1267
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p0, Lru/stalker/soc/GameActivity;->delivered:Ljava/util/Set;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1270
    :catch_0
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->shopLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1272
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/soc/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pause_shop"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    :goto_1
    return-void

    .line 1273
    :cond_4
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeShopButton()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    const/16 v1, 0x8

    .line 1274
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1275
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1276
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v2, 0x437a0000    # 250.0f

    mul-float/2addr v2, v0

    .line 1277
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x42fa0000    # 125.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    .line 1278
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 1280
    invoke-static {}, Lru/stalker/soc/GameActivity;->shopRight()Z

    move-result v3

    const/16 v4, 0xb

    const/high16 v5, -0x3f000000    # -8.0f

    const/16 v6, 0x9

    if-eqz v3, :cond_5

    .line 1281
    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    mul-float/2addr v5, v0

    .line 1282
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    goto :goto_2

    .line 1284
    :cond_5
    invoke-virtual {v1, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    mul-float/2addr v5, v0

    .line 1285
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    :goto_2
    const/high16 v3, -0x3f400000    # -6.0f

    mul-float/2addr v3, v0

    .line 1287
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 1288
    sget-object v3, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v5, p0, Lru/stalker/soc/GameActivity;->shopPill:Landroid/view/View;

    invoke-virtual {v3, v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1290
    new-instance v1, Lru/stalker/soc/ShopMini$Teaser;

    new-instance v3, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/soc/GameActivity;)V

    new-instance v5, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda8;

    invoke-direct {v5, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-direct {v1, p0, v3, v5}, Lru/stalker/soc/ShopMini$Teaser;-><init>(Landroid/content/Context;Lru/stalker/soc/ShopMini$Teaser$Source;Lru/stalker/soc/ShopMini$Teaser$OnPick;)V

    iput-object v1, p0, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    .line 1294
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v3, 0x436c0000    # 236.0f

    mul-float/2addr v3, v0

    .line 1295
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v5, 0x42a80000    # 84.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 1296
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 1297
    invoke-static {}, Lru/stalker/soc/GameActivity;->shopRight()Z

    move-result v2

    if-nez v2, :cond_6

    move v4, v6

    :cond_6
    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 1298
    invoke-static {}, Lru/stalker/soc/GameActivity;->shopRight()Z

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v0

    if-nez v2, :cond_7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    goto :goto_3

    :cond_7
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    :goto_3
    const/high16 v2, 0x42f80000    # 124.0f

    mul-float/2addr v0, v2

    .line 1299
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 1300
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/soc/GameActivity;->shopTeaser:Lru/stalker/soc/ShopMini$Teaser;

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setupSkipButton()V
    .locals 6

    .line 267
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 268
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 269
    const-string v2, "\u041f\u0440\u043e\u043f\u0443\u0441\u0442\u0438\u0442\u044c  \u203a"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0x131826

    .line 270
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x2

    const/high16 v3, 0x41800000    # 16.0f

    .line 271
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 272
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v2, 0x3d23d70a    # 0.04f

    .line 273
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v2, 0x11

    .line 274
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v0

    .line 275
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 276
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float/2addr v4, v0

    .line 277
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v4, -0x27f3f4f8

    .line 278
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v4, 0x3fcccccd    # 1.6f

    mul-float/2addr v4, v0

    .line 279
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const v5, -0x491fc6

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 280
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v0

    .line 281
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setElevation(F)V

    const/4 v2, 0x1

    .line 282
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 283
    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda42;

    invoke-direct {v2}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda42;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 287
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v4, 0x42400000    # 48.0f

    mul-float/2addr v4, v0

    .line 288
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, -0x2

    invoke-direct {v2, v5, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xa

    .line 289
    invoke-virtual {v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v4, 0xb

    .line 290
    invoke-virtual {v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 291
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v0, v3

    .line 293
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    const/16 v0, 0x8

    .line 294
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 295
    sget-object v0, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    iput-object v1, p0, Lru/stalker/soc/GameActivity;->skipBtn:Landroid/widget/TextView;

    .line 297
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->skipTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->skipLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static shopRight()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private showUiAfterShot()V
    .locals 5

    .line 462
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->startShot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 463
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shotCatcher:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 464
    invoke-static {v0}, Lru/stalker/soc/GameActivity;->nativeSetShotHudHidden(Z)V

    .line 465
    iget-object v1, p0, Lru/stalker/soc/GameActivity;->layoutTick:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/soc/GameActivity;->shotKeep:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 466
    sget-object v1, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    sget-object v1, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/soc/GameActivity;->shotCatcher:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    const/4 v1, 0x0

    .line 467
    iput-object v1, p0, Lru/stalker/soc/GameActivity;->shotCatcher:Landroid/view/View;

    .line 468
    iget-object v1, p0, Lru/stalker/soc/GameActivity;->shotHidden:Ljava/util/List;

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

    .line 469
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    sget-object v4, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-ne v3, v4, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_2

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 470
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shotHidden:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private startCoop()V
    .locals 23

    .line 964
    invoke-virtual/range {p0 .. p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v8

    .line 965
    const-string v0, "coop_role"

    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 966
    const-string v9, "coop_room"

    invoke-virtual {v8, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_c

    if-nez v4, :cond_0

    goto/16 :goto_7

    .line 968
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

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    .line 969
    const-string v10, "coop_relay"

    invoke-virtual {v8, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 970
    const-string v0, "stalker-mobile.ru:5450"

    :cond_1
    move-object v6, v0

    const/16 v0, 0x3a

    .line 971
    invoke-virtual {v6, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v11, 0x0

    if-lez v0, :cond_2

    .line 972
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

    .line 973
    invoke-virtual {v6, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_3
    const/16 v0, 0x154a

    :goto_1
    move v13, v0

    .line 974
    const-string v14, "host"

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    xor-int/lit8 v0, v15, 0x1

    .line 976
    const-string v1, "coop_key"

    invoke-virtual {v8, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "shop_dir"

    const/16 v16, 0x0

    if-eqz v2, :cond_6

    .line 977
    invoke-virtual {v8, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_4

    move-object/from16 v11, v16

    goto :goto_2

    .line 978
    :cond_4
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_2
    sget-object v2, Lru/stalker/soc/GameActivity;->activityLog:Ljava/io/File;

    if-nez v2, :cond_5

    move-object/from16 v2, v16

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    :goto_3
    const-string v12, "crash_file"

    .line 979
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

    .line 978
    invoke-static/range {v0 .. v6}, Lru/stalker/soc/CoopLog;->start(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v0

    move-object v0, v5

    .line 980
    invoke-static {v1, v15}, Lru/stalker/soc/CoopKeepAlive;->start(Landroid/content/Context;Z)V

    goto :goto_4

    :cond_6
    move v11, v0

    move-object v0, v3

    move-object v12, v5

    move/from16 v17, v13

    move-object v13, v1

    move-object/from16 v1, p0

    .line 982
    :goto_4
    new-instance v2, Lru/stalker/soc/CoopTunnel;

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v8, v13}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v5, v0

    move-object v0, v2

    move v2, v3

    move-object v3, v7

    new-instance v7, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda17;

    invoke-direct {v7, v1, v11}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/soc/GameActivity;Z)V

    move-object v11, v5

    move-object v5, v4

    move/from16 v4, v17

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/CoopTunnel;-><init>(Landroid/content/Context;ZLjava/lang/String;ILjava/lang/String;Ljava/lang/String;Lru/stalker/soc/CoopTunnel$Listener;)V

    move-object v4, v5

    iput-object v0, v1, Lru/stalker/soc/GameActivity;->coop:Lru/stalker/soc/CoopTunnel;

    .line 1058
    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda18;

    invoke-direct {v2}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda18;-><init>()V

    iput-object v2, v0, Lru/stalker/soc/CoopTunnel;->ready:Ljava/util/function/BooleanSupplier;

    .line 1065
    iget-object v0, v1, Lru/stalker/soc/GameActivity;->coop:Lru/stalker/soc/CoopTunnel;

    new-instance v2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda19;

    invoke-direct {v2, v1}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/soc/GameActivity;)V

    iput-object v2, v0, Lru/stalker/soc/CoopTunnel;->away:Ljava/util/function/BooleanSupplier;

    .line 1066
    iget-object v0, v1, Lru/stalker/soc/GameActivity;->coop:Lru/stalker/soc/CoopTunnel;

    invoke-static {v1}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/CoopTunnel;->player:Ljava/lang/String;

    .line 1067
    iget-object v7, v1, Lru/stalker/soc/GameActivity;->coop:Lru/stalker/soc/CoopTunnel;

    .line 1068
    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, v11, v7}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda20;-><init>(Ljava/lang/String;Lru/stalker/soc/CoopTunnel;)V

    sput-object v0, Lru/stalker/soc/CoopLog;->status:Ljava/util/function/Supplier;

    .line 1078
    iget-object v0, v1, Lru/stalker/soc/GameActivity;->coop:Lru/stalker/soc/CoopTunnel;

    invoke-virtual {v0}, Lru/stalker/soc/CoopTunnel;->start()V

    .line 1079
    invoke-virtual {v8, v13}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_8

    .line 1081
    :cond_7
    invoke-virtual {v8, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1088
    const-string v0, "coop_mode"

    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/soc/CoopApi;->mpMode(Ljava/lang/String;)[Ljava/lang/String;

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

    .line 1089
    :cond_9
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v6, v3

    :goto_6
    if-eqz v5, :cond_a

    .line 1090
    invoke-static {v6}, Lru/stalker/soc/SocialApi;->resetMp(Ljava/io/File;)V

    :cond_a
    if-eqz v5, :cond_b

    .line 1092
    invoke-virtual {v8, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    invoke-virtual {v8, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    invoke-virtual {v8, v13}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v3, "coop_nick"

    .line 1093
    invoke-virtual {v8, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v8, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v21, v6

    .line 1092
    invoke-static/range {v17 .. v22}, Lru/stalker/soc/VoiceChat;->start(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    .line 1094
    :cond_b
    new-instance v8, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;

    move-object v3, v11

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/soc/GameActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/io/File;Lru/stalker/soc/CoopTunnel;)V

    const-string v2, "coop-social"

    invoke-direct {v8, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v8, v1, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

    .line 1150
    iget-object v0, v1, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1151
    iget-object v0, v1, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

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

    .line 1671
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1672
    iget-wide v2, p0, Lru/stalker/soc/GameActivity;->thermalAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->thermalHot:Z

    return v0

    .line 1673
    :cond_0
    iput-wide v0, p0, Lru/stalker/soc/GameActivity;->thermalAt:J

    .line 1675
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lru/stalker/soc/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 1676
    iget-boolean v1, p0, Lru/stalker/soc/GameActivity;->thermalHot:Z

    .line 1677
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-lt v2, v3, :cond_5

    const/16 v2, 0xa

    .line 1678
    invoke-virtual {v0, v2}, Landroid/os/PowerManager;->getThermalHeadroom(I)F

    move-result v2

    .line 1679
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_3

    const v0, 0x3f59999a    # 0.85f

    cmpl-float v0, v2, v0

    if-gez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->thermalHot:Z

    if-eqz v0, :cond_2

    const v0, 0x3f333333    # 0.7f

    cmpl-float v0, v2, v0

    if-ltz v0, :cond_2

    :cond_1
    move v5, v6

    :cond_2
    iput-boolean v5, p0, Lru/stalker/soc/GameActivity;->thermalHot:Z

    goto :goto_0

    .line 1680
    :cond_3
    invoke-virtual {v0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v0

    if-lt v0, v4, :cond_4

    move v5, v6

    :cond_4
    iput-boolean v5, p0, Lru/stalker/soc/GameActivity;->thermalHot:Z

    goto :goto_0

    .line 1681
    :cond_5
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_8

    .line 1682
    invoke-virtual {v0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v0

    if-ge v0, v4, :cond_6

    .line 1683
    iget-boolean v2, p0, Lru/stalker/soc/GameActivity;->thermalHot:Z

    if-eqz v2, :cond_7

    if-lt v0, v6, :cond_7

    :cond_6
    move v5, v6

    :cond_7
    iput-boolean v5, p0, Lru/stalker/soc/GameActivity;->thermalHot:Z

    .line 1686
    :cond_8
    :goto_0
    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->thermalHot:Z

    if-eq v1, v0, :cond_a

    if-eqz v0, :cond_9

    const-string v0, "thermal: hot, refresh capped at 60 Hz"

    goto :goto_1

    :cond_9
    const-string v0, "thermal: cool, refresh cap lifted"

    :goto_1
    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1688
    :catchall_0
    :cond_a
    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->thermalHot:Z

    return v0
.end method

.method private vibroOn()Z
    .locals 1

    .line 2042
    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->vibro:Z

    return v0
.end method

.method private watchAudioRoute()V
    .locals 4

    .line 624
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lru/stalker/soc/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-nez v0, :cond_0

    goto :goto_0

    .line 626
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/soc/GameActivity;->audioRouteSince:J

    .line 627
    new-instance v1, Lru/stalker/soc/GameActivity$7;

    invoke-direct {v1, p0}, Lru/stalker/soc/GameActivity$7;-><init>(Lru/stalker/soc/GameActivity;)V

    new-instance v2, Landroid/os/Handler;

    .line 635
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 627
    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private watchDisplaySwitch(Landroid/content/SharedPreferences;I)V
    .locals 2

    .line 1643
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda22;-><init>(Lru/stalker/soc/GameActivity;ILandroid/content/SharedPreferences;)V

    const-wide/16 p1, 0x3e8

    invoke-virtual {v0, v1, p1, p2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static writeMpRanks(Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 8

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 1160
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1161
    const-string v1, "host"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/16 v2, 0xa

    const/16 v3, 0x3d

    .line 1162
    const-string v4, "nick"

    const-string v5, "mp"

    if-eqz v1, :cond_1

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/soc/CoopApi;->latinName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1163
    :cond_1
    const-string v1, "members"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    if-eqz p0, :cond_3

    .line 1164
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v1, v6, :cond_3

    .line 1165
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 1166
    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/soc/CoopApi;->latinName(Ljava/lang/String;)Ljava/lang/String;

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

    .line 1168
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_4

    goto :goto_2

    .line 1169
    :cond_4
    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    const-string v2, "mp_ranks.txt"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1170
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1171
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception p1

    .line 1169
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

    .line 540
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/soc/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "touch_windows_on"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 541
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->inv:Lru/stalker/soc/InvOverlay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/soc/InvOverlay;->off()V

    .line 542
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->talk:Lru/stalker/soc/TalkOverlay;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/soc/TalkOverlay;->off()V

    .line 543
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

    .line 595
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->createSDLSurface(Landroid/content/Context;)Lorg/libsdl/app/SDLSurface;

    move-result-object p1

    .line 596
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "width"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "height"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-lez v0, :cond_0

    if-lez v1, :cond_0

    .line 599
    invoke-virtual {p1}, Lorg/libsdl/app/SDLSurface;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    :cond_0
    return-object p1
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 2242
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->padWheelActive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2243
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    const v1, 0x1000010

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_3

    const/16 v0, 0xb

    .line 2244
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/16 v1, 0xe

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    const/16 v2, 0xc

    .line 2245
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    const/16 v3, 0xd

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/4 v4, 0x0

    .line 2246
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

    .line 2249
    :goto_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {v0, v4, v6}, Lru/stalker/soc/TouchControls;->padWheelStick(FF)V

    .line 2250
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 2251
    :cond_2
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/soc/GameActivity;->padLastMotion:Landroid/view/MotionEvent;

    return v5

    .line 2254
    :cond_3
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    .line 2117
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, Lru/stalker/soc/KeyBinds;->isConsole(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 2118
    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/soc/GameActivity;->padWheelButton(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 2119
    :cond_1
    invoke-static {p1}, Lru/stalker/soc/GameActivity;->isPhoneTrigger(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v0, :cond_6

    .line 2122
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/16 v2, 0x8a

    const/4 v3, 0x0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    if-ne p1, v2, :cond_2

    move v3, v1

    :cond_2
    invoke-virtual {v0, v3, v1}, Lru/stalker/soc/TouchControls;->shoulderTrigger(ZZ)V

    goto :goto_1

    .line 2123
    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    if-ne p1, v2, :cond_4

    move p1, v1

    goto :goto_0

    :cond_4
    move p1, v3

    :goto_0
    invoke-virtual {v0, p1, v3}, Lru/stalker/soc/TouchControls;->shoulderTrigger(ZZ)V

    :cond_5
    :goto_1
    return v1

    .line 2126
    :cond_6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_8

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->liveHud:Lru/stalker/soc/LiveHud;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lru/stalker/soc/LiveHud;->chatOpen()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2127
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_7

    iget-object p1, p0, Lru/stalker/soc/GameActivity;->liveHud:Lru/stalker/soc/LiveHud;

    invoke-virtual {p1}, Lru/stalker/soc/LiveHud;->closeChat()V

    :cond_7
    return v1

    .line 2130
    :cond_8
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-ne v0, v2, :cond_e

    .line 2131
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->ctrlPanel:Lru/stalker/soc/ControlsPanel;

    if-eqz v0, :cond_9

    .line 2132
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->closeControlsPanel()V

    goto :goto_2

    .line 2133
    :cond_9
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    if-eqz v0, :cond_a

    .line 2134
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shop:Lru/stalker/soc/ShopPage;

    invoke-virtual {p1}, Lru/stalker/soc/ShopPage;->back()Z

    move-result p1

    if-nez p1, :cond_d

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->closeShop()V

    goto :goto_2

    .line 2135
    :cond_a
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2136
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    iget-object p1, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {p1, v1}, Lru/stalker/soc/TouchControls;->endEdit(Z)V

    goto :goto_2

    .line 2137
    :cond_b
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/16 v2, 0x6f

    if-nez v0, :cond_c

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_c

    .line 2138
    invoke-static {v2}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V

    goto :goto_2

    .line 2139
    :cond_c
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_d

    .line 2140
    invoke-static {v2}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V

    :cond_d
    :goto_2
    return v1

    .line 2144
    :cond_e
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected getArguments()[Ljava/lang/String;
    .locals 7

    .line 584
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 585
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 586
    const-string v2, "args"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 587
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

    .line 590
    :cond_1
    new-array v0, v2, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method protected getLibraries()[Ljava/lang/String;
    .locals 3

    .line 567
    const-string v0, "SDL2"

    const-string v1, "xrsoc"

    const-string v2, "c++_shared"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$ack$26$ru-stalker-soc-GameActivity(ZLjava/util/List;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1516
    iput-boolean v0, p0, Lru/stalker/soc/GameActivity;->acking:Z

    if-eqz p1, :cond_0

    .line 1517
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->toAck:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$ack$27$ru-stalker-soc-GameActivity(Ljava/lang/String;Ljava/util/List;)V
    .locals 2

    .line 1509
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1510
    const-string v1, "w"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1511
    const-string p1, "ids"

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1512
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->shopDir:Ljava/io/File;

    const-string v1, "ack"

    invoke-static {p1, v1, v0}, Lru/stalker/soc/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1

    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 1515
    :goto_0
    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda29;-><init>(Lru/stalker/soc/GameActivity;ZLjava/util/List;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$captureFrame$0$ru-stalker-soc-GameActivity(Landroid/graphics/Bitmap;)V
    .locals 5

    .line 185
    invoke-static {p0}, Lru/stalker/soc/ControlsPanel;->frameFile(Landroid/content/Context;)Ljava/io/File;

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

    .line 186
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    :try_start_1
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x56

    invoke-virtual {p1, v3, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 188
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 189
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return-void

    :catchall_0
    move-exception p1

    .line 186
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

.method synthetic lambda$captureFrame$1$ru-stalker-soc-GameActivity(Landroid/graphics/Bitmap;I)V
    .locals 1

    .line 0
    if-eqz p2, :cond_0

    return-void

    .line 182
    :cond_0
    iput-object p1, p0, Lru/stalker/soc/GameActivity;->lastFrame:Landroid/graphics/Bitmap;

    .line 184
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda16;-><init>(Lru/stalker/soc/GameActivity;Landroid/graphics/Bitmap;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 190
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$coopEnded$19$ru-stalker-soc-GameActivity(Ljava/lang/String;)V
    .locals 2

    .line 1224
    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->coopEnding:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1225
    iput-boolean v0, p0, Lru/stalker/soc/GameActivity;->coopEnding:Z

    .line 1226
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/CoopLog;->ev(Ljava/lang/String;)V

    .line 1227
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/soc/LauncherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x34000000

    .line 1228
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1229
    const-string v1, "coop_ended"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1230
    invoke-virtual {p0, v0}, Lru/stalker/soc/GameActivity;->startActivity(Landroid/content/Intent;)V

    .line 1231
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$coopNotice$11$ru-stalker-soc-GameActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 865
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$fetchOrders$24$ru-stalker-soc-GameActivity(JLorg/json/JSONArray;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 1484
    iput-boolean v0, p0, Lru/stalker/soc/GameActivity;->fetching:Z

    .line 1485
    invoke-direct {p0, p1, p2}, Lru/stalker/soc/GameActivity;->setShopBalance(J)V

    if-nez p3, :cond_0

    goto :goto_2

    .line 1487
    :cond_0
    :goto_0
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge v0, p1, :cond_5

    .line 1488
    invoke-virtual {p3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 1490
    :cond_1
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1491
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 1492
    :cond_2
    iget-object v1, p0, Lru/stalker/soc/GameActivity;->delivered:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1493
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->toAck:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lru/stalker/soc/GameActivity;->toAck:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1496
    :cond_3
    const-string v1, "s"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "n"

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p2, v1, p1}, Lru/stalker/soc/GameActivity;->nativeShopDeliver(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_4
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-void
.end method

.method synthetic lambda$fetchOrders$25$ru-stalker-soc-GameActivity(Ljava/lang/String;)V
    .locals 6

    .line 0
    const-string v0, "wallet?w="

    const/4 v1, 0x0

    const-wide/16 v2, -0x1

    .line 1473
    :try_start_0
    iget-object v4, p0, Lru/stalker/soc/GameActivity;->shopDir:Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lru/stalker/soc/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1

    .line 1474
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1477
    iget-object v0, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "orders"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 1478
    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "balance"

    invoke-virtual {p1, v0, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1483
    :catch_0
    :cond_0
    new-instance p1, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, v2, v3, v1}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/GameActivity;JLorg/json/JSONArray;)V

    invoke-virtual {p0, p1}, Lru/stalker/soc/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$hideUiForShot$4$ru-stalker-soc-GameActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 451
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    const/4 v1, 0x3

    if-ne p2, v1, :cond_1

    .line 452
    :cond_0
    new-instance p2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return v0
.end method

.method synthetic lambda$makeFallen$31$ru-stalker-soc-GameActivity()Z
    .locals 3

    .line 1765
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1767
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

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

.method synthetic lambda$makeLive$32$ru-stalker-soc-GameActivity()Lru/stalker/soc/LegendBanner;
    .locals 1

    .line 1883
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->legendBanner:Lru/stalker/soc/LegendBanner;

    return-object v0
.end method

.method synthetic lambda$makeLive$33$ru-stalker-soc-GameActivity(Ljava/io/File;)V
    .locals 0

    .line 1885
    invoke-static {p0, p1}, Lru/stalker/soc/LiveSync;->fetch(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$makeShopButton$22$ru-stalker-soc-GameActivity(Landroid/view/View;)V
    .locals 0

    .line 1417
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->openShop()V

    return-void
.end method

.method synthetic lambda$makeTalk$6$ru-stalker-soc-GameActivity(Z)V
    .locals 0

    .line 547
    iput-boolean p1, p0, Lru/stalker/soc/GameActivity;->invShown:Z

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->overlayShown()V

    return-void
.end method

.method synthetic lambda$makeTalk$7$ru-stalker-soc-GameActivity(Z)V
    .locals 0

    .line 550
    iput-boolean p1, p0, Lru/stalker/soc/GameActivity;->talkShown:Z

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->overlayShown()V

    return-void
.end method

.method synthetic lambda$makeTalk$8$ru-stalker-soc-GameActivity()V
    .locals 3

    .line 556
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->vibroOn()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->haptics:Lru/stalker/soc/Haptics;

    const/16 v1, 0x8

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/Haptics;->play(IF)V

    :cond_0
    return-void
.end method

.method synthetic lambda$mpCredited$18$ru-stalker-soc-GameActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 1187
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$new$35$ru-stalker-soc-GameActivity()V
    .locals 3

    .line 2190
    iget v0, p0, Lru/stalker/soc/GameActivity;->padWheelKey:I

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v1, :cond_1

    const/16 v2, 0x67

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Lru/stalker/soc/TouchControls;->padWheelOpen(Z)Z

    move-result v0

    iput-boolean v0, p0, Lru/stalker/soc/GameActivity;->padWheelOpened:Z

    :cond_1
    return-void
.end method

.method synthetic lambda$onCreate$10$ru-stalker-soc-GameActivity()Z
    .locals 1

    .line 743
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    .line 744
    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$onCreate$9$ru-stalker-soc-GameActivity()Z
    .locals 1

    .line 738
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopView:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    .line 739
    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$setupLayoutChip$2$ru-stalker-soc-GameActivity(Landroid/view/View;)V
    .locals 0

    .line 247
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->openControlsPanel()V

    return-void
.end method

.method synthetic lambda$setupShop$20$ru-stalker-soc-GameActivity()Lru/stalker/soc/ShopMini$Host;
    .locals 1

    .line 1290
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shopCache:Lru/stalker/soc/ShopPage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->miniHost()Lru/stalker/soc/ShopMini$Host;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$setupShop$21$ru-stalker-soc-GameActivity(Lru/stalker/soc/ShopMini$Pick;)V
    .locals 1

    .line 1291
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->openShop()V

    .line 1292
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shop:Lru/stalker/soc/ShopPage;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lru/stalker/soc/ShopPage;->openPick(Lru/stalker/soc/ShopMini$Pick;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$startCoop$12$ru-stalker-soc-GameActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 1008
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$startCoop$13$ru-stalker-soc-GameActivity()V
    .locals 8

    .line 1029
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3a98

    add-long/2addr v0, v2

    .line 1030
    :goto_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->coopFollowing()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Lru/stalker/soc/GameActivity;->coopHostQuit()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_0

    const-wide/16 v2, 0x1f4

    .line 1032
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1037
    :cond_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->coopFollowing()Z

    move-result v0

    const-string v1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443 \u0438 \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f (\u0438\u043b\u0438 \u0435\u0451 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u0430) \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d. \u041a\u043e\u0433\u0434\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u043d\u043e\u0432\u0430 \u0431\u0443\u0434\u0435\u0442 \u0432 \u0417\u043e\u043d\u0435, \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb."

    if-nez v0, :cond_3

    .line 1038
    invoke-static {}, Lru/stalker/soc/GameActivity;->coopHostQuit()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    goto :goto_1

    .line 1039
    :cond_1
    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->coopHostAway:Z

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const-string v1, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b \u0438\u043b\u0438 \u043f\u0440\u043e\u043f\u0430\u043b\u0430 \u0441\u0432\u044f\u0437\u044c \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    .line 1038
    :goto_1
    invoke-direct {p0, v1}, Lru/stalker/soc/GameActivity;->coopEnded(Ljava/lang/String;)V

    return-void

    .line 1042
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1043
    :cond_4
    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->coopEnding:Z

    if-nez v0, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/32 v6, 0x3a980

    cmp-long v0, v4, v6

    if-gez v0, :cond_5

    const-wide/16 v4, 0x7d0

    .line 1045
    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1049
    invoke-static {}, Lru/stalker/soc/GameActivity;->coopFollowing()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_3

    .line 1051
    :cond_5
    invoke-static {}, Lru/stalker/soc/GameActivity;->coopFollowing()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1052
    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->coopHostAway:Z

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u043a \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0443 \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    :goto_2
    invoke-direct {p0, v1}, Lru/stalker/soc/GameActivity;->coopEnded(Ljava/lang/String;)V

    :catch_0
    :cond_7
    :goto_3
    return-void
.end method

.method synthetic lambda$startCoop$14$ru-stalker-soc-GameActivity(ZLjava/lang/String;I)V
    .locals 8

    .line 983
    sget-object v0, Lru/stalker/soc/GameActivity;->coopState:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    sget v0, Lru/stalker/soc/GameActivity;->coopGuests:I

    if-eq p3, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 984
    :goto_1
    sput-object p2, Lru/stalker/soc/GameActivity;->coopState:Ljava/lang/String;

    .line 985
    sput p3, Lru/stalker/soc/GameActivity;->coopGuests:I

    .line 987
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

    .line 988
    iget-boolean v4, p0, Lru/stalker/soc/GameActivity;->coopRelayOpen:Z

    if-eq v1, v4, :cond_4

    .line 989
    iput-boolean v1, p0, Lru/stalker/soc/GameActivity;->coopRelayOpen:Z

    .line 990
    iget-object v1, p0, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v1, :cond_4

    .line 991
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_4
    if-eqz v0, :cond_5

    .line 994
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

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    .line 995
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

    invoke-static {v0}, Lru/stalker/soc/CoopLog;->ev(Ljava/lang/String;)V

    .line 1000
    :cond_5
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v4, 0x0

    if-eqz v0, :cond_9

    if-nez p1, :cond_6

    if-nez p3, :cond_9

    .line 1001
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1002
    iget-wide v6, p0, Lru/stalker/soc/GameActivity;->coopNoRelaySince:J

    cmp-long p3, v6, v4

    if-nez p3, :cond_7

    iput-wide v0, p0, Lru/stalker/soc/GameActivity;->coopNoRelaySince:J

    goto :goto_3

    .line 1003
    :cond_7
    iget-boolean p3, p0, Lru/stalker/soc/GameActivity;->coopNoRelayTold:Z

    if-nez p3, :cond_b

    iget-wide v3, p0, Lru/stalker/soc/GameActivity;->coopNoRelaySince:J

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x4e20

    cmp-long p3, v0, v3

    if-lez p3, :cond_b

    .line 1004
    iput-boolean v2, p0, Lru/stalker/soc/GameActivity;->coopNoRelayTold:Z

    if-eqz p1, :cond_8

    .line 1005
    const-string p3, "\u041e\u0442\u0440\u044f\u0434: \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u043a \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0443 \u043d\u0435 \u0432\u043e\u0439\u0442\u0438. "

    goto :goto_2

    .line 1006
    :cond_8
    const-string p3, "\u041e\u0442\u0440\u044f\u0434: \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043e\u0442\u0440\u044f\u0434\u0430 \u2014 \u0431\u043e\u0439\u0446\u044b \u043d\u0435 \u0441\u043c\u043e\u0433\u0443\u0442 \u0432\u043e\u0439\u0442\u0438. "

    :goto_2
    const-string v0, "\u041e\u0442\u0440\u044f\u0434 \u0438\u0434\u0451\u0442 \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e, \u00ab\u0427\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441\u00bb \u0435\u043c\u0443 \u043d\u0435 \u043f\u043e\u043c\u043e\u0433\u0430\u0435\u0442: \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0443\u044e \u0441\u0435\u0442\u044c \u0438\u043b\u0438 \u0412\u041f\u041d."

    invoke-virtual {p3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1008
    new-instance v0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0, p3}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda35;-><init>(Lru/stalker/soc/GameActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_3

    .line 1010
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
    iput-wide v4, p0, Lru/stalker/soc/GameActivity;->coopNoRelaySince:J

    :cond_b
    :goto_3
    const/4 p3, 0x0

    .line 1014
    const-string v0, "\u0421\u0432\u044f\u0437\u044c \u0441 \u043e\u0442\u0440\u044f\u0434\u043e\u043c \u043f\u043e\u0442\u0435\u0440\u044f\u043d\u0430"

    if-nez p1, :cond_c

    goto :goto_5

    .line 1015
    :cond_c
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u0432\u0435\u0440\u043d\u0443\u043b \u0438\u0433\u0440\u0443 \u0438 \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u043b\u0441\u044f (\u0438\u043b\u0438 \u0435\u0451 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u0430) \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d. \u041a\u043e\u0433\u0434\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0441\u043d\u043e\u0432\u0430 \u0431\u0443\u0434\u0435\u0442 \u0432 \u0417\u043e\u043d\u0435, \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb."

    if-eqz v1, :cond_e

    iget-boolean p3, p0, Lru/stalker/soc/GameActivity;->coopHostAway:Z

    if-eqz p3, :cond_d

    :goto_4
    move-object p3, v2

    goto :goto_5

    :cond_d
    const-string p3, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b \u0438\u043b\u0438 \u043f\u0440\u043e\u043f\u0430\u043b\u0430 \u0441\u0432\u044f\u0437\u044c \u2014 \u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d."

    goto :goto_5

    .line 1016
    :cond_e
    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0437\u0430\u043a\u0440\u044b\u0442"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-boolean p3, p0, Lru/stalker/soc/GameActivity;->coopHostAway:Z

    if-eqz p3, :cond_f

    goto :goto_4

    .line 1017
    :cond_f
    const-string p3, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430 \u043d\u0435\u0442 \u0432 \u0417\u043e\u043d\u0435 \u0443\u0436\u0435 \u0442\u0440\u0438 \u043c\u0438\u043d\u0443\u0442\u044b \u2014 \u043e\u0442\u0440\u044f\u0434 \u043d\u0435 \u0434\u043e\u0436\u0434\u0430\u043b\u0441\u044f \u0435\u0433\u043e. \u0412\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb, \u043a\u043e\u0433\u0434\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442 \u0438\u0433\u0440\u0443."

    goto :goto_5

    .line 1018
    :cond_10
    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0443\u0436\u0435 \u043f\u043e\u043b\u043d\u044b\u0439"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const-string p3, "\u0412 \u043e\u0442\u0440\u044f\u0434\u0435 \u0443\u0436\u0435 \u0442\u0440\u0438 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u2014 \u043c\u0435\u0441\u0442 \u043d\u0435\u0442."

    goto :goto_5

    .line 1019
    :cond_11
    const-string v1, "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043e\u0442\u0440\u044f\u0434\u0443"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    iget-boolean p3, p0, Lru/stalker/soc/GameActivity;->coopHostAway:Z

    if-eqz p3, :cond_12

    goto :goto_4

    .line 1020
    :cond_12
    const-string p3, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u043a\u0440\u044b\u043b \u044d\u0442\u043e\u0442 \u043e\u0442\u0440\u044f\u0434: \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b, \u0440\u0430\u0441\u043f\u0443\u0441\u0442\u0438\u043b \u0435\u0433\u043e \u0438\u043b\u0438 \u0441\u043e\u0431\u0440\u0430\u043b \u043d\u043e\u0432\u044b\u0439. \u0412\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u043b\u043e\u0431\u0431\u0438 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb (\u00ab\u041e\u0442\u0440\u044f\u0434\u00bb \u2014 \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u0435 \u043e\u0442\u0440\u044f\u0434\u044b) \u0438\u043b\u0438 \u043f\u043e \u043d\u043e\u0432\u043e\u043c\u0443 \u043f\u0440\u0438\u0433\u043b\u0430\u0448\u0435\u043d\u0438\u044e \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430."

    .line 1023
    :cond_13
    :goto_5
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_14

    if-eqz p1, :cond_14

    .line 1026
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda36;

    invoke-direct {p2, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda36;-><init>(Lru/stalker/soc/GameActivity;)V

    const-string p3, "coop-follow"

    invoke-direct {p1, p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1053
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_14
    if-eqz p3, :cond_15

    .line 1056
    invoke-direct {p0, p3}, Lru/stalker/soc/GameActivity;->coopEnded(Ljava/lang/String;)V

    :cond_15
    return-void
.end method

.method synthetic lambda$startCoop$17$ru-stalker-soc-GameActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/io/File;Lru/stalker/soc/CoopTunnel;)V
    .locals 19

    .line 0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v9, p5

    if-nez v1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    .line 1095
    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-static {v0, v2}, Lru/stalker/soc/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 1096
    const-string v11, "host"

    move-object/from16 v1, p2

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 1097
    :catch_0
    :cond_1
    :goto_1
    iget-boolean v1, v0, Lru/stalker/soc/GameActivity;->coopSocialStop:Z

    const-string v13, "coop"

    const/4 v14, 0x1

    if-nez v1, :cond_14

    .line 1098
    invoke-direct {v0}, Lru/stalker/soc/GameActivity;->coopAwayLong()Z

    move-result v15

    .line 1099
    iget-boolean v1, v0, Lru/stalker/soc/GameActivity;->coopRelayOpen:Z

    const-wide/16 v16, 0x0

    const/4 v2, 0x0

    if-eqz v12, :cond_4

    move v3, v1

    .line 1102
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

    iget-boolean v7, v0, Lru/stalker/soc/GameActivity;->coopRelayOpen:Z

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
    iget-wide v4, v0, Lru/stalker/soc/GameActivity;->coopStoppedAt:J

    cmp-long v4, v4, v16

    if-eqz v4, :cond_3

    move v4, v14

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    .line 1103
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

    .line 1102
    invoke-static {v1}, Lru/stalker/soc/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v13, v1}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;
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

    .line 1107
    :catch_7
    :goto_5
    :try_start_7
    invoke-static {v0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "coop?me="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&g=soc"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/soc/SocialApi;->get(Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 1108
    invoke-virtual {v1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, v1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "mine"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_6

    :cond_5
    const/4 v2, 0x0

    :goto_6
    if-eqz v2, :cond_6

    if-eqz p4, :cond_6

    .line 1109
    invoke-static {v2, v9}, Lru/stalker/soc/GameActivity;->writeMpRanks(Lorg/json/JSONObject;Ljava/io/File;)V

    :cond_6
    if-eqz v2, :cond_8

    .line 1111
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_8

    .line 1112
    const-string v5, "portrait"

    const-string v6, "nick"

    if-eqz v3, :cond_7

    :try_start_8
    sget-object v7, Lru/stalker/soc/GameActivity;->coopPortraits:Ljava/util/Map;

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v5, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v7, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1113
    :cond_7
    const-string v3, "members"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_8

    move v7, v10

    .line 1114
    :goto_7
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_8

    .line 1115
    sget-object v8, Lru/stalker/soc/GameActivity;->coopPortraits:Ljava/util/Map;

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

    .line 1117
    invoke-virtual {v1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_d

    if-eqz v2, :cond_9

    .line 1119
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

    .line 1120
    const-string v3, "hostAway"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    move v2, v14

    goto :goto_9

    :cond_a
    const/4 v2, 0x0

    .line 1121
    :goto_9
    invoke-virtual/range {p6 .. p6}, Lru/stalker/soc/CoopTunnel;->quietMs()J

    move-result-wide v5

    if-eqz v2, :cond_c

    cmp-long v3, v5, v16

    if-lez v3, :cond_b

    const-wide/16 v7, 0xbb8

    cmp-long v3, v5, v7

    if-ltz v3, :cond_c

    .line 1123
    :cond_b
    invoke-direct {v0, v14}, Lru/stalker/soc/GameActivity;->coopHostAwaySeen(Z)V

    goto :goto_a

    :cond_c
    if-eqz v1, :cond_d

    if-nez v2, :cond_d

    const/4 v10, 0x0

    .line 1124
    invoke-direct {v0, v10}, Lru/stalker/soc/GameActivity;->coopHostAwaySeen(Z)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :cond_d
    :goto_a
    const/4 v2, 0x0

    :goto_b
    const/16 v1, 0x3c

    if-ge v2, v1, :cond_1

    .line 1127
    iget-boolean v1, v0, Lru/stalker/soc/GameActivity;->coopSocialStop:Z

    if-nez v1, :cond_1

    const-wide/16 v5, 0x3e8

    .line 1129
    :try_start_9
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_0

    if-eqz p4, :cond_e

    .line 1133
    rem-int/lit8 v1, v2, 0x5

    const/4 v3, 0x4

    if-ne v1, v3, :cond_e

    const/4 v10, 0x0

    invoke-static {v4, v9, v10}, Lru/stalker/soc/SocialApi;->sendMp(Ljava/lang/String;Ljava/io/File;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/soc/GameActivity;->mpCredited(Lorg/json/JSONObject;)V

    :cond_e
    if-eqz v12, :cond_11

    .line 1135
    invoke-direct {v0}, Lru/stalker/soc/GameActivity;->coopAwayLong()Z

    move-result v1

    if-eq v1, v15, :cond_f

    goto/16 :goto_1

    .line 1137
    :cond_f
    iget-boolean v1, v0, Lru/stalker/soc/GameActivity;->coopRelayOpen:Z

    move/from16 v3, v18

    if-eq v1, v3, :cond_10

    goto/16 :goto_1

    :cond_10
    const/4 v10, 0x0

    goto :goto_d

    :cond_11
    move/from16 v3, v18

    .line 1139
    invoke-virtual/range {p6 .. p6}, Lru/stalker/soc/CoopTunnel;->quietMs()J

    move-result-wide v5

    .line 1140
    iget-boolean v1, v0, Lru/stalker/soc/GameActivity;->coopHostAway:Z

    if-eqz v1, :cond_12

    cmp-long v1, v5, v16

    if-lez v1, :cond_12

    const-wide/16 v7, 0x7d0

    cmp-long v1, v5, v7

    if-gez v1, :cond_12

    const/4 v10, 0x0

    invoke-direct {v0, v10}, Lru/stalker/soc/GameActivity;->coopHostAwaySeen(Z)V

    goto :goto_c

    :cond_12
    const/4 v10, 0x0

    :goto_c
    const/16 v1, 0x9

    if-lt v2, v1, :cond_13

    .line 1141
    iget-boolean v1, v0, Lru/stalker/soc/GameActivity;->coopHostAway:Z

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

    .line 1145
    invoke-static {v4, v9, v14}, Lru/stalker/soc/SocialApi;->sendMp(Ljava/lang/String;Ljava/io/File;Z)Lorg/json/JSONObject;

    .line 1147
    :cond_15
    :try_start_a
    const-string v1, "action"

    const-string v2, "leave"

    const-string v3, "room"

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/soc/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v13, v1}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    :catch_9
    return-void
.end method

.method synthetic lambda$watchDisplaySwitch$29$ru-stalker-soc-GameActivity(ILandroid/content/SharedPreferences;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1645
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move v1, v0

    :goto_0
    if-nez v1, :cond_4

    .line 1647
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/16 v1, 0x19

    if-ge p1, v1, :cond_1

    goto :goto_2

    .line 1651
    :cond_1
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/16 v0, 0x258

    if-ge p1, v0, :cond_3

    add-int/lit8 p1, p1, 0x1

    .line 1652
    invoke-direct {p0, p2, p1}, Lru/stalker/soc/GameActivity;->watchDisplaySwitch(Landroid/content/SharedPreferences;I)V

    :cond_3
    :goto_1
    return-void

    .line 1648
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
    .locals 13

    .line 644
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ui_render"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 645
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "gpu"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 646
    const-string v4, "Adreno"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    :cond_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->isAdreno()Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    move v4, v3

    goto :goto_0

    :cond_2
    move v4, v2

    .line 647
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

    .line 649
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/high16 v5, 0x1000000

    invoke-virtual {v4, v5, v5}, Landroid/view/Window;->setFlags(II)V

    .line 652
    :cond_5
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "crash_file"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 654
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    .line 655
    new-instance v6, Ljava/io/File;

    const-string v7, "activity.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v6, Lru/stalker/soc/GameActivity;->activityLog:Ljava/io/File;

    .line 656
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 659
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 660
    invoke-static {v4}, Lru/stalker/soc/GameActivity;->installJavaCrashHandler(Ljava/lang/String;)V

    .line 662
    :try_start_0
    const-string v6, "XRAY_EARLY_LOG"

    new-instance v7, Ljava/io/File;

    const-string v8, "early.txt"

    invoke-direct {v7, v5, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 665
    const-string v6, "XRAY_TEX_CACHE"

    new-instance v7, Ljava/io/File;

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getCacheDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "textures"

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 666
    const-string v6, "XRAY_FRAME_TRACE"

    new-instance v7, Ljava/io/File;

    const-string v8, "frame_trace.txt"

    invoke-direct {v7, v5, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 667
    new-instance v6, Ljava/io/File;

    const-string v7, "status.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 668
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 669
    const-string v7, "XRAY_STATUS_FILE"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 670
    new-instance v6, Ljava/io/File;

    const-string v7, "hang.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 671
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 672
    const-string v7, "XRAY_HANG_FILE"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 673
    new-instance v6, Ljava/io/File;

    const-string v7, "signals.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 674
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 675
    const-string v7, "XRAY_SIGNAL_LOG"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 677
    new-instance v6, Ljava/io/File;

    const-string v7, "stages.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 678
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 679
    const-string v7, "XRAY_STAGES_FILE"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 680
    new-instance v6, Ljava/io/File;

    const-string v7, "perf.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 681
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 682
    const-string v7, "XRAY_PERF_FILE"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 683
    iput-object v6, p0, Lru/stalker/soc/GameActivity;->perfFile:Ljava/io/File;

    .line 684
    invoke-static {p0, v5}, Lru/stalker/soc/Telemetry;->start(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 686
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

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    .line 688
    :cond_6
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "width"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v5, "height"

    invoke-virtual {v1, v5, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-eqz v4, :cond_7

    .line 690
    :try_start_1
    const-string v5, "XRAY_CRASH_FILE"

    invoke-static {v5, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_7
    if-eqz v4, :cond_8

    .line 692
    const-string v5, "ALSOFT_LOGFILE"

    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    const-string v7, "openal.txt"

    invoke-direct {v6, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 695
    const-string v4, "ALSOFT_LOGLEVEL"

    const-string v5, "3"

    invoke-static {v4, v5, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 697
    :cond_8
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "fsltx"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_9

    .line 698
    const-string v5, "XRAY_FSLTX"

    invoke-static {v5, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 699
    :cond_9
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "ovlm"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 700
    const-string v5, "XRAY_OVLM"

    invoke-static {v5, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 706
    :cond_a
    const-string v4, "SDL_JOYSTICK_HIDAPI"

    const-string v5, "0"

    invoke-static {v4, v5, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 707
    const-string v4, "SDL_ANDROID_BUFFER_WIDTH"

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 708
    const-string v4, "SDL_ANDROID_BUFFER_HEIGHT"

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 711
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "audio_drivers"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 712
    const-string v5, "ALSOFT_DRIVERS"

    invoke-static {v5, v4, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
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

    .line 714
    :goto_3
    sput-boolean v0, Lorg/libsdl/app/SDLSurface;->sReportSurfaceAsDevice:Z

    .line 715
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x480

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 716
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v4, 0x3

    const/16 v5, 0x1e

    if-lt v0, v1, :cond_e

    .line 717
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 718
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v5, :cond_d

    move v1, v4

    goto :goto_4

    :cond_d
    move v1, v3

    .line 720
    :goto_4
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 721
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 723
    :cond_e
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onCreate(Landroid/os/Bundle;)V

    .line 724
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v5, :cond_f

    .line 725
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 726
    iput v4, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 727
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 729
    :cond_f
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->hideBars()V

    .line 730
    sget-boolean p1, Lru/stalker/soc/GameActivity;->mBrokenLibraries:Z

    if-nez p1, :cond_14

    sget-object p1, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-nez p1, :cond_10

    goto/16 :goto_6

    .line 731
    :cond_10
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->watchAudioRoute()V

    .line 734
    sget-object p1, Lru/stalker/soc/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Lorg/libsdl/app/SDLSurface;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 736
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeControls()V

    .line 737
    const-string p1, "launcher"

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lru/stalker/soc/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "squad_hud"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const/4 v5, -0x2

    if-eqz v4, :cond_11

    .line 738
    new-instance v4, Lru/stalker/soc/SquadHud;

    new-instance v6, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda23;

    invoke-direct {v6, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda23;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-direct {v4, p0, v6}, Lru/stalker/soc/SquadHud;-><init>(Landroid/content/Context;Lru/stalker/soc/SquadHud$Gate;)V

    iput-object v4, p0, Lru/stalker/soc/GameActivity;->squadHud:Lru/stalker/soc/SquadHud;

    .line 740
    sget-object v4, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v6, p0, Lru/stalker/soc/GameActivity;->squadHud:Lru/stalker/soc/SquadHud;

    new-instance v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    iget-object v4, p0, Lru/stalker/soc/GameActivity;->squadHud:Lru/stalker/soc/SquadHud;

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->fpsCounterOn()Z

    move-result v6

    invoke-virtual {v4, v6}, Lru/stalker/soc/SquadHud;->setFpsCounter(Z)V

    .line 742
    iget-object v4, p0, Lru/stalker/soc/GameActivity;->squadHud:Lru/stalker/soc/SquadHud;

    invoke-virtual {v4}, Lru/stalker/soc/SquadHud;->start()V

    .line 743
    new-instance v4, Lru/stalker/soc/CoopChat;

    iget-object v6, p0, Lru/stalker/soc/GameActivity;->squadHud:Lru/stalker/soc/SquadHud;

    new-instance v7, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda24;

    invoke-direct {v7, p0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda24;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-direct {v4, p0, v6, v7}, Lru/stalker/soc/CoopChat;-><init>(Landroid/content/Context;Lru/stalker/soc/SquadHud;Lru/stalker/soc/CoopChat$Gate;)V

    .line 745
    sget-object v6, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    new-instance v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v7, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 746
    invoke-virtual {v4}, Lru/stalker/soc/CoopChat;->start()V

    .line 747
    iput-object v4, p0, Lru/stalker/soc/GameActivity;->coopChat:Lru/stalker/soc/CoopChat;

    .line 751
    :cond_11
    invoke-virtual {p0, p1, v0}, Lru/stalker/soc/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v6, "touch_windows_on"

    invoke-interface {v4, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 752
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v6, "foto"

    invoke-virtual {v4, v6, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_12

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeTalk()V

    .line 753
    :cond_12
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeLegend()V

    .line 754
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeLive()V

    .line 755
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeFallen()V

    .line 756
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeArena()V

    .line 757
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->makeHelp()V

    .line 758
    sget-object v4, Lru/stalker/soc/GameActivity;->mSurface:Lorg/libsdl/app/SDLSurface;

    invoke-virtual {v4}, Lorg/libsdl/app/SDLSurface;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v4

    new-instance v6, Lru/stalker/soc/GameActivity$8;

    invoke-direct {v6, p0}, Lru/stalker/soc/GameActivity$8;-><init>(Lru/stalker/soc/GameActivity;)V

    invoke-interface {v4, v6}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 766
    iget-object v4, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    const/16 v6, 0x8

    invoke-virtual {v4, v6}, Lru/stalker/soc/TouchControls;->setVisibility(I)V

    .line 769
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 770
    const-string v4, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026 \u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043d\u044f\u0442\u044c \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043c\u0438\u043d\u0443\u0442 \u2014 \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443"

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0x33172340

    .line 771
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x2

    const/high16 v6, 0x41500000    # 13.0f

    .line 772
    invoke-virtual {v11, v4, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v4, 0x11

    .line 773
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v6, -0x1000000

    const/high16 v7, 0x40800000    # 4.0f

    const/4 v8, 0x0

    .line 774
    invoke-virtual {v11, v7, v8, v4, v6}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 776
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v1, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xc

    .line 778
    invoke-virtual {v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 779
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x41900000    # 18.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 780
    :try_start_2
    sget-object v5, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v5, v11, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 782
    :catchall_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 783
    new-instance v12, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v12, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 784
    new-instance v7, Lru/stalker/soc/GameActivity$9;

    move-object v8, p0

    invoke-direct/range {v7 .. v12}, Lru/stalker/soc/GameActivity$9;-><init>(Lru/stalker/soc/GameActivity;JLandroid/widget/TextView;Landroid/os/Handler;)V

    const-wide/16 v4, 0x5dc

    invoke-virtual {v12, v7, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 798
    :try_start_3
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_5

    .line 799
    :catch_2
    const-string v4, ""

    .line 800
    :goto_5
    invoke-virtual {p0, p1, v0}, Lru/stalker/soc/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "reports"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v3, :cond_13

    move v2, v3

    .line 801
    :cond_13
    sget-object p1, Lru/stalker/soc/GameActivity;->mLayout:Landroid/view/ViewGroup;

    new-instance v0, Lru/stalker/soc/BetaCredits;

    invoke-direct {v0, p0, v4, v2}, Lru/stalker/soc/BetaCredits;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 802
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->setupShop()V

    .line 803
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->setupLayoutChip()V

    .line 804
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->setupSkipButton()V

    .line 805
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->startCoop()V

    return-void

    :cond_14
    :goto_6
    move-object v8, p0

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 2149
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->showUiAfterShot()V

    .line 2150
    const-string v0, "onDestroy"

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    .line 2151
    invoke-static {}, Lru/stalker/soc/VoiceChat;->stopAll()V

    .line 2152
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coop:Lru/stalker/soc/CoopTunnel;

    if-eqz v0, :cond_2

    .line 2153
    invoke-static {p0}, Lru/stalker/soc/CoopKeepAlive;->stop(Landroid/content/Context;)V

    .line 2154
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coop:Lru/stalker/soc/CoopTunnel;

    invoke-virtual {v0}, Lru/stalker/soc/CoopTunnel;->stop()V

    .line 2155
    iget-boolean v0, p0, Lru/stalker/soc/GameActivity;->coopEnding:Z

    if-eqz v0, :cond_0

    const-string v0, "\u043e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0438\u0433\u0440\u043e\u043a \u0432\u044b\u0448\u0435\u043b \u0438\u0437 \u0438\u0433\u0440\u044b"

    goto :goto_0

    :cond_1
    const-string v0, "\u043e\u043a\u043d\u043e \u0438\u0433\u0440\u044b \u0437\u0430\u043a\u0440\u044b\u0442\u043e \u0441\u0438\u0441\u0442\u0435\u043c\u043e\u0439"

    :goto_0
    invoke-static {v0}, Lru/stalker/soc/CoopLog;->finish(Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x1

    .line 2157
    iput-boolean v0, p0, Lru/stalker/soc/GameActivity;->coopSocialStop:Z

    .line 2158
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

    if-eqz v0, :cond_3

    .line 2159
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 2161
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coopSocial:Ljava/lang/Thread;

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2165
    :catch_0
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->coopChat:Lru/stalker/soc/CoopChat;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lru/stalker/soc/CoopChat;->stop()V

    .line 2166
    :cond_4
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->squadHud:Lru/stalker/soc/SquadHud;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lru/stalker/soc/SquadHud;->stop()V

    .line 2167
    :cond_5
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->fallen:Lru/stalker/soc/FallenPlaque;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lru/stalker/soc/FallenPlaque;->stop()V

    .line 2168
    :cond_6
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->helpCall:Lru/stalker/soc/HelpCall;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lru/stalker/soc/HelpCall;->stop()V

    .line 2169
    :cond_7
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->talk:Lru/stalker/soc/TalkOverlay;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lru/stalker/soc/TalkOverlay;->stop()V

    .line 2170
    :cond_8
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->inv:Lru/stalker/soc/InvOverlay;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lru/stalker/soc/InvOverlay;->stop()V

    .line 2171
    :cond_9
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onDestroy()V

    .line 2174
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public onLowMemory()V
    .locals 1

    .line 2007
    const-string v0, "onLowMemory"

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onLowMemory()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 2022
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->showUiAfterShot()V

    .line 2023
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->liveLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2024
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->liveHud:Lru/stalker/soc/LiveHud;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/soc/LiveHud;->stop()V

    .line 2025
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->arenaHud:Lru/stalker/soc/ArenaHud;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/soc/ArenaHud;->stop()V

    :cond_1
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->warHud:Lru/stalker/soc/WarHud;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/soc/WarHud;->stop()V

    .line 2026
    :cond_2
    const-string v0, "onPause"

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->paceLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-string v0, "pause"

    invoke-static {v0}, Lru/stalker/soc/Telemetry;->sampleAsync(Ljava/lang/String;)V

    invoke-static {}, Lru/stalker/soc/Presence;->stop()V

    invoke-static {}, Lru/stalker/soc/SocialApi;->stopPresence()V

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->legendLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2027
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->hapticLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2028
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->medalLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2029
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 1715
    const-string v0, "onResume"

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    .line 1716
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onResume()V

    .line 1719
    iget v0, p0, Lru/stalker/soc/GameActivity;->resumeCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lru/stalker/soc/GameActivity;->resumeCount:I

    if-lez v0, :cond_0

    .line 1720
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeAudioRouteChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1722
    :catchall_0
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->preferMaxRefresh()V

    .line 1723
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->paceLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1724
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fpsAuto(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->paceLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1725
    :cond_1
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->readVibro()V

    .line 1726
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->hapticLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1727
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->hapticLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1728
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->medalLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1729
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->medalLoop:Ljava/lang/Runnable;

    const-wide/32 v2, 0x15f90

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1730
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->shop:Lru/stalker/soc/ShopPage;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->onResume()V

    .line 1733
    :cond_2
    :try_start_1
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, ""

    .line 1734
    :goto_0
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "install_id"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    move-object v1, v2

    :goto_1
    invoke-static {v1, v0}, Lru/stalker/soc/Presence;->start(Ljava/lang/String;Ljava/lang/String;)V

    .line 1736
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    move-object v0, v2

    :goto_2
    if-nez v0, :cond_5

    goto :goto_3

    .line 1737
    :cond_5
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_3
    invoke-static {p0, v2}, Lru/stalker/soc/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    if-eqz v0, :cond_6

    .line 1738
    new-instance v1, Ljava/io/File;

    const-string v2, "stats.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lru/stalker/soc/SocialApi;->statsFile:Ljava/io/File;

    .line 1739
    :cond_6
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->perfFile:Ljava/io/File;

    .line 1740
    new-instance v1, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda34;

    invoke-direct {v1, v0}, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda34;-><init>(Ljava/io/File;)V

    const-string v0, "game"

    invoke-static {v0, v1}, Lru/stalker/soc/SocialApi;->startPresence(Ljava/lang/String;Lru/stalker/soc/SocialApi$LevelSource;)V

    .line 1741
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->legendLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1742
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->legendBanner:Lru/stalker/soc/LegendBanner;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->legendLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1743
    :cond_7
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->liveLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1744
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->liveHud:Lru/stalker/soc/LiveHud;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lru/stalker/soc/LiveHud;->start()V

    iget-object v0, p0, Lru/stalker/soc/GameActivity;->paceTick:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/GameActivity;->liveLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1745
    :cond_8
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->arenaHud:Lru/stalker/soc/ArenaHud;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lru/stalker/soc/ArenaHud;->start()V

    :cond_9
    iget-object v0, p0, Lru/stalker/soc/GameActivity;->warHud:Lru/stalker/soc/WarHud;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lru/stalker/soc/WarHud;->start()V

    :cond_a
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 817
    invoke-virtual {p0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "coop_role"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lru/stalker/soc/GameActivity;->mHasFocus:Z

    .line 818
    :cond_0
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onStart()V

    .line 819
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->coopHostBack()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 2074
    const-string v0, "onStop"

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onStop()V

    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->coopHostStopped()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 2

    .line 2003
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onTrimMemory "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    .line 2004
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "trim "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/Telemetry;->sampleAsync(Ljava/lang/String;)V

    .line 2005
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onTrimMemory(I)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    .line 2102
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "focus "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->note(Ljava/lang/String;)V

    .line 2103
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 2104
    invoke-direct {p0}, Lru/stalker/soc/GameActivity;->hideBars()V

    :cond_0
    if-nez p1, :cond_1

    .line 2105
    iget-object p1, p0, Lru/stalker/soc/GameActivity;->controls:Lru/stalker/soc/TouchControls;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lru/stalker/soc/TouchControls;->releaseAll()V

    :cond_1
    return-void
.end method

.method public setOrientationBis(IIZLjava/lang/String;)V
    .locals 0

    return-void
.end method
