.class public Lru/stalker/cs/LauncherActivity;
.super Landroid/app/Activity;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cs/LauncherActivity$MetalPanel;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0xc85b27

.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field private static final CREAM:I = -0x1d1513

.field private static final DIM:I = -0x72655f

.field private static final HEIGHTS:[I

.field private static final INK:I = -0xe5e5ec

.field static final NET:Z = true

.field static final PREFS:Ljava/lang/String; = "launcher_cs"

.field private static final PREF_DIR_NONE:Ljava/lang/String; = "dir_none_at"

.field static final REPORTS:Z = true

.field private static final REQ_MOD_ZIP:I = 0x1269

.field private static final REQ_PICK_IMAGE:I = 0x1267

.field private static final REQ_SAVES:I = 0x1268

.field private static final RES_STEPS:[I

.field static final SERVER:Z = false

.field static final SHOP:Z = true

.field static final SOCIAL:Z = true

.field private static final TEXT:I = -0x231b19

.field static final TG_CHANNEL_URL:Ljava/lang/String; = "https://t.me/stalker_mobile_official"

.field static final VK_URL:Ljava/lang/String; = "https://vk.ru/club242532755"

.field private static final WARN:I = -0x6596

.field private static final levelsChecked:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private amberBmp:Landroid/graphics/Bitmap;

.field private autoplay:Z

.field private autoplayIntentUsed:Z

.field private autoplayPosted:Z

.field private backdrop:Lru/stalker/cs/ZoneBackdrop;

.field private bannerLine:Landroid/widget/TextView;

.field private betaLine:Landroid/widget/TextView;

.field private channelBadge:Lru/stalker/cs/CopWidgets$ChannelBadge;

.field private coopExtras:Landroid/os/Bundle;

.field private dirSearchedAt:J

.field private dirSearching:Z

.field private dirText:Landroid/widget/TextView;

.field private dlBar:Landroid/widget/ProgressBar;

.field private dlButton:Landroid/widget/TextView;

.field private dlDetail:Landroid/widget/TextView;

.field private dlError:Landroid/widget/TextView;

.field private dlFound:Landroid/widget/TextView;

.field private dlHelp:Landroid/widget/TextView;

.field private dlStatus:Landroid/widget/TextView;

.field private dlWasRunning:Z

.field private donateBadge:Lru/stalker/cs/CopWidgets$DonateBadge;

.field private downloadPage:Landroid/view/View;

.field private fileCheckNumber:I

.field private forceUpdateDialog:Z

.field private foundDir:Ljava/io/File;

.field private fullerSearched:Z

.field private gameDir:Ljava/io/File;

.field private handedOff:Z

.field private helpTries:I

.field private home:Lru/stalker/cs/CsHome$Hud;

.field private hubArmed:Z

.field private hubAskedStorage:Z

.field private hubBackPage:Landroid/view/View;

.field private hubMode:Z

.field private hubPendingPage:Ljava/lang/String;

.field private hubStatus:Landroid/widget/TextView;

.field private hubSub:Ljava/lang/String;

.field private hubWatching:Z

.field private importingMod:Z

.field private infoText:Landroid/widget/TextView;

.field private lastClock:Ljava/lang/String;

.field private lastUpdate:Lru/stalker/cs/UpdateChecker$Info;

.field private launchGuide:Landroid/app/AlertDialog;

.field private linkEdit:Landroid/widget/EditText;

.field private mainExtras:Landroid/view/View;

.field private mainPage:Landroid/view/View;

.field private me404At:J

.field private final menuTiles:[Landroid/widget/TextView;

.field private metalBmp:Landroid/graphics/Bitmap;

.field private mpPage:Landroid/view/View;

.field private mpUi:Lru/stalker/cs/MpLobby;

.field private onlineBadge:Lru/stalker/cs/OnlineBadge;

.field private final onlinePoll:Ljava/lang/Runnable;

.field private pda:Lru/stalker/cs/CsHome$Hud;

.field private permButton:Landroid/widget/TextView;

.field private permText:Landroid/widget/TextView;

.field private pickCb:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private plateBmp:Landroid/graphics/Bitmap;

.field private playButton:Landroid/widget/TextView;

.field private playMode:Z

.field private final poll:Ljava/lang/Runnable;

.field private prefs:Landroid/content/SharedPreferences;

.field private settingsPage:Landroid/view/View;

.field private settingsUi:Lru/stalker/cs/SettingsPage;

.field private shopBalanceShown:Z

.field private shopPacksCheckedAt:J

.field private volatile shopPacksRunning:Z

.field private shopPage:Landroid/view/View;

.field private shopTile:Lru/stalker/cs/CopWidgets$MenuTile;

.field private shopUi:Lru/stalker/cs/ShopPage;

.field private socialPage:Landroid/view/View;

.field private socialTile:Lru/stalker/cs/CopWidgets$SocialTile;

.field private socialUi:Lru/stalker/cs/SocialPage;

.field private starting:Z

.field private statusText:Landroid/widget/TextView;

.field private taglineText:Landroid/widget/TextView;

.field private testArgs:Ljava/lang/String;

.field private final ticker:Landroid/os/Handler;

.field private updateDialogShownNow:Z

.field private updateShown:Z

.field private walletTouched:Z


# direct methods
.method public static synthetic $r8$lambda$-aV9jfRnsZ4ae-aqLlzranhcKr4(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->showMovedNotice()V

    return-void
.end method

.method public static synthetic $r8$lambda$9fRgFUKWE9YJ9c1J3pSWLz9rjCE(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->applyRemoteTexts()V

    return-void
.end method

.method public static synthetic $r8$lambda$GC_5QqZbEFcvz8GJhwHN1KNcCXA(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method public static synthetic $r8$lambda$WXOZUKzm6AHzKmQm04KuLluRRSw(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askReportsConsent()V

    return-void
.end method

.method public static synthetic $r8$lambda$_f1YpWekywR4mDocRAw2z3h60R8(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->googleOwnProfile()V

    return-void
.end method

.method public static synthetic $r8$lambda$eZrrkH3o3DDSJBlq6brbqdP_Jgc(Lru/stalker/cs/LauncherActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPlace(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$mYaZe3mnUkKviIo6q9mt_aTmilk(Lru/stalker/cs/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->gameProcessAlive()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vAdtNmq_FigP0USSlHnG89PKptk(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->googleUnlink()V

    return-void
.end method

.method public static synthetic $r8$lambda$zjTpCmZ2vFHc8upfspBtfNkIFVg(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->sendManual()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethome(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/CsHome$Hud;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethubStatus(Lru/stalker/cs/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastUpdate(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/UpdateChecker$Info;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->lastUpdate:Lru/stalker/cs/UpdateChecker$Info;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmainPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmpPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->mpPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmpUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/MpLobby;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->mpUi:Lru/stalker/cs/MpLobby;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonlineBadge(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/OnlineBadge;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->onlineBadge:Lru/stalker/cs/OnlineBadge;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetplayMode(Lru/stalker/cs/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cs/LauncherActivity;->playMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetprefs(Lru/stalker/cs/LauncherActivity;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsettingsPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->settingsPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/ShopPage;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocialPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocialUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/SocialPage;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstarting(Lru/stalker/cs/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstatusText(Lru/stalker/cs/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetticker(Lru/stalker/cs/LauncherActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/LauncherActivity;->ticker:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputpickCb(Lru/stalker/cs/LauncherActivity;Ljava/util/function/Consumer;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/cs/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    return-void
.end method

.method static bridge synthetic -$$Nest$maskDir(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askDir()V

    return-void
.end method

.method static bridge synthetic -$$Nest$maskStorage(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askStorage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbackToMain(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->backToMain()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchooseModZip(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->chooseModZip()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseShop(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->closeShop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgameProcessAlive(Lru/stalker/cs/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->gameProcessAlive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgoogleSignIn(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->googleSignIn()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenGiftShop(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cs/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenOtherGame(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->openOtherGame(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenUrl(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplay(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->play()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderHeight(Lru/stalker/cs/LauncherActivity;)I
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->renderHeight()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrenderSize(Lru/stalker/cs/LauncherActivity;I)[I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->renderSize(I)[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mscreenSize(Lru/stalker/cs/LauncherActivity;)[I
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->screenSize()[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mshowCopyHelp(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->showCopyHelp()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowFirstLaunchGuide(Lru/stalker/cs/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->showFirstLaunchGuide()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowLog(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->showLog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowUpdateDialog(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/UpdateChecker$Info;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showUpdateDialog(Lru/stalker/cs/UpdateChecker$Info;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mslat(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/cs/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartCoop(Lru/stalker/cs/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cs/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartMpDownload(Lru/stalker/cs/LauncherActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->startMpDownload(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateDownload(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->updateDownload()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePda(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->updatePda()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetRES_STEPS()[I
    .locals 1

    sget-object v0, Lru/stalker/cs/LauncherActivity;->RES_STEPS:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x2d0

    const/16 v1, 0x384

    const/16 v2, 0x438

    const/4 v3, 0x0

    .line 116
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/cs/LauncherActivity;->HEIGHTS:[I

    const/4 v0, 0x1

    .line 125
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/cs/LauncherActivity;->COND:Landroid/graphics/Typeface;

    .line 126
    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/cs/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    const/16 v0, 0x10

    .line 159
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/cs/LauncherActivity;->RES_STEPS:[I

    .line 1461
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lru/stalker/cs/LauncherActivity;->levelsChecked:Ljava/util/Set;

    return-void

    nop

    :array_0
    .array-data 4
        0x168
        0x190
        0x1b0
        0x1e0
        0x21c
        0x258
        0x288
        0x2d0
        0x300
        0x32a
        0x384
        0x3c0
        0x438
        0x4b0
        0x5a0
        0x640
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x4

    .line 134
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    .line 150
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->ticker:Landroid/os/Handler;

    .line 151
    new-instance v0, Lru/stalker/cs/LauncherActivity$1;

    invoke-direct {v0, p0}, Lru/stalker/cs/LauncherActivity$1;-><init>(Lru/stalker/cs/LauncherActivity;)V

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->poll:Ljava/lang/Runnable;

    .line 1447
    new-instance v0, Lru/stalker/cs/LauncherActivity$4;

    invoke-direct {v0, p0}, Lru/stalker/cs/LauncherActivity$4;-><init>(Lru/stalker/cs/LauncherActivity;)V

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    .line 1765
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->lastClock:Ljava/lang/String;

    return-void
.end method

.method private answerHelp(I)V
    .locals 2

    .line 2711
    const-string v0, "\u0418\u0434\u0451\u043c \u043d\u0430 \u043f\u043e\u043c\u043e\u0449\u044c \u2014 \u0432\u0441\u0442\u0443\u043f\u0430\u0435\u043c \u0432 \u043e\u0442\u0440\u044f\u0434\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2712
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cs/LauncherActivity;I)V

    const-string p1, "help-answer"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2733
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private applyRemoteTexts()V
    .locals 8

    const/4 v0, 0x0

    .line 2027
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2028
    :catch_0
    const-string v1, ""

    .line 2029
    :goto_0
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->taglineText:Landroid/widget/TextView;

    if-eqz v2, :cond_0

    const-string v3, "main.tagline"

    const-string v4, "\u0420\u043e\u0434\u043d\u043e\u0439 \u043f\u043e\u0440\u0442 \u0434\u043b\u044f \u0410\u043d\u0434\u0440\u043e\u0438\u0434\u0430"

    invoke-static {p0, v3, v4}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2030
    :cond_0
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->playMode:Z

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v2, :cond_1

    sget-object v2, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez v2, :cond_1

    .line 2031
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    const-string v3, "main.play"

    const-string v4, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-static {p0, v3, v4}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2032
    :cond_1
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->shopTile:Lru/stalker/cs/CopWidgets$MenuTile;

    if-eqz v2, :cond_2

    .line 2033
    const-string v3, "main.shop"

    const-string v4, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d"

    invoke-static {p0, v3, v4}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lru/stalker/cs/CopWidgets$MenuTile;->setLabel(Ljava/lang/String;)V

    .line 2034
    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->shopBalanceShown:Z

    if-nez v2, :cond_2

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->shopTile:Lru/stalker/cs/CopWidgets$MenuTile;

    const-string v3, "main.shop.note"

    const-string v4, "\u041e\u0440\u0443\u0436\u0438\u0435 \u00b7 \u0431\u0440\u043e\u043d\u044f"

    invoke-static {p0, v3, v4}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lru/stalker/cs/CopWidgets$MenuTile;->setNote(Ljava/lang/String;)V

    .line 2036
    :cond_2
    const-string v2, "main.settings"

    const-string v3, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "main.controls"

    const-string v4, "\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "main.gamepad"

    const-string v5, "\u0413\u0435\u0439\u043c\u043f\u0430\u0434"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "main.log"

    const-string v6, "\u0416\u0443\u0440\u043d\u0430\u043b"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [[Ljava/lang/String;

    move-result-object v2

    move v3, v0

    .line 2037
    :goto_1
    iget-object v4, p0, Lru/stalker/cs/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    array-length v5, v4

    if-ge v3, v5, :cond_4

    .line 2038
    aget-object v4, v4, v3

    if-eqz v4, :cond_3

    aget-object v5, v2, v3

    aget-object v6, v5, v0

    const/4 v7, 0x1

    aget-object v5, v5, v7

    invoke-static {p0, v6, v5}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2039
    :cond_4
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->donateBadge:Lru/stalker/cs/CopWidgets$DonateBadge;

    if-eqz v0, :cond_5

    .line 2040
    const-string v2, "main.donate.title"

    const-string v3, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u0430\u0442\u044c \u043f\u0440\u043e\u0435\u043a\u0442"

    invoke-static {p0, v2, v3}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "main.donate.sub"

    const-string v4, "\u043d\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0438 \u043d\u043e\u0432\u044b\u0435 \u043f\u043e\u0440\u0442\u044b"

    invoke-static {p0, v3, v4}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lru/stalker/cs/CopWidgets$DonateBadge;->setLines(Ljava/lang/String;Ljava/lang/String;)V

    .line 2041
    :cond_5
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->channelBadge:Lru/stalker/cs/CopWidgets$ChannelBadge;

    if-eqz v0, :cond_6

    .line 2042
    const-string v2, "main.channel.title"

    const-string v3, "\u041d\u043e\u0432\u043e\u0441\u0442\u0438 \u0438 \u0432\u0435\u0440\u0441\u0438\u0438"

    invoke-static {p0, v2, v3}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "main.channel.sub"

    const-string v4, "\u043a\u0430\u043d\u0430\u043b \u0432 \u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c\u0435"

    invoke-static {p0, v3, v4}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lru/stalker/cs/CopWidgets$ChannelBadge;->setLines(Ljava/lang/String;Ljava/lang/String;)V

    .line 2043
    :cond_6
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->tag:Landroid/widget/TextView;

    const-string v2, "main.pda.tag"

    const-string v3, "\u041a\u041f\u041a \u00b7 \u0441\u0432\u044f\u0437\u044c \u0441 \u0417\u043e\u043d\u043e\u0439"

    invoke-static {p0, v2, v3}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2044
    :cond_7
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->betaLine:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->updateShown:Z

    if-nez v2, :cond_8

    .line 2045
    const-string v2, "main.beta"

    const-string v3, "\u0412\u0435\u0440\u0441\u0438\u044f {version} \u00b7 \u0431\u0435\u0442\u0430"

    invoke-static {p0, v2, v3}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "{version}"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    return-void
.end method

.method private askDir()V
    .locals 3

    .line 2516
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2517
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lru/stalker/cs/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Download/S.T.A.L.K.E.R. Clear Sky"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2518
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041f\u0430\u043f\u043a\u0430 \u0441 \u00ab\u0427\u0438\u0441\u0442\u044b\u043c \u043d\u0435\u0431\u043e\u043c\u00bb"

    .line 2519
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2520
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda99;

    invoke-direct {v2, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda99;-><init>(Lru/stalker/cs/LauncherActivity;Landroid/widget/EditText;)V

    .line 2521
    const-string v0, "OK"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    .line 2531
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2532
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private askNotificationsOnce()V
    .locals 3

    .line 431
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "notif_asked"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 432
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 433
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 434
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lru/stalker/cs/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private askReportsConsent()V
    .locals 5

    .line 961
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cs/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 962
    :cond_0
    const-string v0, "Stalker Mobile \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0430 \u0441\u0442\u0430\u0434\u0438\u0438 \u0431\u0435\u0442\u0430-\u0442\u0435\u0441\u0442\u0430. \u041f\u043e\u0440\u0442 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d \u043d\u0430 \u043d\u0435\u043c\u043d\u043e\u0433\u0438\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445, \u0438 \u043d\u0430 \u0434\u0440\u0443\u0433\u0438\u0445 \u043c\u043e\u0434\u0435\u043b\u044f\u0445 \u0438\u0433\u0440\u0430 \u043c\u043e\u0436\u0435\u0442 \u0432\u044b\u043b\u0435\u0442\u0430\u0442\u044c. \u0418\u0441\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u044d\u0442\u043e \u043c\u043e\u0436\u043d\u043e, \u0442\u043e\u043b\u044c\u043a\u043e \u0443\u0432\u0438\u0434\u0435\u0432, \u0447\u0442\u043e \u0438\u043c\u0435\u043d\u043d\u043e \u0441\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u043d\u0430 \u0432\u0430\u0448\u0435\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435.\n\n\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0443 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443 \u043e\u0442\u0447\u0451\u0442 \u043f\u043e\u0441\u043b\u0435 \u043d\u0435\u0443\u0434\u0430\u0447\u043d\u043e\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430:\n\u2022 \u0442\u0435\u043a\u0441\u0442 \u043e\u0448\u0438\u0431\u043a\u0438 \u0438 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u0436\u0443\u0440\u043d\u0430\u043b\u0430 \u0434\u0432\u0438\u0436\u043a\u0430;\n\u2022 \u043c\u043e\u0434\u0435\u043b\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f, \u0432\u0435\u0440\u0441\u0438\u044e Android \u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430, \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430;\n\u2022 \u0438\u043c\u0435\u043d\u0430 \u0438 \u0440\u0430\u0437\u043c\u0435\u0440\u044b \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u0438\u0433\u0440\u044b.\n\u0418 \u043e\u0434\u0438\u043d \u0440\u0430\u0437 \u043d\u0430 \u043a\u0430\u0436\u0434\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e \u2014 \u043a\u043e\u0440\u043e\u0442\u043a\u0443\u044e \u043e\u0442\u043c\u0435\u0442\u043a\u0443, \u0447\u0442\u043e \u0438\u0433\u0440\u0430 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u043b\u0430\u0441\u044c, \u0447\u0442\u043e\u0431\u044b \u0437\u043d\u0430\u0442\u044c, \u043d\u0430 \u043a\u0430\u043a\u0438\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445 \u0432\u0441\u0451 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442.\n\n\u0412 \u043e\u0442\u0447\u0451\u0442\u0430\u0445 \u043d\u0435\u0442 \u043b\u0438\u0447\u043d\u044b\u0445 \u0434\u0430\u043d\u043d\u044b\u0445, \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432, \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u0433\u0440\u044b \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439. \u041e\u043d\u0438 \u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 stalker-mobile.ru \u043d\u0435 \u0434\u043e\u043b\u044c\u0448\u0435 90 \u0434\u043d\u0435\u0439 \u0438 \u043d\u0443\u0436\u043d\u044b \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u0438\u0441\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u043e\u0448\u0438\u0431\u043e\u043a. \u0420\u0435\u0448\u0435\u043d\u0438\u0435 \u043c\u043e\u0436\u043d\u043e \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445."

    const v1, -0x231b19

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v0, v2, v1}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    .line 971
    invoke-direct {p0, v1}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v2, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 972
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 973
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 974
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041f\u043e\u043c\u043e\u0433\u0438\u0442\u0435 \u0441 \u0431\u0435\u0442\u0430-\u0442\u0435\u0441\u0442\u043e\u043c"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 975
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 976
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda72;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda72;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 977
    const-string v2, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u043e\u0442\u0447\u0451\u0442\u044b"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda73;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda73;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 982
    const-string v2, "\u041d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 987
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private askStorage()V
    .locals 6

    .line 1320
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const-string v3, "package:"

    if-lt v0, v1, :cond_0

    .line 1322
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1325
    :catch_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 1327
    :catch_1
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1330
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v4, "storage_asked"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    if-eqz v0, :cond_1

    .line 1331
    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1334
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :goto_0
    return-void

    .line 1337
    :cond_1
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1338
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lru/stalker/cs/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private static attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V
    .locals 16

    move-object/from16 v0, p0

    .line 1152
    invoke-static/range {p1 .. p1}, Lru/stalker/cs/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 1154
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "early.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1155
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const-wide/16 v4, 0x7d0

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v8, p2, v4

    cmp-long v3, v6, v8

    if-ltz v3, :cond_0

    const-string v3, "early_log"

    const v6, 0xf000

    invoke-static {v2, v6}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1156
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "openal.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1157
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const/16 v6, 0x4000

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v3, v7, v9

    if-lez v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    sub-long v9, p2, v4

    cmp-long v3, v7, v9

    if-ltz v3, :cond_1

    const-string v3, "openal_log"

    invoke-static {v2, v6}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1158
    :cond_1
    new-instance v2, Ljava/io/File;

    const-string v3, "activity.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1159
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    sub-long v9, p2, v4

    cmp-long v3, v7, v9

    if-ltz v3, :cond_2

    const-string v3, "activity"

    const/16 v7, 0x5000

    invoke-static {v2, v7}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1161
    :cond_2
    new-instance v2, Ljava/io/File;

    const-string v3, "frame_trace.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1162
    new-instance v3, Ljava/io/File;

    const-string v7, "hang.txt"

    invoke-direct {v3, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1163
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    sub-long v11, p2, v4

    cmp-long v7, v9, v11

    if-ltz v7, :cond_3

    const/16 v7, 0x1000

    invoke-static {v3, v7}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v8

    .line 1164
    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v9, "\n"

    const/16 v10, 0x6000

    const-string v11, "frame_trace"

    if-eqz v7, :cond_5

    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    sub-long v14, p2, v4

    cmp-long v7, v12, v14

    if-ltz v7, :cond_5

    if-eqz v3, :cond_4

    .line 1165
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_4
    const-string v3, ""

    :goto_1
    invoke-static {v2, v10, v6}, Lru/stalker/cs/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v11, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_5
    if-eqz v3, :cond_6

    .line 1167
    invoke-virtual {v0, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1168
    :cond_6
    :goto_2
    new-instance v2, Ljava/io/File;

    const-string v3, "signals.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1169
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v13, p2, v4

    cmp-long v3, v11, v13

    if-ltz v3, :cond_7

    const-string v3, "signals"

    invoke-static {v2, v10}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1171
    :cond_7
    new-instance v2, Ljava/io/File;

    const-string v3, "stages.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1172
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    sub-long v12, p2, v4

    cmp-long v3, v10, v12

    if-ltz v3, :cond_8

    const-string v3, "stages"

    invoke-static {v2, v6, v6}, Lru/stalker/cs/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1173
    :cond_8
    new-instance v2, Ljava/io/File;

    const-string v3, "perf.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1174
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v10, p2, v4

    cmp-long v3, v6, v10

    if-ltz v3, :cond_9

    const-string v3, "perf"

    const v6, 0xc000

    invoke-static {v2, v6}, Lru/stalker/cs/CrashReporter;->readPerf(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1175
    :cond_9
    new-instance v2, Ljava/io/File;

    const-string v3, "telemetry.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1176
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v3, p2, v4

    cmp-long v1, v6, v3

    if-ltz v1, :cond_a

    const-string v1, "telemetry"

    const/16 v3, 0x400

    const v4, 0x8000

    invoke-static {v2, v3, v4}, Lru/stalker/cs/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1178
    :cond_a
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-static/range {p1 .. p1}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const-string v4, "appdata"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "user.ltx"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1179
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_b

    const/high16 v2, 0x10000

    invoke-static {v1, v2}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v8

    :cond_b
    if-eqz v8, :cond_f

    .line 1181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1182
    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_e

    aget-object v5, v2, v4

    .line 1183
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1184
    const-string v6, "r1_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "r2_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "r3_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "r4_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "r__"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "rs_"

    .line 1185
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "vid_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "snd_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "renderer"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "texture_lod"

    .line 1186
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "g_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "mouse_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "ai_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "hud_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "cl_"

    .line 1187
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "fov"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "_preset"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 1188
    :cond_c
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3

    .line 1190
    :cond_e
    const-string v2, "user_ltx"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_f
    return-void
.end method

.method private audioDrivers()Ljava/lang/String;
    .locals 3

    .line 1296
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->audioFallback()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 1299
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_safe"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "opensl,oboe,null"

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0

    .line 1298
    :cond_1
    const-string v0, "null"

    return-object v0

    .line 1297
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback_drivers"

    const-string v2, "opensl,null"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private audioFallback()I
    .locals 3

    .line 1291
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback_ver"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->versionCode()I

    move-result v1

    if-eq v0, v1, :cond_0

    return v2

    .line 1292
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private backToMain()V
    .locals 1

    .line 582
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->finish()V

    return-void

    .line 583
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method private buildDownloadPage()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 2213
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 2214
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, -0x37f4f4f8

    .line 2215
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 2216
    invoke-direct {v0, v3}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-direct {v0, v6}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v1, v3, v5, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2218
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 2219
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 2220
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2221
    const-string v8, "\u0417\u0410\u0413\u0420\u0423\u0417\u041a\u0410 \u0418\u0413\u0420\u042b"

    const/high16 v9, 0x41c00000    # 24.0f

    const v10, -0x1d1513

    invoke-direct {v0, v8, v9, v10}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    .line 2222
    sget-object v9, Lru/stalker/cs/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v9, 0x3e0f5c29    # 0.14f

    .line 2223
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2224
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2225
    const-string v8, "\u041d\u0430\u0437\u0430\u0434"

    const/high16 v9, 0x42180000    # 38.0f

    invoke-direct {v0, v8, v5, v9}, Lru/stalker/cs/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v9, 0x41600000    # 14.0f

    .line 2226
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2227
    new-instance v13, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda41;

    invoke-direct {v13, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda41;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2228
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43160000    # 150.0f

    invoke-direct {v0, v14}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v14

    invoke-direct {v13, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2229
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2231
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2232
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2233
    invoke-direct {v0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v3, v5, v8, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2234
    new-instance v8, Lru/stalker/cs/SocialViews$Scroll;

    invoke-direct {v8, v0}, Lru/stalker/cs/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    .line 2235
    invoke-virtual {v8, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2236
    invoke-virtual {v8, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2237
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v13, v14, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2241
    const-string v8, "\u0423\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043b\u0438 \u0438\u0433\u0440\u0443?"

    invoke-direct {v0, v3, v8}, Lru/stalker/cs/LauncherActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 2242
    const-string v13, ""

    const/high16 v15, 0x41500000    # 13.0f

    invoke-direct {v0, v13, v15, v10}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v14

    iput-object v14, v0, Lru/stalker/cs/LauncherActivity;->dlFound:Landroid/widget/TextView;

    const/4 v10, 0x4

    .line 2243
    invoke-direct {v0, v10}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2244
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2245
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2246
    const-string v14, "\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443"

    const/high16 v15, 0x42200000    # 40.0f

    invoke-direct {v0, v14, v5, v15}, Lru/stalker/cs/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v14

    .line 2247
    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2248
    new-instance v7, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda42;

    invoke-direct {v7, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2249
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x43480000    # 200.0f

    invoke-direct {v0, v12}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {v7, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2250
    const-string v2, "\u0418\u0441\u043a\u0430\u0442\u044c \u0441\u043d\u043e\u0432\u0430"

    invoke-direct {v0, v2, v5, v15}, Lru/stalker/cs/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    .line 2251
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2252
    new-instance v7, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda43;

    invoke-direct {v7, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda43;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2253
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v12

    invoke-direct {v7, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2254
    invoke-direct {v0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v12

    iput v12, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2255
    invoke-virtual {v10, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x6

    .line 2256
    invoke-direct {v0, v2}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v8, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2258
    const-string v7, "\u0418\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 (\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a, \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a)"

    invoke-direct {v0, v3, v7}, Lru/stalker/cs/LauncherActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 2260
    const-string v8, "\u042d\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0432\u0430\u0448\u0443 \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u043d\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b, \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u043d\u0443\u044e \u043d\u0430 \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0439 \u0434\u0438\u0441\u043a. \u041a\u0430\u043a \u0435\u0451 \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c:\n1. \u041d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u044b (\u0433\u0434\u0435 \u043b\u0435\u0436\u0430\u0442 \u0435\u0451 \u0444\u0430\u0439\u043b\u044b \u0438 \u043f\u0430\u043f\u043a\u0438).\n2. \u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u044d\u0442\u0443 \u043f\u0430\u043f\u043a\u0443 \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u0438\u043b\u0438 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a.\n3. \u041d\u0430 \u0434\u0438\u0441\u043a\u0435 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb \u2192 \u00ab\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443\u00bb.\n4. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u0441\u044e\u0434\u0430 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb. \u0411\u0435\u0437 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430: \u043c\u043e\u0436\u043d\u043e \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b \u0441 \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0438\u043b\u0438 \u0444\u043b\u0435\u0448\u043a\u0438 \u0438 \u0443\u043a\u0430\u0437\u0430\u0442\u044c \u0435\u0451 \u0432\u044b\u0448\u0435 \u043a\u043d\u043e\u043f\u043a\u043e\u0439 \u00ab\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443\u00bb."

    const/high16 v10, 0x41400000    # 12.0f

    const v12, -0x72655f

    invoke-direct {v0, v8, v10, v12}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    const/4 v14, 0x2

    .line 2266
    invoke-direct {v0, v14}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2267
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2268
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2269
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2270
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/4 v14, 0x1

    .line 2271
    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2272
    iget-object v10, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/16 v14, 0x11

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setInputType(I)V

    .line 2273
    iget-object v10, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const v14, 0x10000002

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 2274
    iget-object v10, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    new-instance v14, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda44;

    invoke-direct {v14, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda44;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 2275
    iget-object v10, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    iget-object v14, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "dl_link"

    invoke-interface {v14, v6, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2276
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const-string v10, "https://disk.yandex.ru/d/\u2026"

    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2277
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const v10, -0x231b19

    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2278
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v6, v12}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 2279
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    sget-object v14, Lru/stalker/cs/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v6, v14}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2280
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/high16 v14, 0x41700000    # 15.0f

    invoke-virtual {v6, v14}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2281
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v14, -0x33f4f4f8    # -3.6449312E7f

    .line 2282
    invoke-virtual {v6, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v14, 0x3f800000    # 1.0f

    .line 2283
    invoke-direct {v0, v14}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v12

    const v14, -0xa5a7b8

    invoke-virtual {v6, v12, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v12, 0x40800000    # 4.0f

    .line 2284
    invoke-direct {v0, v12}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v6, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2285
    iget-object v12, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v12, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2286
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/high16 v12, 0x41200000    # 10.0f

    move/from16 v16, v14

    invoke-direct {v0, v12}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v14

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v0, v10}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {v0, v12}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v10}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v12

    invoke-virtual {v6, v14, v2, v4, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2287
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42280000    # 42.0f

    invoke-direct {v0, v6}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v6

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2288
    const-string v2, "\u0412\u0441\u0442\u0430\u0432\u0438\u0442\u044c"

    invoke-direct {v0, v2, v5, v15}, Lru/stalker/cs/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    .line 2289
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2290
    invoke-direct {v0, v9}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v4

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v9}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v10

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v12

    invoke-virtual {v2, v4, v6, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2291
    new-instance v4, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda45;

    invoke-direct {v4, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda45;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2292
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 2293
    invoke-direct {v0, v6}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2294
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x6

    .line 2295
    invoke-direct {v0, v2}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2297
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2298
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 2299
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2300
    const-string v4, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const/high16 v6, 0x42380000    # 46.0f

    const/4 v14, 0x1

    invoke-direct {v0, v4, v14, v6}, Lru/stalker/cs/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/cs/LauncherActivity;->dlButton:Landroid/widget/TextView;

    const/high16 v6, 0x41900000    # 18.0f

    .line 2301
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2302
    iget-object v4, v0, Lru/stalker/cs/LauncherActivity;->dlButton:Landroid/widget/TextView;

    new-instance v6, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda46;

    invoke-direct {v6, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda46;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2303
    iget-object v4, v0, Lru/stalker/cs/LauncherActivity;->dlButton:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x435c0000    # 220.0f

    invoke-direct {v0, v8}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v8

    invoke-direct {v6, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2304
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    .line 2305
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2306
    new-instance v6, Landroid/widget/ProgressBar;

    const/4 v8, 0x0

    const v10, 0x1010078

    invoke-direct {v6, v0, v8, v10}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const/16 v8, 0x3e8

    .line 2307
    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 2308
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const v8, -0xc85b27

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 2309
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const v8, -0xc85b27

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 2310
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-static/range {v16 .. v16}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 2311
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v0, v10}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v10

    const/4 v12, -0x1

    invoke-direct {v8, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v6, -0x1d1513

    const/high16 v8, 0x41500000    # 13.0f

    .line 2312
    invoke-direct {v0, v13, v8, v6}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    const/4 v8, 0x2

    .line 2313
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2314
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2315
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    invoke-direct {v0, v8}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41400000    # 12.0f

    const v8, -0x231b19

    .line 2316
    invoke-direct {v0, v13, v6, v8}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/cs/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    const/4 v14, 0x1

    .line 2317
    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2318
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2319
    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2320
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2321
    invoke-direct {v0, v9}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2322
    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x8

    .line 2323
    invoke-direct {v0, v4}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, -0x6596

    const/high16 v8, 0x41500000    # 13.0f

    .line 2324
    invoke-direct {v0, v13, v8, v2}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/cs/LauncherActivity;->dlError:Landroid/widget/TextView;

    .line 2325
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2326
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->dlError:Landroid/widget/TextView;

    const/4 v5, 0x6

    invoke-direct {v0, v5}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, -0x72655f

    const/high16 v6, 0x41400000    # 12.0f

    .line 2328
    invoke-direct {v0, v13, v6, v2}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/cs/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    const/high16 v5, 0x40000000    # 2.0f

    .line 2329
    invoke-direct {v0, v5}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v0, v14}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v2, v5, v8, v6, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 2330
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    invoke-direct {v0, v4}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private buildMainPage()Landroid/view/View;
    .locals 9

    .line 1934
    new-instance v1, Lru/stalker/cs/CsHome$Hud;

    invoke-direct {v1}, Lru/stalker/cs/CsHome$Hud;-><init>()V

    .line 1935
    new-instance v2, Lru/stalker/cs/LauncherActivity$9;

    invoke-direct {v2, p0}, Lru/stalker/cs/LauncherActivity$9;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const v7, 0x7f0107f0

    const-string v8, "ru.stalker.cop"

    const-string v3, "\u0422\u0435\u043d\u044c \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f"

    const v4, 0x7f0107f1

    const-string v5, "ru.stalker.soc"

    const-string v6, "\u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438"

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lru/stalker/cs/CsHome;->build(Landroid/content/Context;Lru/stalker/cs/CsHome$Hud;Lru/stalker/cs/CsHome$Actions;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 1965
    iput-object v1, v0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    .line 1966
    iput-object v1, v0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    .line 1967
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->soc:Lru/stalker/cs/CsHome$GameCard;

    const-string v4, "ru.stalker.soc"

    invoke-direct {p0, v4}, Lru/stalker/cs/LauncherActivity;->isInstalled(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "\u0418\u0433\u0440\u0430\u0442\u044c"

    const-string v6, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    if-eqz v4, :cond_0

    move-object v4, v5

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    invoke-virtual {v3, v4}, Lru/stalker/cs/CsHome$GameCard;->setNote(Ljava/lang/String;)V

    .line 1968
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->cop:Lru/stalker/cs/CsHome$GameCard;

    const-string v4, "ru.stalker.cop"

    invoke-direct {p0, v4}, Lru/stalker/cs/LauncherActivity;->isInstalled(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move-object v5, v6

    :goto_1
    invoke-virtual {v3, v5}, Lru/stalker/cs/CsHome$GameCard;->setNote(Ljava/lang/String;)V

    .line 1969
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->play:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    .line 1970
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->permButton:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cs/LauncherActivity;->permButton:Landroid/widget/TextView;

    .line 1971
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->perm:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cs/LauncherActivity;->permText:Landroid/widget/TextView;

    .line 1972
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->status:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    .line 1973
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->info:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cs/LauncherActivity;->infoText:Landroid/widget/TextView;

    .line 1974
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->tagline:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cs/LauncherActivity;->taglineText:Landroid/widget/TextView;

    .line 1975
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->banner:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cs/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    .line 1976
    iget-object v3, v1, Lru/stalker/cs/CsHome$Hud;->beta:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cs/LauncherActivity;->betaLine:Landroid/widget/TextView;

    .line 1977
    iget-object v1, v1, Lru/stalker/cs/CsHome$Hud;->menu:[Landroid/widget/TextView;

    iget-object v3, v0, Lru/stalker/cs/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    array-length v4, v3

    const/4 v5, 0x0

    invoke-static {v1, v5, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1978
    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    new-instance v3, Lru/stalker/cs/LauncherActivity$10;

    invoke-direct {v3, p0}, Lru/stalker/cs/LauncherActivity$10;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-object v2
.end method

.method private buildUi()Landroid/view/View;
    .locals 12

    .line 1617
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v1, -0xf8f7f6

    .line 1618
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1619
    new-instance v1, Lru/stalker/cs/ZoneBackdrop;

    invoke-direct {v1, p0}, Lru/stalker/cs/ZoneBackdrop;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/cs/LauncherActivity;->backdrop:Lru/stalker/cs/ZoneBackdrop;

    .line 1620
    const-string v1, "cs"

    invoke-static {p0, v1}, Lru/stalker/hub/Skin;->backdrop(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1622
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 1623
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v2, 0x43a50000    # 330.0f

    .line 1624
    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x43eb0000    # 470.0f

    invoke-direct {p0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v4

    int-to-float v1, v1

    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    const/high16 v2, 0x43e60000    # 460.0f

    .line 1625
    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x44430000    # 780.0f

    invoke-direct {p0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v4

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1627
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->buildMainPage()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    .line 1628
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1629
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->backdrop:Lru/stalker/cs/ZoneBackdrop;

    new-instance v4, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda50;

    invoke-direct {v4, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda50;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v2, v4}, Lru/stalker/cs/ZoneBackdrop;->setListener(Lru/stalker/cs/ZoneBackdrop$Listener;)V

    .line 1632
    new-instance v2, Lru/stalker/cs/SettingsPage;

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->settingsHost()Lru/stalker/cs/SettingsPage$Host;

    move-result-object v4

    invoke-direct {v2, p0, v4}, Lru/stalker/cs/SettingsPage;-><init>(Landroid/content/Context;Lru/stalker/cs/SettingsPage$Host;)V

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->settingsUi:Lru/stalker/cs/SettingsPage;

    .line 1633
    iget-object v2, v2, Lru/stalker/cs/SettingsPage;->dirText:Landroid/widget/TextView;

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->dirText:Landroid/widget/TextView;

    .line 1634
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->settingsUi:Lru/stalker/cs/SettingsPage;

    invoke-virtual {v2}, Lru/stalker/cs/SettingsPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->settingsPage:Landroid/view/View;

    const/16 v4, 0x8

    .line 1635
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1636
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->settingsPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1639
    new-instance v2, Lru/stalker/cs/ShopPage;

    new-instance v5, Lru/stalker/cs/LauncherActivity$6;

    invoke-direct {v5, p0}, Lru/stalker/cs/LauncherActivity$6;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/cs/ShopPage;-><init>(Landroid/content/Context;Lru/stalker/cs/ShopPage$Host;)V

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    .line 1649
    invoke-virtual {v2}, Lru/stalker/cs/ShopPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    .line 1650
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1651
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1654
    new-instance v2, Lru/stalker/cs/SocialPage;

    new-instance v5, Lru/stalker/cs/LauncherActivity$7;

    invoke-direct {v5, p0}, Lru/stalker/cs/LauncherActivity$7;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/cs/SocialPage;-><init>(Landroid/content/Context;Lru/stalker/cs/SocialPage$Host;)V

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    .line 1675
    invoke-virtual {v2}, Lru/stalker/cs/SocialPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    .line 1676
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1677
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1680
    new-instance v2, Lru/stalker/cs/MpLobby;

    new-instance v5, Lru/stalker/cs/LauncherActivity$8;

    invoke-direct {v5, p0}, Lru/stalker/cs/LauncherActivity$8;-><init>(Lru/stalker/cs/LauncherActivity;)V

    iget-object v6, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {v2, p0, v5, v6}, Lru/stalker/cs/MpLobby;-><init>(Landroid/content/Context;Lru/stalker/cs/MpLobby$Host;Landroid/content/SharedPreferences;)V

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->mpUi:Lru/stalker/cs/MpLobby;

    .line 1690
    invoke-virtual {v2}, Lru/stalker/cs/MpLobby;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->mpPage:Landroid/view/View;

    .line 1691
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1692
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->mpPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1694
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 1695
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1696
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1697
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0x66f4f4f8

    const v10, -0x1ff4f4f8

    const v11, 0xb0b08

    filled-new-array {v11, v9, v10}, [I

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1699
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42600000    # 56.0f

    invoke-direct {p0, v8}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v9

    invoke-direct {v7, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1700
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->buildDownloadPage()Landroid/view/View;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1701
    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->downloadPage:Landroid/view/View;

    .line 1702
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1703
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->downloadPage:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v8}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v6

    add-int/2addr v1, v6

    const v6, 0x800005

    invoke-direct {v4, v1, v3, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1706
    new-instance v1, Lru/stalker/cs/OnlineBadge;

    invoke-direct {v1, p0}, Lru/stalker/cs/OnlineBadge;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/cs/LauncherActivity;->onlineBadge:Lru/stalker/cs/OnlineBadge;

    .line 1707
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const v3, 0x800033

    invoke-direct {v1, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41d00000    # 26.0f

    .line 1708
    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v2, 0x41900000    # 18.0f

    .line 1709
    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1714
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1715
    :catch_0
    const-string v1, ""

    .line 1716
    :goto_0
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->betaLine:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0412\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u0431\u0435\u0442\u0430"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private checkGameLanguage(Ljava/io/File;)Z
    .locals 6

    .line 877
    invoke-static {p1}, Lru/stalker/cs/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 880
    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v0, "UTF-8"

    invoke-direct {v3, v4, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    :goto_0
    const/16 v3, 0xbb8

    const/4 v4, 0x0

    if-ge v0, v3, :cond_3

    .line 882
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 883
    const-string v5, "StringTable: loaded"

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 885
    :cond_1
    const-string v0, "language ["

    invoke-virtual {v3, v0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_2

    const/4 v5, -0x1

    goto :goto_1

    :cond_2
    const/16 v5, 0x5d

    invoke-virtual {v3, v5, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    :goto_1
    if-ltz v0, :cond_3

    if-le v5, v0, :cond_3

    add-int/lit8 v0, v0, 0xa

    .line 886
    invoke-virtual {v3, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    .line 880
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_3
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1

    :cond_3
    move-object v0, v4

    .line 889
    :goto_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v0, :cond_6

    .line 892
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "rus"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "ukr"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_4

    .line 893
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "lang_notice_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 894
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    return v1

    .line 895
    :cond_5
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 896
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "\u0418\u0433\u0440\u0430 \u043d\u0430 \u0430\u043d\u0433\u043b\u0438\u0439\u0441\u043a\u043e\u043c"

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u0412\u0430\u0448\u0430 \u043a\u043e\u043f\u0438\u044f \u0438\u0433\u0440\u044b \u2014 \u0430\u043d\u0433\u043b\u0438\u0439\u0441\u043a\u0430\u044f (\u044f\u0437\u044b\u043a \u0444\u0430\u0439\u043b\u043e\u0432: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "). \u0422\u0435\u043a\u0441\u0442 \u0438 \u043e\u0437\u0432\u0443\u0447\u043a\u0443 \u0438\u0433\u0440\u0430 \u0431\u0435\u0440\u0451\u0442 \u0438\u0437 \u0441\u0432\u043e\u0438\u0445 \u0444\u0430\u0439\u043b\u043e\u0432, \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0438\u0445 \u043d\u0435 \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u0438\u0442.\n\n\u0427\u0442\u043e\u0431\u044b \u0438\u0433\u0440\u0430\u0442\u044c \u043d\u0430 \u0440\u0443\u0441\u0441\u043a\u043e\u043c, \u043d\u0443\u0436\u043d\u044b \u0444\u0430\u0439\u043b\u044b \u0440\u0443\u0441\u0441\u043a\u043e\u0433\u043e \u0438\u0437\u0434\u0430\u043d\u0438\u044f \u0438\u0433\u0440\u044b \u2014 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0438\u0445 \u0432\u043c\u0435\u0441\u0442\u043e \u043d\u044b\u043d\u0435\u0448\u043d\u0438\u0445 (\u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043d\u0435 \u043f\u0440\u043e\u043f\u0430\u0434\u0443\u0442)."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 897
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    .line 900
    invoke-virtual {p1, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 901
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return v2

    :catch_0
    :cond_6
    :goto_4
    return v1
.end method

.method private checkShopPacks()V
    .locals 6

    .line 2094
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->shopPacksRunning:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2095
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 2096
    iget-wide v2, p0, Lru/stalker/cs/LauncherActivity;->shopPacksCheckedAt:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_1

    sub-long v2, v0, v2

    const-wide/32 v4, 0x493e0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    goto :goto_0

    .line 2097
    :cond_1
    iput-wide v0, p0, Lru/stalker/cs/LauncherActivity;->shopPacksCheckedAt:J

    .line 2098
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2099
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-static {v0}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const-string v4, "appdata"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "shop"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2100
    invoke-static {p0}, Lru/stalker/cs/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 2101
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda57;

    invoke-direct {v4, p0, v1, v2, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda57;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    const-string v0, "shop-packs"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2125
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_0
    return-void
.end method

.method private chooseModZip()V
    .locals 3

    .line 2854
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 2855
    const-string v0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2858
    :cond_0
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->importingMod:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 2862
    :cond_1
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0434 \u0438\u0437 ZIP"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 ZIP \u0441 \u043f\u0430\u043f\u043a\u043e\u0439 gamedata \u0434\u043b\u044f \u043e\u0431\u044b\u0447\u043d\u043e\u0439 \u0438\u0433\u0440\u044b. \u0421\u0442\u043e\u0440\u043e\u043d\u043d\u0438\u0435 \u043c\u043e\u0434\u044b \u043c\u043e\u0433\u0443\u0442 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0440\u0435\u0439\u0442\u0438\u043d\u0433. \u0423\u0436\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044b\u0435 \u0438 \u0441\u043b\u0443\u0436\u0435\u0431\u043d\u044b\u0435 \u0444\u0430\u0439\u043b\u044b \u043f\u043e\u0440\u0442\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f."

    .line 2863
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda48;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 2864
    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c ZIP"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    .line 2870
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 2859
    :cond_2
    :goto_0
    const-string v0, "\u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u0438 \u0434\u043e\u0436\u0434\u0438\u0442\u0435\u0441\u044c \u0442\u0435\u043a\u0443\u0449\u0435\u0439 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private clonerNotice(Ljava/io/File;)Z
    .locals 3

    .line 912
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cloner_ok"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->insideCloner(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 913
    :cond_0
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0417\u0430\u043f\u0443\u0441\u043a \u0432 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0435-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0435"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041f\u043e\u0445\u043e\u0436\u0435, \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430 (\u00ab\u0434\u0432\u043e\u0439\u043d\u044b\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u00bb, \u00ab\u0432\u0442\u043e\u0440\u043e\u0435 \u043f\u0440\u043e\u0441\u0442\u0440\u0430\u043d\u0441\u0442\u0432\u043e\u00bb). \u0423 \u043d\u0435\u0451 \u0441\u0432\u043e\u044f \u043f\u0430\u043c\u044f\u0442\u044c \u0432\u043c\u0435\u0441\u0442\u043e \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430: \u0438\u0433\u0440\u0430 \u043d\u0435 \u0432\u0438\u0434\u0438\u0442 \u0441\u0432\u043e\u0438\u0445 \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u043b\u0438 \u0432\u0438\u0434\u0438\u0442 \u043d\u0435 \u0442\u0435, \u043e\u0442\u0441\u044e\u0434\u0430 \u0432\u044b\u043b\u0435\u0442\u044b \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435.\n\n\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043e\u0431\u044b\u0447\u043d\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c, \u0431\u0435\u0437 \u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430, \u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0439\u0442\u0435 \u0435\u0433\u043e \u0441\u043e \u0441\u0442\u043e\u043b\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430."

    .line 914
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v1, 0x0

    .line 917
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda71;

    invoke-direct {v0, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda71;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 918
    const-string v1, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 922
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v2
.end method

.method private closeShop()V
    .locals 2

    .line 717
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    invoke-virtual {v0}, Lru/stalker/cs/ShopPage;->giftMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 718
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/cs/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/cs/ShopPage$GiftSender;)V

    .line 719
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 721
    :cond_0
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->backToMain()V

    return-void
.end method

.method static closedByUser(Ljava/lang/String;)Z
    .locals 1

    .line 1258
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1259
    const-string v0, "swipe"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "remove task"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "recentsclean"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "force stop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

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

.method static coopOtherGame(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 4

    .line 2703
    const-string v0, "game"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2704
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 2705
    :cond_0
    invoke-static {p0}, Lru/stalker/cs/SocialPage;->gameIn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lru/stalker/cs/SocialPage;->gameOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2706
    invoke-static {v0}, Lru/stalker/cs/SocialPage;->gameOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u042d\u0442\u043e\u0442 \u043e\u0442\u0440\u044f\u0434 \u0441\u043e\u0431\u0440\u0430\u043d \u0432 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2014 \u0432\u043e\u0439\u0442\u0438 \u0432 \u043d\u0435\u0433\u043e \u043c\u043e\u0436\u043d\u043e \u0442\u043e\u043b\u044c\u043a\u043e \u0438\u0437 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ". \u0417\u0434\u0435\u0441\u044c \u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u0432\u043e\u0439 \u043e\u0442\u0440\u044f\u0434 \u0438\u043b\u0438 \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0432 \u043e\u0442\u0440\u044f\u0434 "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private coopSocialTest(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 2647
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda18;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "coop-social-test"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2695
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private dialog()Landroid/app/AlertDialog$Builder;
    .locals 2

    .line 2496
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private dialogsReady()Z
    .locals 1

    .line 316
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cs/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v0

    return v0
.end method

.method private downloadDir()Ljava/io/File;
    .locals 3

    .line 2209
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lru/stalker/cs/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    const-string v2, "Download/S.T.A.L.K.E.R. Clear Sky"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private dp(F)I
    .locals 2

    .line 1504
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getResources()Landroid/content/res/Resources;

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

.method private dropDriverShaderCache()Z
    .locals 7

    .line 776
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 778
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_1

    aget-object v4, v0, v1

    .line 779
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "shaders_cache"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v3

    :cond_2
    return v1
.end method

.method static endedStalled(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1091
    :cond_0
    const-string v1, "OpenXRay STALL: no frame progress"

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    .line 1092
    const-string v2, "OpenXRay STALL ended"

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    if-le v1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private fillPda(I)V
    .locals 6

    .line 2007
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    if-nez v0, :cond_0

    return-void

    .line 2008
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "gpu_renderer"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->shortGpu(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2009
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "\u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u0441\u044f \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435"

    .line 2010
    :cond_1
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 2011
    const-string v2, "activity"

    invoke-virtual {p0, v2}, Lru/stalker/cs/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    invoke-virtual {v2, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 2012
    iget-wide v1, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    invoke-static {v1, v2}, Lru/stalker/cs/LauncherActivity;->marketedRam(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0411"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2013
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v2, :cond_2

    const-string v2, "\u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430"

    goto :goto_0

    :cond_2
    sget v2, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    const-string v3, " \u0438\u0437 "

    if-lt p1, v2, :cond_3

    sget v2, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u00b7 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0430\u0440\u0445\u0438\u0432\u043e\u0432"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 2014
    :cond_3
    sget v2, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u043d\u0435\u043f\u043e\u043b\u043d\u0430\u044f \u00b7 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2015
    :goto_0
    iget-object v3, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v3, :cond_5

    sget v3, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    if-ge p1, v3, :cond_4

    goto :goto_1

    :cond_4
    const-string p1, "FF8BE07A"

    goto :goto_2

    :cond_5
    :goto_1
    const-string p1, "FFFF6A55"

    .line 2016
    :goto_2
    iget-object v3, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    const-string v4, "\u0418\u0413\u0420\u0410"

    filled-new-array {v4, v2, p1}, [Ljava/lang/String;

    move-result-object p1

    const-string v2, "\u0412\u0418\u0414\u0415\u041e\u0427\u0418\u041f"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u041f\u0410\u041c\u042f\u0422\u042c"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    .line 2020
    invoke-static {p0}, Lru/stalker/cs/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "\u041f\u041e\u0420\u0422"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {p1, v0, v1, v2}, [[Ljava/lang/String;

    move-result-object p1

    .line 2016
    invoke-virtual {v3, p1}, Lru/stalker/cs/CsHome$Hud;->setRows([[Ljava/lang/String;)V

    return-void
.end method

.method private gameProcessAlive()Z
    .locals 5

    .line 935
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 936
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 938
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 939
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":game_cs"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v2, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_2
    return v1
.end method

.method private googleMenu()V
    .locals 9

    .line 1815
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cs/CsHome$GoogleChip;->state()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    invoke-static {p0}, Lru/stalker/cs/SocialApi;->borrowed(Landroid/content/Context;)Z

    move-result v1

    .line 1816
    iget-object v4, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v4, v4, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v4}, Lru/stalker/cs/CsHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v4

    .line 1817
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1818
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x2

    if-eqz v0, :cond_1

    .line 1820
    const-string v8, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1821
    new-instance v8, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda91;

    invoke-direct {v8, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda91;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1822
    const-string v8, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1823
    new-instance v8, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda92;

    invoke-direct {v8, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda92;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1824
    :cond_1
    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v8, v8, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v8}, Lru/stalker/cs/CsHome$GoogleChip;->state()I

    move-result v8

    if-ne v8, v7, :cond_2

    .line 1825
    const-string v8, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1826
    new-instance v8, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda93;

    invoke-direct {v8, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda93;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1828
    :cond_2
    const-string v8, "\u041f\u0440\u0438\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1829
    new-instance v8, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda94;

    invoke-direct {v8, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda94;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    if-eqz v1, :cond_3

    .line 1832
    const-string v1, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1833
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda95;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda95;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1835
    :cond_3
    const-string v1, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1836
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v1, v1, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v1}, Lru/stalker/cs/CsHome$GoogleChip;->state()I

    move-result v1

    if-ne v1, v7, :cond_4

    goto :goto_2

    :cond_4
    move v2, v3

    .line 1837
    :goto_2
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda96;

    invoke-direct {v1, p0, v0, v2}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda96;-><init>(Lru/stalker/cs/LauncherActivity;ZZ)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1838
    const-string v1, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_6

    .line 1840
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v4, "\u0413\u0443\u0433\u043b"

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0443 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". \u00ab\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u00bb \u2014 \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0434\u0440\u0443\u0433\u043e\u0439 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u0438 \u043f\u0435\u0440\u0435\u0439\u0442\u0438 \u0432 \u0435\u0433\u043e \u043f\u0440\u043e\u0444\u0438\u043b\u044c."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 1841
    :cond_6
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cs/CsHome$GoogleChip;->state()I

    move-result v0

    if-ne v0, v7, :cond_7

    const-string v0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044f \u043d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0435\u0449\u0451 \u043d\u0435\u0442: \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u043f\u0440\u0435\u0436\u043d\u0438\u0439 \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b \u0438\u043b\u0438 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u0441 \u043d\u0443\u043b\u044f."

    goto :goto_3

    .line 1842
    :cond_7
    const-string v0, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u043a \u044d\u0442\u043e\u043c\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u044e \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d."

    .line 1843
    :goto_3
    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v5, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda97;

    invoke-direct {v2, v6}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda97;-><init>(Ljava/util/List;)V

    const-string v3, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b"

    invoke-static {p0, v3, v0, v1, v2}, Lru/stalker/cs/CsHome;->menu(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    return-void
.end method

.method private googleOwnProfile()V
    .locals 2

    .line 1908
    invoke-static {p0}, Lru/stalker/cs/SocialApi;->useOwnProfile(Landroid/content/Context;)V

    .line 1909
    invoke-static {}, Lru/stalker/cs/CloudSaves;->profileChanged()V

    .line 1910
    invoke-static {}, Lru/stalker/cs/SocialApi;->pokePresence()V

    .line 1911
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/cs/SocialPage;->profileChanged()V

    .line 1912
    :cond_0
    const-string v0, "\u041e\u0442\u043a\u0440\u044b\u0442 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1913
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refreshGoogle()V

    return-void
.end method

.method private googleRun(Ljava/lang/String;Z)V
    .locals 7

    .line 1852
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1853
    :cond_0
    invoke-static {p0}, Lru/stalker/cs/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cs/CsHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v6

    .line 1854
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cs/CsHome$GoogleChip;->state()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-static {p0}, Lru/stalker/cs/SocialApi;->borrowed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    move v4, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    move v4, v0

    .line 1855
    :goto_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v0, v1}, Lru/stalker/cs/CsHome$GoogleChip;->setBusy(Z)V

    .line 1856
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda16;

    move-object v2, p0

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;ZZLjava/lang/String;)V

    invoke-static {p0, p1, v1}, Lru/stalker/cs/GoogleAuth;->start(Landroid/app/Activity;Ljava/lang/String;Lru/stalker/cs/GoogleAuth$Done;)V

    return-void

    :cond_2
    :goto_1
    move-object v2, p0

    return-void
.end method

.method private googleSignIn()V
    .locals 2

    .line 1809
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1810
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cs/CsHome$GoogleChip;->state()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 1811
    :cond_1
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->googleMenu()V

    :cond_2
    :goto_0
    return-void
.end method

.method private googleSwitch(Ljava/lang/String;)V
    .locals 0

    .line 1884
    invoke-static {p0, p1}, Lru/stalker/cs/SocialApi;->useProfile(Landroid/content/Context;Ljava/lang/String;)V

    .line 1885
    invoke-static {}, Lru/stalker/cs/CloudSaves;->profileChanged()V

    .line 1886
    invoke-static {}, Lru/stalker/cs/SocialApi;->pokePresence()V

    .line 1887
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/cs/SocialPage;->profileChanged()V

    :cond_0
    return-void
.end method

.method private googleUnlink()V
    .locals 10

    .line 1917
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cs/CsHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0413\u0443\u0433\u043b"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cs/CsHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u043e\u0442\u0432\u044f\u0436\u0435\u0442\u0441\u044f \u043e\u0442 \u043f\u0440\u043e\u0444\u0438\u043b\u044f. \u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043d\u0430 \u043d\u043e\u0432\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0431\u0443\u0434\u0435\u0442 \u043d\u0435\u043b\u044c\u0437\u044f, \u043f\u043e\u043a\u0430 \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0436\u0435\u0442\u0435 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0441\u043d\u043e\u0432\u0430."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda79;

    invoke-direct {v6, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda79;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const/4 v8, 0x0

    const-string v9, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v3, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442?"

    const-string v5, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c"

    const/4 v7, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v9}, Lru/stalker/cs/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private hasStorage()Z
    .locals 2

    .line 1315
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    return v0

    .line 1316
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private healOverlay(Ljava/io/File;J)V
    .locals 5

    .line 1102
    :try_start_0
    invoke-static {p1}, Lru/stalker/cs/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 1103
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    const-wide/16 v3, 0x7d0

    sub-long/2addr p2, v3

    cmp-long p2, v1, p2

    if-gez p2, :cond_0

    goto :goto_3

    :cond_0
    const p2, 0x64000

    .line 1104
    invoke-static {v0, p2}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_3

    .line 1109
    :cond_1
    const-string p3, "shader include is empty or damaged"

    invoke-virtual {p2, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p3, :cond_3

    const-string p3, "Can\'t open shader"

    invoke-virtual {p2, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_3

    const-string p3, ": load_includes"

    .line 1110
    invoke-virtual {p2, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_0

    :cond_2
    move p3, v1

    goto :goto_1

    :cond_3
    :goto_0
    move p3, v0

    .line 1111
    :goto_1
    const-string v2, "failed to compile"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "overlay_heal_ver"

    if-eqz p2, :cond_4

    :try_start_1
    iget-object p2, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->versionCode()I

    move-result v3

    if-eq p2, v3, :cond_4

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_2
    if-nez p3, :cond_5

    if-nez v0, :cond_5

    goto :goto_3

    .line 1113
    :cond_5
    iget-object p2, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->versionCode()I

    move-result p3

    invoke-interface {p2, v2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1115
    new-instance p2, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string p3, ".overlay_stamp"

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_6
    :goto_3
    return-void
.end method

.method private hideBars()V
    .locals 2

    .line 1304
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 1305
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 1306
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1308
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 1309
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method private hubLaunchScreen()V
    .locals 3

    .line 604
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    if-nez v1, :cond_0

    goto :goto_2

    .line 605
    :cond_0
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->hubBackPage:Landroid/view/View;

    const/4 v2, 0x1

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    .line 606
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 607
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 608
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->length()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, "\u0417\u0430\u043f\u0443\u0441\u043a \u0438\u0433\u0440\u044b\u2026"

    :goto_1
    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 609
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->hubWatching:Z

    if-eqz v0, :cond_3

    goto :goto_2

    .line 610
    :cond_3
    iput-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->hubWatching:Z

    .line 611
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    new-instance v1, Lru/stalker/cs/LauncherActivity$2;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$2;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private hubReturn()Z
    .locals 2

    .line 620
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubBackPage:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 622
    iput-object v1, p0, Lru/stalker/cs/LauncherActivity;->hubBackPage:Landroid/view/View;

    .line 623
    invoke-direct {p0, v1}, Lru/stalker/cs/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 624
    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    const/4 v0, 0x1

    return v0
.end method

.method private hubWait(Ljava/lang/CharSequence;)V
    .locals 6

    if-nez p1, :cond_0

    .line 631
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 634
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 635
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/16 v1, 0x11

    .line 636
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 637
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const-string v2, "sans-serif-condensed"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 638
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const v2, -0xd152d

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 639
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 640
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const v2, 0x3d23d70a    # 0.04f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 641
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, -0x1a000000

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 642
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_3

    :cond_2
    return-void

    .line 646
    :cond_3
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 647
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static hungAtFirstMenu(Ljava/io/File;J)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 747
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    const-wide/16 v3, 0x7d0

    sub-long/2addr p1, v3

    cmp-long p1, v1, p1

    if-ltz p1, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide p1

    const-wide/32 v1, 0x16e360

    cmp-long p1, p1, v1

    if-lez p1, :cond_0

    goto :goto_0

    .line 748
    :cond_0
    invoke-static {p0}, Lru/stalker/cs/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 749
    const-string p1, "GL thread: on"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 750
    :cond_1
    const-string p1, "first menu render frame"

    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_2

    return v0

    .line 752
    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 753
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    const/16 p2, 0x28

    if-ge p1, p2, :cond_3

    .line 754
    const-string p1, "KERNEL:QUIT"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "fast exit"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "long frame"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "Loading"

    .line 755
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "memory relief"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "FATAL"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method private static hungBeforeMenu(Ljava/io/File;J)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 765
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    const-wide/16 v3, 0x7d0

    sub-long v3, p1, v3

    cmp-long v1, v1, v3

    if-ltz v1, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x2dc6c0

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    goto :goto_0

    .line 766
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p1

    const-wide/32 p1, 0x15f90

    cmp-long p1, v1, p1

    if-gez p1, :cond_1

    return v0

    .line 767
    :cond_1
    invoke-static {p0}, Lru/stalker/cs/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 768
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0xc8

    if-ge p1, p2, :cond_2

    goto :goto_0

    .line 769
    :cond_2
    const-string p1, "first menu render frame"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "KERNEL:QUIT"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "fast exit"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "FATAL"

    .line 770
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "stack trace"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "Loading level"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method private insideCloner(Ljava/io/File;)Z
    .locals 7

    .line 927
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    .line 928
    const-string v1, "/"

    if-nez v0, :cond_0

    const/4 v2, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    :goto_0
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_2

    .line 930
    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    move v2, v4

    :goto_1
    if-ge v2, v1, :cond_2

    aget-object v5, v0, v2

    const/16 v6, 0x2e

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-ltz v5, :cond_1

    return v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 931
    :cond_2
    invoke-static {}, Lru/stalker/cs/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "scopedStorage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    return v4

    :cond_4
    :goto_2
    return v3
.end method

.method private installModZip(Landroid/net/Uri;)V
    .locals 3

    .line 2874
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 2875
    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->importingMod:Z

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v2, :cond_1

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->gameProcessAlive()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/cs/DownloadService$State;->running:Z

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2879
    :cond_0
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->importingMod:Z

    .line 2880
    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u043c \u0430\u0440\u0445\u0438\u0432 \u0438 \u0443\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u043c \u043c\u043e\u0434\u2026"

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 2881
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda49;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda49;-><init>(Lru/stalker/cs/LauncherActivity;Landroid/net/Uri;Ljava/io/File;)V

    const-string p1, "game-zip-mod"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2900
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void

    .line 2876
    :cond_1
    :goto_0
    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b \u0438 \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u0442\u0435 \u0442\u0435\u043a\u0443\u0449\u0438\u0435 \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u0438"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static isAudioCrash(Ljava/lang/String;)Z
    .locals 1

    .line 1276
    const-string v0, "libwilhelm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "libaudioclient"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "libaaudio"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "alcCreateContext"

    .line 1277
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "alcOpenDevice"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "libopenal.so"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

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

.method private static isGameDataError(Ljava/lang/String;)Z
    .locals 1

    .line 1263
    const-string v0, "Can\'t open section"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Can\'t find variable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Can\'t find model file"

    .line 1264
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Error reading end tag"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "all.spawn"

    .line 1265
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "FS.exist(fn"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "XML node not found"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Spawn doesn\'t correspond to the graph"

    .line 1266
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Duplicate section"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Cannot find THM chunk"

    .line 1267
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "LoadImmunities"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Shader folder not found"

    .line 1268
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "failed to get start game callback"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Game material"

    .line 1269
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "not found"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    const-string v0, "item not found, id"

    .line 1270
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "GetById"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    const-string v0, "Can\'t find specified xml file"

    .line 1271
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Shader file doesnt exist"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "cross_table doesn\'t correspond"

    .line 1272
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isHwuiCrash(Ljava/lang/String;)Z
    .locals 1

    .line 949
    const-string v0, "#00 libhwui"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "libhwui"

    .line 950
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "eglSwap"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "libGLES"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "libEGL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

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

.method private isInstalled(Ljava/lang/String;)Z
    .locals 3

    .line 1722
    const-string v0, "ru.stalker.soc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const-string v0, "ru.stalker.cop"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ru.stalker.cs"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1724
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method static synthetic lambda$googleMenu$39(Ljava/util/List;I)V
    .locals 0

    .line 1843
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$shopPacksBeforeStart$53(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V
    .locals 3

    const-string v0, "wallet?w="

    .line 2139
    :try_start_0
    invoke-static {p0}, Lru/stalker/cs/ShopPacks;->known(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 2140
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2141
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/cs/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object p0

    .line 2142
    invoke-virtual {p0}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "cs"

    iget-object v0, p0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "game"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 2143
    :cond_1
    iget-object p0, p0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p1, "orders"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p2, v1, p0}, Lru/stalker/cs/ShopPacks;->needed(Ljava/io/File;Ljava/util/List;Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0

    .line 2144
    monitor-enter p3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-interface {p3, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    monitor-exit p3

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$showPage$56(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x8

    .line 2196
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$showText$68(Landroid/widget/ScrollView;)V
    .locals 1

    const/16 v0, 0x82

    .line 2568
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method private synthetic lambda$showText$69(Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2572
    const-string p3, "clipboard"

    invoke-virtual {p0, p3}, Lru/stalker/cs/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/ClipboardManager;

    if-eqz p3, :cond_0

    .line 2573
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 2574
    :cond_0
    const-string p1, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043e \u2014 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0432 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u043d\u0430\u043c \u0432 \u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$showText$70(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2576
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private lp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1566
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1567
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method static makeSlat(Landroid/content/Context;Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 3

    .line 1547
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1548
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    .line 1549
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1550
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1551
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    .line 1552
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 p1, 0x11

    .line 1553
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1554
    sget-object p1, Lru/stalker/cs/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x41800000    # 16.0f

    .line 1555
    :goto_0
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_1

    const p1, 0x3e23d70a    # 0.16f

    goto :goto_1

    :cond_1
    const p1, 0x3df5c28f    # 0.12f

    .line 1556
    :goto_1
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1557
    const-string p1, "cs"

    invoke-static {v1, p2, p1}, Lru/stalker/hub/Skin;->styleButton(Landroid/widget/TextView;ZLjava/lang/String;)V

    .line 1558
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1559
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setFocusable(Z)V

    mul-float/2addr p3, v0

    .line 1560
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p0, 0x41e00000    # 28.0f

    mul-float/2addr p0, v0

    .line 1561
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/high16 p2, 0x40800000    # 4.0f

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/high16 p3, 0x40c00000    # 6.0f

    mul-float/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {v1, p1, p2, p0, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v1
.end method

.method static marketedRam(J)Ljava/lang/String;
    .locals 7

    long-to-double p0, p0

    const-wide/high16 v0, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p0, v0

    const/16 v0, 0x10

    .line 3041
    new-array v1, v0, [D

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 3042
    aget-wide v3, v1, v2

    const-wide v5, 0x3fa999999999999aL    # 0.05

    add-double/2addr v5, v3

    cmpg-double v5, p0, v5

    if-gtz v5, :cond_1

    .line 3043
    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide p0

    cmpl-double p0, v3, p0

    if-nez p0, :cond_0

    double-to-long p0, v3

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2e

    const/16 v0, 0x2c

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3045
    :cond_2
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :array_0
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x3ff8000000000000L    # 1.5
        0x4000000000000000L    # 2.0
        0x4008000000000000L    # 3.0
        0x4010000000000000L    # 4.0
        0x4018000000000000L    # 6.0
        0x4020000000000000L    # 8.0
        0x4024000000000000L    # 10.0
        0x4028000000000000L    # 12.0
        0x4030000000000000L    # 16.0
        0x4032000000000000L    # 18.0
        0x4034000000000000L    # 20.0
        0x4038000000000000L    # 24.0
        0x4040000000000000L    # 32.0
        0x4048000000000000L    # 48.0
        0x4050000000000000L    # 64.0
    .end array-data
.end method

.method private onBroadcasts(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cs/Broadcasts$Item;",
            ">;)V"
        }
    .end annotation

    .line 323
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 325
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cs/Broadcasts$Item;

    .line 326
    iget-object v4, v3, Lru/stalker/cs/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "banner"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-nez v1, :cond_2

    move-object v1, v3

    .line 327
    :cond_2
    iget-object v4, v3, Lru/stalker/cs/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "dialog"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, v3, Lru/stalker/cs/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "important"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_3
    if-nez v2, :cond_1

    invoke-static {p0, v3}, Lru/stalker/cs/Broadcasts;->isDue(Landroid/content/Context;Lru/stalker/cs/Broadcasts$Item;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v2, v3

    goto :goto_0

    .line 329
    :cond_4
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    const/4 v3, 0x0

    if-eqz v0, :cond_7

    if-eqz v1, :cond_6

    .line 332
    iget-object v4, v1, Lru/stalker/cs/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, v1, Lru/stalker/cs/Broadcasts$Item;->body:Ljava/lang/String;

    goto :goto_1

    :cond_5
    iget-object v4, v1, Lru/stalker/cs/Broadcasts$Item;->title:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 333
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 334
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    new-instance v4, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda19;

    invoke-direct {v4, p0, v1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/Broadcasts$Item;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 343
    invoke-static {p0, v1}, Lru/stalker/cs/Broadcasts;->isDue(Landroid/content/Context;Lru/stalker/cs/Broadcasts$Item;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {p0, v1}, Lru/stalker/cs/Broadcasts;->markShown(Landroid/content/Context;Lru/stalker/cs/Broadcasts$Item;)V

    goto :goto_2

    :cond_6
    const/16 v1, 0x8

    .line 345
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_7
    :goto_2
    if-eqz v2, :cond_8

    .line 348
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->updateDialogShownNow:Z

    if-nez v0, :cond_8

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialogsReady()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_3

    :cond_8
    move v0, v3

    :goto_3
    if-eqz v0, :cond_9

    .line 349
    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->showBroadcastDialog(Lru/stalker/cs/Broadcasts$Item;)V

    .line 350
    :cond_9
    iput-boolean v3, p0, Lru/stalker/cs/LauncherActivity;->updateDialogShownNow:Z

    .line 353
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 354
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cs/Broadcasts$Item;

    iget-object v3, v2, Lru/stalker/cs/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v4, "notification"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 355
    :cond_b
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_5

    .line 357
    :cond_c
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 358
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0, p1, v1, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cs/LauncherActivity;Landroid/content/Context;Ljava/util/List;Z)V

    const-string p1, "broadcast-notify"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 367
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_d
    :goto_5
    return-void
.end method

.method private onUpdateInfo(Lru/stalker/cs/UpdateChecker$Info;)V
    .locals 6

    .line 298
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 299
    :cond_0
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity;->lastUpdate:Lru/stalker/cs/UpdateChecker$Info;

    .line 300
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 301
    iput-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->updateShown:Z

    .line 302
    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->version:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 303
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->update:Lru/stalker/cs/CsHome$GlowButton;

    iget-object v3, p1, Lru/stalker/cs/UpdateChecker$Info;->version:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0434\u043e "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lru/stalker/cs/CsHome$GlowButton;->setText(Ljava/lang/CharSequence;)V

    .line 304
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->update:Lru/stalker/cs/CsHome$GlowButton;

    invoke-virtual {v0, v1}, Lru/stalker/cs/CsHome$GlowButton;->setVisibility(I)V

    .line 306
    :cond_1
    iget-object v0, p1, Lru/stalker/cs/UpdateChecker$Info;->version:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    const-string v5, "upd_dialog_shown"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 307
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->forceUpdateDialog:Z

    if-eqz v0, :cond_3

    :cond_2
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialogsReady()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v0, :cond_3

    .line 308
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->forceUpdateDialog:Z

    .line 309
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p1, Lru/stalker/cs/UpdateChecker$Info;->version:Ljava/lang/String;

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 310
    iput-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->updateDialogShownNow:Z

    .line 311
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showUpdateDialog(Lru/stalker/cs/UpdateChecker$Info;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 727
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    new-instance v0, Lru/stalker/cs/LauncherActivity$3;

    invoke-direct {v0, p0}, Lru/stalker/cs/LauncherActivity$3;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {p1, p2, v0}, Lru/stalker/cs/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/cs/ShopPage$GiftSender;)V

    .line 738
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method private openHubPage(Ljava/lang/String;)V
    .locals 11

    .line 651
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 655
    :cond_0
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "no_dir"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "buttons"

    const-string v3, "aim"

    const-string v4, "gamepad"

    const-string v5, "controls"

    const-string v6, "download"

    const-string v7, "shop"

    const/4 v8, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "google"

    .line 656
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v8

    .line 657
    :goto_1
    iget-object v9, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v9, :cond_4

    iget-boolean v9, p0, Lru/stalker/cs/LauncherActivity;->dirSearching:Z

    if-eqz v9, :cond_4

    if-nez v0, :cond_4

    .line 658
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    .line 659
    const-string p1, "\u0418\u0449\u0435\u043c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b\u2026"

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    const/4 v0, 0x0

    .line 662
    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 664
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v10, -0x1

    sparse-switch v9, :sswitch_data_0

    :goto_2
    move v2, v10

    goto/16 :goto_3

    :sswitch_0
    const-string v1, "settings"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_2

    :cond_5
    const/16 v2, 0xb

    goto/16 :goto_3

    :sswitch_1
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_2

    :cond_6
    const/16 v2, 0xa

    goto/16 :goto_3

    :sswitch_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_2

    :cond_7
    const/16 v2, 0x9

    goto/16 :goto_3

    :sswitch_3
    const-string v1, "saves"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_2

    :cond_8
    const/16 v2, 0x8

    goto :goto_3

    :sswitch_4
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_2

    :cond_9
    const/4 v2, 0x7

    goto :goto_3

    :sswitch_5
    const-string v1, "log"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_2

    :cond_a
    const/4 v2, 0x6

    goto :goto_3

    :sswitch_6
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_2

    :cond_b
    const/4 v2, 0x5

    goto :goto_3

    :sswitch_7
    const-string v1, "mp"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_2

    :cond_c
    const/4 v2, 0x4

    goto :goto_3

    :sswitch_8
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_2

    :cond_d
    const/4 v2, 0x3

    goto :goto_3

    :sswitch_9
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_2

    :cond_e
    const/4 v2, 0x2

    goto :goto_3

    :sswitch_a
    const-string v1, "social"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_2

    :cond_f
    move v2, v8

    goto :goto_3

    :sswitch_b
    const-string v1, "donate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_2

    :cond_10
    :goto_3
    packed-switch v2, :pswitch_data_0

    goto/16 :goto_4

    .line 665
    :pswitch_0
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->settingsPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 667
    :pswitch_1
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 672
    :pswitch_2
    iput-boolean v8, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/cs/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "sheet"

    invoke-virtual {p1, v0, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 675
    :pswitch_3
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz p1, :cond_12

    iput-boolean v8, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    invoke-static {p0, p1}, Lru/stalker/cs/SavesActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x1268

    invoke-virtual {p0, p1, v0}, Lru/stalker/cs/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 666
    :pswitch_4
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_15

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    if-eqz v0, :cond_15

    invoke-virtual {v0, p1}, Lru/stalker/cs/ShopPage;->openSection(Ljava/lang/String;)V

    return-void

    .line 674
    :pswitch_5
    iput-boolean v8, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->showLog()V

    return-void

    .line 673
    :pswitch_6
    iput-boolean v8, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/cs/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "tab"

    invoke-virtual {p1, v0, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 669
    :pswitch_7
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz p1, :cond_12

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mpUi:Lru/stalker/cs/MpLobby;

    if-eqz v0, :cond_12

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_15

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mpUi:Lru/stalker/cs/MpLobby;

    invoke-virtual {v0, p1}, Lru/stalker/cs/MpLobby;->openSection(Ljava/lang/String;)V

    return-void

    .line 671
    :pswitch_8
    iput-boolean v8, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/cs/GamepadActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 670
    :pswitch_9
    iput-boolean v8, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/cs/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 668
    :pswitch_a
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz p1, :cond_12

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_11

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, Lru/stalker/cs/SocialPage;->openSection(Ljava/lang/String;)V

    :cond_11
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 681
    :cond_12
    :goto_4
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez p1, :cond_13

    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u043d\u0430\u0439\u0434\u0438\u0442\u0435 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u2014 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb"

    goto :goto_5

    :cond_13
    const-string p1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    :goto_5
    invoke-static {p0, p1, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 682
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->finish()V

    return-void

    .line 676
    :pswitch_b
    iput-boolean v8, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez p1, :cond_14

    goto :goto_6

    :cond_14
    new-instance v0, Ljava/io/File;

    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v1}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v2, "appdata"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, p1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_6
    invoke-static {p0, v0}, Lru/stalker/cs/DonateActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    :cond_15
    :goto_7
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x4f0bb591 -> :sswitch_b
        -0x3577e893 -> :sswitch_a
        -0x21cab94a -> :sswitch_9
        -0xba8789f -> :sswitch_8
        0xda3 -> :sswitch_7
        0x17945 -> :sswitch_6
        0x1a344 -> :sswitch_5
        0x35daf6 -> :sswitch_4
        0x6826e96 -> :sswitch_3
        0xe62bf81 -> :sswitch_2
        0x551ac888 -> :sswitch_1
        0x5582bc23 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private openOtherGame(Ljava/lang/String;)V
    .locals 4

    .line 1733
    const-string v0, "ru.stalker.soc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "soc"

    goto :goto_0

    :cond_0
    const-string v1, "ru.stalker.cop"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "cop"

    goto :goto_0

    :cond_1
    const-string v1, "ru.stalker.cs"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "cs"

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_3

    .line 1735
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "hub_game"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1736
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "ru.stalker.hub.HubActivity"

    invoke-virtual {v1, p0, v2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x24000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1738
    :catch_0
    :cond_3
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1741
    :try_start_1
    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    .line 1745
    :catch_1
    :cond_4
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "https://stalker-mobile.ru/skachat"

    goto :goto_1

    :cond_5
    const-string p1, "https://stalker-mobile.ru/skachat/zov-pripyati"

    :goto_1
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method private openUrl(Ljava/lang/String;)V
    .locals 3

    .line 1755
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x1

    .line 1757
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private pasteLink()V
    .locals 2

    .line 2380
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_0

    .line 2381
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 2382
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2383
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private plate(Z)Lru/stalker/cs/PlateDrawable;
    .locals 2

    .line 1524
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const v0, 0x7f01085e

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    const v0, 0x7f01085f

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->amberBmp:Landroid/graphics/Bitmap;

    :cond_0
    if-eqz p1, :cond_1

    .line 1525
    new-instance p1, Lru/stalker/cs/PlateDrawable;

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->amberBmp:Landroid/graphics/Bitmap;

    const v1, 0x3e0a3d71    # 0.135f

    invoke-direct {p1, v0, v1}, Lru/stalker/cs/PlateDrawable;-><init>(Landroid/graphics/Bitmap;F)V

    return-object p1

    :cond_1
    new-instance p1, Lru/stalker/cs/PlateDrawable;

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    const v1, 0x3dae147b    # 0.085f

    invoke-direct {p1, v0, v1}, Lru/stalker/cs/PlateDrawable;-><init>(Landroid/graphics/Bitmap;F)V

    return-object p1
.end method

.method private play()V
    .locals 4

    .line 2904
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->importingMod:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2905
    const-string v0, "\u0414\u043e\u0436\u0434\u0438\u0442\u0435\u0441\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043c\u043e\u0434\u0430"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2908
    :cond_0
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 2909
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->clonerNotice(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->showLowRamGuide()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 2910
    :cond_2
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    .line 2911
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 2912
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 2913
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2914
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->renderSize()[I

    move-result-object v1

    .line 2915
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const v3, -0x1d1513

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2916
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2917
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/io/File;[I)V

    const-string v0, "prepare"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3032
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_3
    :goto_0
    return-void
.end method

.method private profileStartFresh(ZZ)V
    .locals 8

    if-eqz p2, :cond_0

    .line 1897
    const-string p1, "\u0415\u0441\u043b\u0438 \u0440\u0430\u043d\u044c\u0448\u0435 \u0432\u044b \u0438\u0433\u0440\u0430\u043b\u0438 \u043f\u043e\u0434 \u0434\u0440\u0443\u0433\u0438\u043c \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u043c, \u0435\u0433\u043e \u043c\u043e\u0436\u043d\u043e \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0438 \u043f\u043e\u0442\u043e\u043c \u2014 \u00ab\u0412\u043e\u0439\u0442\u0438\u00bb \u2192 \u00ab\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b\u00bb."

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 1898
    const-string p1, "\u041d\u044b\u043d\u0435\u0448\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0441 \u0435\u0433\u043e \u0436\u0435\u0442\u043e\u043d\u0430\u043c\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f: \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0435\u0433\u043e \u2014 \u00ab\u0413\u0443\u0433\u043b\u00bb \u2192 \u00ab\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u00bb."

    goto :goto_0

    .line 1899
    :cond_1
    const-string p1, "\u041d\u044b\u043d\u0435\u0448\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0413\u0443\u0433\u043b \u2014 \u043d\u0438 \u0435\u0433\u043e, \u043d\u0438 \u0435\u0433\u043e \u0436\u0435\u0442\u043e\u043d\u044b \u043f\u043e\u0442\u043e\u043c \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u0442\u044c. \u0415\u0441\u043b\u0438 \u043e\u043d \u043d\u0443\u0436\u0435\u043d, \u0441\u043d\u0430\u0447\u0430\u043b\u0430 \u043f\u0440\u0438\u0432\u044f\u0436\u0438\u0442\u0435 \u0430\u043a\u043a\u0430\u0443\u043d\u0442."

    :goto_0
    const-string p2, "\u041d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u043d\u043e\u0432\u044b\u0439 \u043f\u0443\u0441\u0442\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c: \u043d\u0438\u043a, \u0443\u0440\u043e\u0432\u0435\u043d\u044c, \u0434\u0440\u0443\u0437\u044c\u044f, \u043a\u043b\u0430\u043d \u0438 \u0436\u0435\u0442\u043e\u043d\u044b \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430 \u2014 \u0441 \u043d\u0443\u043b\u044f. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438\u0433\u0440 \u043e\u0441\u0442\u0430\u044e\u0442\u0441\u044f \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435.\n\n"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda12;

    invoke-direct {v4, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const/4 v6, 0x0

    const-string v7, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1895
    const-string v1, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f?"

    const-string v3, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lru/stalker/cs/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private refresh()V
    .locals 13

    .line 1349
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->hasStorage()Z

    move-result v0

    .line 1350
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->permText:Landroid/widget/TextView;

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1351
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->permButton:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1353
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    move v4, v3

    goto :goto_2

    :cond_2
    move v4, v2

    :goto_2
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v1, 0x0

    .line 1354
    iput-object v1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v4, 0x1

    if-eqz v0, :cond_b

    .line 1356
    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "game_dir"

    invoke-interface {v5, v6, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_3

    move-object v7, v1

    goto :goto_3

    .line 1358
    :cond_3
    invoke-static {v5}, Lru/stalker/cs/GameFiles;->normalizeDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    :goto_3
    if-eqz v7, :cond_4

    .line 1359
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-static {v7}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v8

    if-lez v8, :cond_4

    .line 1360
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    .line 1361
    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    if-eqz v7, :cond_5

    .line 1364
    sget-object v8, Lru/stalker/cs/LauncherActivity;->levelsChecked:Ljava/util/Set;

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 1365
    invoke-static {v7}, Lru/stalker/cs/GameFiles;->restoreLevelsDb0(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_5

    .line 1366
    invoke-static {p0, v8, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v8

    invoke-virtual {v8}, Landroid/widget/Toast;->show()V

    :cond_5
    if-eqz v7, :cond_6

    .line 1368
    invoke-static {v7}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v8

    if-lez v8, :cond_6

    iput-object v7, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    .line 1369
    :cond_6
    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v7, :cond_7

    invoke-static {v7}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v7

    goto :goto_4

    :cond_7
    move v7, v3

    .line 1372
    :goto_4
    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->foundDir:Ljava/io/File;

    if-eqz v8, :cond_8

    invoke-static {v8}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v8

    if-le v8, v7, :cond_8

    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->foundDir:Ljava/io/File;

    iput-object v8, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    .line 1373
    :cond_8
    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v8}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v8

    sget v9, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    if-lt v8, v9, :cond_9

    .line 1374
    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    iget-object v9, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v6, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz v5, :cond_9

    if-lez v7, :cond_9

    .line 1376
    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u041d\u0430\u0448\u043b\u0438 \u043f\u043e\u043b\u043d\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    .line 1380
    :cond_9
    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v5, :cond_a

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->startDirSearch()V

    goto :goto_5

    .line 1381
    :cond_a
    iget-boolean v6, p0, Lru/stalker/cs/LauncherActivity;->fullerSearched:Z

    if-nez v6, :cond_b

    invoke-static {v5}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v5

    sget v6, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    if-ge v5, v6, :cond_b

    .line 1383
    iput-boolean v4, p0, Lru/stalker/cs/LauncherActivity;->fullerSearched:Z

    .line 1384
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->startDirSearch()V

    .line 1388
    :cond_b
    :goto_5
    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v5, :cond_c

    invoke-static {p0, v5}, Lru/stalker/cs/GameSettings;->undoForcedFx(Landroid/content/Context;Ljava/io/File;)Z

    .line 1389
    :cond_c
    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v6, ""

    if-eqz v5, :cond_d

    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "gpu_renderer"

    invoke-interface {v7, v8, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v5, v7}, Lru/stalker/cs/GameSettings;->migrateStaticLight(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 1390
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->showStaticLightNotice()V

    .line 1392
    :cond_d
    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v5, :cond_e

    invoke-static {v5}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v5

    goto :goto_6

    :cond_e
    move v5, v3

    .line 1393
    :goto_6
    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v7, :cond_f

    iget-boolean v8, p0, Lru/stalker/cs/LauncherActivity;->dirSearching:Z

    if-eqz v8, :cond_f

    .line 1394
    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->dirText:Landroid/widget/TextView;

    const-string v8, "\u0438\u0449\u0443\u2026"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1395
    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->infoText:Landroid/widget/TextView;

    const-string v8, "\u0418\u0449\u0443 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0438\u0433\u0440\u043e\u0439\u2026"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_b

    :cond_f
    if-eqz v7, :cond_13

    .line 1397
    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->dirText:Landroid/widget/TextView;

    sget v8, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    const-string v9, " \u0438\u0437 "

    if-ge v5, v8, :cond_10

    sget v8, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_7

    :cond_10
    move-object v8, v6

    :goto_7
    iget-object v10, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u043d\u0430\u0439\u0434\u0435\u043d\u0430  \u00b7  \u0430\u0440\u0445\u0438\u0432\u043e\u0432: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1399
    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->infoText:Landroid/widget/TextView;

    sget v8, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    if-lt v5, v8, :cond_11

    move-object v8, v6

    goto :goto_8

    .line 1400
    :cond_11
    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v8}, Lru/stalker/cs/GameFiles;->hasForeign(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_12

    const-string v8, "\u041f\u043e\u0445\u043e\u0436\u0435, \u044d\u0442\u043e \u043f\u0430\u043f\u043a\u0430 \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb \u2014 \u043d\u0443\u0436\u043d\u044b \u0444\u0430\u0439\u043b\u044b \u00ab\u0427\u0438\u0441\u0442\u043e\u0433\u043e \u043d\u0435\u0431\u0430\u00bb"

    goto :goto_8

    .line 1401
    :cond_12
    sget v8, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    iget-object v10, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v10}, Lru/stalker/cs/GameFiles;->lackSummary(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u0410\u0440\u0445\u0438\u0432\u043e\u0432 \u0438\u0433\u0440\u044b "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ") \u2014 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1399
    :goto_8
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b

    .line 1403
    :cond_13
    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->dirText:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    const-string v8, "\u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u2014 \u043d\u0443\u0436\u043d\u044b \u043f\u0430\u043f\u043a\u0438 resources, levels \u0438 localization"

    goto :goto_9

    :cond_14
    const-string v8, "\u043d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    :goto_9
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1404
    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->infoText:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    const-string v8, "\u041f\u0430\u043f\u043a\u0430 \u0441 \u0438\u0433\u0440\u043e\u0439 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u2014 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u00ab\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e\u00bb \u0432 \u043f\u0430\u043c\u044f\u0442\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445"

    goto :goto_a

    :cond_15
    move-object v8, v6

    :goto_a
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1406
    :goto_b
    sget-object v7, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v7, v7, Lru/stalker/cs/DownloadService$State;->running:Z

    if-eqz v7, :cond_16

    iget-object v7, p0, Lru/stalker/cs/LauncherActivity;->infoText:Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1407
    :cond_16
    iget-object v6, p0, Lru/stalker/cs/LauncherActivity;->infoText:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->length()I

    move-result v7

    if-nez v7, :cond_17

    goto :goto_c

    :cond_17
    move v2, v3

    :goto_c
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1409
    sget v2, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    if-lt v5, v2, :cond_18

    sget-object v2, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez v2, :cond_18

    move v2, v4

    goto :goto_d

    :cond_18
    move v2, v3

    :goto_d
    iput-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->playMode:Z

    .line 1410
    iget-boolean v6, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    if-eqz v6, :cond_19

    iget-boolean v6, p0, Lru/stalker/cs/LauncherActivity;->autoplayPosted:Z

    if-nez v6, :cond_19

    if-eqz v2, :cond_19

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v2, :cond_19

    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v2, :cond_19

    .line 1412
    iput-boolean v4, p0, Lru/stalker/cs/LauncherActivity;->autoplayPosted:Z

    .line 1413
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->ticker:Landroid/os/Handler;

    new-instance v6, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v2, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1422
    :cond_19
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-eqz v2, :cond_1c

    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    if-eqz v2, :cond_1c

    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->autoplayPosted:Z

    if-nez v2, :cond_1c

    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v2, :cond_1c

    if-nez v0, :cond_1a

    .line 1424
    const-string v2, "\u0411\u0435\u0437 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0444\u0430\u0439\u043b\u0430\u043c \u0438\u0433\u0440\u0443 \u043d\u0435 \u043d\u0430\u0439\u0442\u0438 \u2014 \u0440\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0434\u043e\u0441\u0442\u0443\u043f \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 1425
    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->hubAskedStorage:Z

    if-nez v2, :cond_1c

    .line 1426
    iput-boolean v4, p0, Lru/stalker/cs/LauncherActivity;->hubAskedStorage:Z

    .line 1427
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askStorage()V

    goto :goto_e

    .line 1429
    :cond_1a
    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->dirSearching:Z

    if-eqz v2, :cond_1b

    .line 1430
    const-string v2, "\u0418\u0449\u0435\u043c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b\u2026"

    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 1431
    :cond_1b
    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->playMode:Z

    if-nez v2, :cond_1c

    sget-object v2, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez v2, :cond_1c

    .line 1432
    iput-boolean v3, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    .line 1433
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->showFirstLaunchGuide()Z

    move-result v2

    if-nez v2, :cond_1c

    const-string v2, "download"

    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    .line 1436
    :cond_1c
    :goto_e
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->updateMainButton()V

    .line 1437
    invoke-direct {p0, v5}, Lru/stalker/cs/LauncherActivity;->fillPda(I)V

    .line 1438
    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->playMode:Z

    if-eqz v2, :cond_1d

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    :cond_1d
    invoke-static {v1}, Lru/stalker/cs/CloudSaves;->poke(Ljava/io/File;)V

    if-eqz v0, :cond_1f

    .line 1439
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->playMode:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_1f

    :cond_1e
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v0, :cond_1f

    move v3, v4

    .line 1440
    :cond_1f
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1441
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v3, :cond_20

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_f

    :cond_20
    const v1, 0x3ee66666    # 0.45f

    :goto_f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1443
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->settingsUi:Lru/stalker/cs/SettingsPage;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->settingsPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->settingsUi:Lru/stalker/cs/SettingsPage;

    invoke-virtual {v0}, Lru/stalker/cs/SettingsPage;->reload()V

    :cond_21
    return-void
.end method

.method private refreshGoogle()V
    .locals 3

    .line 1771
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1772
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda54;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda54;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const-string v2, "google-state"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1795
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private refreshShopTile()V
    .locals 4

    .line 2061
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopTile:Lru/stalker/cs/CopWidgets$MenuTile;

    if-nez v0, :cond_0

    return-void

    .line 2062
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2063
    :goto_0
    invoke-static {p0}, Lru/stalker/cs/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 2064
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda81;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda81;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "shop-balance"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2081
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private renderHeight()I
    .locals 5

    .line 2589
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "render_height"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    .line 2590
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "height_idx"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2591
    invoke-static {p0}, Lru/stalker/cs/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v0

    long-to-double v0, v0

    const-wide/high16 v2, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    const-wide/16 v2, 0xc

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1

    const/16 v0, 0x438

    return v0

    :cond_1
    const-wide/16 v2, 0x8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_2

    const/16 v0, 0x384

    return v0

    :cond_2
    const/16 v0, 0x2d0

    return v0

    .line 2594
    :cond_3
    sget-object v0, Lru/stalker/cs/LauncherActivity;->HEIGHTS:[I

    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    iget-object v4, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 2595
    aget v0, v0, v1

    return v0
.end method

.method private renderSize()[I
    .locals 1

    .line 2600
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->renderHeight()I

    move-result v0

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->renderSize(I)[I

    move-result-object v0

    return-object v0
.end method

.method private renderSize(I)[I
    .locals 4

    .line 2604
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->screenSize()[I

    move-result-object v0

    const/4 v1, 0x0

    .line 2605
    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    if-eqz p1, :cond_1

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-float v1, p1

    int-to-float v2, v2

    mul-float/2addr v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    .line 2607
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    and-int/lit8 v0, v0, -0x2

    .line 2608
    filled-new-array {v0, p1, v3}, [I

    move-result-object p1

    return-object p1

    .line 2606
    :cond_1
    :goto_0
    filled-new-array {v2, v0, v1}, [I

    move-result-object p1

    return-object p1
.end method

.method private reportLastRun()V
    .locals 9

    .line 785
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "launched_at"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-eqz v0, :cond_17

    .line 786
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_17

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 787
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 788
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v0, v4, v5}, Lru/stalker/cs/GameFiles;->tracedNote(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v0

    .line 789
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v1, v4, v5}, Lru/stalker/cs/GameFiles;->lastFailure(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v1

    .line 790
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/cs/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v4, v5}, Lru/stalker/cs/LauncherActivity;->hungAtFirstMenu(Ljava/io/File;J)Z

    move-result v2

    const/4 v3, 0x0

    const/16 v6, -0x6596

    const/4 v7, 0x1

    if-eqz v2, :cond_1

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "no_gl_thread"

    invoke-interface {v2, v8, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    .line 791
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v8, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 792
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v8, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0438\u0441 \u043d\u0430 \u043f\u0435\u0440\u0432\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u043f\u043e\u0439\u0434\u0451\u0442 \u0431\u0435\u0437 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e\u0433\u043e \u043f\u043e\u0442\u043e\u043a\u0430 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 793
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 795
    :cond_1
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/cs/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v4, v5}, Lru/stalker/cs/LauncherActivity;->hungBeforeMenu(Ljava/io/File;J)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dropDriverShaderCache()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 796
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v8, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0438\u0441 \u0434\u043e \u043c\u0435\u043d\u044e. \u041a\u044d\u0448 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u0441\u0431\u0440\u043e\u0448\u0435\u043d \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 797
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 799
    :cond_2
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v2, v4, v5}, Lru/stalker/cs/LauncherActivity;->healOverlay(Ljava/io/File;J)V

    .line 800
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_3

    if-nez v1, :cond_3

    move v3, v7

    :cond_3
    invoke-direct {p0, v2, v4, v5, v3}, Lru/stalker/cs/LauncherActivity;->sendRunReport(Ljava/io/File;JZ)V

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 802
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a: \u0438\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430 \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 803
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 804
    invoke-static {v0}, Lru/stalker/cs/GameFiles;->tracedExplanation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cs/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/cs/LauncherActivity;)V

    :goto_0
    const-string v1, "\u0418\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430"

    invoke-direct {p0, v1, v0, v2}, Lru/stalker/cs/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_5
    if-nez v1, :cond_6

    .line 808
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->checkGameLanguage(Ljava/io/File;)Z

    return-void

    .line 811
    :cond_6
    invoke-static {v1}, Lru/stalker/cs/LauncherActivity;->isHwuiCrash(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->uiRender()Ljava/lang/String;

    move-result-object v0

    const-string v3, "sw"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 812
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "ui_render"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "ui_render_ver"

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->versionCode()I

    move-result v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 813
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u043e\u0439 \u043e\u0442\u0440\u0438\u0441\u043e\u0432\u043a\u0435 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 (\u0434\u0440\u0430\u0439\u0432\u0435\u0440 \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f\u0430). \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0441 \u0443\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u043e\u0439 \u043e\u0442\u0440\u0438\u0441\u043e\u0432\u043a\u043e\u0439 \u043a\u043d\u043e\u043f\u043e\u043a \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_5

    .line 815
    :cond_7
    invoke-static {v1}, Lru/stalker/cs/LauncherActivity;->isAudioCrash(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 816
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->audioFallback()I

    move-result v0

    add-int/2addr v0, v7

    const/4 v3, 0x2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 818
    const-string v3, "libwilhelm"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    const-string v3, "oboe,null"

    goto :goto_1

    :cond_8
    const-string v3, "opensl,null"

    .line 819
    :goto_1
    iget-object v4, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "audio_fallback"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "audio_fallback_drivers"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "audio_fallback_ver"

    .line 820
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->versionCode()I

    move-result v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-ne v0, v7, :cond_9

    .line 822
    const-string v0, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0437\u0432\u0443\u043a\u043e\u0432\u043e\u0439 \u0441\u0438\u0441\u0442\u0435\u043c\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u043f\u043e\u0439\u0434\u0451\u0442 \u0447\u0435\u0440\u0435\u0437 \u0437\u0430\u043f\u0430\u0441\u043d\u043e\u0439 \u0441\u043f\u043e\u0441\u043e\u0431 \u0432\u044b\u0432\u043e\u0434\u0430 \u0437\u0432\u0443\u043a\u0430 \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    goto :goto_2

    .line 823
    :cond_9
    const-string v0, "\u0417\u0432\u0443\u043a\u043e\u0432\u0430\u044f \u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0441\u043d\u043e\u0432\u0430 \u0443\u0440\u043e\u043d\u0438\u043b\u0430 \u0438\u0433\u0440\u0443. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0431\u0435\u0437 \u0437\u0432\u0443\u043a\u0430, \u0437\u0430\u0442\u043e \u0438\u0433\u0440\u0430 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f. \u0421 \u043d\u043e\u0432\u043e\u0439 \u0432\u0435\u0440\u0441\u0438\u0435\u0439 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 \u0437\u0432\u0443\u043a \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0435\u0442\u0441\u044f \u0441\u043d\u043e\u0432\u0430.\n\n"

    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_5

    .line 825
    :cond_a
    const-string v0, "render_r1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v3, ""

    const-string v4, "renderer"

    invoke-static {p0, v0, v4, v3}, Lru/stalker/cs/GameSettings;->current(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "renderer_r1"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 827
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 828
    const-string v3, "renderer_r3"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 829
    iget-object v3, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {p0, v3, v0}, Lru/stalker/cs/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    .line 830
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u043c \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0438. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0441 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u043c \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437. \u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435: \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438 \u2192 \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_5

    .line 832
    :cond_b
    const-string v0, "No space left on device"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, "ENOSPC"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_4

    .line 835
    :cond_c
    const-string v0, "scopedStorage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "/Android/obb/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "\\Android\\obb\\"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_3

    .line 841
    :cond_d
    const-string v0, "Main menu was not created"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 842
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0413\u043b\u0430\u0432\u043d\u043e\u0435 \u043c\u0435\u043d\u044e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u043e\u0441\u044c: \u0435\u0433\u043e \u0441\u043a\u0440\u0438\u043f\u0442 \u0438\u0437 \u043c\u043e\u0434\u0430 \u0443\u043f\u0430\u043b \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439. \u0423\u0431\u0435\u0440\u0438\u0442\u0435 \u0438\u043b\u0438 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u043c\u043e\u0434, \u043a\u043e\u0442\u043e\u0440\u044b\u0439 \u043c\u0435\u043d\u044f\u0435\u0442 \u043c\u0435\u043d\u044e, \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437. \u041a\u0430\u043a\u043e\u0439 \u0444\u0430\u0439\u043b \u043c\u043e\u0434\u0430 \u0441\u043b\u043e\u043c\u0430\u043d \u2014 \u0432\u0438\u0434\u043d\u043e \u0432 \u0436\u0443\u0440\u043d\u0430\u043b\u0435 \u0438\u0433\u0440\u044b.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_5

    .line 844
    :cond_e
    const-string v0, "INCORRECT LOAD [_count_on_time]"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 846
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u043d\u0435 \u0441\u043c\u043e\u0433\u043b\u0430 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0434\u0430\u043d\u043d\u044b\u0435 \u0441\u0442\u0440\u0435\u043b\u044c\u0431\u0438\u0449\u0430 \u0432 \u044d\u0442\u043e\u043c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0438. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0431\u043e\u043b\u0435\u0435 \u0440\u0430\u043d\u043d\u0435\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435. \u0415\u0441\u043b\u0438 \u043c\u0435\u043d\u044f\u043b\u0438 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u0438\u043b\u0438 \u043c\u043e\u0434\u044b, \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u0442\u043e\u0442 \u043d\u0430\u0431\u043e\u0440, \u0441 \u043a\u043e\u0442\u043e\u0440\u044b\u043c \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u043b\u0438\u0441\u044c. \u0414\u043b\u044f \u0440\u0430\u0437\u0431\u043e\u0440\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0438\u0442\u0435 \u043f\u0440\u043e\u0431\u043b\u0435\u043c\u043d\u043e\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u043a \u043e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u044e.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_5

    .line 849
    :cond_f
    const-string v0, "doesn\'t correspond to the spawn"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 850
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u042d\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0441\u0434\u0435\u043b\u0430\u043d\u043e \u0441 \u0434\u0440\u0443\u0433\u0438\u043c \u043d\u0430\u0431\u043e\u0440\u043e\u043c \u043c\u043e\u0434\u043e\u0432 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b, \u0441 \u043d\u044b\u043d\u0435\u0448\u043d\u0438\u043c\u0438 \u043e\u043d\u043e \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f. \u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u043d\u043e\u0432\u0443\u044e \u0438\u0433\u0440\u0443. \u0415\u0441\u043b\u0438 \u0441\u0442\u0430\u0432\u0438\u043b\u0438 \u0438\u043b\u0438 \u0443\u0431\u0438\u0440\u0430\u043b\u0438 \u043c\u043e\u0434\u044b \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u0442\u043e\u0442 \u043d\u0430\u0431\u043e\u0440, \u0441 \u043a\u043e\u0442\u043e\u0440\u044b\u043c \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u043b\u0438\u0441\u044c.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 852
    :cond_10
    const-string v0, "GpuMemory"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 855
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0438\u0433\u0440\u0443: \u043e\u043d\u0430 \u0437\u0430\u043d\u044f\u043b\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u0432\u0438\u0434\u0435\u043e\u043f\u0430\u043c\u044f\u0442\u0438, \u0447\u0435\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0440\u0430\u0437\u0440\u0435\u0448\u0430\u0435\u0442 \u043e\u0434\u043d\u043e\u043c\u0443 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044e.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0432 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0435\u00bb \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u0434\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043f\u0440\u043e\u0440\u0438\u0441\u043e\u0432\u043a\u0438, \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u044f\u0436\u0451\u043b\u044b\u0435 \u043c\u043e\u0434\u044b \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 857
    :cond_11
    const-string v0, "Out of memory: can\'t allocate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 858
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0435 \u043d\u0435 \u0445\u0432\u0430\u0442\u0438\u043b\u043e \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430. \u0427\u0430\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u0442\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442 \u0441 \u0442\u044f\u0436\u0451\u043b\u044b\u043c\u0438 \u043c\u043e\u0434\u0430\u043c\u0438 \u0438\u043b\u0438 \u043a\u043e\u0433\u0434\u0430 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432\u044b\u0448\u0435, \u0447\u0435\u043c \u0442\u044f\u043d\u0435\u0442 \u0442\u0435\u043b\u0435\u0444\u043e\u043d.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0437\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f, \u0432 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0435\u00bb \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435, \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u044f\u0436\u0451\u043b\u044b\u0435 \u043c\u043e\u0434\u044b \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0441\u043d\u043e\u0432\u0430.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 860
    :cond_12
    invoke-static {v1}, Lru/stalker/cs/LauncherActivity;->isGameDataError(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 861
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0445\u043e\u0436\u0435, \u0434\u0435\u043b\u043e \u0432 \u0444\u0430\u0439\u043b\u0430\u0445 \u0438\u0433\u0440\u044b, \u0430 \u043d\u0435 \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438: \u0432 \u043a\u043e\u043f\u0438\u0438 \u043d\u0435\u0442 \u043d\u0443\u0436\u043d\u043e\u0433\u043e \u0440\u0430\u0437\u0434\u0435\u043b\u0430 \u0438\u043b\u0438 \u0444\u0430\u0439\u043b\u0430 \u043b\u0438\u0431\u043e \u0444\u0430\u0439\u043b \u0438\u0441\u043f\u043e\u0440\u0447\u0435\u043d. \u0422\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442 \u0441 \u043c\u043e\u0434\u0430\u043c\u0438, \u00ab\u0441\u0431\u043e\u0440\u043a\u0430\u043c\u0438\u00bb \u0438\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 \u0438 \u043d\u0435\u043f\u043e\u043b\u043d\u044b\u043c\u0438 \u043a\u043e\u043f\u0438\u044f\u043c\u0438.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u043c\u043e\u0434\u044b, \u0432\u043e\u0437\u044c\u043c\u0438\u0442\u0435 \u0441\u0432\u043e\u044e \u0447\u0438\u0441\u0442\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b \u0432\u0435\u0440\u0441\u0438\u0438 1.5.10 \u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u043f\u0430\u043f\u043a\u0438 resources, levels, localization \u0438 patches. \u0415\u0441\u043b\u0438 \u043a\u043e\u043f\u0438\u044f \u0442\u043e\u0447\u043d\u043e \u0447\u0438\u0441\u0442\u0430\u044f \u2014 \u043f\u0440\u0438\u0448\u043b\u0438\u0442\u0435 \u044d\u0442\u043e\u0442 \u0442\u0435\u043a\u0441\u0442.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 838
    :cond_13
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0445\u043e\u0436\u0435, \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430 (\u00ab\u0434\u0432\u043e\u0439\u043d\u044b\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u00bb, \u00ab\u0432\u0442\u043e\u0440\u043e\u0435 \u043f\u0440\u043e\u0441\u0442\u0440\u0430\u043d\u0441\u0442\u0432\u043e\u00bb). \u0412 \u043d\u0435\u0439 \u0443 \u0438\u0433\u0440\u044b \u0441\u0432\u043e\u044f \u0437\u0430\u043a\u0440\u044b\u0442\u0430\u044f \u043f\u0430\u043f\u043a\u0430, \u0438 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0445\u043e\u0434\u044f\u0442\u0441\u044f. \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043e\u0431\u044b\u0447\u043d\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c \u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0439\u0442\u0435 \u0435\u0433\u043e \u0441 \u0440\u0430\u0431\u043e\u0447\u0435\u0433\u043e \u0441\u0442\u043e\u043b\u0430.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 833
    :cond_14
    :goto_4
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    .line 834
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v3

    const/16 v0, 0x14

    shr-long/2addr v3, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "\u041d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e: \u0438\u0433\u0440\u0430 \u043d\u0435 \u0441\u043c\u043e\u0433\u043b\u0430 \u0437\u0430\u043f\u0438\u0441\u0430\u0442\u044c \u0444\u0430\u0439\u043b (\u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435, \u043a\u044d\u0448 \u0448\u0435\u0439\u0434\u0435\u0440\u043e\u0432 \u0438\u043b\u0438 \u0436\u0443\u0440\u043d\u0430\u043b). \u0421\u0435\u0439\u0447\u0430\u0441 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " \u041c\u0411. \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u0445\u043e\u0442\u044f \u0431\u044b 1\u20132 \u0413\u0411 \u2014 \u0443\u0434\u0430\u043b\u0438\u0442\u0435 \u043d\u0435\u043d\u0443\u0436\u043d\u044b\u0435 \u0444\u043e\u0442\u043e, \u0432\u0438\u0434\u0435\u043e \u0438\u043b\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u2014 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 866
    :cond_15
    :goto_5
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0441\u044f \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 867
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 868
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cs/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_6

    :cond_16
    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/cs/LauncherActivity;)V

    :goto_6
    const-string v0, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430"

    invoke-direct {p0, v0, v1, v2}, Lru/stalker/cs/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_17
    :goto_7
    return-void
.end method

.method private res(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 1517
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    .line 1518
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1519
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private resumeRunningGame()V
    .locals 4

    .line 439
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 440
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 442
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 443
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":game_cs"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 444
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cs/GameActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private screenSize()[I
    .locals 3

    .line 2582
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 2583
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 2584
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    filled-new-array {v1, v0}, [I

    move-result-object v0

    return-object v0
.end method

.method private section(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6

    .line 1573
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1574
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1575
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    const v2, 0x7f01085d

    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    .line 1576
    :cond_0
    new-instance v2, Lru/stalker/cs/LauncherActivity$MetalPanel;

    iget-object v3, p0, Lru/stalker/cs/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v2, v3, v4, v5}, Lru/stalker/cs/LauncherActivity$MetalPanel;-><init>(Landroid/graphics/Bitmap;FF)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1577
    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0xc85b27

    .line 1578
    invoke-direct {p0, p2, v2, v3}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    .line 1579
    sget-object v2, Lru/stalker/cs/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1580
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const v1, 0x3e6147ae    # 0.22f

    .line 1581
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1582
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1583
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    const/16 p2, 0x8

    :goto_0
    invoke-direct {p0, p2}, Lru/stalker/cs/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private sendManual()V
    .locals 6

    .line 1199
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1200
    invoke-direct {p0, v1}, Lru/stalker/cs/LauncherActivity;->sendManual(Ljava/lang/String;)V

    return-void

    .line 1203
    :cond_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1204
    const-string v2, "\u0427\u0442\u043e \u0441\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c? \u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: \u0432\u044b\u043b\u0435\u0442 \u043f\u0440\u0438 \u043f\u0435\u0440\u0435\u0445\u043e\u0434\u0435 \u043d\u0430 \u042f\u043d\u0442\u0430\u0440\u044c"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    .line 1205
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 v2, 0x5

    .line 1206
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    const/4 v2, 0x1

    .line 1207
    new-array v2, v2, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v4, 0x1f4

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 1208
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1209
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1210
    div-int/lit8 v5, v2, 0x2

    invoke-virtual {v3, v2, v5, v2, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1211
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1212
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    .line 1213
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1214
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda32;

    invoke-direct {v3, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda32;-><init>(Lru/stalker/cs/LauncherActivity;Landroid/widget/EditText;)V

    .line 1215
    const-string v0, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda33;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 1217
    const-string v3, "\u0421\u043d\u0438\u043c\u043e\u043a \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1218
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1219
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private sendManual(Ljava/lang/String;)V
    .locals 3

    .line 1223
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 1224
    const-string p1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u0430 \u2014 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u043d\u0435\u0447\u0435\u0433\u043e."

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1228
    :cond_0
    const-string v1, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e \u0436\u0443\u0440\u043d\u0430\u043b\u2026"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1229
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda25;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "manual-report"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1251
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private sendRunReport(Ljava/io/File;JZ)V
    .locals 8

    .line 994
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cs/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v5

    if-nez v5, :cond_1

    if-eqz p4, :cond_0

    .line 995
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_1

    :cond_0
    return-void

    .line 996
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda28;

    move-object v2, p0

    move-object v7, p1

    move-wide v3, p2

    move v6, p4

    invoke-direct/range {v1 .. v7}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/cs/LauncherActivity;JZZLjava/io/File;)V

    const-string p1, "run-report"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1086
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private settingsHost()Lru/stalker/cs/SettingsPage$Host;
    .locals 1

    .line 1589
    new-instance v0, Lru/stalker/cs/LauncherActivity$5;

    invoke-direct {v0, p0}, Lru/stalker/cs/LauncherActivity$5;-><init>(Lru/stalker/cs/LauncherActivity;)V

    return-object v0
.end method

.method private shopPacksBeforeStart(Ljava/io/File;)V
    .locals 5

    .line 2134
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2135
    invoke-static {p0}, Lru/stalker/cs/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 2136
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2137
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda9;

    invoke-direct {v4, v0, v1, p1, v2}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda9;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V

    const-string v0, "shop-packs-ask"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2147
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    const-wide/16 v0, 0xbb8

    .line 2148
    :try_start_0
    invoke-virtual {v3, v0, v1}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2150
    monitor-enter v2

    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2151
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cs/ShopPacks$Pack;

    .line 2152
    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/ShopPacks$Pack;)V

    invoke-virtual {p0, v2}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2154
    :try_start_2
    new-instance v2, Lru/stalker/cs/LauncherActivity$12;

    invoke-direct {v2, p0, v1}, Lru/stalker/cs/LauncherActivity$12;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/ShopPacks$Pack;)V

    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, p1, v1, v2, v3}, Lru/stalker/cs/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/cs/ShopPacks$Pack;Lru/stalker/cs/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 2150
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    :catch_1
    :cond_0
    return-void
.end method

.method static shortGpu(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 2049
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 2050
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x7c

    .line 2051
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1

    .line 2052
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2053
    :cond_1
    const-string v1, "(TM)"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "(R)"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2054
    const-string v0, "Mali"

    const-string v1, "\u041c\u0430\u043b\u0438"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "Immortalis"

    const-string v1, "\u0418\u043c\u043c\u043e\u0440\u0442\u0430\u043b\u0438\u0441"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "Adreno"

    const-string v1, "\u0410\u0434\u0440\u0435\u043d\u043e"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "PowerVR"

    const-string v1, "\u041f\u0430\u0443\u044d\u0440\u0412\u0420"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "Xclipse"

    const-string v1, "\u042d\u043a\u0441\u043b\u0438\u043f\u0441"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "Maleoon"

    const-string v1, "\u041c\u0430\u043b\u0435\u0443\u043d"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v3 .. v8}, [[Ljava/lang/String;

    move-result-object v0

    move v1, v2

    :goto_0
    const/4 v3, 0x6

    if-ge v1, v3, :cond_3

    .line 2056
    aget-object v3, v0, v1

    aget-object v4, v3, v2

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v0, 0x1

    aget-object v0, v3, v0

    aget-object v1, v3, v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-object p0
.end method

.method private showBroadcastDialog(Lru/stalker/cs/Broadcasts$Item;)V
    .locals 6

    .line 371
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 372
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 373
    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 374
    iget-object v2, p1, Lru/stalker/cs/Broadcasts$Item;->image:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 375
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 376
    iget-object v3, p1, Lru/stalker/cs/Broadcasts$Item;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 377
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/high16 v3, 0x435c0000    # 220.0f

    .line 378
    invoke-direct {p0, v3}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 379
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 380
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 381
    invoke-direct {p0, v4}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 382
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    :cond_0
    iget-object v2, p1, Lru/stalker/cs/Broadcasts$Item;->body:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 385
    iget-object v2, p1, Lru/stalker/cs/Broadcasts$Item;->body:Ljava/lang/String;

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0x231b19

    invoke-direct {p0, v2, v3, v4}, Lru/stalker/cs/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 386
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setAutoLinkMask(I)V

    .line 387
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 388
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 389
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 391
    :cond_1
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 392
    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 393
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 394
    iget-object v2, p1, Lru/stalker/cs/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p1, Lru/stalker/cs/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 395
    :cond_2
    iget-object v2, p1, Lru/stalker/cs/Broadcasts$Item;->buttons:Ljava/util/List;

    .line 396
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 397
    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/Broadcasts$Item;)V

    const-string v3, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    .line 399
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 400
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cs/Broadcasts$Button;

    .line 401
    new-instance v5, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0, v4, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/Broadcasts$Button;Lru/stalker/cs/Broadcasts$Item;)V

    if-nez v3, :cond_4

    .line 406
    iget-object v4, v4, Lru/stalker/cs/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    :cond_4
    if-ne v3, v1, :cond_5

    .line 407
    iget-object v4, v4, Lru/stalker/cs/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    .line 408
    :cond_5
    iget-object v4, v4, Lru/stalker/cs/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 412
    :cond_6
    :goto_2
    iget-object v2, p1, Lru/stalker/cs/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v3, "important"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 413
    invoke-static {p0, p1}, Lru/stalker/cs/Broadcasts;->markShown(Landroid/content/Context;Lru/stalker/cs/Broadcasts$Item;)V

    .line 414
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showCoopEnded(Ljava/lang/String;)V
    .locals 2

    .line 2542
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2543
    :cond_0
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda98;

    invoke-direct {v0, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda98;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 2544
    const-string v1, "\u041a \u043e\u0442\u0440\u044f\u0434\u0430\u043c"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v1, 0x0

    .line 2545
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private showCopyHelp()V
    .locals 3

    .line 2488
    invoke-static {}, Lru/stalker/cs/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041f\u043e\u0440\u0442\u0443 \u043d\u0443\u0436\u043d\u0430 \u0432\u0430\u0448\u0430 \u043a\u043e\u043f\u0438\u044f \u00abS.T.A.L.K.E.R.: \u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e\u00bb \u0432\u0435\u0440\u0441\u0438\u0438 1.5.10 (\u0421\u0442\u0438\u043c, \u0413\u041e\u0413 \u0438\u043b\u0438 \u0434\u0438\u0441\u043a).\n\n\u0421\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0438\u0437 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u0432 \u043e\u0434\u043d\u0443 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0447\u0435\u0442\u044b\u0440\u0435 \u043f\u0430\u043f\u043a\u0438: resources, levels, localization \u0438 patches (\u043e\u043a\u043e\u043b\u043e 4 \u0413\u0411). \u041f\u0430\u043f\u043a\u0438 bin \u0438 mp \u043d\u0435 \u043d\u0443\u0436\u043d\u044b.\n\n\u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/Download/S.T.A.L.K.E.R. Clear Sky\n\n\u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u043d\u0430\u0439\u0434\u0451\u0442 \u043f\u0430\u043f\u043a\u0443 \u0441\u0430\u043c, \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u0435\u0451 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445.\n\n\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043c\u044b \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u043c. \u041d\u0435\u0442 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430 \u2014 \u043f\u043e\u043f\u0440\u043e\u0441\u0438\u0442\u0435 \u0442\u043e\u0433\u043e, \u0443 \u043a\u043e\u0433\u043e \u043e\u043d \u0435\u0441\u0442\u044c: \u044d\u0442\u0438 \u043f\u0430\u043f\u043a\u0438 \u0431\u0435\u0440\u0443\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u0438\u0437 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u044b. \u041f\u0435\u0440\u0435\u043d\u0435\u0441\u0442\u0438 \u043c\u043e\u0436\u043d\u043e \u043f\u043e \u043f\u0440\u043e\u0432\u043e\u0434\u0443 \u0438\u043b\u0438 \u0447\u0435\u0440\u0435\u0437 \u043e\u0431\u043b\u0430\u043a\u043e (\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a: \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435, \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438 \u0414\u0438\u0441\u043a\u0430 \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d). \u0420\u0443\u0441\u0441\u043a\u0430\u044f \u043e\u0437\u0432\u0443\u0447\u043a\u0430 \u0438 \u0442\u0435\u043a\u0441\u0442 \u2014 \u0442\u043e\u043b\u044c\u043a\u043e \u0438\u0437 \u0440\u0443\u0441\u0441\u043a\u043e\u0433\u043e \u0438\u0437\u0434\u0430\u043d\u0438\u044f."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 2485
    const-string v2, "\u041a\u0430\u043a \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0438\u0433\u0440\u0443"

    invoke-direct {p0, v2, v0, v1}, Lru/stalker/cs/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showFirstLaunchGuide()Z
    .locals 6

    .line 2809
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "setup_guide_seen"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez v0, :cond_4

    .line 2810
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->hasStorage()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 2811
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 2814
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_2

    invoke-static {}, Lru/stalker/cs/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    .line 2815
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    .line 2816
    new-instance v0, Ljava/util/Locale;

    const-string v4, "ru"

    invoke-direct {v0, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    long-to-double v2, v2

    const-wide/high16 v4, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " \u0421\u0432\u043e\u0431\u043e\u0434\u043d\u043e \u0441\u0435\u0439\u0447\u0430\u0441 %.1f \u0413\u0411."

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    const-string v0, ""

    :goto_0
    const/4 v2, 0x0

    .line 2817
    invoke-direct {p0, v2}, Lru/stalker/cs/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 2818
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "\u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u00b7 \u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "1. \u041d\u0443\u0436\u043d\u044b \u043f\u0430\u043f\u043a\u0438 resources, levels, localization \u0438 patches \u0438\u0437 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 1.5.10. \u041e\u043d\u0438 \u0437\u0430\u043d\u0438\u043c\u0430\u044e\u0442 \u043e\u043a\u043e\u043b\u043e 4 \u0413\u0411."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n2. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0441\u043f\u043e\u0441\u043e\u0431\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0443\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u043e\u0439.\n\n3. \u0412\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u043a \u043a\u043d\u043e\u043f\u043a\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb. \u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 \u0444\u0430\u0439\u043b\u044b \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442 \u0438\u0433\u0440\u0443."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2819
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda29;

    invoke-direct {v3, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda29;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 2822
    const-string v4, "\u0421\u043f\u043e\u0441\u043e\u0431\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438"

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda30;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 2826
    const-string v4, "\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443"

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "\u041f\u043e\u0437\u0436\u0435"

    .line 2831
    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    :cond_4
    :goto_1
    return v1
.end method

.method private showLog()V
    .locals 3

    .line 2536
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    const-string v0, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u0430."

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lru/stalker/cs/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/16 v1, 0x78

    invoke-static {v0, v1}, Lru/stalker/cs/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 2537
    :goto_0
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 2536
    :goto_1
    const-string v2, "\u0416\u0443\u0440\u043d\u0430\u043b \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    invoke-direct {p0, v2, v0, v1}, Lru/stalker/cs/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showLowRamGuide()Z
    .locals 7

    .line 2837
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->testArgs:Ljava/lang/String;

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "low_ram_guide_seen"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2838
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 2839
    :cond_1
    invoke-static {p0}, Lru/stalker/cs/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_3

    const-wide v5, 0x100000000L

    cmp-long v0, v3, v5

    if-lez v0, :cond_2

    goto :goto_0

    .line 2841
    :cond_2
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041c\u0430\u043b\u043e \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041d\u0430 \u044d\u0442\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u0410\u043d\u0434\u0440\u043e\u0438\u0434 \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0442\u044c \u0438\u0433\u0440\u0443, \u043e\u0441\u043e\u0431\u0435\u043d\u043d\u043e \u043f\u043e\u0441\u043b\u0435 \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f. \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u043b\u0438\u0448\u043d\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f. \u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0442\u044c\u0441\u044f, \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0433\u0440\u0430\u0444\u0438\u043a\u0438."

    .line 2842
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda59;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda59;-><init>(Lru/stalker/cs/LauncherActivity;)V

    .line 2844
    const-string v3, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041f\u043e\u0437\u0436\u0435"

    const/4 v3, 0x0

    .line 2848
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    return v2

    :cond_3
    :goto_0
    return v1
.end method

.method private showMovedNotice()V
    .locals 4

    .line 589
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 590
    :cond_0
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "ru.stalker.soc"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 591
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0412\u0441\u0451 \u043f\u0435\u0440\u0435\u0448\u043b\u043e \u0432 \u00abS.T.A.L.K.E.R\u00bb"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043a\u043d\u043e\u043f\u043e\u043a, \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043f\u0435\u0440\u0435\u043d\u0435\u0441\u0435\u043d\u044b \u0432 \u043e\u0431\u0449\u0438\u0439 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u00abS.T.A.L.K.E.R\u00bb \u2014 \u0432 \u043d\u0451\u043c \u0432\u0441\u0435 \u0447\u0435\u0442\u044b\u0440\u0435 \u0438\u0433\u0440\u044b, \u043c\u0430\u0433\u0430\u0437\u0438\u043d, \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e \u0438 \u0441\u0435\u0442\u0435\u0432\u0430\u044f \u0438\u0433\u0440\u0430. \u041a\u043e\u0448\u0435\u043b\u0451\u043a \u0438 \u0436\u0435\u0442\u043e\u043d\u044b \u043e\u0431\u0449\u0438\u0435. \u042d\u0442\u043e\u0442 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043c\u043e\u0436\u043d\u043e \u0443\u0434\u0430\u043b\u0438\u0442\u044c."

    .line 592
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041f\u043e\u0437\u0436\u0435"

    const/4 v3, 0x0

    .line 594
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v0, :cond_1

    .line 595
    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda82;

    invoke-direct {v2, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda82;-><init>(Lru/stalker/cs/LauncherActivity;Landroid/content/Intent;)V

    const-string v0, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 596
    :cond_1
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_2
    :goto_0
    return-void
.end method

.method private showPage(Landroid/view/View;)V
    .locals 14

    .line 2166
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->checkShopPacks()V

    .line 2167
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refreshShopTile()V

    .line 2168
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->downloadPage:Landroid/view/View;

    if-ne p1, v0, :cond_2

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->updateDownload()V

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->updateFound()V

    .line 2169
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->settingsPage:Landroid/view/View;

    if-ne p1, v0, :cond_3

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->settingsUi:Lru/stalker/cs/SettingsPage;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lru/stalker/cs/SettingsPage;->reload()V

    .line 2170
    :cond_3
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    if-eqz v0, :cond_5

    .line 2171
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    if-ne p1, v1, :cond_4

    invoke-virtual {v0}, Lru/stalker/cs/ShopPage;->onShow()V

    goto :goto_0

    .line 2172
    :cond_4
    invoke-virtual {v0}, Lru/stalker/cs/ShopPage;->onHide()V

    .line 2174
    :cond_5
    :goto_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    if-eqz v0, :cond_8

    .line 2175
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    if-ne p1, v1, :cond_6

    invoke-virtual {v0}, Lru/stalker/cs/SocialPage;->onShow()V

    goto :goto_1

    .line 2176
    :cond_6
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cs/SocialPage;->onHide()V

    .line 2177
    :cond_7
    :goto_1
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne p1, v0, :cond_8

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cs/SocialPage;->pollBadge()V

    .line 2179
    :cond_8
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mpUi:Lru/stalker/cs/MpLobby;

    if-eqz v0, :cond_a

    .line 2180
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->mpPage:Landroid/view/View;

    if-ne p1, v1, :cond_9

    invoke-virtual {v0}, Lru/stalker/cs/MpLobby;->onShow()V

    goto :goto_2

    .line 2181
    :cond_9
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mpUi:Lru/stalker/cs/MpLobby;

    invoke-virtual {v0}, Lru/stalker/cs/MpLobby;->onHide()V

    .line 2183
    :cond_a
    :goto_2
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainExtras:Landroid/view/View;

    const-wide/16 v1, 0xa0

    const-wide/16 v3, 0x78

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    if-eqz v0, :cond_c

    .line 2184
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2185
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne p1, v0, :cond_b

    .line 2186
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 2187
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_3

    .line 2189
    :cond_b
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v8, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda36;

    invoke-direct {v8, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda36;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v0, v8}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2192
    :cond_c
    :goto_3
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->onlineBadge:Lru/stalker/cs/OnlineBadge;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lru/stalker/cs/OnlineBadge;->getVisibility()I

    move-result v0

    if-nez v0, :cond_f

    .line 2193
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->onlineBadge:Lru/stalker/cs/OnlineBadge;

    invoke-virtual {v0}, Lru/stalker/cs/OnlineBadge;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne p1, v8, :cond_d

    move v8, v6

    goto :goto_4

    :cond_d
    move v8, v7

    :goto_4
    invoke-virtual {v0, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne p1, v8, :cond_e

    move-wide v8, v1

    goto :goto_5

    :cond_e
    move-wide v8, v3

    :goto_5
    invoke-virtual {v0, v8, v9}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2194
    :cond_f
    iget-object v8, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    iget-object v9, p0, Lru/stalker/cs/LauncherActivity;->settingsPage:Landroid/view/View;

    iget-object v10, p0, Lru/stalker/cs/LauncherActivity;->downloadPage:Landroid/view/View;

    iget-object v11, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    iget-object v12, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    iget-object v13, p0, Lru/stalker/cs/LauncherActivity;->mpPage:Landroid/view/View;

    filled-new-array/range {v8 .. v13}, [Landroid/view/View;

    move-result-object v0

    move v8, v5

    :goto_6
    const/4 v9, 0x6

    if-ge v8, v9, :cond_12

    aget-object v9, v0, v8

    if-eqz v9, :cond_11

    if-eq v9, p1, :cond_11

    .line 2195
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v10

    if-eqz v10, :cond_10

    goto :goto_7

    .line 2196
    :cond_10
    invoke-virtual {v9}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v10

    invoke-virtual {v10, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v10

    new-instance v11, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda37;

    invoke-direct {v11, v9}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda37;-><init>(Landroid/view/View;)V

    invoke-virtual {v10, v11}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_11
    :goto_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    .line 2198
    :cond_12
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v0

    cmpl-float v0, v0, v6

    if-nez v0, :cond_13

    return-void

    .line 2199
    :cond_13
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2200
    invoke-virtual {p1, v7}, Landroid/view/View;->setAlpha(F)V

    .line 2201
    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 2202
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private showPlace(I)V
    .locals 3

    .line 1987
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    sget-object v0, Lru/stalker/cs/ZoneBackdrop;->PLACES:[[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 1988
    :cond_0
    sget-object v0, Lru/stalker/cs/ZoneBackdrop;->PLACES:[[Ljava/lang/String;

    aget-object p1, v0, p1

    .line 1989
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1990
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda26;-><init>(Lru/stalker/cs/LauncherActivity;[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1994
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private showStaticLightNotice()V
    .locals 4

    .line 2500
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2501
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u2014 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435"

    .line 2502
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0427\u0442\u043e\u0431\u044b \u0438\u0433\u0440\u0430 \u0448\u043b\u0430 \u0431\u044b\u0441\u0442\u0440\u0435\u0435, \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u043d\u0430 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435: \u043f\u043e \u043e\u0442\u0447\u0451\u0442\u0430\u043c \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u043d\u0430 \u0442\u0430\u043a\u0438\u0445 \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f\u0430\u0445 \u044d\u0442\u043e \u0432 \u043f\u043e\u043b\u0442\u043e\u0440\u0430\u2013\u0434\u0432\u0430 \u0440\u0430\u0437\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0443.\n\n\u0415\u0441\u043b\u0438 \u0432\u0430\u043c \u0434\u043e\u0440\u043e\u0436\u0435 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0435 \u0442\u0435\u043d\u0438 \u0438 \u0441\u0432\u0435\u0442 \u0444\u043e\u043d\u0430\u0440\u044f \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u043f\u0440\u0435\u0436\u043d\u0435\u0435. \u041f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u0438 \u043f\u043e\u0437\u0436\u0435: \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438 \u2192 \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435."

    .line 2503
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0425\u043e\u0440\u043e\u0448\u043e"

    const/4 v3, 0x0

    .line 2506
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda51;

    invoke-direct {v2, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda51;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/io/File;)V

    .line 2507
    const-string v0, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u0435"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2512
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 2549
    invoke-direct {p0, p1, p2, v0}, Lru/stalker/cs/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 2555
    new-instance v0, Lru/stalker/cs/LauncherActivity$13;

    invoke-direct {v0, p0, p0}, Lru/stalker/cs/LauncherActivity$13;-><init>(Lru/stalker/cs/LauncherActivity;Landroid/content/Context;)V

    .line 2560
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41300000    # 11.0f

    .line 2561
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const p2, -0x231b19

    .line 2562
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2563
    sget-object p2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p2, 0x1

    .line 2564
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/high16 p2, 0x41400000    # 12.0f

    .line 2565
    invoke-direct {p0, p2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p2}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result p2

    invoke-virtual {v0, v1, v2, v3, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2566
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2567
    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2568
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda60;

    invoke-direct {v0, p2}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda60;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 2569
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    if-eqz p3, :cond_0

    .line 2576
    new-instance p2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda61;

    invoke-direct {p2, p3}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda61;-><init>(Ljava/lang/Runnable;)V

    const-string p3, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2577
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showUpdateDialog(Lru/stalker/cs/UpdateChecker$Info;)V
    .locals 13

    .line 418
    invoke-static {p0}, Lru/stalker/cs/UpdateChecker;->cancelNotification(Landroid/content/Context;)V

    .line 419
    iget-wide v0, p1, Lru/stalker/cs/UpdateChecker$Info;->size:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v1, p1, Lru/stalker/cs/UpdateChecker$Info;->size:J

    long-to-float v1, v1

    const/high16 v2, 0x49800000    # 1048576.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, " \u00b7 %.1f \u041c\u0411"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 421
    :goto_0
    iget-object v1, p1, Lru/stalker/cs/UpdateChecker$Info;->changelog:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cs/UpdateChecker;->releaseNotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 422
    invoke-static {p0}, Lru/stalker/cs/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lru/stalker/cs/UpdateChecker$Info;->version:Ljava/lang/String;

    .line 423
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v1, "\u0421\u043f\u0438\u0441\u043e\u043a \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u0439 \u2014 \u043d\u0430 \u0441\u0430\u0439\u0442\u0435."

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", \u0432\u044b\u0448\u043b\u0430 "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".\n\n"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043f\u043e\u0432\u0435\u0440\u0445 \u0442\u0435\u043a\u0443\u0449\u0435\u0439 \u0432\u0435\u0440\u0441\u0438\u0438 \u2014 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 425
    iget-object v0, p1, Lru/stalker/cs/UpdateChecker$Info;->version:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u0430 \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda3;

    invoke-direct {v9, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/UpdateChecker$Info;)V

    new-instance v11, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda4;

    invoke-direct {v11, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const-string v12, "\u041f\u043e\u0437\u0436\u0435"

    const-string v8, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const-string v10, "\u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c"

    move-object v5, p0

    invoke-static/range {v5 .. v12}, Lru/stalker/cs/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 2

    .line 1530
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1531
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 1532
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v1, 0x11

    .line 1533
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1534
    sget-object v1, Lru/stalker/cs/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const/high16 v1, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    .line 1535
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_1

    const v1, 0x3e23d70a    # 0.16f

    goto :goto_1

    :cond_1
    const v1, 0x3df5c28f    # 0.12f

    .line 1536
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1537
    const-string v1, "cs"

    invoke-static {v0, p2, v1}, Lru/stalker/hub/Skin;->styleButton(Landroid/widget/TextView;ZLjava/lang/String;)V

    .line 1538
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1539
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1540
    invoke-direct {p0, p3}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p1, 0x41e00000    # 28.0f

    .line 1541
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result p2

    const/high16 p3, 0x40800000    # 4.0f

    invoke-direct {p0, p3}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result p3

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result p1

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lru/stalker/cs/LauncherActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, p2, p3, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private socialHostDir()Ljava/io/File;
    .locals 4

    .line 577
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2762
    invoke-static {p1}, Lru/stalker/cs/LauncherActivity;->coopOtherGame(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 2764
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_1

    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u0438\u0433\u0440\u0443"

    return-object p1

    .line 2765
    :cond_1
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-eqz v0, :cond_2

    const-string p1, "\u0418\u0433\u0440\u0430 \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442\u0441\u044f"

    return-object p1

    .line 2766
    :cond_2
    const-string v0, "gs"

    const-string v1, "mode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "\u042d\u0442\u043e\u0442 \u043e\u0442\u0440\u044f\u0434 \u0438\u0433\u0440\u0430\u0435\u0442 \u0441 \u043c\u043e\u0434\u043e\u043c, \u043a\u043e\u0442\u043e\u0440\u043e\u0433\u043e \u043d\u0435\u0442 \u0432 \u00ab\u0427\u0438\u0441\u0442\u043e\u043c \u043d\u0435\u0431\u0435\u00bb"

    return-object p1

    .line 2767
    :cond_3
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/CoopApi;->dmMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 2768
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2, v0}, Lru/stalker/cs/GameFiles;->dmMapExists(Ljava/io/File;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 2769
    invoke-static {v0}, Lru/stalker/cs/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u041d\u0435\u0442 \u0441\u0435\u0442\u0435\u0432\u043e\u0439 \u043a\u0430\u0440\u0442\u044b \u00ab"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u00bb \u2014 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0435\u0451 \u0432 \u043e\u043a\u043d\u0435 \u00ab\u0421\u0435\u0442\u0435\u0432\u0430\u044f \u0438\u0433\u0440\u0430\u00bb"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2770
    :cond_4
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2771
    const-string v2, "role"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "host"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_0

    :cond_5
    const-string v3, "guest"

    :goto_0
    const-string v2, "coop_role"

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2772
    const-string v2, "id"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "coop_room"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2773
    const-string v2, "key"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "coop_key"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2774
    const-string v2, "relay"

    const-string v3, "stalker-mobile.ru:5450"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2775
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v5}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    const-string v6, "appdata"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v5, "shop"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2776
    invoke-static {}, Lru/stalker/cs/ShopApi;->devDevice()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-static {v3}, Lru/stalker/cs/ShopApi;->base(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://stalker-mobile.ru/api/shop/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v2, "10.0.2.2:5450"

    .line 2777
    :cond_6
    const-string v3, "coop_relay"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2778
    const-string v2, "coop_nick"

    invoke-virtual {v0, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2779
    const-string p2, "coop_mode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2781
    const-string p2, "battle"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 2783
    const-string p2, "variant"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2784
    const-string v1, "[a-z]{3,16}"

    invoke-virtual {p2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "arena_variant"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2785
    :cond_7
    const-string p2, "side"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    const/4 v1, 0x1

    if-eq p2, v1, :cond_8

    const/4 v1, 0x2

    if-ne p2, v1, :cond_9

    .line 2786
    :cond_8
    const-string v1, "arena_side"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2787
    :cond_9
    const-string p2, "a"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "b"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 2788
    const-string v1, "color"

    const-string v2, "name"

    const-string v3, "emblem"

    if-eqz p2, :cond_a

    .line 2789
    const-string v4, "arena_t1"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2790
    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "arena_e1"

    invoke-virtual {v0, v5, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v4, "arena_c1"

    invoke-virtual {v0, v4, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    if-eqz p1, :cond_b

    .line 2793
    const-string p2, "arena_t2"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p2, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2794
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_b

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v2, "arena_e2"

    invoke-virtual {v0, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "arena_c2"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2797
    :cond_b
    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 2799
    iget-boolean p1, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_e

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_c

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->mpPage:Landroid/view/View;

    goto :goto_1

    .line 2800
    :cond_c
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_d

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    goto :goto_1

    :cond_d
    move-object p1, p2

    :goto_1
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity;->hubBackPage:Landroid/view/View;

    .line 2801
    :cond_e
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 2802
    iget-boolean p1, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    if-eqz p1, :cond_f

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->hubLaunchScreen()V

    .line 2803
    :cond_f
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->play()V

    return-object p2
.end method

.method private startDirSearch()V
    .locals 7

    .line 1471
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->dirSearching:Z

    if-nez v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/cs/LauncherActivity;->dirSearchedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v4, 0x3a98

    cmp-long v0, v0, v4

    const-wide/16 v4, 0x0

    if-gez v0, :cond_0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1472
    :cond_0
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "dir_none_at"

    invoke-interface {v0, v6, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x1499700

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1473
    :goto_0
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->dirSearching:Z

    .line 1474
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda52;

    invoke-direct {v2, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda52;-><init>(Lru/stalker/cs/LauncherActivity;Z)V

    const-string v0, "find-game-dir"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1499
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_1
    return-void
.end method

.method private startDownload()V
    .locals 4

    .line 2408
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 2409
    :cond_0
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->hasStorage()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askStorage()V

    return-void

    .line 2410
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2411
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 2412
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->dlError:Landroid/widget/TextView;

    const-string v1, "\u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2413
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->dlError:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 2416
    :cond_2
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "dl_link"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2417
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v1, v3, :cond_3

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_3

    .line 2419
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-virtual {p0, v1, v3}, Lru/stalker/cs/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2421
    :cond_3
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lru/stalker/cs/DownloadService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ru.stalker.cs.download.START"

    .line 2422
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v3, "link"

    .line 2423
    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 2424
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v3, "dir"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 2426
    sget-object v1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const/4 v3, 0x1

    iput-boolean v3, v1, Lru/stalker/cs/DownloadService$State;->running:Z

    .line 2427
    sget-object v1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const/4 v3, 0x0

    iput-object v3, v1, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    .line 2428
    sget-object v1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iput-boolean v2, v1, Lru/stalker/cs/DownloadService$State;->finished:Z

    .line 2429
    sget-object v1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    iput-object v2, v1, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    .line 2430
    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 2431
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->updateDownload()V

    return-void
.end method

.method private startFailToast()V
    .locals 2

    .line 1804
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 1805
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private startHelp(Ljava/lang/String;)V
    .locals 7

    .line 2741
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    iget v0, p0, Lru/stalker/cs/LauncherActivity;->helpTries:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lru/stalker/cs/LauncherActivity;->helpTries:I

    const/16 v1, 0x3c

    if-ge v0, v1, :cond_0

    .line 2742
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda34;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 2745
    iput v0, p0, Lru/stalker/cs/LauncherActivity;->helpTries:I

    const/4 v1, 0x1

    .line 2747
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2748
    const-string p1, ""

    .line 2749
    const-string v3, "members"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 2750
    invoke-static {p0}, Lru/stalker/cs/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    :goto_0
    if-eqz v3, :cond_2

    .line 2751
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v0, v5, :cond_2

    .line 2752
    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v5, "nick"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2753
    :cond_2
    invoke-direct {p0, v2, p1}, Lru/stalker/cs/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 2754
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 2756
    :catch_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u043e\u0439\u0442\u0438 \u0432 \u043e\u0442\u0440\u044f\u0434"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    return-void
.end method

.method private startMpDownload(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2389
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez v0, :cond_2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2390
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 2392
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lru/stalker/cs/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2394
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cs/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ru.stalker.cs.download.START"

    .line 2395
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2396
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dir"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, ","

    .line 2397
    invoke-static {v1, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "maps"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 2398
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    .line 2399
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const-string v1, "mp"

    iput-object v1, v0, Lru/stalker/cs/DownloadService$State;->mod:Ljava/lang/String;

    .line 2400
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const/4 v1, 0x0

    iput-object v1, v0, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    .line 2401
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lru/stalker/cs/DownloadService$State;->finished:Z

    .line 2402
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    sget-object v1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lru/stalker/cs/DownloadService$State;->total:J

    iput-wide v2, v0, Lru/stalker/cs/DownloadService$State;->done:J

    .line 2403
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const-string v1, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u043a\u0430\u0440\u0442\u2026"

    iput-object v1, v0, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    .line 2404
    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_2
    :goto_0
    return-void
.end method

.method private startTestDownload(Landroid/content/Intent;)V
    .locals 5

    const-string v0, "test download to "

    if-eqz p1, :cond_3

    .line 233
    const-string v1, "dl_test_link"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 234
    :cond_0
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 235
    const-string v3, "dl_test_dir"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 236
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 237
    invoke-virtual {p1, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    if-eqz v4, :cond_3

    .line 238
    const-string p1, "https://"

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/cs/DownloadService$State;->running:Z

    if-eqz p1, :cond_1

    goto :goto_0

    .line 240
    :cond_1
    :try_start_0
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 241
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lru/stalker/cs/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v3

    const-string v4, "Download"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    .line 242
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "CoP_test"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 243
    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lru/stalker/cs/DownloadService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ru.stalker.cs.download.START"

    .line 244
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v3, "link"

    .line 245
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "dir"

    .line 246
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 247
    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 248
    const-string v1, "StalkerDownload"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    :goto_0
    return-void
.end method

.method private stopDownload()V
    .locals 2

    .line 2435
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cs/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ru.stalker.cs.download.STOP"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 2436
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const-string v1, "\u041e\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u044e\u2026"

    iput-object v1, v0, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    return-void
.end method

.method private text(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 1508
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1509
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1510
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1511
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1512
    sget-object p1, Lru/stalker/cs/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private static tombstoneText(Landroid/app/ApplicationExitInfo;)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    .line 1125
    :try_start_0
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getTraceInputStream()Ljava/io/InputStream;

    move-result-object p0

    if-nez p0, :cond_1

    if-eqz p0, :cond_0

    .line 1145
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :cond_0
    return-object v0

    .line 1127
    :cond_1
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x4000

    .line 1128
    new-array v2, v2, [B

    .line 1130
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_2

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    const/high16 v6, 0x200000

    if-ge v5, v6, :cond_2

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1131
    :cond_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 1132
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, -0x1

    move v6, v3

    move v5, v4

    .line 1134
    :goto_1
    array-length v7, v1

    if-gt v5, v7, :cond_9

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/16 v8, 0x6000

    if-ge v7, v8, :cond_9

    .line 1135
    array-length v7, v1

    if-ge v5, v7, :cond_3

    aget-byte v7, v1, v5

    and-int/lit16 v7, v7, 0xff

    goto :goto_2

    :cond_3
    move v7, v4

    :goto_2
    const/16 v8, 0x20

    if-lt v7, v8, :cond_4

    const/16 v8, 0x7f

    if-lt v7, v8, :cond_5

    :cond_4
    const/16 v8, 0x80

    if-lt v7, v8, :cond_6

    :cond_5
    if-gez v6, :cond_8

    move v6, v5

    goto :goto_3

    :cond_6
    if-ltz v6, :cond_8

    sub-int v7, v5, v6

    const/4 v8, 0x6

    if-lt v7, v8, :cond_7

    .line 1140
    new-instance v8, Ljava/lang/String;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v1, v6, v7, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0xa

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_7
    move v6, v3

    :cond_8
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1144
    :cond_9
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_a

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :cond_a
    move-object v1, v0

    :goto_4
    if-eqz p0, :cond_b

    .line 1145
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_b
    return-object v1

    :catchall_0
    move-exception v1

    if-eqz p0, :cond_c

    .line 1125
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_5
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-object v0
.end method

.method private uiRender()Ljava/lang/String;
    .locals 3

    .line 955
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ui_render_ver"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->versionCode()I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ui_render"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    return-object v2
.end method

.method private updateDownload()V
    .locals 12

    .line 2453
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    .line 2454
    iget-boolean v1, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    .line 2455
    iget-boolean v2, p0, Lru/stalker/cs/LauncherActivity;->dlWasRunning:Z

    if-eqz v2, :cond_0

    if-nez v1, :cond_0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    .line 2456
    :cond_0
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->dlWasRunning:Z

    .line 2457
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->updateMainButton()V

    .line 2458
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlButton:Landroid/widget/TextView;

    if-nez v2, :cond_1

    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 2459
    const-string v3, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    goto :goto_0

    :cond_2
    const-string v3, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2460
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    xor-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 2461
    iget-boolean v2, v0, Lru/stalker/cs/DownloadService$State;->finished:Z

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    .line 2462
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2463
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const/16 v6, 0x3e8

    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2464
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_3

    .line 2465
    :cond_3
    iget-wide v6, v0, Lru/stalker/cs/DownloadService$State;->total:J

    cmp-long v2, v6, v3

    if-lez v2, :cond_5

    .line 2466
    iget-wide v6, v0, Lru/stalker/cs/DownloadService$State;->done:J

    iget-wide v8, v0, Lru/stalker/cs/DownloadService$State;->total:J

    .line 2467
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2468
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    cmp-long v10, v8, v3

    if-lez v10, :cond_4

    const-wide/16 v10, 0x3e8

    mul-long/2addr v6, v10

    div-long/2addr v6, v8

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    goto :goto_1

    :cond_4
    move v6, v5

    :goto_1
    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2469
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_3

    .line 2471
    :cond_5
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2472
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_6

    move v6, v5

    goto :goto_2

    :cond_6
    const/4 v6, 0x4

    :goto_2
    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2474
    :goto_3
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    iget-object v6, v0, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2475
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    const-string v6, ""

    if-eqz v1, :cond_7

    iget-wide v7, v0, Lru/stalker/cs/DownloadService$State;->total:J

    cmp-long v1, v7, v3

    if-lez v1, :cond_7

    invoke-static {v0}, Lru/stalker/cs/DownloadService;->describe(Lru/stalker/cs/DownloadService$State;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_7
    move-object v1, v6

    :goto_4
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2476
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->dlError:Landroid/widget/TextView;

    iget-object v2, v0, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    if-nez v2, :cond_8

    goto :goto_5

    :cond_8
    iget-object v6, v0, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    :goto_5
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2477
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->dlError:Landroid/widget/TextView;

    iget-object v0, v0, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    if-nez v0, :cond_9

    const/16 v5, 0x8

    :cond_9
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2478
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    .line 2481
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0434\u0445\u043e\u0434\u044f\u0442: \u043f\u0430\u043f\u043a\u0430 \u0438\u043b\u0438 zip-\u0430\u0440\u0445\u0438\u0432 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435; zip-\u0430\u0440\u0445\u0438\u0432 \u043d\u0430 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0435 \u0441 \u0434\u043e\u0441\u0442\u0443\u043f\u043e\u043c \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435; \u043f\u0440\u044f\u043c\u0430\u044f \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 zip \u0438\u043b\u0438 \u043d\u0430 \u043f\u0430\u043f\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u0451\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435. \u041d\u0443\u0436\u043d\u044b \u043f\u0430\u043f\u043a\u0438 resources, levels, localization \u0438 patches \u0438\u0437 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u00ab\u0427\u0438\u0441\u0442\u043e\u0433\u043e \u043d\u0435\u0431\u0430\u00bb 1.5.10 \u2014 \u043e\u043a\u043e\u043b\u043e 4 \u0413\u0411 (\u043f\u0430\u043f\u043a\u0438 bin \u0438 mp \u043d\u0435 \u043d\u0443\u0436\u043d\u044b, \u0438\u0445 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u043f\u0443\u0441\u0442\u0438\u0442). \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0434\u0451\u0442 \u0432 \u0444\u043e\u043d\u0435 \u0438 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u0440\u044b\u0432\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f. \u0424\u0430\u0439\u043b\u044b \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u044e\u0442\u0441\u044f \u0432 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2478
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateFound()V
    .locals 6

    .line 2339
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->dlFound:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 2341
    :cond_0
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2343
    iget v2, p0, Lru/stalker/cs/LauncherActivity;->fileCheckNumber:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lru/stalker/cs/LauncherActivity;->fileCheckNumber:I

    if-eqz v1, :cond_1

    .line 2344
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u0438 \u0438\u0449\u0443 \u043f\u043e\u043b\u043d\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b\u2026"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    const-string v3, "\u0418\u0449\u0443 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u2026"

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2345
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda47;

    invoke-direct {v4, p0, v1, v2, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda47;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/io/File;ILandroid/widget/TextView;)V

    const-string v0, "find-game"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2376
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private updateMainButton()V
    .locals 8

    .line 2441
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    .line 2442
    iget-wide v1, v0, Lru/stalker/cs/DownloadService$State;->done:J

    iget-wide v3, v0, Lru/stalker/cs/DownloadService$State;->total:J

    .line 2443
    iget-boolean v5, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-eqz v5, :cond_3

    .line 2444
    const-string v5, "mp"

    iget-object v0, v0, Lru/stalker/cs/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 2445
    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    const-wide/16 v6, 0x0

    cmp-long v6, v3, v6

    if-lez v6, :cond_1

    if-eqz v0, :cond_0

    const-string v0, "\u041a\u0430\u0440\u0442\u044b "

    goto :goto_0

    :cond_0
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 "

    :goto_0
    const-wide/16 v6, 0x64

    mul-long/2addr v1, v6

    div-long/2addr v1, v3

    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    if-eqz v0, :cond_2

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043a\u0430\u0440\u0442\u2026"

    goto :goto_1

    :cond_2
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    :goto_1
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2447
    :cond_3
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->playButton:Landroid/widget/TextView;

    iget-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->playMode:Z

    if-eqz v1, :cond_4

    const-string v1, "main.play"

    const-string v2, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-static {p0, v1, v2}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    const-string v1, "\u041a\u0430\u043a \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updatePda()V
    .locals 3

    .line 1998
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1999
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 2000
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->lastClock:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2001
    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->lastClock:Ljava/lang/String;

    .line 2002
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    iget-object v1, v1, Lru/stalker/cs/CsHome$Hud;->clock:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private versionCode()I
    .locals 4

    const/4 v0, 0x0

    .line 1282
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 1283
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_0

    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    long-to-int v0, v0

    return v0

    :cond_0
    iget v0, v1, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 88
    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 89
    invoke-static {p1}, Lru/stalker/cs/Stage;->config(Landroid/content/Context;)Landroid/content/res/Configuration;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 90
    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method public finish()V
    .locals 2

    .line 178
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isTaskRoot()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_0

    .line 179
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "ru.stalker.hub.HubActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    :catch_0
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method synthetic lambda$answerHelp$74$ru-stalker-cs-LauncherActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 0
    if-nez p1, :cond_1

    if-nez p2, :cond_0

    .line 2728
    const-string p2, "\u041e\u0442\u0440\u044f\u0434 \u0443\u0436\u0435 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    :cond_0
    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2731
    :cond_1
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$answerHelp$75$ru-stalker-cs-LauncherActivity(I)V
    .locals 7

    .line 2713
    const-string v0, "help"

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x3c

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    .line 2716
    :try_start_0
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v2, :cond_0

    const-wide/16 v4, 0x1f4

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2717
    :cond_0
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v1, :cond_1

    move-object v1, v3

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v4}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    const-string v5, "appdata"

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "shop"

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_1
    invoke-static {p0, v1}, Lru/stalker/cs/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 2718
    const-string v1, "action"

    const-string v2, "answer"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, v2, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/cs/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 2719
    invoke-virtual {p1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "room"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_3

    .line 2720
    :cond_2
    invoke-static {p1}, Lru/stalker/cs/HelpCall;->errorText(Lru/stalker/cs/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 2722
    :catch_0
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    :goto_2
    move-object v6, v3

    move-object v3, p1

    move-object p1, v6

    .line 2726
    :goto_3
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1, v3}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cs/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$askDir$66$ru-stalker-cs-LauncherActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2523
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cs/GameFiles;->normalizeDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 2524
    invoke-static {p1}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p2

    if-lez p2, :cond_0

    .line 2525
    iget-object p2, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "game_dir"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 2527
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0412 "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 \u00ab\u0427\u0438\u0441\u0442\u043e\u0433\u043e \u043d\u0435\u0431\u0430\u00bb (resources/configs.db)"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2529
    :goto_0
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$askReportsConsent$19$ru-stalker-cs-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 978
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "reports"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 979
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->settingsUi:Lru/stalker/cs/SettingsPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/cs/SettingsPage;->reload()V

    .line 980
    :cond_0
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method synthetic lambda$askReportsConsent$20$ru-stalker-cs-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 983
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "reports"

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 984
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->settingsUi:Lru/stalker/cs/SettingsPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/cs/SettingsPage;->reload()V

    .line 985
    :cond_0
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$57$ru-stalker-cs-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2227
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->backToMain()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$58$ru-stalker-cs-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2248
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askDir()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$59$ru-stalker-cs-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2252
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->updateFound()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$60$ru-stalker-cs-LauncherActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2274
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->startDownload()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildDownloadPage$61$ru-stalker-cs-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2291
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->pasteLink()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$62$ru-stalker-cs-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2302
    sget-object p1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/cs/DownloadService$State;->running:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->stopDownload()V

    return-void

    :cond_0
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->startDownload()V

    return-void
.end method

.method synthetic lambda$checkShopPacks$50$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/ShopPacks$Pack;)V
    .locals 3

    .line 2112
    iget-object v0, p1, Lru/stalker/cs/ShopPacks$Pack;->title:Ljava/lang/String;

    invoke-virtual {p1}, Lru/stalker/cs/ShopPacks$Pack;->gz()J

    move-result-wide v1

    invoke-static {v1, v2}, Lru/stalker/cs/ShopPacks;->mb(J)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u043a\u0430\u0447\u0438\u0432\u0430\u044e \u043c\u043e\u0434\u0435\u043b\u044c \u0434\u043b\u044f \u043f\u043e\u043a\u0443\u043f\u043a\u0438: \u00ab"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$checkShopPacks$51$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/ShopPacks$Pack;)V
    .locals 2

    .line 2118
    iget-object p1, p1, Lru/stalker/cs/ShopPacks$Pack;->title:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041c\u043e\u0434\u0435\u043b\u044c \u0441\u043a\u0430\u0447\u0430\u043d\u0430: \u00ab"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u00bb. \u041f\u043e\u043a\u0443\u043f\u043a\u0430 \u043f\u0440\u0438\u0434\u0451\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a \u0432 \u0438\u0433\u0440\u0435"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$checkShopPacks$52$ru-stalker-cs-LauncherActivity(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V
    .locals 3

    .line 0
    const-string v0, "wallet?w="

    .line 2103
    :try_start_0
    invoke-static {p1}, Lru/stalker/cs/ShopPacks;->known(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 2104
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_1

    .line 2105
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/cs/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object p1

    .line 2106
    invoke-virtual {p1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "cs"

    iget-object v0, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "game"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_1

    .line 2107
    :cond_1
    iget-object p1, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "orders"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p3, v1, p1}, Lru/stalker/cs/ShopPacks;->needed(Ljava/io/File;Ljava/util/List;Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p1

    .line 2108
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    iget-boolean p2, p0, Lru/stalker/cs/LauncherActivity;->shopPacksRunning:Z

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    const/4 p2, 0x1

    .line 2109
    iput-boolean p2, p0, Lru/stalker/cs/LauncherActivity;->shopPacksRunning:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 p2, 0x0

    .line 2111
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :catch_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cs/ShopPacks$Pack;

    .line 2112
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/ShopPacks$Pack;)V

    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2114
    :try_start_2
    new-instance v1, Lru/stalker/cs/LauncherActivity$11;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$11;-><init>(Lru/stalker/cs/LauncherActivity;)V

    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, p3, v0, v1, v2}, Lru/stalker/cs/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/cs/ShopPacks$Pack;Lru/stalker/cs/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 2118
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/ShopPacks$Pack;)V

    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 2122
    :cond_3
    :try_start_3
    iput-boolean p2, p0, Lru/stalker/cs/LauncherActivity;->shopPacksRunning:Z

    goto :goto_1

    :catchall_0
    move-exception p1

    iput-boolean p2, p0, Lru/stalker/cs/LauncherActivity;->shopPacksRunning:Z

    .line 2123
    throw p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    :cond_4
    :goto_1
    return-void
.end method

.method synthetic lambda$chooseModZip$80$ru-stalker-cs-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2865
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "application/zip"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/16 p2, 0x1269

    .line 2866
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lru/stalker/cs/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 2868
    :catch_0
    const-string p1, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u043d\u0435\u0442 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0434\u043b\u044f \u0432\u044b\u0431\u043e\u0440\u0430 \u0444\u0430\u0439\u043b\u0430"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$clonerNotice$18$ru-stalker-cs-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 919
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "cloner_ok"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 920
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$coopSocialTest$71$ru-stalker-cs-LauncherActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 2659
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    .line 2660
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$coopSocialTest$72$ru-stalker-cs-LauncherActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    .line 2689
    const-string p1, "\u043d\u0435\u0442 \u043e\u0442\u0440\u044f\u0434\u0430"

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p2}, Lru/stalker/cs/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 2690
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "test: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "StalkerCoop"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method synthetic lambda$coopSocialTest$73$ru-stalker-cs-LauncherActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 18

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x3c

    .line 2649
    const-string v5, "StalkerCoop"

    if-ge v3, v4, :cond_0

    :try_start_0
    iget-object v4, v1, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v4, :cond_0

    const-wide/16 v6, 0x1f4

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2650
    :cond_0
    iget-object v3, v1, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v3, :cond_1

    .line 2651
    const-string v0, "test: \u043d\u0435\u0442 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2654
    :cond_1
    invoke-direct {v1}, Lru/stalker/cs/LauncherActivity;->socialHostDir()Ljava/io/File;

    move-result-object v3

    invoke-static {v1, v3}, Lru/stalker/cs/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 2655
    const-string v3, "me"

    const-string v6, "nick"

    const-string v8, "bio"

    const-string v9, ""

    const-string v10, "faction"

    const-string v11, "loner"

    const-string v12, "portrait"

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v14, "w"

    invoke-static {v1}, Lru/stalker/cs/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v7, p1

    filled-new-array/range {v6 .. v15}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v3, v6}, Lru/stalker/cs/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;

    .line 2656
    const-string v3, "solo"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2658
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda23;

    invoke-direct {v0, v1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda23;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v1, v0}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 2665
    :cond_2
    const-string v3, "host"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "id"

    const-string v7, "coop"

    const-string v8, "room"

    const/4 v9, 0x0

    if-eqz v3, :cond_3

    .line 2666
    :try_start_1
    const-string v10, "action"

    const-string v11, "create"

    const-string v12, "open"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    const-string v14, "mode"

    const-string v15, ""

    const-string v16, "proto"

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    filled-new-array/range {v10 .. v17}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v7, v2}, Lru/stalker/cs/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v2

    .line 2667
    invoke-virtual {v2}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v3

    if-eqz v3, :cond_c

    iget-object v2, v2, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_6

    :cond_3
    move v3, v2

    move-object v10, v9

    :goto_1
    const/16 v11, 0x5a

    const-wide/16 v12, 0x7d0

    .line 2669
    const-string v14, "&g=cs"

    const-string v15, "coop?me="

    if-ge v3, v11, :cond_7

    if-nez v10, :cond_7

    .line 2670
    :try_start_2
    invoke-static {v1}, Lru/stalker/cs/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v4

    .line 2671
    invoke-virtual {v4}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v11

    if-eqz v11, :cond_4

    iget-object v4, v4, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v11, "open"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v4, v9

    :goto_2
    if-eqz v4, :cond_6

    .line 2672
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-lez v11, :cond_6

    .line 2673
    const-string v10, "action"

    const-string v11, "join"

    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v10, v11, v8, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v7, v4}, Lru/stalker/cs/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v4

    .line 2674
    invoke-virtual {v4}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v10

    if-eqz v10, :cond_5

    iget-object v4, v4, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    move-object v10, v4

    goto :goto_3

    :cond_5
    move-object v10, v9

    goto :goto_3

    .line 2675
    :cond_6
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :goto_3
    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x1

    goto :goto_1

    :cond_7
    move v3, v2

    :goto_4
    const/16 v4, 0x96

    .line 2678
    const-string v7, "ready"

    if-ge v3, v4, :cond_a

    if-eqz v10, :cond_a

    :try_start_3
    const-string v4, "waitReady"

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 2679
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V

    .line 2680
    invoke-static {v1}, Lru/stalker/cs/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v4

    .line 2681
    invoke-virtual {v4}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v7

    if-eqz v7, :cond_8

    iget-object v4, v4, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v7, "mine"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_5

    :cond_8
    move-object v4, v9

    :goto_5
    if-eqz v4, :cond_9

    move-object v10, v4

    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_a
    if-eqz v10, :cond_b

    .line 2684
    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    const/4 v2, 0x1

    :cond_b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "test guest: ready "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v9, v10

    :cond_c
    :goto_6
    if-nez v9, :cond_d

    .line 2687
    const-string v2, "no room"

    goto :goto_7

    :cond_d
    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "test "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2688
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda24;

    move-object/from16 v7, p1

    invoke-direct {v0, v1, v9, v7}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda24;-><init>(Lru/stalker/cs/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 2693
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "test: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method synthetic lambda$googleMenu$35$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 1821
    const-string v0, "restore"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lru/stalker/cs/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$36$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 1826
    const-string v0, "restore"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/cs/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$37$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 1829
    const-string v0, "link"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/cs/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$38$ru-stalker-cs-LauncherActivity(ZZ)V
    .locals 0

    .line 1837
    invoke-direct {p0, p1, p2}, Lru/stalker/cs/LauncherActivity;->profileStartFresh(ZZ)V

    return-void
.end method

.method synthetic lambda$googleRun$40$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 1869
    const-string v0, "restore"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/cs/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleRun$41$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 1873
    const-string v0, "link"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/cs/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleRun$42$ru-stalker-cs-LauncherActivity(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 1857
    iget-object v2, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    if-eqz v2, :cond_0

    iget-object v2, v2, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lru/stalker/cs/CsHome$GoogleChip;->setBusy(Z)V

    :cond_0
    if-eqz p6, :cond_2

    .line 1858
    invoke-virtual {p6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, p6

    goto :goto_1

    :cond_2
    :goto_0
    const-string v2, "\u0413\u0443\u0433\u043b"

    .line 1859
    :goto_1
    const-string v3, "restored"

    invoke-virtual {v3, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 "

    const/4 v5, 0x1

    if-eqz v3, :cond_4

    if-eqz p7, :cond_4

    .line 1860
    invoke-virtual {p7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1861
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0438 \u0442\u0430\u043a \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u044d\u0442\u043e\u043c\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u044e"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_3

    .line 1863
    :cond_3
    invoke-direct {p0, p7}, Lru/stalker/cs/LauncherActivity;->googleSwitch(Ljava/lang/String;)V

    .line 1864
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0442 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_3

    .line 1866
    :cond_4
    const-string v1, "taken"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, ""

    if-eqz v1, :cond_6

    if-eqz p2, :cond_5

    .line 1868
    const-string v3, "\n\n\u041d\u044b\u043d\u0435\u0448\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u043d\u0435 \u043f\u0440\u043e\u043f\u0430\u0434\u0451\u0442: \u0432\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u043a \u043d\u0435\u043c\u0443 \u2014 \u043a\u043d\u043e\u043f\u043a\u0430 \u00ab\u0413\u0443\u0433\u043b\u00bb \u2192 \u00ab\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u00bb."

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u044e. \u041f\u0435\u0440\u0435\u0439\u0442\u0438 \u0432 \u0442\u043e\u0442 \u043f\u0440\u043e\u0444\u0438\u043b\u044c?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda69;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda69;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const/4 v2, 0x0

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1867
    const-string v4, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0443\u0436\u0435 \u0437\u0430\u043d\u044f\u0442"

    const-string v5, "\u041f\u0435\u0440\u0435\u0439\u0442\u0438"

    const/4 v6, 0x0

    move-object p1, p0

    move-object p3, v0

    move-object p5, v1

    move-object p7, v2

    move-object p8, v3

    move-object p2, v4

    move-object p4, v5

    move-object p6, v6

    invoke-static/range {p1 .. p8}, Lru/stalker/cs/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    goto :goto_3

    .line 1870
    :cond_6
    const-string v1, "none"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    if-eqz p3, :cond_8

    .line 1872
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_2

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " \u0432\u043c\u0435\u0441\u0442\u043e "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041a \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0443 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d. \u041f\u0440\u0438\u0432\u044f\u0437\u0430\u0442\u044c \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a \u0442\u0435\u043a\u0443\u0449\u0435\u043c\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u044e"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "? \u0413\u0443\u0433\u043b \u043f\u043e\u043f\u0440\u043e\u0441\u0438\u0442 \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda70;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda70;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const/4 v2, 0x0

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1871
    const-string v4, "\u041f\u0440\u043e\u0444\u0438\u043b\u044f \u043d\u0435\u0442"

    const-string v5, "\u041f\u0440\u0438\u0432\u044f\u0437\u0430\u0442\u044c"

    const/4 v6, 0x0

    move-object p1, p0

    move-object p3, v0

    move-object p5, v1

    move-object p7, v2

    move-object p8, v3

    move-object p2, v4

    move-object p4, v5

    move-object p6, v6

    invoke-static/range {p1 .. p8}, Lru/stalker/cs/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    move-object v1, p8

    .line 1875
    invoke-static {p5, p8}, Lru/stalker/cs/GoogleAuth;->message(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 1876
    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1878
    :cond_9
    :goto_3
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refreshGoogle()V

    return-void
.end method

.method synthetic lambda$googleUnlink$44$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 1924
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1925
    :cond_0
    invoke-virtual {p1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p1}, Lru/stalker/cs/SocialApi;->error(Lru/stalker/cs/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1926
    :cond_1
    const-string p1, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u043e\u0442\u0432\u044f\u0437\u0430\u043d"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1927
    :goto_0
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refreshGoogle()V

    return-void
.end method

.method synthetic lambda$googleUnlink$45$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 1921
    :try_start_0
    const-string v0, "google/unlink"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v1}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 1923
    :goto_0
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda62;

    invoke-direct {v1, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda62;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/ShopApi$Reply;)V

    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$googleUnlink$46$ru-stalker-cs-LauncherActivity()V
    .locals 3

    .line 1919
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const-string v2, "google-unlink"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1929
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$installModZip$81$ru-stalker-cs-LauncherActivity(ZLjava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 2896
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->importingMod:Z

    .line 2897
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 2898
    const-string p1, "\u041c\u043e\u0434 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    goto :goto_0

    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043c\u043e\u0434"

    :goto_0
    invoke-direct {p0, p1, p2}, Lru/stalker/cs/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$installModZip$82$ru-stalker-cs-LauncherActivity(Landroid/net/Uri;Ljava/io/File;)V
    .locals 4

    .line 0
    const-string v0, "\u0424\u0430\u0439\u043b\u043e\u0432 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u043e: "

    .line 2884
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    .line 2886
    :try_start_1
    new-instance v1, Ljava/io/File;

    const-string v2, "openxray"

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lru/stalker/cs/LooseZipImport;->install(Ljava/io/InputStream;Ljava/io/File;Landroid/content/res/AssetManager;)I

    move-result v1

    .line 2887
    new-instance v2, Ljava/io/File;

    const-string v3, "openxray/gamedata"

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ". \u041f\u0430\u043f\u043a\u0430: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 2889
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    const/4 p1, 0x1

    goto :goto_4

    :catchall_0
    move-exception p2

    goto :goto_0

    .line 2885
    :cond_1
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c ZIP"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz p1, :cond_2

    .line 2884
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 2890
    :goto_2
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_3

    const-string p1, ""

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_3
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0444\u043e\u0440\u043c\u0430\u0442 ZIP, \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p1, 0x0

    .line 2895
    :goto_4
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cs/LauncherActivity;ZLjava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onBroadcasts$4$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/Broadcasts$Item;Landroid/view/View;)V
    .locals 1

    .line 335
    iget-object p2, p1, Lru/stalker/cs/Broadcasts$Item;->buttons:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p1, Lru/stalker/cs/Broadcasts$Item;->buttons:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/cs/Broadcasts$Button;

    iget-object p2, p2, Lru/stalker/cs/Broadcasts$Button;->url:Ljava/lang/String;

    invoke-static {p0, p2}, Lru/stalker/cs/Broadcasts;->resolveUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    if-eqz p2, :cond_1

    const/4 v0, 0x1

    .line 337
    invoke-static {p0, p1, v0}, Lru/stalker/cs/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/cs/Broadcasts$Item;Z)V

    .line 338
    invoke-direct {p0, p2}, Lru/stalker/cs/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void

    .line 339
    :cond_1
    iget-object p2, p1, Lru/stalker/cs/Broadcasts$Item;->body:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    .line 340
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showBroadcastDialog(Lru/stalker/cs/Broadcasts$Item;)V

    :cond_2
    return-void
.end method

.method synthetic lambda$onBroadcasts$5$ru-stalker-cs-LauncherActivity(Ljava/util/List;)V
    .locals 1

    .line 362
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 363
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cs/Broadcasts$Item;

    .line 364
    invoke-static {p0, p1}, Lru/stalker/cs/Broadcasts;->markNotified(Landroid/content/Context;Lru/stalker/cs/Broadcasts$Item;)V

    .line 365
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showBroadcastDialog(Lru/stalker/cs/Broadcasts$Item;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onBroadcasts$6$ru-stalker-cs-LauncherActivity(Landroid/content/Context;Ljava/util/List;Z)V
    .locals 0

    .line 359
    invoke-static {p1, p2}, Lru/stalker/cs/Broadcasts;->notifyItems(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 360
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    .line 361
    :cond_0
    new-instance p2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda31;

    invoke-direct {p2, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda31;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/util/List;)V

    invoke-virtual {p0, p2}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$0$ru-stalker-cs-LauncherActivity(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 0

    .line 216
    invoke-static/range {p0 .. p7}, Lru/stalker/cs/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$1$ru-stalker-cs-LauncherActivity()V
    .locals 1

    .line 222
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cs/CrashReporter;->gpu(Landroid/content/SharedPreferences;)Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$onNewIntent$2$ru-stalker-cs-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 271
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onNewIntent$3$ru-stalker-cs-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 277
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showCoopEnded(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$11$ru-stalker-cs-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 474
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$12$ru-stalker-cs-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 479
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showCoopEnded(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$13$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 485
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v1, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    invoke-virtual {v0}, Lru/stalker/cs/ShopPage;->showDogonTopup()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResume$14$ru-stalker-cs-LauncherActivity()V
    .locals 1

    .line 491
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResume$15$ru-stalker-cs-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 505
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$16$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/UpdateChecker$Info;)V
    .locals 0

    .line 534
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->onUpdateInfo(Lru/stalker/cs/UpdateChecker$Info;)V

    return-void
.end method

.method synthetic lambda$play$83$ru-stalker-cs-LauncherActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2933
    iget-object p2, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const/4 p3, 0x1

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2934
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$play$84$ru-stalker-cs-LauncherActivity([ZLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 2925
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    .line 2926
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    .line 2927
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    aget-boolean v2, p1, v0

    if-eqz v2, :cond_0

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u043d\u0430 \u043f\u0430\u043f\u043a\u0430 \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    goto :goto_0

    :cond_0
    const-string v2, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b \u043b\u0438\u0448\u043d\u0438\u0435 \u0430\u0440\u0445\u0438\u0432\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2928
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v2, -0x6596

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2929
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->startFailToast()V

    .line 2930
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    aget-boolean v2, p1, v0

    if-eqz v2, :cond_1

    const-string v2, "\u041f\u0430\u043f\u043a\u0430 \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u044b"

    goto :goto_1

    :cond_1
    const-string v2, "\u041b\u0438\u0448\u043d\u0438\u0435 \u0444\u0430\u0439\u043b\u044b \u0432 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b"

    :goto_1
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2931
    invoke-virtual {v1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v1, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 2932
    aget-boolean p1, p1, v0

    if-nez p1, :cond_2

    new-instance p1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda58;

    invoke-direct {p1, p0, p3}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda58;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    const-string p3, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-virtual {p2, p3, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2936
    :cond_2
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$play$85$ru-stalker-cs-LauncherActivity(Ljava/lang/String;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 2943
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    .line 2944
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    .line 2945
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2946
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v1, -0x6596

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2948
    const-string v0, "\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u044b"

    invoke-direct {p0, v0, p1}, Lru/stalker/cs/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$play$86$ru-stalker-cs-LauncherActivity(Ljava/io/IOException;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 2957
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    .line 2958
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    .line 2959
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043c\u043e\u0434\u0430 \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430"

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lru/stalker/cs/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$play$87$ru-stalker-cs-LauncherActivity(Ljava/lang/String;)V
    .locals 1

    .line 2966
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$play$88$ru-stalker-cs-LauncherActivity(Ljava/lang/String;)V
    .locals 1

    .line 2966
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda27;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$play$89$ru-stalker-cs-LauncherActivity(Ljava/lang/Exception;)V
    .locals 3

    .line 2969
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0438: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2970
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v0, -0x6596

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2971
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->startFailToast()V

    const/4 p1, 0x0

    .line 2972
    iput-boolean p1, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    .line 2973
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$play$90$ru-stalker-cs-LauncherActivity(ZLjava/io/File;[I)V
    .locals 21

    .line 0
    move-object/from16 v0, p0

    .line 2979
    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v2, "\u0417\u0430\u043f\u0443\u0441\u043a \u0434\u0432\u0438\u0436\u043a\u0430\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2980
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-cs -nosplash -force_flushlog"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2981
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "no_gl_thread"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, " -no_gl_thread"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2982
    :cond_0
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "nointro"

    const/4 v5, 0x1

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, " -nointro"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2983
    :cond_1
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "gl_strict"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, " -gl_strict"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2985
    :cond_2
    const-string v2, " -sid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2986
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "third_person"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, " -third_person"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    if-eqz p1, :cond_4

    .line 2987
    const-string v2, " -modded"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2988
    :cond_4
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v2, :cond_5

    const-string v3, "coop_role"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 2989
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const-string v6, "coop_nick"

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v6, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const-string v7, "coop_mode"

    .line 2990
    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 2989
    invoke-static {v0, v2, v3, v6}, Lru/stalker/cs/CoopApi;->engineArgs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2991
    :cond_5
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v2, :cond_6

    const-string v3, "arena_variant"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 2992
    const-string v2, " -arena_mode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2993
    :cond_6
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v2, :cond_7

    const-string v3, "arena_side"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 2994
    const-string v2, " -arena_team:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2995
    :cond_7
    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->testArgs:Ljava/lang/String;

    if-eqz v2, :cond_8

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lru/stalker/cs/LauncherActivity;->testArgs:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2996
    :cond_8
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lru/stalker/cs/GameActivity;

    invoke-direct {v2, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2997
    new-instance v3, Ljava/io/File;

    invoke-static/range {p2 .. p2}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    const-string v7, "fsgame.ltx"

    invoke-direct {v3, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v6, "fsltx"

    invoke-virtual {v2, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2998
    const-string v3, "ovlm"

    move-object/from16 v6, p2

    invoke-static {v0, v6}, Lru/stalker/cs/GameFiles;->overlayManifestPath(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v3, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2999
    const-string v3, "args"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3000
    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v1, :cond_b

    .line 3001
    const-string v19, "arena_e2"

    const-string v20, "arena_c2"

    const-string v7, "coop_role"

    const-string v8, "coop_room"

    const-string v9, "coop_key"

    const-string v10, "coop_relay"

    const-string v11, "coop_nick"

    const-string v12, "coop_mode"

    const-string v13, "arena_variant"

    const-string v14, "arena_side"

    const-string v15, "arena_t1"

    const-string v16, "arena_t2"

    const-string v17, "arena_e1"

    const-string v18, "arena_c1"

    filled-new-array/range {v7 .. v20}, [Ljava/lang/String;

    move-result-object v1

    move v3, v4

    :goto_0
    const/16 v7, 0xe

    if-ge v3, v7, :cond_a

    aget-object v7, v1, v3

    .line 3002
    iget-object v8, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v8, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_9

    iget-object v8, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v8, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_a
    const/4 v1, 0x0

    .line 3003
    iput-object v1, v0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 3005
    :cond_b
    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "look_sens"

    const/16 v7, 0x64

    invoke-interface {v1, v3, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v1, v8

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 3006
    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cs/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_c

    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cs/CrashReporter;->installId(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "install_id"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3007
    :cond_c
    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "btn_scale"

    invoke-interface {v1, v3, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 3008
    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/16 v3, 0x37

    const-string v7, "btn_alpha"

    invoke-interface {v1, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    invoke-virtual {v2, v7, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    const/4 v1, 0x2

    .line 3009
    aget v3, p3, v1

    if-eqz v3, :cond_d

    aget v3, p3, v4

    goto :goto_1

    :cond_d
    move v3, v4

    :goto_1
    const-string v7, "width"

    invoke-virtual {v2, v7, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3010
    aget v1, p3, v1

    if-eqz v1, :cond_e

    aget v1, p3, v5

    goto :goto_2

    :cond_e
    move v1, v4

    :goto_2
    const-string v3, "height"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3011
    invoke-static {v6}, Lru/stalker/cs/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v3, "crash_file"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3012
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-static {v6}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    const-string v7, "appdata"

    invoke-direct {v3, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v6, "shop"

    invoke-direct {v1, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v3, "shop_dir"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3013
    invoke-direct {v0}, Lru/stalker/cs/LauncherActivity;->audioDrivers()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 3014
    const-string v3, "audio_drivers"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3015
    :cond_f
    invoke-direct {v0}, Lru/stalker/cs/LauncherActivity;->uiRender()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 3016
    const-string v3, "ui_render"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3017
    :cond_10
    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "gpu_renderer"

    const-string v6, ""

    invoke-interface {v1, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "gpu"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3019
    const-string v1, "help_off"

    invoke-virtual {v2, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3020
    const-string v1, "help_mode"

    invoke-virtual {v2, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3021
    invoke-virtual {v0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_3

    .line 3023
    :cond_11
    iget-object v1, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "launched_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-interface {v1, v3, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "launched_ver"

    .line 3024
    invoke-static {v0}, Lru/stalker/cs/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3027
    const-string v1, "\u00ab\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e\u00bb \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f 1\u20132 \u043c\u0438\u043d\u0443\u0442\u044b, \u043f\u0435\u0440\u0432\u044b\u0439 \u0440\u0430\u0437 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u2014 \u0434\u043e\u043b\u044c\u0448\u0435. \u042d\u043a\u0440\u0430\u043d \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0442\u0451\u043c\u043d\u044b\u043c \u0438\u043b\u0438 \u0441\u0442\u043e\u044f\u0442\u044c \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 \u2014 \u044d\u0442\u043e \u043d\u043e\u0440\u043c\u0430\u043b\u044c\u043d\u043e, \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438 \u043d\u0435 \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443."

    invoke-static {v0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 3028
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 3029
    iput-boolean v5, v0, Lru/stalker/cs/LauncherActivity;->handedOff:Z

    .line 3030
    invoke-virtual {v0, v2}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 3021
    :cond_12
    :goto_3
    iput-boolean v4, v0, Lru/stalker/cs/LauncherActivity;->starting:Z

    return-void
.end method

.method synthetic lambda$play$91$ru-stalker-cs-LauncherActivity(Ljava/io/File;[I)V
    .locals 7

    .line 0
    const/4 v0, 0x1

    .line 2920
    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 2921
    invoke-static {p1, v1}, Lru/stalker/cs/GameFiles;->checkMixed(Ljava/io/File;[Z)Ljava/lang/String;

    move-result-object v3

    .line 2922
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "mixed_ok_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_1

    .line 2923
    aget-boolean v5, v1, v2

    if-nez v5, :cond_0

    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_1

    .line 2924
    :cond_0
    new-instance p1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda63;

    invoke-direct {p1, p0, v1, v3, v4}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda63;-><init>(Lru/stalker/cs/LauncherActivity;[ZLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 2940
    :cond_1
    invoke-static {p1}, Lru/stalker/cs/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 2942
    new-instance p1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda64;

    invoke-direct {p1, p0, v1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda64;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 2954
    :cond_2
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v3, "openxray"

    invoke-direct {v1, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-static {v1, v3}, Lru/stalker/cs/LooseZipImport;->finishPending(Ljava/io/File;Landroid/content/res/AssetManager;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2964
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->shopPacksBeforeStart(Ljava/io/File;)V

    .line 2966
    :try_start_1
    aget v1, p2, v2

    aget v0, p2, v0

    new-instance v2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda66;

    invoke-direct {v2, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda66;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-static {p0, p1, v1, v0, v2}, Lru/stalker/cs/GameFiles;->prepare(Landroid/content/Context;Ljava/io/File;IILru/stalker/cs/GameFiles$Progress;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 2977
    invoke-static {p0, p1}, Lru/stalker/cs/CrashReporter;->hasMods(Landroid/content/Context;Ljava/io/File;)Z

    move-result v0

    .line 2978
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;

    invoke-direct {v1, p0, v0, p1, p2}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;-><init>(Lru/stalker/cs/LauncherActivity;ZLjava/io/File;[I)V

    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception p1

    .line 2968
    new-instance p2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda67;

    invoke-direct {p2, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda67;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_1
    move-exception p1

    .line 2956
    new-instance p2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda65;

    invoke-direct {p2, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda65;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/io/IOException;)V

    invoke-virtual {p0, p2}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$profileStartFresh$43$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 1901
    invoke-static {p0}, Lru/stalker/cs/SocialApi;->startFresh(Landroid/content/Context;)V

    .line 1902
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->googleOwnProfile()V

    .line 1903
    const-string v0, "\u041d\u043e\u0432\u044b\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c: \u0437\u0430\u0434\u0430\u0439\u0442\u0435 \u043d\u0438\u043a \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$refresh$30$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1414
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->autoplayPosted:Z

    .line 1415
    iget-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1416
    :cond_0
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    .line 1417
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->play()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$refreshGoogle$33$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 5

    .line 0
    if-eqz p1, :cond_9

    .line 1777
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1778
    :cond_0
    iget v0, p1, Lru/stalker/cs/ShopApi$Reply;->code:I

    const/16 v1, 0x194

    if-ne v0, v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x0

    :goto_0
    iput-wide v2, p0, Lru/stalker/cs/LauncherActivity;->me404At:J

    .line 1779
    iget v0, p1, Lru/stalker/cs/ShopApi$Reply;->code:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-ne v0, v1, :cond_4

    .line 1780
    iget-object v0, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "moved"

    const-string v4, ""

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1781
    const-string v1, "[0-9a-f]{40}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0}, Lru/stalker/cs/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1782
    invoke-static {p0, v0}, Lru/stalker/cs/SocialApi;->useProfile(Landroid/content/Context;Ljava/lang/String;)V

    .line 1783
    invoke-static {}, Lru/stalker/cs/CloudSaves;->profileChanged()V

    .line 1784
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refreshGoogle()V

    return-void

    .line 1787
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    iget-object p1, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "gon"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v2, 0x2

    :cond_3
    invoke-virtual {v0, v2, v3}, Lru/stalker/cs/CsHome$GoogleChip;->set(ILjava/lang/String;)V

    return-void

    .line 1788
    :cond_4
    invoke-virtual {p1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1789
    iget-object p1, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "google"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 1790
    const-string v0, "on"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_3

    .line 1791
    :cond_5
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    const-string v1, "linked"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x3

    goto :goto_1

    :cond_6
    const/4 v1, 0x1

    .line 1792
    :goto_1
    const-string v2, "email"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1791
    :goto_2
    invoke-virtual {v0, v1, v3}, Lru/stalker/cs/CsHome$GoogleChip;->set(ILjava/lang/String;)V

    return-void

    .line 1790
    :cond_8
    :goto_3
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->home:Lru/stalker/cs/CsHome$Hud;

    iget-object p1, p1, Lru/stalker/cs/CsHome$Hud;->google:Lru/stalker/cs/CsHome$GoogleChip;

    invoke-virtual {p1, v2, v3}, Lru/stalker/cs/CsHome$GoogleChip;->set(ILjava/lang/String;)V

    :cond_9
    :goto_4
    return-void
.end method

.method synthetic lambda$refreshGoogle$34$ru-stalker-cs-LauncherActivity()V
    .locals 3

    .line 0
    const-string v0, "me?id="

    .line 1774
    :try_start_0
    invoke-static {p0}, Lru/stalker/cs/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 1776
    :goto_0
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda35;-><init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/ShopApi$Reply;)V

    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$refreshShopTile$48$ru-stalker-cs-LauncherActivity(IJ)V
    .locals 5

    .line 0
    const/4 v0, 0x1

    if-lez p1, :cond_0

    .line 2073
    iget-object p2, p0, Lru/stalker/cs/LauncherActivity;->shopTile:Lru/stalker/cs/CopWidgets$MenuTile;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "\u041f\u043e\u0434\u0430\u0440\u043e\u043a: "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lru/stalker/cs/CopWidgets$MenuTile;->setNote(Ljava/lang/String;)V

    .line 2074
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0414\u043e\u0431\u0440\u043e \u043f\u043e\u0436\u0430\u043b\u043e\u0432\u0430\u0442\u044c \u0432 \u0417\u043e\u043d\u0443! \u0412 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0435 \u0432\u0430\u0441 \u0436\u0434\u0443\u0442 "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432 \u0432 \u043f\u043e\u0434\u0430\u0440\u043e\u043a"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2076
    :cond_0
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->shopTile:Lru/stalker/cs/CopWidgets$MenuTile;

    invoke-static {p2, p3}, Lru/stalker/cs/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0436\u0435\u0442\u043e\u043d\u0430"

    const-string v3, "\u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    const-string v4, "\u0436\u0435\u0442\u043e\u043d"

    invoke-static {p2, p3, v4, v2, v3}, Lru/stalker/cs/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lru/stalker/cs/CopWidgets$MenuTile;->setNote(Ljava/lang/String;)V

    .line 2078
    :goto_0
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->shopBalanceShown:Z

    return-void
.end method

.method synthetic lambda$refreshShopTile$49$ru-stalker-cs-LauncherActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .line 0
    const-string v0, "wallet?w="

    .line 2066
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/cs/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object p1

    .line 2067
    invoke-virtual {p1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 2068
    :cond_0
    iget-object p2, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "balance"

    const-wide/16 v1, -0x1

    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 2069
    iget-object p1, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "welcome"

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-gez p2, :cond_1

    goto :goto_0

    .line 2071
    :cond_1
    new-instance p2, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda14;

    invoke-direct {p2, p0, p1, v0, v1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cs/LauncherActivity;IJ)V

    invoke-virtual {p0, p2}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method synthetic lambda$sendManual$25$ru-stalker-cs-LauncherActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1215
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->sendManual(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendManual$26$ru-stalker-cs-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1217
    const-string p1, "https://stalker-mobile.ru/?support=crash"

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendManual$27$ru-stalker-cs-LauncherActivity(I)V
    .locals 2

    .line 0
    if-lez p1, :cond_0

    .line 1249
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0442\u0447\u0451\u0442 \u2116"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d. \u0415\u0441\u043b\u0438 \u043f\u0438\u0448\u0435\u0442\u0435 \u043e \u043f\u0440\u043e\u0431\u043b\u0435\u043c\u0435 \u043d\u0430 \u0444\u043e\u0440\u0443\u043c\u0435, \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u044d\u0442\u043e\u0442 \u043d\u043e\u043c\u0435\u0440."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1250
    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u2014 \u043d\u0435\u0442 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430? \u041e\u0442\u0447\u0451\u0442 \u0443\u0439\u0434\u0451\u0442 \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430."

    :goto_0
    const/4 v0, 0x1

    .line 1248
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1250
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$sendManual$28$ru-stalker-cs-LauncherActivity(I)V
    .locals 1

    .line 1248
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda22;-><init>(Lru/stalker/cs/LauncherActivity;I)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$sendManual$29$ru-stalker-cs-LauncherActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 8

    .line 1230
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "manual"

    invoke-static {p0, v0, v1, p1}, Lru/stalker/cs/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz p2, :cond_0

    .line 1232
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "user_text"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1235
    :cond_0
    invoke-static {p1}, Lru/stalker/cs/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p2

    .line 1236
    invoke-static {p1}, Lru/stalker/cs/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 1237
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1238
    const-string v2, "crash_mtime"

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz v1, :cond_2

    .line 1239
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    goto :goto_0

    .line 1242
    :cond_1
    const-string p2, "crash_stale"

    const/4 v2, 0x1

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    :goto_0
    const v2, 0x8000

    .line 1240
    invoke-static {p2, v2}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 1241
    const-string v2, "crash"

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    :goto_1
    const p2, 0x32000

    .line 1244
    invoke-static {v1, p2}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 1245
    const-string v1, "log_tail"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    const-wide/16 v1, 0x0

    .line 1246
    invoke-static {v0, p1, v1, v2}, Lru/stalker/cs/LauncherActivity;->attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1248
    :catch_0
    new-instance p1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda80;

    invoke-direct {p1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda80;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-static {p0, v0, p1}, Lru/stalker/cs/CrashReporter;->send(Landroid/content/Context;Lorg/json/JSONObject;Lru/stalker/cs/CrashReporter$Result;)V

    return-void
.end method

.method synthetic lambda$sendRunReport$21$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 1023
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v0, :cond_0

    .line 1024
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u0410\u043d\u0434\u0440\u043e\u0438\u0434 \u0437\u0430\u043a\u0440\u044b\u043b \u0438\u0433\u0440\u0443 \u0438\u0437-\u0437\u0430 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0438 \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438. \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0438\u043b\u0438 \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1025
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v1, -0x6596

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendRunReport$22$ru-stalker-cs-LauncherActivity(ZI)V
    .locals 2

    .line 1082
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const-string p1, "\u0410\u043d\u0434\u0440\u043e\u0438\u0434 \u0437\u0430\u043a\u0440\u044b\u043b \u0438\u0433\u0440\u0443 \u0438\u0437-\u0437\u0430 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0438 \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438. \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0438\u043b\u0438 \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440."

    goto :goto_0

    :cond_0
    const-string p1, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0441\u044f \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u00b7 \u043e\u0442\u0447\u0451\u0442 \u2116"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$sendRunReport$23$ru-stalker-cs-LauncherActivity(Ljava/lang/String;ZI)V
    .locals 1

    .line 0
    if-lez p3, :cond_0

    .line 1081
    const-string v0, "ok"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    new-instance p1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda53;

    invoke-direct {p1, p0, p2, p3}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda53;-><init>(Lru/stalker/cs/LauncherActivity;ZI)V

    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendRunReport$24$ru-stalker-cs-LauncherActivity(JZZLjava/io/File;)V
    .locals 25

    .line 0
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p5

    .line 1000
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const-wide/16 v5, 0x7d0

    const/4 v7, 0x0

    const/4 v9, -0x1

    const/16 v10, 0x1e

    if-lt v4, v10, :cond_3

    .line 1002
    :try_start_0
    const-string v4, "activity"

    invoke-virtual {v0, v4}, Lru/stalker/cs/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager;

    .line 1003
    invoke-virtual {v0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0xa

    invoke-virtual {v4, v11, v7, v12}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/app/ApplicationExitInfo;

    .line 1004
    invoke-virtual {v0}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":game_cs"

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v12

    sub-long v14, v1, v5

    cmp-long v12, v12, v14

    if-gez v12, :cond_1

    goto :goto_0

    .line 1005
    :cond_1
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 1006
    :try_start_1
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v9

    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getImportance()I

    move-result v12

    .line 1007
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getPss()J

    move-result-wide v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move-wide v15, v5

    :try_start_2
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getRss()J

    move-result-wide v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move/from16 v17, v7

    :try_start_3
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-wide/from16 v18, v15

    :try_start_4
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "reason="

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " status="

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " importance="

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " pss_kb="

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " rss_kb="

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " desc="

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz p3, :cond_2

    .line 1011
    :try_start_5
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1f

    if-lt v6, v7, :cond_2

    const/4 v6, 0x5

    if-ne v4, v6, :cond_2

    .line 1012
    invoke-static {v11}, Lru/stalker/cs/LauncherActivity;->tombstoneText(Landroid/app/ApplicationExitInfo;)Ljava/lang/String;

    move-result-object v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move v9, v4

    goto :goto_4

    :catchall_0
    :cond_2
    move v9, v4

    goto :goto_3

    :catchall_1
    move/from16 v17, v7

    :catchall_2
    move-wide/from16 v18, v15

    goto :goto_1

    :catchall_3
    move-wide/from16 v18, v5

    move/from16 v17, v7

    :catchall_4
    :goto_1
    move v9, v4

    goto :goto_2

    :catchall_5
    move-wide/from16 v18, v5

    move/from16 v17, v7

    goto :goto_2

    :cond_3
    move-wide/from16 v18, v5

    move/from16 v17, v7

    :goto_2
    const/4 v5, 0x0

    :goto_3
    const/4 v6, 0x0

    :goto_4
    if-eqz v5, :cond_4

    .line 1017
    invoke-static {v5}, Lru/stalker/cs/LauncherActivity;->closedByUser(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/4 v7, 0x1

    goto :goto_5

    :cond_4
    move/from16 v7, v17

    .line 1018
    :goto_5
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v8, v10, :cond_5

    const/4 v8, 0x3

    if-ne v9, v8, :cond_5

    if-nez v7, :cond_5

    const/4 v8, 0x1

    goto :goto_6

    :cond_5
    move/from16 v8, v17

    :goto_6
    if-eqz p4, :cond_6

    if-eqz v8, :cond_6

    const/4 v9, 0x1

    goto :goto_7

    :cond_6
    move/from16 v9, v17

    :goto_7
    if-eqz v9, :cond_7

    .line 1022
    new-instance v10, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda55;

    invoke-direct {v10, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda55;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v0, v10}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_7
    if-nez p3, :cond_8

    return-void

    .line 1029
    :cond_8
    invoke-static {v3}, Lru/stalker/cs/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v10

    .line 1030
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v13, v1, v18

    cmp-long v11, v11, v13

    if-ltz v11, :cond_9

    const v11, 0x8000

    invoke-static {v10, v11}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v10

    goto :goto_8

    :cond_9
    const/4 v10, 0x0

    .line 1031
    :goto_8
    invoke-static {v3}, Lru/stalker/cs/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_a

    .line 1032
    invoke-virtual {v11}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    sub-long v14, v1, v18

    cmp-long v12, v12, v14

    if-ltz v12, :cond_a

    const/4 v12, 0x1

    goto :goto_9

    :cond_a
    move/from16 v12, v17

    :goto_9
    if-eqz v12, :cond_b

    const v13, 0x28000

    .line 1033
    invoke-static {v11, v13}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v13

    goto :goto_a

    :cond_b
    const/4 v13, 0x0

    .line 1034
    :goto_a
    new-instance v14, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/cs/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v15

    const/16 v20, 0x1

    const-string v4, "early.txt"

    invoke-direct {v14, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez v12, :cond_c

    .line 1035
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual {v14}, Ljava/io/File;->lastModified()J

    move-result-wide v21

    sub-long v23, v1, v18

    cmp-long v4, v21, v23

    if-ltz v4, :cond_c

    const v4, 0xf000

    invoke-static {v14, v4}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_b

    :cond_c
    const/4 v4, 0x0

    .line 1036
    :goto_b
    invoke-static {v13}, Lru/stalker/cs/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result v14

    if-gez v14, :cond_e

    invoke-static {v4}, Lru/stalker/cs/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_d

    goto :goto_c

    :cond_d
    move/from16 v4, v17

    goto :goto_d

    :cond_e
    :goto_c
    move/from16 v4, v20

    :goto_d
    if-eqz v12, :cond_f

    .line 1037
    invoke-static {v11}, Lru/stalker/cs/CrashReporter;->reachedMenu(Ljava/io/File;)Z

    move-result v11

    if-eqz v11, :cond_f

    move/from16 v11, v20

    goto :goto_e

    :cond_f
    move/from16 v11, v17

    .line 1040
    :goto_e
    new-instance v14, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/cs/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v15

    move/from16 p3, v4

    const-string v4, "frame_trace.txt"

    invoke-direct {v14, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1041
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {v14}, Ljava/io/File;->lastModified()J

    move-result-wide v21

    sub-long v23, v1, v18

    cmp-long v4, v21, v23

    if-ltz v4, :cond_10

    const/high16 v4, 0x10000

    invoke-static {v14, v4}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f

    :cond_10
    const/4 v4, 0x0

    .line 1042
    :goto_f
    invoke-static {v3, v1, v2}, Lru/stalker/cs/GameFiles;->tracedNote(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v14

    .line 1048
    new-instance v15, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/cs/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v21

    move-object/from16 p4, v4

    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    move/from16 v21, v7

    const-string v7, "status.txt"

    invoke-direct {v15, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1049
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v22

    sub-long v18, v1, v18

    cmp-long v4, v22, v18

    if-ltz v4, :cond_11

    const/16 v4, 0x100

    invoke-static {v15, v4}, Lru/stalker/cs/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_10

    :cond_11
    const/4 v4, 0x0

    :goto_10
    if-eqz v4, :cond_15

    .line 1053
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const-string v15, "\\s+"

    invoke-virtual {v7, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 1054
    array-length v15, v7

    move-object/from16 v18, v4

    const/4 v4, 0x2

    if-lt v15, v4, :cond_12

    const-string v4, "stall"

    aget-object v15, v7, v17

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 1055
    :try_start_6
    aget-object v4, v7, v20

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_11

    :catch_0
    :cond_12
    move/from16 v4, v17

    :goto_11
    if-nez v14, :cond_14

    const/16 v7, 0x14

    if-lt v4, v7, :cond_13

    goto :goto_12

    :cond_13
    move/from16 v7, v17

    goto :goto_13

    :cond_14
    :goto_12
    move/from16 v7, v20

    goto :goto_13

    :cond_15
    move-object/from16 v18, v4

    if-nez v14, :cond_14

    .line 1059
    invoke-static {v13}, Lru/stalker/cs/LauncherActivity;->endedStalled(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_14

    invoke-static/range {p4 .. p4}, Lru/stalker/cs/LauncherActivity;->endedStalled(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_13

    goto :goto_12

    .line 1062
    :goto_13
    const-string v4, "crash"

    if-eqz v10, :cond_16

    move-object v7, v4

    goto :goto_14

    :cond_16
    if-eqz p3, :cond_17

    const-string v7, "fatal"

    goto :goto_14

    :cond_17
    if-eqz v8, :cond_18

    const-string v7, "killed"

    goto :goto_14

    :cond_18
    if-eqz v7, :cond_19

    const-string v7, "hang"

    goto :goto_14

    :cond_19
    if-nez v12, :cond_1a

    .line 1063
    const-string v7, "no_log"

    goto :goto_14

    :cond_1a
    if-nez v11, :cond_1b

    const-string v7, "no_menu"

    goto :goto_14

    :cond_1b
    const-string v7, "ok"

    .line 1067
    :goto_14
    iget-object v8, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0, v8, v7, v3}, Lru/stalker/cs/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v21, :cond_1c

    .line 1068
    :try_start_7
    const-string v11, "closed_by_user"

    move/from16 v12, v20

    invoke-virtual {v8, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 1070
    :catch_1
    :cond_1c
    :try_start_8
    iget-object v11, v0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v12, "launched_ver"

    const/4 v14, 0x0

    invoke-interface {v11, v12, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1d

    .line 1071
    const-string v12, "session_version"

    invoke-virtual {v8, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1d
    if-eqz v10, :cond_1e

    .line 1072
    invoke-virtual {v8, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1e
    if-eqz v13, :cond_1f

    .line 1073
    const-string v4, "log_tail"

    invoke-virtual {v8, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1f
    if-eqz v5, :cond_20

    .line 1074
    const-string v4, "exit_info"

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_20
    if-eqz v6, :cond_21

    .line 1075
    const-string v4, "tombstone"

    invoke-virtual {v8, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_21
    if-eqz v18, :cond_22

    .line 1076
    const-string v4, "status_line"

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1077
    :cond_22
    invoke-static {v8, v3, v1, v2}, Lru/stalker/cs/LauncherActivity;->attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V

    .line 1078
    const-string v3, "session_sec"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    const-wide/16 v1, 0x3e8

    div-long/2addr v4, v1

    invoke-virtual {v8, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    .line 1080
    :catch_2
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda56;

    invoke-direct {v1, v0, v7, v9}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda56;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;Z)V

    invoke-static {v0, v8, v1}, Lru/stalker/cs/CrashReporter;->send(Landroid/content/Context;Lorg/json/JSONObject;Lru/stalker/cs/CrashReporter$Result;)V

    return-void
.end method

.method synthetic lambda$shopPacksBeforeStart$54$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/ShopPacks$Pack;)V
    .locals 3

    .line 2152
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    iget-object p1, p1, Lru/stalker/cs/ShopPacks$Pack;->title:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u043e\u043a\u0443\u043f\u043a\u0438: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u2026"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$showBroadcastDialog$7$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/Broadcasts$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 397
    invoke-static {p0, p1, p2}, Lru/stalker/cs/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/cs/Broadcasts$Item;Z)V

    return-void
.end method

.method synthetic lambda$showBroadcastDialog$8$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/Broadcasts$Button;Lru/stalker/cs/Broadcasts$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 402
    iget-object p1, p1, Lru/stalker/cs/Broadcasts$Button;->url:Ljava/lang/String;

    invoke-static {p0, p1}, Lru/stalker/cs/Broadcasts;->resolveUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 403
    :goto_0
    invoke-static {p0, p2, p3}, Lru/stalker/cs/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/cs/Broadcasts$Item;Z)V

    if-eqz p1, :cond_1

    .line 404
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->openUrl(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$showCoopEnded$67$ru-stalker-cs-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2544
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    invoke-virtual {p1}, Lru/stalker/cs/SocialPage;->openCoop()V

    :cond_0
    return-void
.end method

.method synthetic lambda$showFirstLaunchGuide$77$ru-stalker-cs-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2823
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "setup_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2824
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$showFirstLaunchGuide$78$ru-stalker-cs-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2827
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "setup_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2828
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 2829
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->askDir()V

    return-void
.end method

.method synthetic lambda$showLowRamGuide$79$ru-stalker-cs-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2845
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "low_ram_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2846
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$showMovedNotice$17$ru-stalker-cs-LauncherActivity(Landroid/content/Intent;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 595
    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showPage$55$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 2189
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainExtras:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$showPlace$47$ru-stalker-cs-LauncherActivity([Ljava/lang/String;)V
    .locals 2

    .line 1991
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->place:Landroid/widget/TextView;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1992
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->sub:Landroid/widget/TextView;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1993
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->pda:Lru/stalker/cs/CsHome$Hud;

    iget-object p1, p1, Lru/stalker/cs/CsHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x17c

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method synthetic lambda$showStaticLightNotice$65$ru-stalker-cs-LauncherActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2508
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 2509
    const-string p3, "renderer"

    const-string v0, "renderer_r3"

    invoke-interface {p2, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2510
    invoke-static {p0, p1, p2}, Lru/stalker/cs/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$10$ru-stalker-cs-LauncherActivity()V
    .locals 2

    .line 426
    const-string v0, "link.channel"

    const-string v1, "https://t.me/stalker_mobile_official"

    invoke-static {p0, v0, v1}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$9$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/UpdateChecker$Info;)V
    .locals 0

    .line 425
    invoke-virtual {p1}, Lru/stalker/cs/UpdateChecker$Info;->downloadUrl()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startDirSearch$31$ru-stalker-cs-LauncherActivity(ZLjava/io/File;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 1479
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->dirSearching:Z

    .line 1480
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cs/LauncherActivity;->dirSearchedAt:J

    .line 1481
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_2

    .line 1482
    :cond_0
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    if-nez p2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    :goto_0
    const-string v2, "dir_none_at"

    invoke-interface {p1, v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1483
    :cond_2
    iput-object p2, p0, Lru/stalker/cs/LauncherActivity;->foundDir:Ljava/io/File;

    if-eqz p2, :cond_3

    .line 1487
    invoke-static {p2}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p1

    sget v0, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    if-lt p1, v0, :cond_3

    .line 1488
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "game_dir"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1489
    :cond_3
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    :cond_4
    if-eqz p2, :cond_5

    .line 1491
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    invoke-virtual {p1}, Lru/stalker/cs/ShopPage;->onShow()V

    .line 1493
    :cond_5
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1494
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    const/4 p2, 0x0

    .line 1495
    iput-object p2, p0, Lru/stalker/cs/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    .line 1496
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method synthetic lambda$startDirSearch$32$ru-stalker-cs-LauncherActivity(Z)V
    .locals 2

    .line 1476
    :try_start_0
    invoke-static {p0, p1}, Lru/stalker/cs/GameFiles;->findGameDir(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 1478
    :goto_0
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cs/LauncherActivity;ZLjava/io/File;)V

    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$startHelp$76$ru-stalker-cs-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 2742
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$updateFound$63$ru-stalker-cs-LauncherActivity(ILandroid/widget/TextView;ZLjava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2369
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    iget v0, p0, Lru/stalker/cs/LauncherActivity;->fileCheckNumber:I

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->dlFound:Landroid/widget/TextView;

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 2370
    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 p3, 0x0

    const-string v0, "game_dir"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 2371
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2372
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    .line 2374
    :cond_1
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->dlFound:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    if-eqz p5, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\n\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    :cond_2
    invoke-virtual {p1, p6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_0
    return-void
.end method

.method synthetic lambda$updateFound$64$ru-stalker-cs-LauncherActivity(Ljava/io/File;ILandroid/widget/TextView;)V
    .locals 10

    .line 0
    const/4 v0, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 2346
    invoke-static {p1}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v3

    sget v4, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    if-lt v3, v4, :cond_0

    invoke-static {p1}, Lru/stalker/cs/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v3, :cond_1

    move-object v4, p1

    goto :goto_1

    .line 2347
    :cond_1
    invoke-static {p0, v2}, Lru/stalker/cs/GameFiles;->findGameDir(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v4

    :goto_1
    if-eqz p1, :cond_2

    .line 2348
    invoke-static {p1}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v5

    invoke-static {v4}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v6

    if-le v5, v6, :cond_2

    move-object v5, p1

    goto :goto_2

    :cond_2
    move-object v5, v4

    :goto_2
    const/4 v4, 0x0

    if-nez v5, :cond_3

    move-object v6, v4

    goto :goto_3

    .line 2350
    :cond_3
    invoke-static {v5}, Lru/stalker/cs/GameFiles;->restoreLevelsDb0(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    :goto_3
    if-eqz v5, :cond_4

    .line 2352
    invoke-static {v5}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v7

    sget v8, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    if-lt v7, v8, :cond_4

    move v7, v0

    goto :goto_4

    :cond_4
    move v7, v2

    :goto_4
    if-eqz v7, :cond_5

    if-nez v3, :cond_5

    .line 2353
    invoke-static {v5}, Lru/stalker/cs/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    :cond_5
    if-eqz v7, :cond_6

    if-nez v4, :cond_6

    goto :goto_5

    :cond_6
    move v0, v2

    :goto_5
    if-nez v5, :cond_7

    .line 2358
    invoke-static {}, Lru/stalker/cs/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "\u0424\u0430\u0439\u043b\u043e\u0432 \u00ab\u0427\u0438\u0441\u0442\u043e\u0433\u043e \u043d\u0435\u0431\u0430\u00bb \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u043d\u0435 \u043d\u0430\u0448\u043b\u0438. \u0415\u0441\u043b\u0438 \u0432\u044b \u0438\u0445 \u0443\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043b\u0438 \u2014 \u043d\u0443\u0436\u043d\u044b \u043f\u0430\u043f\u043a\u0438 resources, levels, localization \u0438 patches \u0432 \u043e\u0434\u043d\u043e\u0439 \u043f\u0430\u043f\u043a\u0435, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/Download/"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". \u041f\u0435\u0440\u0435\u0438\u043c\u0435\u043d\u043e\u0432\u044b\u0432\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0438 \u0432\u043d\u0443\u0442\u0440\u0438 \u043d\u0435 \u043d\u0443\u0436\u043d\u043e. \u0415\u0441\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043b\u0438 \u0432 \u0434\u0440\u0443\u0433\u043e\u0435 \u043c\u0435\u0441\u0442\u043e \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443\u00bb."

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_6
    move-object v7, v4

    move v4, v0

    goto :goto_7

    :cond_7
    if-eqz v0, :cond_8

    .line 2361
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0418\u0433\u0440\u0430 \u043d\u0430\u0439\u0434\u0435\u043d\u0430: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". \u0421\u0441\u044b\u043b\u043a\u0430 \u043d\u0435 \u043d\u0443\u0436\u043d\u0430 \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u043d\u0430\u0437\u0430\u0434 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_6

    :cond_8
    if-eqz v4, :cond_9

    goto :goto_6

    .line 2365
    :cond_9
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5}, Lru/stalker/cs/GameFiles;->lackSummary(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5}, Lru/stalker/cs/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v4

    sget v7, Lru/stalker/cs/GameFiles;->FULL_ARCHIVES:I

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u041d\u0430\u0448\u043b\u0438 \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", \u043d\u043e \u0438\u0433\u0440\u0430 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u0430 \u043d\u0435 \u043f\u043e\u043b\u043d\u043e\u0441\u0442\u044c\u044e: "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (\u043d\u0430\u0439\u0434\u0435\u043d\u043e "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0438\u0437 "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "). \u0414\u043e\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043d\u0435\u0434\u043e\u0441\u0442\u0430\u044e\u0449\u0435\u0435 \u0441 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430 \u0446\u0435\u043b\u0438\u043a\u043e\u043c (\u043d\u0435 \u043f\u043e \u043e\u0434\u043d\u043e\u043c\u0443 \u0444\u0430\u0439\u043b\u0443) \u2014 \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0435 \u043d\u0443\u0436\u043d\u0430. \u0415\u0441\u043b\u0438 \u043f\u043e\u043b\u043d\u0430\u044f \u043a\u043e\u043f\u0438\u044f \u043b\u0435\u0436\u0438\u0442 \u0432 \u0434\u0440\u0443\u0433\u043e\u043c \u043c\u0435\u0441\u0442\u0435 \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443\u00bb."

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_6

    .line 2368
    :goto_7
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda21;

    move-object v1, p0

    move v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v7}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/cs/LauncherActivity;ILandroid/widget/TextView;ZLjava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cs/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 67
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x1269

    const/4 v1, -0x1

    if-ne p1, v0, :cond_0

    if-ne p2, v1, :cond_3

    if-eqz p3, :cond_3

    .line 69
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 70
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->installModZip(Landroid/net/Uri;)V

    return-void

    :cond_0
    const/16 v0, 0x1267

    if-ne p1, v0, :cond_2

    .line 73
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    .line 75
    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    if-ne p2, v1, :cond_1

    if-eqz p3, :cond_1

    .line 76
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    :cond_1
    invoke-interface {v0, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_2
    const/16 v0, 0x1268

    if-ne p1, v0, :cond_3

    if-ne p2, v1, :cond_3

    if-eqz p3, :cond_3

    .line 79
    const-string p1, "load"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz p2, :cond_3

    .line 80
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "-load "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cs/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 81
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->play()V

    :cond_3
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 698
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 699
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    invoke-virtual {v0}, Lru/stalker/cs/ShopPage;->back()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->closeShop()V

    return-void

    .line 702
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 703
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cs/SocialPage;->back()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->backToMain()V

    return-void

    .line 706
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 707
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mpUi:Lru/stalker/cs/MpLobby;

    invoke-virtual {v0}, Lru/stalker/cs/MpLobby;->back()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->backToMain()V

    return-void

    .line 710
    :cond_2
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->hubReturn()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    return-void

    .line 711
    :cond_4
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->backToMain()V

    return-void

    .line 712
    :cond_5
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 185
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 188
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    .line 189
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "hub"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 190
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-nez p1, :cond_1

    .line 191
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "page"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "autoplay"

    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 192
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "coop_ended"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "mp"

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 195
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "hub_game"

    const-string v1, "cs"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 196
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "ru.stalker.hub.HubActivity"

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x34000000

    .line 197
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 196
    invoke-virtual {p0, p1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 198
    :catch_0
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 207
    const-string v1, "autoplay_intent_used"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v0

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->autoplayIntentUsed:Z

    if-eqz p1, :cond_3

    .line 209
    const-string v1, "hub_armed"

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    :cond_3
    if-eqz p1, :cond_4

    .line 210
    const-string v1, "autoplay_pending"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 211
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    .line 212
    const-string v1, "autoplay_args"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/cs/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 213
    const-string v1, "autoplay_coop"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 215
    :cond_4
    const-string v1, "launcher_cs"

    const/4 v3, 0x4

    invoke-virtual {p0, v1, v3}, Lru/stalker/cs/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    .line 216
    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda74;

    invoke-direct {v1, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda74;-><init>(Lru/stalker/cs/LauncherActivity;)V

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda75;

    invoke-direct {v3, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda75;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-static {p0, v1, v3}, Lru/stalker/cs/CloudSaves;->attach(Landroid/app/Activity;Lru/stalker/cs/CloudSaves$Dialogs;Ljava/util/function/BooleanSupplier;)V

    .line 217
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cs/GameFiles;->migrateFpsUnlimited(Landroid/content/SharedPreferences;)V

    .line 218
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cs/GameFiles;->migrateGlStrictOff(Landroid/content/SharedPreferences;)V

    .line 219
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->buildUi()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lru/stalker/cs/LauncherActivity;->setContentView(Landroid/view/View;)V

    .line 220
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->hideBars()V

    .line 221
    invoke-static {p0}, Lru/stalker/cs/CrashReporter;->flushPending(Landroid/content/Context;)V

    .line 222
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda76;

    invoke-direct {v3, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda76;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const-string v4, "gpu-probe"

    invoke-direct {v1, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 223
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cs/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda77;

    invoke-direct {v3, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda77;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 224
    :cond_5
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    new-instance v3, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda78;

    invoke-direct {v3, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda78;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 225
    :goto_2
    invoke-static {p0}, Lru/stalker/cs/UpdateChecker;->schedule(Landroid/content/Context;)V

    .line 226
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "show_update"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    move v0, v2

    :goto_3
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->forceUpdateDialog:Z

    if-nez p1, :cond_7

    .line 229
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->resumeRunningGame()V

    :cond_7
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    .line 257
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 258
    const-string v1, "help_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_0

    .line 259
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 260
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 261
    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->answerHelp(I)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 264
    const-string v1, "help_room"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 266
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 267
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 268
    iput-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    const/4 p1, 0x0

    .line 269
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 270
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 271
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0, v2}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda38;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v1, 0x384

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 274
    const-string v1, "coop_ended"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 275
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 276
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 277
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v1, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda39;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v2, 0x258

    invoke-virtual {p1, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 280
    :cond_2
    invoke-direct {p0, p1}, Lru/stalker/cs/LauncherActivity;->startTestDownload(Landroid/content/Intent;)V

    if-eqz p1, :cond_3

    .line 281
    const-string v1, "show_update"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    .line 282
    iput-boolean p1, p0, Lru/stalker/cs/LauncherActivity;->forceUpdateDialog:Z

    return-void

    .line 285
    :cond_3
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->resumeRunningGame()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 569
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 570
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 571
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 572
    invoke-static {}, Lru/stalker/cs/SocialApi;->stopPresence()V

    .line 573
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cs/SocialPage;->onHide()V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 1345
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    return-void
.end method

.method protected onResume()V
    .locals 8

    .line 452
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 453
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->checkShopPacks()V

    .line 456
    :cond_0
    const-string v0, "launcher_cs"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/cs/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    .line 457
    invoke-static {p0}, Lru/stalker/cs/UpdateChecker;->schedule(Landroid/content/Context;)V

    .line 458
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->hideBars()V

    .line 460
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->handedOff:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 461
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->handedOff:Z

    .line 462
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    .line 463
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 464
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->statusText:Landroid/widget/TextView;

    const v2, -0x1d1513

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 465
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->hubReturn()Z

    .line 467
    :cond_1
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "help_room"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 469
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 470
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 471
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    .line 472
    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 473
    iput-object v2, p0, Lru/stalker/cs/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 474
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    new-instance v4, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda83;

    invoke-direct {v4, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda83;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v5, 0x384

    invoke-virtual {v3, v4, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 476
    :cond_2
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-wide/16 v3, 0x258

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "coop_ended"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 477
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 478
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 479
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    new-instance v6, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda84;

    invoke-direct {v6, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda84;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v5, v6, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 482
    :cond_3
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "dogon_topup"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 483
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 484
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v5, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda85;

    invoke-direct {v5, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda85;-><init>(Lru/stalker/cs/LauncherActivity;)V

    const-wide/16 v6, 0x2bc

    invoke-virtual {v0, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 489
    :cond_4
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "open_shop"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lru/stalker/cs/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 490
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 491
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v5, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda86;

    invoke-direct {v5, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda86;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v0, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 494
    :cond_5
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    const/4 v3, 0x1

    if-nez v0, :cond_6

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "moved_to_unified"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "moved_notice_shown"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_6

    .line 495
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 496
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v4, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda87;

    invoke-direct {v4, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda87;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 498
    :cond_6
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "page"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 499
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 500
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 501
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "sub"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/cs/LauncherActivity;->hubSub:Ljava/lang/String;

    .line 502
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 504
    iget-object v4, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v4, :cond_7

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 505
    :cond_7
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    new-instance v5, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda88;

    invoke-direct {v5, p0, v0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda88;-><init>(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 507
    :cond_8
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "help_id"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_9

    .line 508
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 509
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 510
    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->answerHelp(I)V

    .line 512
    :cond_9
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "autoplay"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->autoplayIntentUsed:Z

    if-nez v0, :cond_e

    .line 513
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 514
    iput-boolean v3, p0, Lru/stalker/cs/LauncherActivity;->autoplayIntentUsed:Z

    .line 515
    iput-boolean v3, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    .line 516
    invoke-static {}, Lru/stalker/cs/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "args_extra"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_a
    move-object v0, v2

    :goto_0
    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 517
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "coop_role"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    move-object v0, v2

    goto :goto_1

    :cond_b
    new-instance v0, Landroid/os/Bundle;

    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    :goto_1
    iput-object v0, p0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 519
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "coop_social"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 520
    invoke-static {}, Lru/stalker/cs/ShopApi;->devDevice()Z

    move-result v5

    if-eqz v5, :cond_c

    .line 521
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 522
    iput-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    .line 523
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "coop_nick"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4}, Lru/stalker/cs/LauncherActivity;->coopSocialTest(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    :cond_c
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "render_height"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_d

    .line 526
    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 527
    :cond_d
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "launched_at"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 529
    :cond_e
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_f

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->hubLaunchScreen()V

    .line 530
    :cond_f
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/LauncherActivity;->startTestDownload(Landroid/content/Intent;)V

    .line 531
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refresh()V

    .line 532
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->reportLastRun()V

    .line 533
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda89;

    invoke-direct {v0, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda89;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-static {p0, v0}, Lru/stalker/cs/UpdateChecker;->checkAsync(Landroid/content/Context;Lru/stalker/cs/UpdateChecker$Result;)V

    .line 537
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 538
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 539
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 540
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 541
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->shopUi:Lru/stalker/cs/ShopPage;

    invoke-virtual {v0}, Lru/stalker/cs/ShopPage;->onResume()V

    .line 542
    :cond_10
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_11

    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refreshShopTile()V

    .line 543
    :cond_11
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    if-eqz v0, :cond_14

    .line 544
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->socialHostDir()Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0}, Lru/stalker/cs/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 547
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_12

    sget-object v0, Lru/stalker/cs/SocialApi;->statsFile:Ljava/io/File;

    if-nez v0, :cond_12

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lru/stalker/cs/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v5}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    const-string v6, "appdata"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v5, "shop"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "stats.json"

    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lru/stalker/cs/SocialApi;->statsFile:Ljava/io/File;

    .line 548
    :cond_12
    const-string v0, "launcher"

    invoke-static {v0, v2}, Lru/stalker/cs/SocialApi;->startPresence(Ljava/lang/String;Lru/stalker/cs/SocialApi$LevelSource;)V

    .line 549
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    invoke-static {p0, v0}, Lru/stalker/cs/CoopLog;->recover(Landroid/content/Context;Z)V

    .line 550
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cs/SocialPage;->onShow()V

    goto :goto_2

    .line 551
    :cond_13
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->socialUi:Lru/stalker/cs/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cs/SocialPage;->pollBadge()V

    .line 555
    :cond_14
    :goto_2
    iget-wide v0, p0, Lru/stalker/cs/LauncherActivity;->me404At:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-eqz v0, :cond_15

    sget-wide v0, Lru/stalker/cs/SocialApi;->profileChangedAt:J

    iget-wide v4, p0, Lru/stalker/cs/LauncherActivity;->me404At:J

    cmp-long v0, v0, v4

    if-gtz v0, :cond_15

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lru/stalker/cs/LauncherActivity;->me404At:J

    sub-long/2addr v0, v4

    const-wide/32 v4, 0x927c0

    cmp-long v0, v0, v4

    if-lez v0, :cond_16

    :cond_15
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->refreshGoogle()V

    .line 556
    :cond_16
    invoke-direct {p0}, Lru/stalker/cs/LauncherActivity;->applyRemoteTexts()V

    .line 557
    new-instance v0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda90;

    invoke-direct {v0, p0}, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda90;-><init>(Lru/stalker/cs/LauncherActivity;)V

    invoke-static {p0, v0}, Lru/stalker/cs/RemoteConfig;->refreshAsync(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 559
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->walletTouched:Z

    if-nez v0, :cond_17

    .line 560
    iput-boolean v3, p0, Lru/stalker/cs/LauncherActivity;->walletTouched:Z

    .line 561
    invoke-static {p0}, Lru/stalker/cs/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "wallet "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StalkerShop"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 165
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 166
    const-string v0, "autoplay_intent_used"

    iget-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->autoplayIntentUsed:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 167
    const-string v0, "hub_armed"

    iget-boolean v1, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 168
    iget-boolean v0, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    if-eqz v0, :cond_0

    .line 169
    const-string v0, "autoplay_pending"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 170
    const-string v0, "autoplay_args"

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity;->testArgs:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v0, :cond_0

    const-string v1, "autoplay_coop"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 689
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_2

    .line 690
    iget-boolean p1, p0, Lru/stalker/cs/LauncherActivity;->hubMode:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/cs/LauncherActivity;->hubArmed:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/cs/LauncherActivity;->starting:Z

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/cs/LauncherActivity;->autoplay:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    .line 691
    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_2

    :cond_0
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity;->downloadPage:Landroid/view/View;

    if-eqz p1, :cond_1

    .line 692
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    iget-boolean p1, p0, Lru/stalker/cs/LauncherActivity;->autoplayPosted:Z

    if-nez p1, :cond_2

    sget-object p1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez p1, :cond_2

    .line 693
    invoke-virtual {p0}, Lru/stalker/cs/LauncherActivity;->finish()V

    :cond_2
    return-void
.end method
